package com.diabetescompanion.config;

import org.springframework.boot.context.properties.ConfigurationProperties;

@ConfigurationProperties(prefix = "app.jwt")
public class JwtProperties {

  private String secret;
  private int accessMinutes;
  private int refreshDays;

  public String getSecret() {
    return secret;
  }

  public void setSecret(String secret) {
    this.secret = secret;
  }

  public int getAccessMinutes() {
    return accessMinutes;
  }

  public void setAccessMinutes(int accessMinutes) {
    this.accessMinutes = accessMinutes;
  }

  public int getRefreshDays() {
    return refreshDays;
  }

  public void setRefreshDays(int refreshDays) {
    this.refreshDays = refreshDays;
  }
}
