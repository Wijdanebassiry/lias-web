package ma.fsbm.lias.util;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.UUID;

/**
 * Utilitaire de sécurité — hashage, CSRF, validation.
 */
public class SecurityUtil {

    // ── Hashage SHA-256 ──────────────────────────────────────

    public static String sha256(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(input.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : hash) sb.append(String.format("%02x", b));
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 non disponible", e);
        }
    }

    // ── Token CSRF ───────────────────────────────────────────

    public static String generateCsrfToken() {
        return UUID.randomUUID().toString().replace("-", "");
    }

    public static boolean validateCsrfToken(String sessionToken, String requestToken) {
        if (sessionToken == null || requestToken == null) return false;
        return sessionToken.equals(requestToken);
    }

    // ── Validation des entrées ───────────────────────────────

    public static String sanitize(String input) {
        if (input == null) return "";
        return input.trim()
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#x27;")
                    .replace("/", "&#x2F;");
    }

    public static boolean isValidEmail(String email) {
        if (email == null || email.isBlank()) return false;
        return email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");
    }

    public static boolean isNotEmpty(String... fields) {
        for (String f : fields) {
            if (f == null || f.isBlank()) return false;
        }
        return true;
    }
}