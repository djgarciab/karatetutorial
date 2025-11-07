import com.intuit.karate.junit5.Karate;

public class karateRunner {
    @Karate.Test
    Karate testSample() {
        //return Karate.run("classpath:apiREST/karateTest.feature");
        //return Karate.run("classpath:apiSOAP/testSOAP.feature");
        return Karate.run("classpath:apiGRAPHQL/testGraphQL.feature");
    }
}
