using ccentrik.tracker as tracker from '../db/schema';

service CcentrikService {
    entity Users    as projection on tracker.Users;
    entity Teams    as projection on tracker.Teams;
    entity Tasks    as projection on tracker.Tasks;
    // Comments ki API — task ki chat ke liye
    entity Comments as projection on tracker.Comments;
}