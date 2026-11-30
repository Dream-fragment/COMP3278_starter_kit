PRAGMA foreign_keys = ON;
.read database/schema.sql
.read database/seed.sql
.save database/app.db

.print "Done: database/app.db was built from schema.sql and seed.sql."
