import React, { useState } from "react";
import { useNavigate } from "react-router-dom";
import { orderAPI } from "../services/api";
import { useToast } from "./ToastProvider";
import EsewaPayment from "./EsewaPayment";
import "./Cart.css";

function Cart({ cart, onUpdateQuantity, onRemove, onClearCart }) {
  const [paymentMethod, setPaymentMethod] = useState("cash");
  const [specialInstructions] = useState("");
  const [orderType, setOrderType] = useState("asap");
  const [scheduledTime, setScheduledTime] = useState("");
  const [loading, setLoading] = useState(false);
  const [orderSuccess, setOrderSuccess] = useState(null); // New state to hold created order details

  const navigate = useNavigate();
  const { showToast } = useToast();

  const calculateTotal = () => {
    return cart.reduce((total, item) => total + item.price * item.quantity, 0);
  };

  const getMinDateTime = () => {
    const now = new Date();
    now.setMinutes(now.getMinutes() - now.getTimezoneOffset());
    return now.toISOString().slice(0, 16);
  };

  const handlePlaceOrder = async () => {
    if (cart.length === 0) {
      showToast("Your cart is empty", "error");
      return;
    }

    if (orderType === "scheduled" && !scheduledTime) {
      showToast("Please select a scheduled time", "error");
      return;
    }

    const orderData = {
      items: cart.map((item) => ({
        item_id: item.item_id,
        quantity: item.quantity,
        price: item.price,
      })),
      total_amount: calculateTotal(),
      payment_method: paymentMethod,
      special_instructions: specialInstructions,
      order_type: orderType,
      scheduled_at: orderType === "scheduled" ? scheduledTime : null,
    };

    setLoading(true);
    try {
      const response = await orderAPI.createOrder(orderData);

      // If Esewa (card) is selected, don't navigate yet. Show the payment button.
      if (paymentMethod === "card") {
        setOrderSuccess(response.data.order);
        onClearCart();
        showToast(
          "Order placed! Please complete your eSewa payment.",
          "success"
        );
      } else {
        // For Cash, navigate immediately
        onClearCart();
        showToast("Order placed successfully!", "success");
        navigate("/orders");
      }
    } catch (err) {
      showToast(err.response?.data?.error || "Failed to place order", "error");
    } finally {
      setLoading(false);
    }
  };

  if (cart.length === 0 && !orderSuccess) {
    return (
      <div className="cart-container">
        <h1>Your Cart</h1>
        <div className="empty-cart">
          <h2>Your cart is empty</h2>
          <button
            onClick={() => navigate("/menu")}
            className="back-to-menu-btn"
          >
            Browse Menu
          </button>
        </div>
      </div>
    );
  }

  return (
    <div className="cart-container">
      <h1>{orderSuccess ? "Order Confirmed" : "Your Cart"}</h1>
      <div className="cart-content">
        <div className="cart-items">
          {orderSuccess ? (
            <div className="order-success-card">
              <div className="success-icon">✅</div>
              <h2>Order # {orderSuccess.order_number}</h2>
              <p>
                Your order has been recorded. Please finish the payment to
                notify the kitchen.
              </p>
              <div className="payment-action-box">
                <EsewaPayment
                  order={{
                    order_number: orderSuccess.order_number,
                    total_price:
                      orderSuccess.total_price || orderSuccess.total_amount,
                  }}
                />
              </div>
              <button
                onClick={() => navigate("/orders")}
                className="secondary-link"
              >
                View All My Orders
              </button>
            </div>
          ) : (
            cart.map((item) => (
              <div key={item.item_id} className="cart-item">
                <div className="item-info">
                  <h3>{item.item_name}</h3>
                  <p className="item-price">Rs {item.price}</p>
                </div>
                <div className="item-actions">
                  <div className="quantity-controls">
                    <button
                      onClick={() =>
                        onUpdateQuantity(item.item_id, item.quantity - 1)
                      }
                    >
                      -
                    </button>
                    <span>{item.quantity}</span>
                    <button
                      onClick={() =>
                        onUpdateQuantity(item.item_id, item.quantity + 1)
                      }
                    >
                      +
                    </button>
                  </div>
                  <button
                    className="remove-btn"
                    onClick={() => onRemove(item.item_id)}
                  >
                    Remove
                  </button>
                </div>
              </div>
            ))
          )}
        </div>

        {!orderSuccess && (
          <div className="cart-summary">
            <h2>Summary</h2>
            <div className="summary-row">
              <span>Total:</span>
              <span className="total-amount">Rs {calculateTotal()}</span>
            </div>

            <div className="order-type-selection">
              <label>Order Timing:</label>
              <div className="radio-group">
                <label className="radio-label">
                  <input
                    type="radio"
                    value="asap"
                    checked={orderType === "asap"}
                    onChange={() => setOrderType("asap")}
                  />
                  ASAP
                </label>
                <label className="radio-label">
                  <input
                    type="radio"
                    value="scheduled"
                    checked={orderType === "scheduled"}
                    onChange={() => setOrderType("scheduled")}
                  />
                  Schedule
                </label>
              </div>
              {orderType === "scheduled" && (
                <div className="schedule-input-container">
                  <label>Select Time:</label>
                  <input
                    type="datetime-local"
                    value={scheduledTime}
                    min={getMinDateTime()}
                    onChange={(e) => setScheduledTime(e.target.value)}
                    className="time-picker"
                  />
                </div>
              )}
            </div>

            <div className="payment-method">
              <label>Payment Method:</label>
              <select
                value={paymentMethod}
                onChange={(e) => setPaymentMethod(e.target.value)}
              >
                <option value="cash">Cash</option>
                <option value="card">Esewa</option>
              </select>
            </div>

            <button
              onClick={handlePlaceOrder}
              className="place-order-btn"
              disabled={loading}
            >
              {loading ? "Placing Order..." : "Place Order"}
            </button>
          </div>
        )}
      </div>
    </div>
  );
}

export default Cart;
