package com.learnkannada.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

/**
 * Turns a media key (e.g. "letters/vowels/01-a.svg") into a URL.
 *
 * - CDN_BASE_URL set   -> https://cdn.example.com/letters/vowels/01-a.svg   (production: CloudFront)
 * - CDN_BASE_URL empty -> /letters/vowels/01-a.svg                          (local dev: served by Vite's public/ folder)
 */
@Component
public class MediaUrlResolver {

    private final String cdnBaseUrl;

    public MediaUrlResolver(@Value("${app.media.cdn-base-url:}") String cdnBaseUrl) {
        this.cdnBaseUrl = cdnBaseUrl == null ? "" : cdnBaseUrl.replaceAll("/+$", "");
    }

    public String resolve(String key) {
        if (key == null || key.isBlank()) {
            return null;
        }
        return cdnBaseUrl + "/" + key.replaceAll("^/+", "");
    }
}
