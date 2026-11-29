-- UTSLogo desktop application - SQLite settings database
-- Schema only, no data. Create next to UTSLogo.exe as: Database\Settings.db
-- Passwords and tokens are stored AES-encrypted by the application.

CREATE TABLE "ClientSettings" (
    "ID" INTEGER NOT NULL UNIQUE,
    "CustomerGUID" TEXT NOT NULL UNIQUE,
    "CustomerToken" TEXT NOT NULL,
    "IsLot" INTEGER DEFAULT 0,  -- 0 = false, 1 = true
    "IsEirs" INTEGER DEFAULT 0, -- 0 = false, 1 = true
    PRIMARY KEY("ID" AUTOINCREMENT)
);

CREATE TABLE "ErrorLogs" (
    "ID"    INTEGER NOT NULL UNIQUE,
    "UserName"    TEXT,
    "Details"    TEXT,
    "Date_"    TEXT,
    PRIMARY KEY("ID" AUTOINCREMENT)
);

CREATE TABLE "SQLConnectionString" (
    "ConnectString"    TEXT NOT NULL UNIQUE,
    "CompanyNo"    TEXT NOT NULL UNIQUE,
    "PeriodNo"    TEXT NOT NULL UNIQUE
);

CREATE TABLE "UTSCekimKayitlari" (
    "ID" INTEGER NOT NULL UNIQUE,
    "STLINE_LOGICALREF" INTEGER NOT NULL,
    "INVOICEREF" INTEGER,                    -- NULL olabilir (irsaliye için)
    "STFICHEREF" INTEGER,                    -- YENİ KOLON (irsaliye için)
    "FaturaNo" TEXT NOT NULL,
    "FaturaTarihi" TEXT NOT NULL,
    "UNO" TEXT NOT NULL,
    "LNO" TEXT NOT NULL,
    "SeriNo" TEXT,
    "Miktar" INTEGER NOT NULL,
    "UretimTarihi" TEXT,
    "SonKullanmaTarihi" TEXT,
    "UrunTipi" TEXT,
    "MarkaModel" TEXT,
    "UTSStokMiktari" INTEGER,
    "UTSdenCekildi" INTEGER NOT NULL DEFAULT 0,
    "LogoKayitAtildi" INTEGER NOT NULL DEFAULT 0,
    "KayitTarihi" TEXT NOT NULL,
    "KullaniciAdi" TEXT NOT NULL,
    PRIMARY KEY("ID" AUTOINCREMENT)
);

CREATE TABLE "Users" (
    "ID"    INTEGER NOT NULL UNIQUE,
    "UserName"    TEXT NOT NULL UNIQUE,
    "Password"    TEXT NOT NULL,
    "IsAdmin"    INTEGER NOT NULL DEFAULT 0,
    "FirmaNR"    TEXT,
    "PeriodNR"    TEXT,
    "Thema"    TEXT,
    "Status"    INTEGER NOT NULL DEFAULT 0,
    PRIMARY KEY("ID" AUTOINCREMENT)
);
