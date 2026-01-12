import React, { useState, useEffect, useCallback, } from "react";
import { orderAPI } from "../services/api";
import { getSocket } from "../services/realtime";
import EsewaPayment from "./EsewaPayment"; // Corrected import path
import "./Orders.css";
import { useToast } from "./ToastProvider";

function Orders() {
  const [orders, setOrders] = useState([]);
  const [loading, setLoading] = useState(true);
  const [page] = useState(1);
  const { showToast } = useToast();
  const formatPrice = (price) => {
    if (!price && price !== 0) return "0.00";
    const num = typeof price === "string" ? parseFloat(price) : price;
    return Number.isNaN(num) ? "0.00" : num.toFixed(2);
  };

  const fetchOrders = useCallback(async () => {
    try {
      setLoading(true);
      const response = await orderAPI.getMyOrders(page);
      const ordersList = response.data?.orders || [];
      setOrders(ordersList);
      // REMOVED: setTotalCount(response.data?.count || 0); <-- This was causing the error
    } catch (err) {
      console.error("Failed to load orders", err);
      // REMOVED: setError('Failed to load orders'); <-- This was causing the error
    } finally {
      setLoading(false);
    }
  }, [page]);

  useEffect(() => {
    fetchOrders();
    const socket = getSocket();
    if (socket) {
      socket.on("orderUpdate", (update) => {
        setOrders((prev) =>
          prev.map((o) =>
            o.order_id === update.order_id
              ? {
                  ...o,
                  status: update.status,
                  payment_status: update.payment_status,
                }
              : o
          )
        );
      });
      socket.on("paymentUpdate", (data) => {
        setOrders((prev) =>
          prev.map((o) =>
            o.order_number === data.orderNumber
              ? { ...o, payment_status: data.status }
              : o
          )
        );
      });
    }
    return () => {
      if (socket) {
        socket.off("orderUpdate");
        socket.off("paymentUpdate");
      }
    };
  }, [fetchOrders]);

  useEffect(() => {
    const params = new URLSearchParams(window.location.search);
    if (params.get('payment') === 'success') {
      showToast("Payment Successful! Your order is being processed.", "success");
    
      window.history.replaceState({}, document.title, "/orders");
    }
  }, [showToast]);
  return (
    <div className="orders-container">
      <h1>My Orders</h1>
      {loading ? (
        <div className="loading">Loading orders...</div>
      ) : orders.length === 0 ? (
        <div className="no-orders">No orders found</div>
      ) : (
        <div className="orders-list">
          {orders.map((order) => (
            <div key={order.order_id} className="order-card">
              <div className="order-header">
                <span className="order-number">#{order.order_number}</span>
                <span className={`order-status ${order.status}`}>
                  {order.status.toUpperCase()}
                </span>
              </div>

              <div className="order-details">
                <div className="order-detail-row">
                  <span>Date:</span>
                  <span>{new Date(order.created_at).toLocaleDateString()}</span>
                </div>
                <div className="order-detail-row">
                  <span>Payment Status:</span>
                  <span className={`payment-status ${order.payment_status}`}>
                    {order.payment_status?.toUpperCase() || "UNKNOWN"}
                  </span>
                </div>

                {/* Show eSewa button only if status is pending */}
                {order.payment_status === "pending" && (
                  <div
                    className="pay-now-container"
                    style={{ marginTop: "15px" }}
                  >
                    <EsewaPayment
                      order={{
                        order_number: order.order_number,
                        total_price: order.total_amount,
                      }}
                    />
                  </div>
                )}
              </div>

              <div className="order-footer">
                <div className="order-total">
                  <span>Total Amount:</span>
                  <span className="amount">
                    Rs {formatPrice(order.total_amount)}
                  </span>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}

export default Orders;
