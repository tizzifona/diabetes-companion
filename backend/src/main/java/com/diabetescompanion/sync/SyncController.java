package com.diabetescompanion.sync;

import static com.diabetescompanion.sync.SyncModels.ChangeResult;
import static com.diabetescompanion.sync.SyncModels.WriteRequest;

import com.diabetescompanion.common.ApiException;
import com.diabetescompanion.common.JsonValues;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1")
public class SyncController {

  private final SyncService syncService;

  public SyncController(SyncService syncService) {
    this.syncService = syncService;
  }

  @PostMapping("/sync/upload")
  public Map<String, List<ChangeResult>> upload(
      Authentication authentication, @RequestBody Map<String, List<Map<String, Object>>> body) {
    List<Map<String, Object>> changes = body.get("changes");
    return Map.of("results", syncService.upload(account(authentication), changes));
  }

  @GetMapping("/sync/changes")
  public Map<String, List<ChangeResult>> changes(
      Authentication authentication, @RequestParam(required = false) String since) {
    LocalDateTime cursor = since == null ? null : JsonValues.time(Map.of("since", since), "since");
    return Map.of("results", syncService.changes(account(authentication), cursor));
  }

  @GetMapping("/{collection}")
  public Map<String, List<ChangeResult>> list(
      Authentication authentication, @PathVariable String collection) {
    String entityType = entityType(collection);
    return Map.of(
        "results",
        syncService.changes(account(authentication), null).stream()
            .filter(result -> entityType.equals(result.entityType()))
            .toList());
  }

  @PutMapping("/{collection}/{id}")
  public ResponseEntity<ChangeResult> put(
      Authentication authentication,
      @PathVariable String collection,
      @PathVariable String id,
      @RequestBody WriteRequest body) {
    ChangeResult result = syncService.write(account(authentication), entityType(collection), id, body);
    if ("conflict".equals(result.outcome())) {
      return ResponseEntity.status(409).body(result);
    }
    return ResponseEntity.ok(result);
  }

  private static String account(Authentication authentication) {
    return (String) authentication.getPrincipal();
  }

  private static String entityType(String collection) {
    return switch (collection) {
      case "glucose" -> "glucose";
      case "insulin-types" -> "insulin_type";
      case "insulin-events" -> "insulin_event";
      case "meals" -> "meal";
      case "ketones" -> "ketone";
      case "reminders" -> "reminder";
      case "targets" -> "target";
      case "slots" -> "slot";
      case "pregnancy" -> "pregnancy";
      case "user-profile" -> "user_profile";
      case "diabetes-profile" -> "diabetes_profile";
      default -> throw new ApiException(404, "invalid");
    };
  }
}
