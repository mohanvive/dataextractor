import ballerinax/mysql;
import ballerinax/mysql.driver as _;

// Initialize MySQL client
final mysql:Client dbClient = check new (
    host = dbHost,
    port = dbPort,
    user = dbUser,
    password = dbPassword,
    database = dbName
);
