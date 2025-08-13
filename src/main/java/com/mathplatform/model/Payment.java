package com.mathplatform.model;



import java.time.LocalDateTime;

public class Payment {
    private int id;
    private int userId;
    private String classLevel;
    private double amount;
    private String status;
    private LocalDateTime paymentTime;
    
    
    
	
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public int getUserId() {
		return userId;
	}
	public void setUserId(int userId) {
		this.userId = userId;
	}
	public String getClassLevel() {
		return classLevel;
	}
	public void setClassLevel(String classLevel) {
		this.classLevel = classLevel;
	}
	public double getAmount() {
		return amount;
	}
	public void setAmount(double amount) {
		this.amount = amount;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public LocalDateTime getPaymentTime() {
		return paymentTime;
	}
	public void setPaymentTime(LocalDateTime paymentTime) {
		this.paymentTime = paymentTime;
	}
	private String gatewayPaymentId; // Add this

	public String getGatewayPaymentId() {
	    return gatewayPaymentId;
	}
	public void setGatewayPaymentId(String gatewayPaymentId) {
	    this.gatewayPaymentId = gatewayPaymentId;
	}


    
    
}

