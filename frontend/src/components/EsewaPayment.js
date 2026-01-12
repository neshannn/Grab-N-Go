import React, { useState } from 'react';
import axios from 'axios';

const EsewaPayement = ({ order }) => {
  const [loading, setLoading] = useState(false);

  const initiatePayment = async () => {
    setLoading(true);
    try {
      const response = await axios.post('http://localhost:5000/api/payment/esewa/generate-signature', {
        amount: order.total_price,
        transaction_uuid: order.order_number
      }, {
        headers: { Authorization: `Bearer ${localStorage.getItem('token')}` }
      });
  
      // CHANGE: Destructure transaction_uuid from response
      const { signature, product_code, transaction_uuid } = response.data;
  
      const paymentFields = {
        amount: order.total_price,
        tax_amount: "0",
        total_amount: order.total_price,
        transaction_uuid: transaction_uuid, // USE the one from backend
        product_code: product_code,
        product_service_charge: "0",
        product_delivery_charge: "0",
        success_url: "http://localhost:5000/api/payment/esewa/success",
        failure_url: "http://localhost:3000/payment-failed",
        signed_field_names: "total_amount,transaction_uuid,product_code",
        signature: signature,
      };

      // 3. Create a dynamic form and submit it
      const form = document.createElement("form");
      form.setAttribute("method", "POST");
      form.setAttribute("action", "https://rc-epay.esewa.com.np/api/epay/main/v2/form"); // Testing URL

      Object.keys(paymentFields).forEach(key => {
        const hiddenField = document.createElement("input");
        hiddenField.setAttribute("type", "hidden");
        hiddenField.setAttribute("name", key);
        hiddenField.setAttribute("value", paymentFields[key]);
        form.appendChild(hiddenField);
      });

      document.body.appendChild(form);
      form.submit();
    } catch (error) {
      console.error("Payment Initiation Failed", error);
      alert("Failed to start payment. Please try again.");
    } finally {
      setLoading(false);
    }
  };

  return (
    <button
      onClick={initiatePayment}
      disabled={loading}
      className="w-full bg-[#60bb46] hover:bg-[#52a03c] text-white font-bold py-3 px-4 rounded-lg flex items-center justify-center transition-all shadow-md"
    >
      {loading ? "Processing..." : (
        <>
          <span className="mr-2">Pay with</span>
          <img src="https://esewa.com.np/common/images/esewa_logo.png" alt="eSewa" className="h-5 bg-white p-0.5 rounded" />
        </>
      )}
    </button>
  );
};

export default EsewaPayement;