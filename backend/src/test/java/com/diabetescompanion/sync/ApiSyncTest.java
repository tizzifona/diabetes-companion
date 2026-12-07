package com.diabetescompanion.sync;

import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.not;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.AutoConfigureMockMvc;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.MvcResult;

@SpringBootTest
@AutoConfigureMockMvc
class ApiSyncTest {

  @Autowired private MockMvc mvc;
  @Autowired private ObjectMapper json;

  @Test
  void syncKeepsOwnershipAndDoesNotOverwriteAConflict() throws Exception {
    String owner = register("owner-" + UUID.randomUUID() + "@example.com");
    String other = register("other-" + UUID.randomUUID() + "@example.com");
    String id = UUID.randomUUID().toString();
    Map<String, Object> record = glucose(id, 5.6);

    mvc.perform(post("/api/v1/sync/upload").header("Authorization", bearer(owner)).contentType(MediaType.APPLICATION_JSON).content(batch(id, "upsert", 0, record)))
        .andExpect(status().isOk())
        .andExpect(jsonPath("$.results[0].outcome").value("inserted"))
        .andExpect(jsonPath("$.results[0].serverVersion").value(1));

    mvc.perform(post("/api/v1/sync/upload").header("Authorization", bearer(owner)).contentType(MediaType.APPLICATION_JSON).content(batch(id, "upsert", 0, record)))
        .andExpect(status().isOk())
        .andExpect(jsonPath("$.results[0].outcome").value("unchanged"))
        .andExpect(jsonPath("$.results[0].serverVersion").value(1));

    record.put("value", 6.1);
    mvc.perform(put("/api/v1/glucose/" + id).header("Authorization", bearer(owner)).contentType(MediaType.APPLICATION_JSON).content(write(1, "upsert", record)))
        .andExpect(status().isOk())
        .andExpect(jsonPath("$.outcome").value("updated"))
        .andExpect(jsonPath("$.serverVersion").value(2))
        .andExpect(jsonPath("$.record.value").value(6.1));

    record.put("value", 9.9);
    mvc.perform(put("/api/v1/glucose/" + id).header("Authorization", bearer(owner)).contentType(MediaType.APPLICATION_JSON).content(write(1, "upsert", record)))
        .andExpect(status().isConflict())
        .andExpect(jsonPath("$.outcome").value("conflict"))
        .andExpect(jsonPath("$.serverVersion").value(2))
        .andExpect(jsonPath("$.record.value").value(6.1));

    mvc.perform(get("/api/v1/glucose").header("Authorization", bearer(owner)))
        .andExpect(status().isOk())
        .andExpect(jsonPath("$.results[0].record.value").value(6.1));

    mvc.perform(get("/api/v1/sync/changes").header("Authorization", bearer(other)))
        .andExpect(status().isOk())
        .andExpect(content().string(not(containsString(id))));

    record.put("value", 4.2);
    mvc.perform(put("/api/v1/glucose/" + id).header("Authorization", bearer(other)).contentType(MediaType.APPLICATION_JSON).content(write(0, "upsert", record)))
        .andExpect(status().isConflict())
        .andExpect(jsonPath("$.issue").value("id_in_use"))
        .andExpect(content().string(not(containsString("4.2"))));
  }

  @Test
  void invalidGlucoseIsRejectedAndStaysUnstored() throws Exception {
    String token = register("bounds-" + UUID.randomUUID() + "@example.com");
    String id = UUID.randomUUID().toString();
    Map<String, Object> record = glucose(id, 0);

    mvc.perform(put("/api/v1/glucose/" + id).header("Authorization", bearer(token)).contentType(MediaType.APPLICATION_JSON).content(write(0, "upsert", record)))
        .andExpect(status().isBadRequest())
        .andExpect(jsonPath("$.issue").value("glucoseOutOfRange"));

    record.put("value", 5.5);
    record.put("recordedAt", Instant.now().plus(2, ChronoUnit.HOURS).toString());
    mvc.perform(put("/api/v1/glucose/" + id).header("Authorization", bearer(token)).contentType(MediaType.APPLICATION_JSON).content(write(0, "upsert", record)))
        .andExpect(status().isBadRequest())
        .andExpect(jsonPath("$.issue").value("futureTime"));

    mvc.perform(get("/api/v1/glucose").header("Authorization", bearer(token)))
        .andExpect(status().isOk())
        .andExpect(jsonPath("$.results.length()").value(0));
  }

  @Test
  void accountLifecycleKeepsThePasswordOffTheResponse() throws Exception {
    String email = "life-" + UUID.randomUUID() + "@example.com";
    MvcResult created = mvc.perform(post("/api/v1/auth/register").contentType(MediaType.APPLICATION_JSON).content(credentials(email)))
        .andExpect(status().isCreated())
        .andExpect(jsonPath("$.tokenType").value("Bearer"))
        .andExpect(content().string(not(containsString("password1"))))
        .andReturn();
    JsonNode body = json.readTree(created.getResponse().getContentAsString());

    mvc.perform(post("/api/v1/auth/register").contentType(MediaType.APPLICATION_JSON).content(credentials(email)))
        .andExpect(status().isConflict())
        .andExpect(jsonPath("$.issue").value("email_taken"));

    mvc.perform(post("/api/v1/auth/login").contentType(MediaType.APPLICATION_JSON).content("{\"email\":\"" + email + "\",\"password\":\"wrong-pass\"}"))
        .andExpect(status().isUnauthorized());

    mvc.perform(post("/api/v1/auth/refresh").contentType(MediaType.APPLICATION_JSON).content("{\"refreshToken\":\"" + body.get("refreshToken").asText() + "\"}"))
        .andExpect(status().isOk())
        .andExpect(jsonPath("$.accessToken").exists());

    mvc.perform(post("/api/v1/auth/refresh").contentType(MediaType.APPLICATION_JSON).content("{\"refreshToken\":\"" + body.get("refreshToken").asText() + "\"}"))
        .andExpect(status().isUnauthorized());

    mvc.perform(post("/api/v1/sync/upload").contentType(MediaType.APPLICATION_JSON).content("{\"changes\":[]}"))
        .andExpect(status().isUnauthorized());

    mvc.perform(delete("/api/v1/account").header("Authorization", bearer(body.get("accessToken").asText())))
        .andExpect(status().isNoContent());

    mvc.perform(post("/api/v1/auth/login").contentType(MediaType.APPLICATION_JSON).content(credentials(email)))
        .andExpect(status().isUnauthorized());
  }

  private String register(String email) throws Exception {
    MvcResult result = mvc.perform(post("/api/v1/auth/register").contentType(MediaType.APPLICATION_JSON).content(credentials(email)))
        .andExpect(status().isCreated())
        .andReturn();
    return json.readTree(result.getResponse().getContentAsString()).get("accessToken").asText();
  }

  private String credentials(String email) {
    return "{\"email\":\"" + email + "\",\"password\":\"password1\"}";
  }

  private String bearer(String token) {
    return "Bearer " + token;
  }

  private Map<String, Object> glucose(String id, double value) {
    Map<String, Object> record = new LinkedHashMap<>();
    record.put("id", id);
    record.put("profileId", UUID.randomUUID().toString());
    record.put("value", value);
    record.put("unit", "mmolL");
    record.put("recordedAt", Instant.now().toString());
    record.put("context", "fasting");
    return record;
  }

  private String batch(String id, String operation, int baseVersion, Map<String, Object> record) throws Exception {
    Map<String, Object> change = new LinkedHashMap<>();
    change.put("entityType", "glucose");
    change.put("entityId", id);
    change.put("operation", operation);
    change.put("baseVersion", baseVersion);
    change.put("record", record);
    return json.writeValueAsString(Map.of("changes", List.of(change)));
  }

  private String write(int baseVersion, String operation, Map<String, Object> record) throws Exception {
    Map<String, Object> body = new LinkedHashMap<>();
    body.put("baseVersion", baseVersion);
    body.put("operation", operation);
    body.put("record", record);
    return json.writeValueAsString(body);
  }
}
