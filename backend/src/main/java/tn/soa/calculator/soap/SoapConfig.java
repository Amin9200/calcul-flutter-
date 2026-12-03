package tn.soa.calculator.soap;
import org.apache.cxf.Bus;
import org.apache.cxf.jaxws.EndpointImpl;
import jakarta.xml.ws.Endpoint;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
@Configuration
public class SoapConfig {
 @Bean public CalculatorSoap calculatorSoap(){return new CalculatorSoapImpl();}
 @Bean public Endpoint calculatorEndpoint(Bus bus, CalculatorSoap service){EndpointImpl endpoint=new EndpointImpl(bus,service);endpoint.publish("/CalculatriceService");return endpoint;}
}
