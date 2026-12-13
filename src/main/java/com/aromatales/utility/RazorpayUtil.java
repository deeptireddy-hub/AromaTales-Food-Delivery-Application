
package com.aromatales.utility;

import com.razorpay.RazorpayClient;
import com.razorpay.RazorpayException;

public class RazorpayUtil {

    private static final String KEY_ID =
            System.getenv("RAZORPAY_KEY_ID");

    private static final String KEY_SECRET =
            System.getenv("RAZORPAY_KEY_SECRET");

    public static RazorpayClient getClient()
            throws RazorpayException {

        if (KEY_ID == null || KEY_ID.isBlank()
                || KEY_SECRET == null || KEY_SECRET.isBlank()) {

            throw new IllegalStateException(
                "Razorpay API credentials are not configured."
            );
        }

        return new RazorpayClient(KEY_ID, KEY_SECRET);
    }

    public static String getKeyId() {
        return KEY_ID;
    }
}
