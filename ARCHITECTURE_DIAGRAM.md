# MotoCabz Driver App - Architecture Diagram

## 🏗️ System Architecture Overview

```mermaid
graph TB
    subgraph "Client Layer"
        A[Driver App - Flutter]
        B[Rider App - Flutter]
        C[Admin Dashboard - Web]
    end
    
    subgraph "Firebase Services"
        D[Firebase Authentication]
        E[Cloud Firestore]
        F[Firebase Storage]
        G[Firebase Cloud Messaging]
        H[Firebase Functions]
    end
    
    subgraph "External Services"
        I[Google Maps API]
        J[Payment Gateways]
        K[Twilio SMS]
        L[Stripe API]
    end
    
    A --> D
    B --> D
    C --> D
    A --> E
    B --> E
    C --> E
    A --> F
    B --> F
    A --> G
    B --> G
    A --> I
    A --> J
    A --> K
    A --> L
```

## 📊 Firebase Schema Flow Diagram

```mermaid
graph TD
    subgraph "Authentication Flow"
        A1[Driver Registration] --> A2[Phone/Email Verification]
        A2 --> A3[Document Upload]
        A3 --> A4[Admin Verification]
        A4 --> A5[Account Activation]
    end
    
    subgraph "Order Management Flow"
        B1[Rider Creates Order] --> B2[Order Stored in Firestore]
        B2 --> B3[Drivers Receive Notification]
        B3 --> B4[Drivers Bid on Order]
        B4 --> B5[Rider Selects Driver]
        B5 --> B6[Order Status: In Progress]
        B6 --> B7[Ride Completion]
        B7 --> B8[Payment Processing]
        B8 --> B9[Order Status: Completed]
    end
    
    subgraph "Real-time Location Tracking"
        C1[Driver Location Update] --> C2[Firestore Location Field]
        C2 --> C3[Rider App Updates]
        C3 --> C4[Live Map Display]
    end
    
    subgraph "Payment & Wallet Flow"
        D1[Wallet Transaction] --> D2[Firestore Transaction Record]
        D2 --> D3[Payment Gateway Processing]
        D3 --> D4[Wallet Balance Update]
        D4 --> D5[Withdrawal Request]
        D5 --> D6[Admin Approval]
        D6 --> D7[Bank Transfer]
    end
    
    A5 --> B1
    B9 --> D1
```

## 🔄 Data Flow Architecture

```mermaid
graph LR
    subgraph "Driver App"
        DA[Driver Authentication]
        DO[Order Management]
        DL[Location Tracking]
        DW[Wallet Management]
        DD[Document Management]
    end
    
    subgraph "Firebase Backend"
        FA[Authentication Service]
        FO[Orders Collection]
        FL[Location Updates]
        FW[Wallet Transactions]
        FD[Document Storage]
        FS[Settings Collection]
    end
    
    subgraph "Rider App"
        CA[Rider Authentication]
        CO[Order Creation]
        CL[Location Tracking]
        CP[Payment Processing]
    end
    
    subgraph "Admin Dashboard"
        AA[User Management]
        AO[Order Monitoring]
        AP[Payment Management]
        AS[Settings Configuration]
    end
    
    DA --> FA
    DO --> FO
    DL --> FL
    DW --> FW
    DD --> FD
    CA --> FA
    CO --> FO
    CL --> FL
    CP --> FW
    AA --> FA
    AO --> FO
    AP --> FW
    AS --> FS
```

## 📋 Collection Relationships

```mermaid
graph TD
    subgraph "Core Collections"
        DU[driver_users]
        OR[orders]
        US[users]
        WT[wallet_transaction]
        DD[driver_document]
        BD[bank_details]
    end
    
    subgraph "Supporting Collections"
        SV[service]
        SP[subscription_plans]
        CR[currency]
        CL[colors]
        BR[brands]
        MD[models]
        LG[languages]
        ST[settings]
    end
    
    subgraph "Review & Rating"
        RC[review_customer]
        RD[review_driver]
    end
    
    subgraph "Financial"
        TR[transfer_amount_requests]
        WH[withdrawal_history]
    end
    
    subgraph "Order Subcollections"
        DB[driverBidsList]
        DV[driverViews]
        AD[acceptedDriver]
    end
    
    DU --> OR
    US --> OR
    OR --> DB
    OR --> DV
    OR --> AD
    DU --> WT
    DU --> DD
    DU --> BD
    DU --> RC
    DU --> RD
    DU --> TR
    DU --> WH
    OR --> SV
    DU --> SP
    ST --> CR
    ST --> CL
    ST --> BR
    ST --> MD
    ST --> LG
```

## 🔐 Authentication & Security Flow

```mermaid
graph TD
    subgraph "Authentication Methods"
        A1[Phone Number]
        A2[Email/Password]
        A3[Google Sign-In]
        A4[Apple Sign-In]
    end
    
    subgraph "Verification Process"
        V1[OTP Verification]
        V2[Document Upload]
        V3[Admin Review]
        V4[Account Activation]
    end
    
    subgraph "Security Features"
        S1[FCM Token Management]
        S2[Location Permissions]
        S3[Payment Security]
        S4[Data Encryption]
    end
    
    A1 --> V1
    A2 --> V1
    A3 --> V2
    A4 --> V2
    V1 --> V2
    V2 --> V3
    V3 --> V4
    V4 --> S1
    V4 --> S2
    V4 --> S3
    V4 --> S4
```

## 💰 Payment & Wallet Architecture

```mermaid
graph TD
    subgraph "Payment Gateways"
        PG1[Stripe]
        PG2[PayPal]
        PG3[Paystack]
        PG4[Razorpay]
        PG5[Paytm]
        PG6[MercadoPago]
        PG7[PayFast]
        PG8[Xendit]
        PG9[OrangePay]
        PG10[Midtrans]
    end
    
    subgraph "Wallet System"
        W1[Wallet Balance]
        W2[Transaction History]
        W3[Withdrawal Requests]
        W4[Transfer Requests]
    end
    
    subgraph "Financial Flow"
        F1[Order Payment]
        F2[Commission Calculation]
        F3[Driver Earnings]
        F4[Withdrawal Processing]
    end
    
    PG1 --> F1
    PG2 --> F1
    PG3 --> F1
    PG4 --> F1
    PG5 --> F1
    PG6 --> F1
    PG7 --> F1
    PG8 --> F1
    PG9 --> F1
    PG10 --> F1
    
    F1 --> W1
    F1 --> W2
    F2 --> F3
    F3 --> W1
    W1 --> W3
    W1 --> W4
    W3 --> F4
    W4 --> F4
```

## 📱 Real-time Communication Flow

```mermaid
graph TD
    subgraph "Push Notifications"
        PN1[Order Requests]
        PN2[Driver Selection]
        PN3[Payment Updates]
        PN4[System Notifications]
    end
    
    subgraph "In-App Chat"
        IC1[Order Chat]
        IC2[Support Chat]
        IC3[File Sharing]
        IC4[Voice Messages]
    end
    
    subgraph "Real-time Updates"
        RT1[Location Updates]
        RT2[Order Status]
        RT3[Bid Updates]
        RT4[Payment Status]
    end
    
    subgraph "Firebase Services"
        FS1[Cloud Messaging]
        FS2[Firestore Listeners]
        FS3[Realtime Database]
        FS4[Storage Triggers]
    end
    
    PN1 --> FS1
    PN2 --> FS1
    PN3 --> FS1
    PN4 --> FS1
    
    IC1 --> FS2
    IC2 --> FS2
    IC3 --> FS4
    IC4 --> FS4
    
    RT1 --> FS2
    RT2 --> FS2
    RT3 --> FS2
    RT4 --> FS2
```

## 🗺️ Location & Mapping Architecture

```mermaid
graph TD
    subgraph "Location Services"
        LS1[GPS Tracking]
        LS2[Geofencing]
        LS3[Route Optimization]
        LS4[Distance Calculation]
    end
    
    subgraph "Mapping Integration"
        MI1[Google Maps API]
        MI2[OpenStreetMap]
        MI3[Custom Map Styling]
        MI4[Offline Maps]
    end
    
    subgraph "Location Data"
        LD1[Driver Location]
        LD2[Pickup Location]
        LD3[Destination Location]
        LD4[Route Coordinates]
    end
    
    subgraph "Firebase Storage"
        FS1[Location Field]
        FS2[Geohash Index]
        FS3[GeoPoint Data]
        FS4[Position Updates]
    end
    
    LS1 --> LD1
    LS2 --> LD1
    LS3 --> LD4
    LS4 --> LD2
    LS4 --> LD3
    
    LD1 --> FS1
    LD1 --> FS2
    LD1 --> FS3
    LD1 --> FS4
    
    MI1 --> LS3
    MI2 --> LS3
    MI3 --> LS3
    MI4 --> LS3
```

## 📊 Data Models & Relationships

```mermaid
graph TD
    subgraph "Driver Model"
        DM1[Basic Info]
        DM2[Vehicle Info]
        DM3[Location Data]
        DM4[Subscription]
        DM5[Documents]
    end
    
    subgraph "Order Model"
        OM1[Order Details]
        OM2[Location Data]
        OM3[Payment Info]
        OM4[Driver Bids]
        OM5[Status Tracking]
    end
    
    subgraph "User Model"
        UM1[Rider Info]
        UM2[Address List]
        UM3[Payment Methods]
        UM4[Preferences]
    end
    
    subgraph "Transaction Model"
        TM1[Amount]
        TM2[Payment Type]
        TM3[Status]
        TM4[Timestamp]
    end
    
    DM1 --> OM4
    DM2 --> OM4
    DM3 --> OM2
    DM4 --> OM4
    DM5 --> OM4
    
    UM1 --> OM1
    UM2 --> OM2
    UM3 --> OM3
    UM4 --> OM1
    
    OM3 --> TM1
    OM3 --> TM2
    OM3 --> TM3
    OM3 --> TM4
```

## 🔧 Configuration & Settings Architecture

```mermaid
graph TD
    subgraph "Global Settings"
        GS1[App Configuration]
        GS2[Payment Settings]
        GS3[Notification Settings]
        GS4[Map Settings]
    end
    
    subgraph "Service Configuration"
        SC1[Service Types]
        SC2[Pricing Rules]
        SC3[Commission Rates]
        SC4[Vehicle Types]
    end
    
    subgraph "Localization"
        LC1[Language Settings]
        LC2[Currency Settings]
        LC3[Time Zone]
        LC4[Regional Rules]
    end
    
    subgraph "Security Settings"
        SS1[API Keys]
        SS2[Encryption Keys]
        SS3[Access Control]
        SS4[Rate Limiting]
    end
    
    GS1 --> SC1
    GS2 --> SC2
    GS3 --> SC3
    GS4 --> SC4
    
    LC1 --> GS1
    LC2 --> GS2
    LC3 --> GS3
    LC4 --> GS4
    
    SS1 --> GS1
    SS2 --> GS2
    SS3 --> GS3
    SS4 --> GS4
```

## 📈 Performance & Scalability

```mermaid
graph TD
    subgraph "Performance Optimization"
        PO1[Indexed Queries]
        PO2[Pagination]
        PO3[Caching]
        PO4[Offline Support]
    end
    
    subgraph "Scalability Features"
        SF1[Horizontal Scaling]
        SF2[Load Balancing]
        SF3[Auto-scaling]
        SF4[Geographic Distribution]
    end
    
    subgraph "Monitoring"
        MO1[Error Tracking]
        MO2[Performance Metrics]
        MO3[Usage Analytics]
        MO4[Real-time Alerts]
    end
    
    subgraph "Data Management"
        DM1[Data Archiving]
        DM2[Backup Strategy]
        DM3[Data Retention]
        DM4[GDPR Compliance]
    end
    
    PO1 --> SF1
    PO2 --> SF2
    PO3 --> SF3
    PO4 --> SF4
    
    SF1 --> MO1
    SF2 --> MO2
    SF3 --> MO3
    SF4 --> MO4
    
    MO1 --> DM1
    MO2 --> DM2
    MO3 --> DM3
    MO4 --> DM4
```

## 🚀 Deployment Architecture

```mermaid
graph TD
    subgraph "Development Environment"
        DE1[Flutter Development]
        DE2[Firebase Emulator]
        DE3[Local Testing]
        DE4[Code Review]
    end
    
    subgraph "Staging Environment"
        SE1[Staging Firebase]
        SE2[Test Data]
        SE3[Integration Testing]
        SE4[Performance Testing]
    end
    
    subgraph "Production Environment"
        PE1[Production Firebase]
        PE2[Live Data]
        PE3[Monitoring]
        PE4[Backup Systems]
    end
    
    subgraph "CI/CD Pipeline"
        CD1[Code Commit]
        CD2[Automated Testing]
        CD3[Build Process]
        CD4[Deployment]
    end
    
    DE1 --> CD1
    DE2 --> CD2
    DE3 --> CD3
    DE4 --> CD4
    
    CD1 --> SE1
    CD2 --> SE2
    CD3 --> SE3
    CD4 --> SE4
    
    SE1 --> PE1
    SE2 --> PE2
    SE3 --> PE3
    SE4 --> PE4
```

---

## 📝 Architecture Summary

### **Key Components:**

1. **Authentication Layer**: Firebase Auth with multiple sign-in methods
2. **Database Layer**: Cloud Firestore with real-time listeners
3. **Storage Layer**: Firebase Storage for documents and media
4. **Messaging Layer**: Firebase Cloud Messaging for notifications
5. **External APIs**: Google Maps, Payment Gateways, Twilio
6. **State Management**: GetX for reactive state management
7. **Real-time Features**: Live location tracking and order updates
8. **Payment System**: Multi-gateway payment processing
9. **Document Management**: Secure document upload and verification
10. **Analytics**: Firebase Analytics for user behavior tracking

### **Data Flow Patterns:**

1. **Event-Driven Architecture**: Real-time updates via Firestore listeners
2. **Microservices Pattern**: Separate collections for different domains
3. **CQRS Pattern**: Separate read/write operations for orders
4. **Event Sourcing**: Transaction history and audit trails
5. **Geospatial Queries**: Location-based order matching
6. **Bidding System**: Real-time competitive bidding for orders

### **Security Features:**

1. **Authentication**: Multi-factor authentication
2. **Authorization**: Role-based access control
3. **Data Encryption**: End-to-end encryption for sensitive data
4. **Audit Trails**: Complete transaction history
5. **Document Verification**: Secure document upload and verification
6. **Payment Security**: PCI DSS compliant payment processing

### **Scalability Considerations:**

1. **Horizontal Scaling**: Firebase auto-scaling capabilities
2. **Geographic Distribution**: Multi-region Firebase deployment
3. **Caching Strategy**: Client-side and server-side caching
4. **Offline Support**: Offline-first architecture with sync
5. **Performance Optimization**: Indexed queries and pagination
6. **Load Balancing**: Automatic load distribution

This architecture supports a robust, scalable ride-hailing platform with advanced features for real-time communication, secure payments, and comprehensive driver management. 