package com.diabetescompanion.auth;

import com.diabetescompanion.auth.AuthService.TokenResponse;
import java.util.Map;
import org.springframework.http.HttpStatus;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1")
public class AuthController {

  private final AuthService authService;

  public AuthController(AuthService authService) {
    this.authService = authService;
  }

  @PostMapping("/auth/register")
  @ResponseStatus(HttpStatus.CREATED)
  public TokenResponse register(@RequestBody Map<String, String> body) {
    return authService.register(body.get("email"), body.get("password"));
  }

  @PostMapping("/auth/login")
  public TokenResponse login(@RequestBody Map<String, String> body) {
    return authService.login(body.get("email"), body.get("password"));
  }

  @PostMapping("/auth/refresh")
  public TokenResponse refresh(@RequestBody Map<String, String> body) {
    return authService.refresh(body.get("refreshToken"));
  }

  @DeleteMapping("/account")
  @ResponseStatus(HttpStatus.NO_CONTENT)
  public void deleteAccount(Authentication authentication) {
    authService.deleteAccount((String) authentication.getPrincipal());
  }
}
