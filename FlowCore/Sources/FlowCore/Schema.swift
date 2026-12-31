internal import GRDB

enum Schema {
    /// Databases in use have already applied the registered migrations, so change the schema by
    /// registering a new migration, never by editing an existing one.
    static var migrator: DatabaseMigrator {
        var migrator = DatabaseMigrator()
        migrator.registerMigration("v1") { db in
            try db.execute(
                sql: """
                    CREATE TABLE account (
                        id TEXT NOT NULL PRIMARY KEY,
                        institution TEXT NOT NULL,
                        name TEXT NOT NULL CHECK (name <> '')
                    ) STRICT;

                    CREATE TABLE entry (
                        id TEXT NOT NULL PRIMARY KEY,
                        accountID TEXT NOT NULL REFERENCES account (id) ON DELETE CASCADE,
                        externalID TEXT NOT NULL,
                        -- A real day written as YYYY-MM-DD.
                        date TEXT NOT NULL CHECK (date IS date(date)),
                        amount INTEGER NOT NULL,
                        summary TEXT NOT NULL,
                        isTransfer INTEGER NOT NULL DEFAULT 0 CHECK (isTransfer IN (0, 1)),
                        UNIQUE (accountID, externalID)
                    ) STRICT;

                    CREATE TABLE asset (
                        accountID TEXT NOT NULL REFERENCES account (id) ON DELETE CASCADE,
                        -- A real day written as YYYY-MM-DD.
                        date TEXT NOT NULL CHECK (date IS date(date)),
                        kind TEXT NOT NULL,
                        code TEXT NOT NULL,
                        name TEXT NOT NULL,
                        -- A plain decimal number such as -12.5.
                        quantity TEXT NOT NULL CHECK (
                            quantity NOT GLOB '*[^0-9.-]*' AND quantity NOT GLOB '?*-*'
                            AND quantity NOT GLOB '*.*.*' AND quantity GLOB '*[0-9]'
                            AND quantity NOT GLOB '.*' AND quantity NOT GLOB '-.*'
                        ),
                        -- A plain decimal number such as -12.5.
                        price TEXT NOT NULL CHECK (
                            price NOT GLOB '*[^0-9.-]*' AND price NOT GLOB '?*-*'
                            AND price NOT GLOB '*.*.*' AND price GLOB '*[0-9]'
                            AND price NOT GLOB '.*' AND price NOT GLOB '-.*'
                        ),
                        PRIMARY KEY (accountID, date, kind, code)
                    ) STRICT;
                    """)
        }
        return migrator
    }
}
