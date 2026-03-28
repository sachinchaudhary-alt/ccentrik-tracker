// ─────────────────────────────────────────────────────────
// FILE: db/schema.cds
// PURPOSE: Yeh file poore application ka DATABASE DESIGN hai
// Jaise ek architect ghar banane se pehle blueprint banata hai,
// waise hi yeh file batati hai ki database mein kaunsi tables
// hongi aur unme kaunsa data store hoga.
// SAP CAP is file ko padhkar automatically database tables bana deta hai.
// ─────────────────────────────────────────────────────────

// namespace = is project ka unique address/naam
// Jaise har ghar ka ek unique address hota hai,
// waise hi namespace code ka address hai —
// taaki koi aur project se conflict na ho
namespace ccentrik.tracker;


// ─── ENTITY 1: Users ───
// Entity = Database ki ek table
// Is table mein application ke saare users store honge —
// chahe vo admin ho, manager ho, ya team member ho
entity Users {
    key ID       : Integer;      // Primary Key — har user ka unique number (1, 2, 3...)
        name     : String(100);  // User ka poora naam — max 100 characters
        email    : String(100);  // Login ke liye email address
        password : String(100);  // Login ke liye password
        role     : String(20);   // User ka role — teen options: 'admin', 'manager', 'member'
                                 // Admin = sabse zyada access
                                 // Manager = apni team ke tasks dekh sakta hai
                                 // Member = sirf apne tasks dekh sakta hai
}


// ─── ENTITY 2: Teams ───
// Is table mein saari teams store hongi —
// jaise Design Team, Development Team, Marketing Team etc.
entity Teams {
    key ID      : Integer;              // Primary Key — har team ka unique number
        name    : String(100);          // Team ka naam — jaise "Design Team"
        manager : Association to Users; // Association = dono tables ka connection
                                        // Yeh batata hai ki is team ka manager
                                        // Users table mein kaun hai
                                        // Database mein yeh 'manager_ID' column ban jaata hai
}


// ─── ENTITY 3: Tasks ───
// Yeh application ki sabse important table hai —
// isme saare tasks/kaam store honge jo assign kiye jaate hain
entity Tasks {
    key ID          : Integer;              // Primary Key — har task ka unique number
        title       : String(200);          // Task ka naam — jaise "Design Homepage"
        description : String(500);          // Task ki detail — kya karna hai exactly
        priority    : String(10);           // Kitna urgent hai — 'High', 'Medium', ya 'Low'
        status      : String(20);           // Task abhi kahan hai — 'Pending', 'InProgress', ya 'Done'
        dueDate     : Date;                 // Deadline — kab tak khatam karna hai
        assignedTo  : Association to Users; // Kisko yeh task diya gaya hai — Users table se link
        assignedBy  : Association to Users; // Kisne yeh task diya — Users table se link
        team        : Association to Teams; // Kaunsi team ka yeh task hai — Teams table se link
}


// ─── ENTITY 4: Comments ───
// Yeh table har task ki chat/comments store karti hai —
// Jab koi member task pe comment karta hai ya
// admin reply karta hai — sab yahan save hota hai
entity Comments {
    key ID        : Integer;              // Primary Key — har comment ka unique number
        message   : String(500);          // Comment ka actual text — jo likha gaya
        createdAt : String(50);           // Timestamp — kab comment kiya gaya (date aur time)
        task      : Association to Tasks; // Kaunse task ka comment hai — Tasks table se link
        user      : Association to Users; // Kisne comment kiya — Users table se link
}
