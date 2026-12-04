const fs = require('fs');
const appPassword = fs.readFileSync('/run/secrets/mongo_app_password', 'utf8').trim();

db = db.getSiblingDB(process.env.MONGO_INITDB_DATABASE);

db.createUser({
  user: process.env.MONGO_APP_USER,
  pwd: appPassword,
  roles: [
    {
      role: "readWrite",
      db: process.env.MONGO_INITDB_DATABASE
    }
  ]
});