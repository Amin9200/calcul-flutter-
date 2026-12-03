package tn.soa.calculator.soap;
import jakarta.jws.WebService;
@WebService(endpointInterface="tn.soa.calculator.soap.CalculatorSoap", serviceName="CalculatriceService", targetNamespace="http://soap.calculator.soa.tn/")
public class CalculatorSoapImpl implements CalculatorSoap {
  public double addition(double a,double b){return a+b;}
  public double soustraction(double a,double b){return a-b;}
  public double multiplication(double a,double b){return a*b;}
  public double division(double a,double b){if(b==0) throw new IllegalArgumentException("Division par zéro impossible");return a/b;}
  public double puissance(double base,double exposant){return Math.pow(base,exposant);}
  public double racine(double nombre){if(nombre<0)throw new IllegalArgumentException("Racine d'un nombre négatif impossible");return Math.sqrt(nombre);}
  public long factorielle(int nombre){if(nombre<0||nombre>20)throw new IllegalArgumentException("Factorielle acceptée entre 0 et 20");long r=1;for(int i=2;i<=nombre;i++)r*=i;return r;}
  public double sinus(double angleDegres){return Math.sin(Math.toRadians(angleDegres));}
  public double cosinus(double angleDegres){return Math.cos(Math.toRadians(angleDegres));}
}
