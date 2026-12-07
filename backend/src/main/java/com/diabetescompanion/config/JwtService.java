package com.diabetescompanion.config;

import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.util.Date;
import javax.crypto.SecretKey;
import org.springframework.stereotype.Service;

@Service
public class JwtService {

  private final JwtProperties properties;
  private final SecretKey key;

  public JwtService(JwtProperties properties) {
    this.properties = properties;
    this.key = Keys.hmacShaKeyFor(properties.getSecret().getBytes(StandardCharsets.UTF_8));
  }

  public String accessToken(String accountId) {
    Instant now = Instant.now();
    Instant expires = now.plusSeconds(properties.getAccessMinutes() * 60L);
    return Jwts.builder()
        .subject(accountId)
        .issuedAt(Date.from(now))
        .expiration(Date.from(expires))
        .signWith(key)
        .compact();
  }

  public String accountId(String token) {
    return Jwts.parser().verifyWith(key).build().parseSignedClaims(token).getPayload().getSubject();
  }
}
