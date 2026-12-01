package mx.edu.utez.gestiondetocasendemandas.util;

import java.io.InputStream;
import java.net.URL;
import java.nio.file.Paths;
import java.sql.*;
import java.util.Properties;
public class Conexion {

    private static final Properties props = new Properties();
    private static final String jdbcUrl;

    static {
        try (InputStream input = Conexion.class.getClassLoader().getResourceAsStream("application.properties")) {
            if (input == null) {
                throw new RuntimeException("No se encontró el archivo application.properties en resources.");
            }
            props.load(input);
            Class.forName(props.getProperty("db.driver").trim());

            String walletDir = props.getProperty("db.wallet.dir", "wallet_tocas").trim();
            URL walletUrl = Conexion.class.getClassLoader().getResource(walletDir);
            if (walletUrl == null) {
                throw new RuntimeException("No se encontró la carpeta '" + walletDir + "' dentro de resources.");
            }

            String walletPath = Paths.get(walletUrl.toURI()).toString().replace("\\", "/");
            String service = props.getProperty("db.service").trim();

            System.setProperty("oracle.net.tns_admin", walletPath);
            jdbcUrl = "jdbc:oracle:thin:@" + service + "?TNS_ADMIN=" + walletPath;

        } catch (Exception e) {
            throw new RuntimeException("Error al inicializar la conexión a Oracle: " + e.getMessage(), e);
        }
    }

    public static Connection getConexion() throws SQLException {
        return DriverManager.getConnection(
                jdbcUrl,
                props.getProperty("db.user").trim(),
                props.getProperty("db.password").trim()
        );
    }

    public static void main(String[] args) {
        String sql = "SELECT COUNT(*) AS TOTAL FROM ESPECIALIDADES";

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                System.out.println("CONEXION EXITOSA A ORACLE.");
                System.out.println("Especialidades encontradas: " + rs.getInt("TOTAL"));
            }
        } catch (Exception e) {
            System.err.println("FALLO LA CONEXION:");
            e.printStackTrace();
        }
    }
}