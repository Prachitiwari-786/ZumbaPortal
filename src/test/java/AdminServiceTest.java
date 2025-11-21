import com.example.service.AdminService;
import org.junit.Test;
import static org.junit.Assert.*;

import java.sql.SQLException;

public class AdminServiceTest {
    @Test
    public void testValidateAdmin() throws ClassNotFoundException, SQLException{
        AdminService adminservice = new AdminService();
        boolean result = adminservice.validateAdmin("Rohit", "admin@123");
        assertTrue(result);
    }
}

