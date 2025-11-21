import static org.junit.Assert.*;
import org.junit.Test;
import com.example.service.BatchService;
import com.example.entity.Batch;
import java.sql.SQLException;

public class BatchServiceTest {

    @Test
    public void testAddBatch() throws Exception {
        BatchService service = new BatchService();
        Batch batch = new Batch();
        batch.setBatchName("Evening Batch");
        batch.setSchedule("Mon-Fri, 6PM");
        batch.setTrainerName("Sneha");
        service.addBatch(batch);
    }


    @Test
    public void testGetBatchById() throws ClassNotFoundException, SQLException {
        BatchService service = new BatchService();
        Batch batch = service.getBatchById(3);

        assertNotNull(batch);
        assertEquals("Morning Batch", batch.getBatchName());
    }
}
