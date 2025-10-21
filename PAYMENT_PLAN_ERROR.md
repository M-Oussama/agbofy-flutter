# Payment Plan Error - "Plan not found: Basic"

## 🐛 Error

```
statusCode: 443
statusMessage: "Invalid data: Plan not found: Basic"
```

**Request**:
```json
POST /subscription/payment/initiate
{
  "shopId": "9ea6000c-afa1-41c7-91a3-2470522dc7fd",
  "planName": "Basic",
  "amount": 5000.0,
  "phoneNumber": "+228 98 88 88 88"
}
```

**Response**:
```json
{
  "statusCode": 443,
  "statusMessage": "Invalid data: Plan not found: Basic",
  "data": null
}
```

---

## 🔍 Root Cause

The **backend database doesn't have a plan named "Basic"**.

The frontend is sending the correct plan name, but the backend can't find it in the database.

---

## ✅ Solutions

### Option 1: Backend Creates the Plans (RECOMMENDED)

The backend team needs to add the plans to the database:

**SQL Example**:
```sql
INSERT INTO subscription_plans (name, price, duration_days, features) VALUES
('Basic', 5000, 30, 'Jusqu''à 50 produits, Support par email'),
('Pro', 15000, 30, 'Produits illimités, Support prioritaire'),
('Premium', 30000, 30, 'Tout du plan Pro, Support 24/7');
```

**Or via Backend API/Service**:
```java
// Create plans on application startup
@PostConstruct
public void initializePlans() {
    if (planRepository.findByName("Basic") == null) {
        Plan basic = new Plan();
        basic.setName("Basic");
        basic.setPrice(5000.0);
        basic.setDurationDays(30);
        planRepository.save(basic);
    }
    
    if (planRepository.findByName("Pro") == null) {
        Plan pro = new Plan();
        pro.setName("Pro");
        pro.setPrice(15000.0);
        pro.setDurationDays(30);
        planRepository.save(pro);
    }
    
    if (planRepository.findByName("Premium") == null) {
        Plan premium = new Plan();
        premium.setName("Premium");
        premium.setPrice(30000.0);
        premium.setDurationDays(30);
        planRepository.save(premium);
    }
}
```

### Option 2: Frontend Uses Different Plan Names

If the backend has different plan names, update the frontend:

**Current Frontend Plans** (`OnboardingData.dart`):
```dart
static List<PricingPlan> getPlans() {
  return [
    PricingPlan(name: 'Basic', price: 5000, ...),
    PricingPlan(name: 'Pro', price: 15000, ...),
    PricingPlan(name: 'Premium', price: 30000, ...),
  ];
}
```

**If backend uses different names**, update to match:
```dart
static List<PricingPlan> getPlans() {
  return [
    PricingPlan(name: 'BASIC_PLAN', price: 5000, ...),  // Match backend
    PricingPlan(name: 'PRO_PLAN', price: 15000, ...),
    PricingPlan(name: 'PREMIUM_PLAN', price: 30000, ...),
  ];
}
```

### Option 3: Backend Returns Available Plans

The backend could provide an endpoint to get available plans:

**Backend Endpoint**:
```
GET /subscription/plans

Response:
{
  "statusCode": 200,
  "data": [
    {"name": "Basic", "price": 5000, "durationDays": 30},
    {"name": "Pro", "price": 15000, "durationDays": 30},
    {"name": "Premium", "price": 30000, "durationDays": 30}
  ]
}
```

**Frontend fetches and uses these plans** instead of hardcoded ones.

---

## 🔧 Frontend Error Handling (Already Implemented)

The frontend now shows a helpful error message:

```dart
if (statusMessage.contains('Plan not found')) {
  errorMessage = 'Plan "$planName" non trouvé dans le backend.\n\n'
      'Solutions:\n'
      '• Vérifier que le plan existe dans la base de données\n'
      '• Contacter l\'équipe backend\n'
      '• Plans disponibles: Basic, Pro, Premium';
}
```

**User sees**:
```
Plan "Basic" non trouvé dans le backend.

Solutions:
• Vérifier que le plan existe dans la base de données
• Contacter l'équipe backend
• Plans disponibles: Basic, Pro, Premium
```

---

## 📋 Plan Details

### Frontend Plans (Current)

| Plan Name | Price (FCFA) | Features |
|-----------|--------------|----------|
| Basic | 5,000 | Jusqu'à 50 produits, Support par email |
| Pro | 15,000 | Produits illimités, Support prioritaire |
| Premium | 30,000 | Tout du plan Pro, Support 24/7 |

### Backend Requirements

The backend needs to have these exact plan names in the database, OR the frontend needs to be updated to match the backend's plan names.

---

## 🧪 Testing

### Test After Backend Creates Plans

1. **Backend creates plans** in database
2. **Restart backend** (if needed)
3. **Try payment again** from app
4. **Should work** ✅

### Verify Plans Exist

**Backend SQL**:
```sql
SELECT * FROM subscription_plans;
```

**Expected Result**:
```
id | name    | price  | duration_days
---|---------|--------|---------------
1  | Basic   | 5000   | 30
2  | Pro     | 15000  | 30
3  | Premium | 30000  | 30
```

---

## 🚀 Quick Fix for Backend Team

**Add this to your backend initialization**:

```java
@Component
public class PlanInitializer {
    
    @Autowired
    private PlanRepository planRepository;
    
    @PostConstruct
    public void init() {
        createPlanIfNotExists("Basic", 5000.0, 30);
        createPlanIfNotExists("Pro", 15000.0, 30);
        createPlanIfNotExists("Premium", 30000.0, 30);
    }
    
    private void createPlanIfNotExists(String name, Double price, Integer durationDays) {
        if (planRepository.findByName(name).isEmpty()) {
            Plan plan = new Plan();
            plan.setName(name);
            plan.setPrice(price);
            plan.setDurationDays(durationDays);
            plan.setActive(true);
            planRepository.save(plan);
            System.out.println("✅ Created plan: " + name);
        }
    }
}
```

---

## 💡 Communication with Backend Team

**Message to Backend**:

> Hi team,
> 
> The payment initiation is failing with error: **"Plan not found: Basic"**
> 
> The frontend is sending these plan names:
> - Basic (5000 FCFA)
> - Pro (15000 FCFA)
> - Premium (30000 FCFA)
> 
> Could you please:
> 1. Check if these plans exist in the database
> 2. If not, create them
> 3. Or let me know what plan names you're using so I can update the frontend
> 
> Thanks!

---

## ✅ Summary

**Problem**: Backend doesn't have "Basic" plan in database  
**Frontend**: Sending correct data ✅  
**Backend**: Missing plan data ❌  
**Solution**: Backend needs to create the plans  
**Status**: Waiting for backend team

---

**Date**: 2025-10-19  
**Version**: 2.2.2  
**Status**: ⏳ Waiting for Backend
