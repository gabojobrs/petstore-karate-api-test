package petstore;
import com.intuit.karate.junit5.Karate;

public class RunnerTest {
    @Karate.Test
    Karate testAll() {
        return Karate.run("get-created-user").relativeTo(getClass());
    }
}
