
package com.aromatales.dao;

import java.util.List;
import com.aromatales.model.Payment;

public interface PaymentDAO {

    int addPayment(Payment payment);

    Payment getPaymentById(int paymentId);

    Payment getPaymentByOrderId(int orderId);

    List<Payment> getAllPayments();

    int updatePaymentStatus(int paymentId, String paymentStatus);
    
    int getPaymentCountByStatus(String paymentStatus);
    
    int updatePayment(Payment payment);
}
