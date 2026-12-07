import java.io.BufferedReader;
import java.io.Console;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.Arrays;
import java.util.HexFormat;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

public class RotatePassword {
    private static final int ITERATIONS = 600_000;
    private static final int SALT_BYTES = 16;
    private static final int DIGEST_BYTES = 32;
    private static final HexFormat HEX = HexFormat.of();

    public static void main(String[] args) throws IOException, GeneralSecurityException {
        if (args.length != 2) {
            System.err.println("Usage: RotatePassword <database> <username>");
            System.exit(2);
        }

        Console console = System.console();
        BufferedReader input = new BufferedReader(new InputStreamReader(System.in, StandardCharsets.UTF_8));
        char[] current = readPassword(console, input, "Current password: ");
        char[] replacement = readPassword(console, input, "New password: ");
        if (replacement.length == 0) {
            System.err.println("Enter a non-empty password.");
            System.exit(1);
        }

        String url = "jdbc:sqlite:" + Path.of(args[0]).toAbsolutePath().toUri() + "?mode=rw";
        String error = null;
        try (Connection connection = DriverManager.getConnection(url)) {
            try (Statement setup = connection.createStatement()) {
                setup.execute("PRAGMA foreign_keys = ON");
            }
            String stored = findPasswordHash(connection, args[1]);
            if (stored == null || !matches(current, stored)) {
                error = "Invalid username or current password.";
            } else if (!savePassword(connection, args[1], stored, replacement)) {
                error = "The credential changed during this request. Try again.";
            }
        } catch (SQLException ex) {
            error = "Database error: " + ex.getMessage();
        } finally {
            Arrays.fill(current, '\0');
            Arrays.fill(replacement, '\0');
        }

        if (error != null) {
            System.err.println(error);
            System.exit(1);
        }
        System.out.println("Password changed and recorded in the audit log.");
    }

    private static char[] readPassword(Console console, BufferedReader input, String prompt) throws IOException {
        if (console != null) {
            char[] password = console.readPassword("%s", prompt);
            return password == null ? new char[0] : password;
        }

        System.err.print(prompt);
        String line = input.readLine();
        return line == null ? new char[0] : line.toCharArray();
    }

    private static byte[] deriveKey(char[] password, byte[] salt) throws GeneralSecurityException {
        PBEKeySpec spec = new PBEKeySpec(password, salt, ITERATIONS, DIGEST_BYTES * Byte.SIZE);
        try {
            return SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(spec).getEncoded();
        } finally {
            spec.clearPassword();
        }
    }

    private static boolean matches(char[] password, String stored) throws GeneralSecurityException {
        String[] parts = stored.split(":", 2);
        if (parts.length != 2) {
            return false;
        }
        byte[] salt;
        byte[] digest;
        try {
            salt = HEX.parseHex(parts[0]);
            digest = HEX.parseHex(parts[1]);
        } catch (IllegalArgumentException ex) {
            return false;
        }
        if (salt.length != SALT_BYTES || digest.length != DIGEST_BYTES) {
            return false;
        }
        return MessageDigest.isEqual(deriveKey(password, salt), digest);
    }

    private static String findPasswordHash(Connection connection, String username) throws SQLException {
        try (PreparedStatement query = connection.prepareStatement(
                "SELECT password_hash FROM users WHERE username = ?")) {
            query.setString(1, username);
            try (ResultSet result = query.executeQuery()) {
                return result.next() ? result.getString(1) : null;
            }
        }
    }

    private static boolean savePassword(Connection connection, String username, String previous, char[] replacement)
            throws SQLException, GeneralSecurityException {
        byte[] salt = new byte[SALT_BYTES];
        new SecureRandom().nextBytes(salt);
        String updated = HEX.formatHex(salt) + ":" + HEX.formatHex(deriveKey(replacement, salt));

        try (PreparedStatement query = connection.prepareStatement(
                "UPDATE users SET password_hash = ? WHERE username = ? AND password_hash = ?")) {
            query.setString(1, updated);
            query.setString(2, username);
            query.setString(3, previous);
            return query.executeUpdate() == 1;
        }
    }
}
