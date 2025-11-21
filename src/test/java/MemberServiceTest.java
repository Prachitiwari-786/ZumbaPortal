import static org.junit.Assert.*;
import org.junit.Test;
import com.example.service.MemberService;
import com.example.entity.Member;
import java.sql.SQLException;
import java.time.LocalDate;

public class MemberServiceTest {

    @Test
    public void testAddMember() throws ClassNotFoundException, SQLException {
        MemberService service = new MemberService();
        Member member = new Member();
        member.setName("Jasmin");
        member.setEmail("jasmin@gmail.com");
        member.setPhone("9876543120");
        member.setGender("Female");
        member.setDob(LocalDate.of(2005, 6, 19));
        member.setBatchId(3);

        boolean result = service.addMember(member);
        assertTrue(result);
    }
}