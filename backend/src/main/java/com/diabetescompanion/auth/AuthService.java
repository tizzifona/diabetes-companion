package com.diabetescompanion.auth;

import com.diabetescompanion.common.ApiException;
import com.diabetescompanion.config.JwtProperties;
import com.diabetescompanion.config.JwtService;
import com.diabetescompanion.records.HealthStore;
import com.diabetescompanion.sync.AuditEventRepository;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.time.LocalDateTime;
import java.time.ZoneOffset;
import java.util.HexFormat;
import java.util.Locale;
import java.util.UUID;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class AuthService {

  private final AccountRepository accounts;
  private final RefreshTokenRepository refreshTokens;
  private final AuditEventRepository auditEvents;
  private final HealthStore healthStore;
  private final PasswordEncoder passwordEncoder;
  private final JwtService jwtService;
  private final JwtProperties jwtProperties;
  private final SecureRandom random = new SecureRandom();

  public AuthService(
      AccountRepository accounts,
      RefreshTokenRepository refreshTokens,
      AuditEventRepository auditEvents,
      HealthStore healthStore,
      PasswordEncoder passwordEncoder,
      JwtService jwtService,
      JwtProperties jwtProperties) {
    this.accounts = accounts;
    this.refreshTokens = refreshTokens;
    this.auditEvents = auditEvents;
    this.healthStore = healthStore;
    this.passwordEncoder = passwordEncoder;
    this.jwtService = jwtService;
    this.jwtProperties = jwtProperties;
  }

  @Transactional
  public TokenResponse register(String email, String password) {
    String normalized = normalizeEmail(email);
    validatePassword(password);
    if (accounts.findByEmail(normalized).isPresent()) {
      throw new ApiException(409, "email_taken");
    }
    Account account = new Account();
    account.setId(UUID.randomUUID().toString());
    account.setEmail(normalized);
    account.setPasswordHash(passwordEncoder.encode(password));
    account.setCreatedAt(LocalDateTime.now(ZoneOffset.UTC));
    accounts.save(account);
    return tokens(account.getId());
  }

  @Transactional
  public TokenResponse login(String email, String password) {
    String normalized = normalizeEmail(email);
    Account account = accounts.findByEmail(normalized).orElse(null);
    if (account == null || password == null || !passwordEncoder.matches(password, account.getPasswordHash())) {
      throw new ApiException(401, "invalid_credentials");
    }
    return tokens(account.getId());
  }

  @Transactional
  public TokenResponse refresh(String refreshToken) {
    if (refreshToken == null || refreshToken.isBlank()) {
      throw new ApiException(401, "invalid_credentials");
    }
    RefreshToken stored = refreshTokens.findByTokenHash(hash(refreshToken)).orElse(null);
    LocalDateTime now = LocalDateTime.now(ZoneOffset.UTC);
    if (stored == null || stored.isRevoked() || !stored.getExpiresAt().isAfter(now)) {
      throw new ApiException(401, "invalid_credentials");
    }
    stored.setRevoked(true);
    return tokens(stored.getAccountId());
  }

  @Transactional
  public void deleteAccount(String accountId) {
    healthStore.deleteAccount(accountId);
    auditEvents.deleteByAccountId(accountId);
    refreshTokens.deleteByAccountId(accountId);
    accounts.deleteById(accountId);
  }

  private TokenResponse tokens(String accountId) {
    String refresh = newRefreshToken(accountId);
    return new TokenResponse(jwtService.accessToken(accountId), refresh, accountId, "Bearer");
  }

  private String newRefreshToken(String accountId) {
    byte[] bytes = new byte[32];
    random.nextBytes(bytes);
    String token = HexFormat.of().formatHex(bytes);
    RefreshToken stored = new RefreshToken();
    stored.setId(UUID.randomUUID().toString());
    stored.setAccountId(accountId);
    stored.setTokenHash(hash(token));
    stored.setExpiresAt(LocalDateTime.now(ZoneOffset.UTC).plusDays(jwtProperties.getRefreshDays()));
    stored.setRevoked(false);
    refreshTokens.save(stored);
    return token;
  }

  private static String normalizeEmail(String email) {
    if (email == null || !email.trim().toLowerCase(Locale.ROOT).matches("[^@\\s]+@[^@\\s]+\\.[^@\\s]+")) {
      throw new ApiException(400, "invalid");
    }
    return email.trim().toLowerCase(Locale.ROOT);
  }

  private static void validatePassword(String password) {
    if (password == null || password.length() < 8 || password.length() > 200) {
      throw new ApiException(400, "invalid");
    }
  }

  private static String hash(String value) {
    try {
      byte[] digest = MessageDigest.getInstance("SHA-256").digest(value.getBytes(StandardCharsets.UTF_8));
      return HexFormat.of().formatHex(digest);
    } catch (NoSuchAlgorithmException exception) {
      throw new IllegalStateException(exception);
    }
  }

  public record TokenResponse(String accessToken, String refreshToken, String accountId, String tokenType) {}
}
