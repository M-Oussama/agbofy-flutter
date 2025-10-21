# Wave XML Error - "Specified Key Does Not Exist"

## 🐛 Problem

When opening the Wave payment URL, the browser shows an **XML error** instead of the Wave payment page:

```xml
<Error>
  <Code>NoSuchKey</Code>
  <Message>The specified key does not exist.</Message>
</Error>
```

---

## 🔍 Root Cause

This error typically occurs when:

1. **Wave URL is incorrect** - The URL points to a non-existent resource
2. **Wave integration not configured** - Backend hasn't properly integrated with Wave API
3. **Wave API credentials missing** - Wave API keys not set up
4. **Wave payment not created** - Backend didn't actually create a payment in Wave
5. **URL expired or invalid** - The payment URL is no longer valid

---

## 📋 What's Happening

### Current Flow

```
1. App calls POST /subscription/payment/initiate
   ↓
2. Backend returns:
   {
     "wavePaymentUrl": "https://wave.com/pay/WAVE-16d0b3af-a86d-479f-be55-485054e81d5c"
   }
   ↓
3. App opens URL in browser
   ↓
4. Browser shows XML error ❌
   "The specified key does not exist"
```

### What Should Happen

```
1. App calls POST /subscription/payment/initiate
   ↓
2. Backend:
   ├─→ Calls Wave API to create payment
   ├─→ Wave returns valid payment URL
   └─→ Backend returns URL to app
   ↓
3. App opens URL in browser
   ↓
4. Browser shows Wave payment page ✅
   User can enter payment details
```

---

## ✅ Solutions

### Solution 1: Backend Needs to Integrate with Wave API (MOST LIKELY)

The backend is returning a **fake/placeholder URL** instead of a real Wave payment URL.

**Backend needs to**:

1. **Register with Wave** and get API credentials
2. **Implement Wave API integration**
3. **Create real payment** when `/subscription/payment/initiate` is called
4. **Return real Wave URL** from Wave API response

**Example Backend Implementation** (Java/Spring Boot):

```java
@Service
public class WavePaymentService {
    
    @Value("${wave.api.key}")
    private String waveApiKey;
    
    @Value("${wave.api.secret}")
    private String waveApiSecret;
    
    @Value("${wave.api.url}")
    private String waveApiUrl;
    
    public WavePaymentResponse initiatePayment(PaymentRequest request) {
        // 1. Create payment in Wave
        RestTemplate restTemplate = new RestTemplate();
        
        HttpHeaders headers = new HttpHeaders();
        headers.set("Authorization", "Bearer " + waveApiKey);
        headers.setContentType(MediaType.APPLICATION_JSON);
        
        Map<String, Object> wavePayload = new HashMap<>();
        wavePayload.put("amount", request.getAmount());
        wavePayload.put("currency", "XOF");
        wavePayload.put("description", "Subscription payment for shop " + request.getShopId());
        wavePayload.put("return_url", "https://yourapp.com/payment/callback");
        wavePayload.put("cancel_url", "https://yourapp.com/payment/cancel");
        
        HttpEntity<Map<String, Object>> entity = new HttpEntity<>(wavePayload, headers);
        
        try {
            // Call Wave API
            ResponseEntity<WaveApiResponse> response = restTemplate.postForEntity(
                waveApiUrl + "/v1/payments",
                entity,
                WaveApiResponse.class
            );
            
            WaveApiResponse waveResponse = response.getBody();
            
            // 2. Save payment in database
            Payment payment = new Payment();
            payment.setPaymentId(UUID.randomUUID().toString());
            payment.setShopId(request.getShopId());
            payment.setAmount(request.getAmount());
            payment.setStatus("INITIALIZE");
            payment.setWavePaymentUrl(waveResponse.getPaymentUrl()); // Real URL from Wave
            payment.setExternalId(waveResponse.getPaymentId());
            paymentRepository.save(payment);
            
            // 3. Return real Wave URL
            return WavePaymentResponse.builder()
                .paymentId(payment.getPaymentId())
                .wavePaymentUrl(waveResponse.getPaymentUrl()) // ✅ Real URL
                .status("INITIALIZE")
                .build();
                
        } catch (Exception e) {
            log.error("Error calling Wave API", e);
            throw new RuntimeException("Failed to initiate Wave payment");
        }
    }
}
```

### Solution 2: Use Wave Test/Sandbox Environment

If Wave production API is not ready, use **Wave Sandbox** for testing:

```java
// Wave Sandbox Configuration
wave.api.url=https://sandbox.wave.com/api
wave.api.key=test_api_key_xxx
wave.api.secret=test_api_secret_xxx
```

### Solution 3: Mock Payment for Development (Temporary)

If Wave integration is not ready, create a **mock payment page**:

```java
@GetMapping("/mock-wave-payment/{paymentId}")
public String mockWavePayment(@PathVariable String paymentId, Model model) {
    model.addAttribute("paymentId", paymentId);
    return "mock-wave-payment"; // HTML page that simulates Wave
}

// Return mock URL instead of real Wave URL
String mockUrl = "http://192.168.1.65:8090/mock-wave-payment/" + paymentId;
```

**Mock HTML Page** (`mock-wave-payment.html`):
```html
<!DOCTYPE html>
<html>
<head>
    <title>Mock Wave Payment</title>
    <style>
        body { font-family: Arial; padding: 40px; text-align: center; }
        .payment-box { max-width: 400px; margin: 0 auto; padding: 20px; border: 1px solid #ddd; }
        button { padding: 10px 20px; margin: 10px; font-size: 16px; }
        .success { background: #4CAF50; color: white; }
        .cancel { background: #f44336; color: white; }
    </style>
</head>
<body>
    <div class="payment-box">
        <h2>💙 Mock Wave Payment</h2>
        <p>Payment ID: <strong th:text="${paymentId}"></strong></p>
        <p>Amount: <strong>5000 XOF</strong></p>
        <p>This is a mock payment page for testing.</p>
        <button class="success" onclick="simulateSuccess()">✅ Simulate Success</button>
        <button class="cancel" onclick="simulateCancel()">❌ Simulate Cancel</button>
    </div>
    
    <script>
        function simulateSuccess() {
            alert('Payment simulated successfully!\n\nIn production, Wave will redirect to your callback URL.');
            window.close();
        }
        
        function simulateCancel() {
            alert('Payment cancelled.\n\nReturning to app...');
            window.close();
        }
    </script>
</body>
</html>
```

---

## 🔧 Frontend Updates (Already Implemented)

The frontend now shows a **warning dialog** before opening Wave URL:

```dart
// Show URL before opening
final shouldProceed = await showDialog<bool>(
  context: context,
  builder: (context) => AlertDialog(
    title: const Text('💙 Paiement Wave'),
    content: Column(
      children: [
        const Text('Vous allez être redirigé vers Wave...'),
        SelectableText(_wavePaymentUrl), // Show URL
        Container(
          child: Text('Si vous voyez une erreur XML, contactez l\'équipe backend.'),
        ),
      ],
    ),
  ),
);
```

**Benefits**:
- ✅ User can see the URL before opening
- ✅ User can copy URL for debugging
- ✅ Warning about XML error
- ✅ User can cancel if URL looks wrong

---

## 🧪 Testing

### Test with Real Wave URL

**Expected URL format**:
```
https://wave.com/pay/[payment-id]
or
https://api.wave.com/v1/checkout/[session-id]
```

**If you see**:
```
https://wave.com/pay/WAVE-16d0b3af-a86d-479f-be55-485054e81d5c
```

**And it shows XML error**, then:
- ❌ Backend didn't create real payment in Wave
- ❌ URL is fake/placeholder
- ✅ Backend needs to integrate with Wave API

### Test with Mock URL

**Create mock endpoint**:
```
http://192.168.1.65:8090/mock-wave-payment/payment-123
```

**Should show**:
- ✅ Mock payment page
- ✅ Simulate success/cancel buttons
- ✅ No XML error

---

## 📝 Communication with Backend Team

**Message to Backend**:

> Hi team,
> 
> The Wave payment URL is showing an **XML error: "The specified key does not exist"**
> 
> **Current URL received**:
> ```
> https://wave.com/pay/WAVE-16d0b3af-a86d-479f-be55-485054e81d5c
> ```
> 
> **Issue**: This URL doesn't exist in Wave's system, which means:
> 1. Backend is not actually calling Wave API
> 2. Backend is returning a fake/placeholder URL
> 3. Wave integration is not implemented
> 
> **Solutions**:
> 1. **Implement Wave API integration** (recommended)
>    - Register with Wave and get API credentials
>    - Call Wave API to create payment
>    - Return real URL from Wave response
> 
> 2. **Use Wave Sandbox** for testing
>    - Use Wave test environment
>    - Get sandbox credentials
> 
> 3. **Create mock payment page** (temporary)
>    - Create `/mock-wave-payment/{id}` endpoint
>    - Return mock URL for testing
>    - Simulate payment success/failure
> 
> **Documentation**:
> - Wave API Docs: https://developer.wave.com
> - See `WAVE_XML_ERROR.md` for implementation examples
> 
> Thanks!

---

## 📚 Wave API Resources

### Official Documentation

- **Wave Developer Portal**: https://developer.wave.com
- **Wave API Reference**: https://developer.wave.com/docs/api
- **Wave Payment Integration**: https://developer.wave.com/docs/payments

### Required Credentials

```properties
# Production
wave.api.url=https://api.wave.com
wave.api.key=your_production_api_key
wave.api.secret=your_production_api_secret

# Sandbox
wave.api.url=https://sandbox-api.wave.com
wave.api.key=test_api_key
wave.api.secret=test_api_secret
```

### API Endpoints

**Create Payment**:
```
POST https://api.wave.com/v1/payments
Authorization: Bearer {api_key}
Content-Type: application/json

{
  "amount": 5000,
  "currency": "XOF",
  "description": "Subscription payment",
  "return_url": "https://yourapp.com/callback",
  "cancel_url": "https://yourapp.com/cancel"
}

Response:
{
  "payment_id": "wave_payment_123",
  "payment_url": "https://wave.com/pay/wave_payment_123",
  "status": "pending"
}
```

---

## ✅ Summary

**Problem**: Wave URL shows XML error "specified key does not exist"  
**Root Cause**: Backend not integrated with Wave API  
**Frontend**: Working correctly ✅  
**Backend**: Needs Wave API integration ❌  

**Solutions**:
1. ✅ Implement real Wave API integration (recommended)
2. ✅ Use Wave Sandbox for testing
3. ✅ Create mock payment page (temporary)

**Frontend Updates**:
- ✅ Shows URL before opening
- ✅ Warning about XML error
- ✅ User can copy URL for debugging

**Status**: ⏳ Waiting for Backend Wave Integration

---

**Date**: 2025-10-19  
**Version**: 2.2.4  
**Status**: ⏳ Backend Action Required
