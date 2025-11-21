import static org.junit.Assert.*;
import org.junit.Test;
import com.example.service.MemberService;
import com.example.entity.Member;
import java.sql.SQLException;

public class UpdateMemberTest {

    @Test
    public void testUpdateMember() throws ClassNotFoundException, SQLException {
        MemberService service = new MemberService();
        Member member = service.getMemberById(1010); // existing member ID

        member.setPhone("9998887777"); // update phone
        boolean result = service.updateMember(member);

        assertTrue(result);
    }
}
