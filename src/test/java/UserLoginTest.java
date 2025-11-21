import static org.junit.Assert.*;

import java.sql.SQLException;

import org.junit.Test;
import org.mockito.Mockito;
import javax.servlet.http.HttpSession;
import com.example.service.MemberService;

public class UserLoginTest {

    @Test
    public void testValidateUser() throws ClassNotFoundException, SQLException {
        MemberService service = new MemberService();
   
        HttpSession session = Mockito.mock(HttpSession.class);

        boolean result = service.validateUser("mike@gmail.com", "uMGS9jaE",session);
        assertTrue(result);
    }
}
