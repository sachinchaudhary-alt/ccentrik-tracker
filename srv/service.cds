// ─────────────────────────────────────────────────────────
// FILE: srv/service.cds
// PURPOSE: Yeh file define karti hai ki database ki kaunsi
// tables ko bahar (frontend/browser) ke liye accessible banana hai.
//
// Simple analogy:
// db/schema.cds = Kitchen (jahan khana banta hai)
// srv/service.cds = Waiter (jo kitchen se khana lekar customer ko deta hai)
//
// Jab hum koi entity yahan expose karte hain, SAP CAP
// automatically OData v4 API endpoints bana deta hai —
// humein manually koi route ya API likhni nahi padti!
// ─────────────────────────────────────────────────────────


// 'using' keyword se hum db/schema.cds file import kar rahe hain
// 'ccentrik.tracker' = woh namespace jo schema.cds mein define kiya tha
// 'as tracker' = ab hum isko short naam 'tracker' se refer karenge
// '../db/schema' = file ka path — ek folder upar jaao, phir db folder mein schema.cds
using ccentrik.tracker as tracker from '../db/schema';


// 'service' keyword se hum ek nayi API service bana rahe hain
// 'CcentrikService' = is service ka naam
// Yeh naam hi URL mein aayega: /odata/v4/ccentrik
service CcentrikService {

    // ─── Users API ───
    // 'projection' matlab = tracker.Users table ka data
    // seedha bahar expose karo as-is
    // Isse yeh endpoints automatically ban jaate hain:
    // GET    /odata/v4/ccentrik/Users       → saare users lao
    // GET    /odata/v4/ccentrik/Users(1)    → ID 1 wala user lao
    // POST   /odata/v4/ccentrik/Users       → naya user banao
    // PATCH  /odata/v4/ccentrik/Users(1)    → user update karo
    // DELETE /odata/v4/ccentrik/Users(1)    → user delete karo
    entity Users    as projection on tracker.Users;

    // ─── Teams API ───
    // Teams table ko expose karo
    // Isse teams create, read, update, delete ho sakti hain
    entity Teams    as projection on tracker.Teams;

    // ─── Tasks API ───
    // Tasks table ko expose karo — yeh application ka core hai
    // Isse tasks assign karna, status update karna, delete karna sab hota hai
    entity Tasks    as projection on tracker.Tasks;

    // ─── Comments API ───
    // Comments table ko expose karo — har task ki chat ke liye
    // Jab member ya admin koi comment karta hai, yahi API use hoti hai
    entity Comments as projection on tracker.Comments;
}

// ─────────────────────────────────────────────────────────
// SUMMARY: Sirf yeh ek file likhne se CAP ne automatically
// 4 entities ke liye poori REST + OData API bana di —
// Total 20+ endpoints — bina ek bhi route manually likhe!
// Yahi SAP CAP ki taakat hai!
// ─────────────────────────────────────────────────────────
