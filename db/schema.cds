namespace ccentrik.tracker;

entity Users {
    key ID       : Integer;
        name     : String(100);
        email    : String(100);
        password : String(100);
        role     : String(20);
}

entity Teams {
    key ID      : Integer;
        name    : String(100);
        manager : Association to Users;
}

entity Tasks {
    key ID          : Integer;
        title       : String(200);
        description : String(500);
        priority    : String(10);
        status      : String(20);
        dueDate     : Date;
        assignedTo  : Association to Users;
        assignedBy  : Association to Users;
        team        : Association to Teams;
}

// Naya — har task ki comments/chat yahan store hogi
entity Comments {
    key ID        : Integer;
        message   : String(500);  // Comment ka text
        createdAt : String(50);   // Kab likha — date/time
        task      : Association to Tasks;  // Kaunse task ka comment
        user      : Association to Users;  // Kisne likha
}