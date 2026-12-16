package com.project.etc.front.game.service;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;

import org.springframework.stereotype.Component;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ObjectNode;

@Component
public class OpggMcpClient {

    private static final String URL = "https://mcp-api.op.gg/mcp";
    private final HttpClient client = HttpClient.newHttpClient();
    private final ObjectMapper om = new ObjectMapper();

    private HttpResponse<String> post(String body, String sessionId) throws Exception {
        HttpRequest.Builder b = HttpRequest.newBuilder(URI.create(URL))
                .header("Content-Type", "application/json")
                .header("Accept", "application/json, text/event-stream")
                .timeout(Duration.ofSeconds(20));
        if (sessionId != null) b.header("Mcp-Session-Id", sessionId);
        return client.send(b.POST(HttpRequest.BodyPublishers.ofString(body)).build(),
                HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
    }

    // 응답이 JSON이거나 SSE("data: {...}") 형식이어도 처리
    private JsonNode parse(String body) throws Exception {
        String t = body.trim();
        if (t.startsWith("{")) return om.readTree(t);
        String last = null;
        for (String line : t.split("\n")) {
            if (line.startsWith("data:")) last = line.substring(5).trim();
        }
        return last == null ? null : om.readTree(last);
    }

    /** method: "tools/list" 또는 "tools/call" */
    public JsonNode request(String method, ObjectNode params) throws Exception {
        ObjectNode init = om.createObjectNode();
        init.put("jsonrpc", "2.0");
        init.put("id", 1);
        init.put("method", "initialize");
        ObjectNode ip = init.putObject("params");
        ip.put("protocolVersion", "2025-03-26");
        ip.putObject("capabilities");
        ip.putObject("clientInfo").put("name", "game-page").put("version", "1.0");

        HttpResponse<String> r1 = post(om.writeValueAsString(init), null);
        String sid = r1.headers().firstValue("Mcp-Session-Id").orElse(null);

        post("{\"jsonrpc\":\"2.0\",\"method\":\"notifications/initialized\"}", sid);

        ObjectNode req = om.createObjectNode();
        req.put("jsonrpc", "2.0");
        req.put("id", 2);
        req.put("method", method);
        if (params != null) req.set("params", params);
        return parse(post(om.writeValueAsString(req), sid).body());
    }

    public JsonNode callTool(String name, ObjectNode arguments) throws Exception {
        ObjectNode p = om.createObjectNode();
        p.put("name", name);
        p.set("arguments", arguments);
        return request("tools/call", p);
    }
}