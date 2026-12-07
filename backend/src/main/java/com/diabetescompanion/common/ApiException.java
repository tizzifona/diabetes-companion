package com.diabetescompanion.common;

public class ApiException extends RuntimeException {

  private final int status;
  private final String issue;

  public ApiException(int status, String issue) {
    super(issue);
    this.status = status;
    this.issue = issue;
  }

  public int status() {
    return status;
  }

  public String issue() {
    return issue;
  }
}
