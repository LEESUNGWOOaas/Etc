package com.project.etc.front.game.service;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class OpggTextParser {

	private final Map<String, List<String>> classes = new HashMap<>();
    private String s;
    private int i;

    public static Object parse(String text) {
        if (text == null || text.isBlank()) {
            return null;
        }
        return new OpggTextParser().run(text);
    }

    private Object run(String text) {
        int idx = text.indexOf("\n\n");
        if (idx < 0) {
            return null;
        }

        // 1. 상단 "class 클래스명: 필드1,필드2,..." 정의 파싱
        String header = text.substring(0, idx);
        for (String line : header.split("\n")) {
            String trimmed = line.trim();
            if (!trimmed.startsWith("class ")) {
                continue;
            }
            int colon = trimmed.indexOf(':');
            if (colon < 0) {
                continue;
            }
            String className = trimmed.substring(6, colon).trim();
            String[] fieldArr = trimmed.substring(colon + 1).trim().split(",");
            List<String> fieldList = new ArrayList<>();
            for (String f : fieldArr) {
                fieldList.add(f.trim());
            }
            classes.put(className, fieldList);
        }

        // 2. 본문 데이터 파싱
        s = text.substring(idx + 2).trim();
        i = 0;
        return value();
    }

    private void skipWs() {
        while (i < s.length() && Character.isWhitespace(s.charAt(i))) {
            i++;
        }
    }

    private Object value() {
        skipWs();
        if (i >= s.length()) {
            return null;
        }
        char c = s.charAt(i);
        if (c == '"') {
            return string();
        }
        if (c == '[') {
            return array();
        }
        if (Character.isLetter(c)) {
            return objectOrLiteral();
        }
        return number();
    }

    private String string() {
        StringBuilder sb = new StringBuilder();
        i++; // 여는 '"' 건너뜀
        while (i < s.length() && s.charAt(i) != '"') {
            if (s.charAt(i) == '\\' && i + 1 < s.length()) {
                i++;
            }
            sb.append(s.charAt(i++));
        }
        if (i < s.length() && s.charAt(i) == '"') {
            i++; // 닫는 '"' 건너뜀
        }
        return sb.toString();
    }

    private List<Object> array() {
        List<Object> list = new ArrayList<>();
        i++; // 여는 '[' 건너뜀
        while (true) {
            skipWs();
            if (i >= s.length()) {
                break;
            }
            if (s.charAt(i) == ']') {
                i++; // 닫는 ']' 건너뜀
                break;
            }
            list.add(value());
            skipWs();
            if (i < s.length() && s.charAt(i) == ',') {
                i++;
            }
        }
        return list;
    }

    private Object objectOrLiteral() {
        int start = i;
        while (i < s.length() && (Character.isLetterOrDigit(s.charAt(i)) || s.charAt(i) == '_')) {
            i++;
        }
        String name = s.substring(start, i);
        skipWs();

        // 괄호 '(' 가 없으면 null / true / false 리터럴로 처리
        if (i >= s.length() || s.charAt(i) != '(') {
            if ("true".equalsIgnoreCase(name)) {
                return Boolean.TRUE;
            }
            if ("false".equalsIgnoreCase(name)) {
                return Boolean.FALSE;
            }
            return null;
        }

        i++; // 여는 '(' 건너뜀
        List<Object> args = new ArrayList<>();
        while (true) {
            skipWs();
            if (i >= s.length()) {
                break;
            }
            if (s.charAt(i) == ')') {
                i++; // 닫는 ')' 건너뜀
                break;
            }
            args.add(value());
            skipWs();
            if (i < s.length() && s.charAt(i) == ',') {
                i++;
            }
        }

        List<String> fields = classes.get(name);
        Map<String, Object> map = new LinkedHashMap<>();
        for (int k = 0; k < args.size(); k++) {
            String key = (fields != null && k < fields.size()) ? fields.get(k) : ("arg" + k);
            map.put(key, args.get(k));
        }
        return map;
    }

    private Object number() {
        int start = i;
        while (i < s.length() && ",)]".indexOf(s.charAt(i)) < 0) {
            i++;
        }
        String numStr = s.substring(start, i).trim();
        if (numStr.isEmpty() || "null".equalsIgnoreCase(numStr)) {
            return null;
        }
        if (numStr.contains(".") || numStr.contains("e") || numStr.contains("E")) {
            return Double.valueOf(numStr);
        }
        try {
            return Integer.valueOf(numStr);
        } catch (NumberFormatException e) {
            return Long.valueOf(numStr);
        }
    }
}