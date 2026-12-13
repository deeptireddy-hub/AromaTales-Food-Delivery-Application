
package com.aromatales.model;

import java.sql.Timestamp;

public class Payment {

    private int paymentId;
    private int orderId;
    private String paymentMethod;
    private String paymentStatus;
    private double amount;
    private String transactionId;
    private Timestamp paymentDate;

    public Payment() {
    }

    public Payment(int paymentId, int orderId,
            String paymentMethod, String paymentStatus,
            double amount, String transactionId,
            Timestamp paymentDate) {

        this.paymentId = paymentId;
        this.orderId = orderId;
        this.paymentMethod = paymentMethod;
        this.paymentStatus = paymentStatus;
        this.amount = amount;
        this.transactionId = transactionId;
        this.paymentDate = paymentDate;
    }
    
    public Payment(int orderId, String paymentMethod, String paymentStatus, double amount, String transactionId) {
		super();
		this.orderId = orderId;
		this.paymentMethod = paymentMethod;
		this.paymentStatus = paymentStatus;
		this.amount = amount;
		this.transactionId = transactionId;
	}

	public int getPaymentId() {
        return paymentId;
    }

    public void setPaymentId(int paymentId) {
        this.paymentId = paymentId;
    }

    public int getOrderId() {
        return orderId;
    }

    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public String getPaymentStatus() {
        return paymentStatus;
    }

    public void setPaymentStatus(String paymentStatus) {
        this.paymentStatus = paymentStatus;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public String getTransactionId() {
        return transactionId;
    }

    public void setTransactionId(String transactionId) {
        this.transactionId = transactionId;
    }

    public Timestamp getPaymentDate() {
        return paymentDate;
    }

    public void setPaymentDate(Timestamp paymentDate) {
        this.paymentDate = paymentDate;
    }

	@Override
	public String toString() {
		return "Payment [paymentId=" + paymentId + ", orderId=" + orderId + ", paymentMethod=" + paymentMethod
				+ ", paymentStatus=" + paymentStatus + ", amount=" + amount + ", transactionId=" + transactionId
				+ ", paymentDate=" + paymentDate + "]";
	}
    
}
