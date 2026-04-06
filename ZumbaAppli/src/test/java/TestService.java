import static org.junit.Assert.assertEquals;

import org.junit.Test;

import com.example.entity.Batch;
import com.example.entity.Member;
import com.example.service.BatchService;
import com.example.service.MemberService;

public class TestService {
	
	@Test
	public void testBatchThenMember() throws Exception{
		
		Batch batch = new Batch();
		batch.setMid(1);
		batch.setName("Shyam");
		batch.setSlot("Evening");
		batch.setTime("7:00 AM");
		
	    new BatchService().insertBatch(batch);
        

		
		Member member = new Member();
		member.setMid(1);
		member.setName("Ram");
		member.setGender("Male");
		member.setDob(java.sql.Date.valueOf("2024-05-05"));
		member.setSlot("Morning");
		
	    
	    int result = new MemberService().insertMember(member);

        
		assertEquals(1,result);
	
}
}
