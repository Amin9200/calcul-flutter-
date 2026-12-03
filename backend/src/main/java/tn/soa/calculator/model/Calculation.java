package tn.soa.calculator.model;
import java.time.Instant;
public class Calculation {
 private long id; private String expression; private String result; private Instant createdAt;
 public Calculation(){}
 public Calculation(long id,String expression,String result,Instant createdAt){this.id=id;this.expression=expression;this.result=result;this.createdAt=createdAt;}
 public long getId(){return id;} public void setId(long id){this.id=id;}
 public String getExpression(){return expression;} public void setExpression(String expression){this.expression=expression;}
 public String getResult(){return result;} public void setResult(String result){this.result=result;}
 public Instant getCreatedAt(){return createdAt;} public void setCreatedAt(Instant createdAt){this.createdAt=createdAt;}
}
