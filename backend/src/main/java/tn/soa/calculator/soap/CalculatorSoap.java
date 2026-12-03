package tn.soa.calculator.soap;
import jakarta.jws.WebMethod;
import jakarta.jws.WebService;
@WebService(name="CalculatriceService", targetNamespace="http://soap.calculator.soa.tn/")
public interface CalculatorSoap {
  @WebMethod double addition(double a, double b);
  @WebMethod double soustraction(double a, double b);
  @WebMethod double multiplication(double a, double b);
  @WebMethod double division(double a, double b);
  @WebMethod double puissance(double base, double exposant);
  @WebMethod double racine(double nombre);
  @WebMethod long factorielle(int nombre);
  @WebMethod double sinus(double angleDegres);
  @WebMethod double cosinus(double angleDegres);
}
