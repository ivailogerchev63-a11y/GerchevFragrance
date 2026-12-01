.dbconfig defensive off
BEGIN;
PRAGMA writable_schema = on;
PRAGMA foreign_keys = off;
PRAGMA encoding = 'UTF-8';
PRAGMA page_size = '4096';
PRAGMA auto_vacuum = '0';
PRAGMA user_version = '0';
PRAGMA application_id = '0';
CREATE TABLE sqlite_sequence(name,seq);
CREATE TABLE "AspNetRoles" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_AspNetRoles" PRIMARY KEY,
    "Name" TEXT NULL,
    "NormalizedName" TEXT NULL,
    "ConcurrencyStamp" TEXT NULL
);
CREATE TABLE "AspNetUsers" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_AspNetUsers" PRIMARY KEY,
    "FirstName" TEXT NULL,
    "LastName" TEXT NULL,
    "UserName" TEXT NULL,
    "NormalizedUserName" TEXT NULL,
    "Email" TEXT NULL,
    "NormalizedEmail" TEXT NULL,
    "EmailConfirmed" INTEGER NOT NULL,
    "PasswordHash" TEXT NULL,
    "SecurityStamp" TEXT NULL,
    "ConcurrencyStamp" TEXT NULL,
    "PhoneNumber" TEXT NULL,
    "PhoneNumberConfirmed" INTEGER NOT NULL,
    "TwoFactorEnabled" INTEGER NOT NULL,
    "LockoutEnd" TEXT NULL,
    "LockoutEnabled" INTEGER NOT NULL,
    "AccessFailedCount" INTEGER NOT NULL
);
CREATE TABLE "Products" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_Products" PRIMARY KEY,
    "Name" TEXT NOT NULL,
    "Description" TEXT NULL,
    "Price" TEXT NOT NULL,
    "ImageUrl" TEXT NULL,
    "Brand" TEXT NULL,
    "Size" TEXT NULL,
    "Concentration" TEXT NULL,
    "StockQuantity" INTEGER NOT NULL
, Category TEXT DEFAULT 'Men', IsBestseller INTEGER DEFAULT 0, IsFeatured INTEGER DEFAULT 0, OriginalPrice TEXT NULL, Notes TEXT NULL, "FragranceFamily" TEXT NULL);
CREATE TABLE "AspNetRoleClaims" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_AspNetRoleClaims" PRIMARY KEY AUTOINCREMENT,
    "RoleId" TEXT NOT NULL,
    "ClaimType" TEXT NULL,
    "ClaimValue" TEXT NULL,
    CONSTRAINT "FK_AspNetRoleClaims_AspNetRoles_RoleId" FOREIGN KEY ("RoleId") REFERENCES "AspNetRoles" ("Id") ON DELETE CASCADE
);
CREATE TABLE "AspNetUserClaims" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_AspNetUserClaims" PRIMARY KEY AUTOINCREMENT,
    "UserId" TEXT NOT NULL,
    "ClaimType" TEXT NULL,
    "ClaimValue" TEXT NULL,
    CONSTRAINT "FK_AspNetUserClaims_AspNetUsers_UserId" FOREIGN KEY ("UserId") REFERENCES "AspNetUsers" ("Id") ON DELETE CASCADE
);
CREATE TABLE "AspNetUserLogins" (
    "LoginProvider" TEXT NOT NULL,
    "ProviderKey" TEXT NOT NULL,
    "ProviderDisplayName" TEXT NULL,
    "UserId" TEXT NOT NULL,
    CONSTRAINT "PK_AspNetUserLogins" PRIMARY KEY ("LoginProvider", "ProviderKey"),
    CONSTRAINT "FK_AspNetUserLogins_AspNetUsers_UserId" FOREIGN KEY ("UserId") REFERENCES "AspNetUsers" ("Id") ON DELETE CASCADE
);
CREATE TABLE "AspNetUserRoles" (
    "UserId" TEXT NOT NULL,
    "RoleId" TEXT NOT NULL,
    CONSTRAINT "PK_AspNetUserRoles" PRIMARY KEY ("UserId", "RoleId"),
    CONSTRAINT "FK_AspNetUserRoles_AspNetRoles_RoleId" FOREIGN KEY ("RoleId") REFERENCES "AspNetRoles" ("Id") ON DELETE CASCADE,
    CONSTRAINT "FK_AspNetUserRoles_AspNetUsers_UserId" FOREIGN KEY ("UserId") REFERENCES "AspNetUsers" ("Id") ON DELETE CASCADE
);
CREATE TABLE "AspNetUserTokens" (
    "UserId" TEXT NOT NULL,
    "LoginProvider" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "Value" TEXT NULL,
    CONSTRAINT "PK_AspNetUserTokens" PRIMARY KEY ("UserId", "LoginProvider", "Name"),
    CONSTRAINT "FK_AspNetUserTokens_AspNetUsers_UserId" FOREIGN KEY ("UserId") REFERENCES "AspNetUsers" ("Id") ON DELETE CASCADE
);
CREATE TABLE DiscountCoupons (
    Id TEXT PRIMARY KEY,
    Code TEXT NOT NULL,
    Email TEXT NOT NULL,
    DiscountPercentage TEXT NOT NULL,
    CreatedAt TEXT NOT NULL,
    ExpiresAt TEXT NOT NULL,
    IsUsed INTEGER NOT NULL DEFAULT 0,
    UsedAt TEXT NULL,
    OrderId TEXT NULL
);
CREATE TABLE Orders (
    Id TEXT PRIMARY KEY,
    OrderNumber TEXT NOT NULL,
    CustomerName TEXT NOT NULL,
    CustomerEmail TEXT NOT NULL,
    CustomerPhone TEXT NOT NULL,
    ShippingAddress TEXT NOT NULL,
    City TEXT NOT NULL,
    PostalCode TEXT NULL,
    Notes TEXT NULL,
    PaymentMethod TEXT NOT NULL,
    Subtotal TEXT NOT NULL,
    DiscountAmount TEXT NOT NULL,
    AppliedCouponCode TEXT NULL,
    TotalAmount TEXT NOT NULL,
    OrderDate TEXT NOT NULL,
    Status TEXT NOT NULL
);
CREATE TABLE OrderItems (
    Id TEXT PRIMARY KEY,
    OrderId TEXT NOT NULL,
    ProductId TEXT NOT NULL,
    ProductName TEXT NOT NULL,
    ProductBrand TEXT NULL,
    ImageUrl TEXT NULL,
    UnitPrice TEXT NOT NULL,
    Quantity INTEGER NOT NULL,
    FOREIGN KEY(OrderId) REFERENCES Orders(Id) ON DELETE CASCADE
);
CREATE TABLE "__EFMigrationsHistory" (
    "MigrationId" TEXT NOT NULL CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY,
    "ProductVersion" TEXT NOT NULL
);
CREATE TABLE "ProductVariants" (
                    "Id" TEXT NOT NULL CONSTRAINT "PK_ProductVariants" PRIMARY KEY,
                    "ProductId" TEXT NOT NULL,
                    "SizeMl" INTEGER NOT NULL,
                    "Price" decimal(18,2) NOT NULL,
                    "OriginalPrice" decimal(18,2) NULL,
                    "StockQuantity" INTEGER NOT NULL,
                    "IsAvailable" INTEGER NOT NULL,
                    CONSTRAINT "FK_ProductVariants_Products_ProductId"
                        FOREIGN KEY ("ProductId") REFERENCES "Products" ("Id") ON DELETE CASCADE
                );
CREATE TABLE "AdminAuditLogs" (
    "Id" TEXT NOT NULL CONSTRAINT "PK_AdminAuditLogs" PRIMARY KEY,
    "AdminEmail" TEXT NOT NULL,
    "Action" TEXT NOT NULL,
    "Description" TEXT NOT NULL,
    "EntityType" TEXT NULL,
    "EntityId" TEXT NULL,
    "CreatedAt" TEXT NOT NULL
);
CREATE UNIQUE INDEX "RoleNameIndex" ON "AspNetRoles" ("NormalizedName");
CREATE UNIQUE INDEX "UserNameIndex" ON "AspNetUsers" ("NormalizedUserName");
INSERT OR IGNORE INTO 'AspNetRoles'(_rowid_, 'Id', 'Name', 'NormalizedName', 'ConcurrencyStamp') VALUES (1, '848e9c43-5558-47bd-8c45-ad082ac9af22', 'Admin', 'ADMIN', NULL);
INSERT OR IGNORE INTO 'AspNetUsers'(_rowid_, 'Id', 'FirstName', 'LastName', 'UserName', 'NormalizedUserName', 'Email', 'NormalizedEmail', 'EmailConfirmed', 'PasswordHash', 'SecurityStamp', 'ConcurrencyStamp', 'PhoneNumber', 'PhoneNumberConfirmed', 'TwoFactorEnabled', 'LockoutEnd', 'LockoutEnabled', 'AccessFailedCount') VALUES (1, '25342f9f-0f7c-4e7b-a144-44f6bb2b2ef0', 'ivaylo', 'gerchev', 'ivailogerchev63@gmail.com', 'IVAILOGERCHEV63@GMAIL.COM', 'ivailogerchev63@gmail.com', 'IVAILOGERCHEV63@GMAIL.COM', 0, 'AQAAAAIAAYagAAAAEHYTOcMulBJ44QSBQ/BgEllXbSwtHUQ7zqvpaA8Kge6trJC7GghHsL+GKTp/Qhneww==', 'LCKXAV5L7KBQKL6XYRVKSCJYGM7JC2AV', '0060d293-a6f9-4196-b9c3-5f09d899ca94', NULL, 0, 0, NULL, 1, 0);
INSERT OR IGNORE INTO 'AspNetUsers'(_rowid_, 'Id', 'FirstName', 'LastName', 'UserName', 'NormalizedUserName', 'Email', 'NormalizedEmail', 'EmailConfirmed', 'PasswordHash', 'SecurityStamp', 'ConcurrencyStamp', 'PhoneNumber', 'PhoneNumberConfirmed', 'TwoFactorEnabled', 'LockoutEnd', 'LockoutEnabled', 'AccessFailedCount') VALUES (2, '702e4769-419b-4119-860a-bc1da6dbca50', 'Admin', 'Gerchev Fragrance', 'admin@gerchevfragrance.com', 'ADMIN@GERCHEVFRAGRANCE.COM', 'admin@gerchevfragrance.com', 'ADMIN@GERCHEVFRAGRANCE.COM', 1, 'AQAAAAIAAYagAAAAEOtKVF8Z0pbVRK2IenvlyqBw/9h1p8xV1t67/BQjtSRYYm7Fez6EpIhLLu4uSa2fyw==', '4RQ4IGNXG4Q53WSSQOK3ZSQYBYS3ZMPZ', '8aee4f03-344b-4807-9071-0370908a76ec', NULL, 0, 0, NULL, 1, 0);
INSERT OR IGNORE INTO 'Products'(_rowid_, 'Id', 'Name', 'Description', 'Price', 'ImageUrl', 'Brand', 'Size', 'Concentration', 'StockQuantity', 'Category', 'IsBestseller', 'IsFeatured', 'OriginalPrice', 'Notes', 'FragranceFamily') VALUES (1, '47c57d51-f940-48fe-bd37-6cc466b51433', 'Dior Sauvage Elixir', 'Изключително концентрирана есенция, кулминацията на легендарната Sauvage вселена. Опияняващото сърце от AOP лавандула от Nyons, пикантен кардамон и индийско орехче се разкриват бавно над богата амберна и дървесна основа. Уникалната концентрация Elixir пленява сетивата с дълготраен, мощен и завладяващ ароматен шлейф.', '169.0', '/images/images.jpg', 'Dior', '50ml', 'Elixir', 12, 'Men', 1, 1, '249.99', 'Връхни: Индийско орехче, Канела, Кардамон, Грейпфрут | Сърце: AOP Лавандула (Nyons) | База: Женско биле, Сандалово дърво, Кехлибар, Пачули', 'Ориенталски Фужер');
INSERT OR IGNORE INTO 'Products'(_rowid_, 'Id', 'Name', 'Description', 'Price', 'ImageUrl', 'Brand', 'Size', 'Concentration', 'StockQuantity', 'Category', 'IsBestseller', 'IsFeatured', 'OriginalPrice', 'Notes', 'FragranceFamily') VALUES (2, '9a6db0b6-b8f7-419f-8176-579ecdac70d0', 'Yves Saint Laurent Y', 'Дървесен и свеж мъжки аромат с искрящи нотки на ябълка, джинджифил и бергамот, елегантно сърце от салвия и лавандула, и основа от ветивер, кедър и боб тонка.', '249.99', '/images/Gemini_Generated_Image_izenq4izenq4izen.jpg', 'Yves Saint Laurent', '50ml', 'EDP', 10, 'Men', 0, 0, NULL, 'Връхни: Ябълка, Джинджифил, Бергамот | Сърце: Салвия, Хвойна, Лавандула | База: Ветивер, Кедър, Тонка', NULL);
INSERT OR IGNORE INTO 'Products'(_rowid_, 'Id', 'Name', 'Description', 'Price', 'ImageUrl', 'Brand', 'Size', 'Concentration', 'StockQuantity', 'Category', 'IsBestseller', 'IsFeatured', 'OriginalPrice', 'Notes', 'FragranceFamily') VALUES (3, '9fddc8f3-d4ea-4bee-b81b-bf918356f9f0', 'Jean Paul Gaultier Le Male', 'Легендарният ориенталски фужерен аромат, определил поколение. Мента, лавандула и бергамот отварят с освежаваща дързост, сърцето разкрива канела и портокалов цвят, а топлата основа от ванилия, кедър и сандалово дърво задържа дълго ароматния подпис в иконичния флакон-торс.', '72.0', '/images/Gemini_Generated_Image_62xyaw62xyaw62xy.jpg', 'Jean Paul Gaultier', '100ml', 'EDT', 15, 'Men', 0, 0, NULL, 'Връхни: Мента, Лавандула, Бергамот | Сърце: Канела, Кимион, Портокалов цвят, Салвия | База: Ванилия, Боб тонка, Кедър, Сандалово дърво', 'Ориенталски Фужер');
INSERT OR IGNORE INTO 'Products'(_rowid_, 'Id', 'Name', 'Description', 'Price', 'ImageUrl', 'Brand', 'Size', 'Concentration', 'StockQuantity', 'Category', 'IsBestseller', 'IsFeatured', 'OriginalPrice', 'Notes', 'FragranceFamily') VALUES (4, 'c88619dd-376c-44ba-96df-80d90b659c59', 'Tom Ford Ombré Leather', 'Изискан и чувствен кожен аромат, вдъхновен от безкрайните простори на американския запад. Нотките на черна кожа, кардамон и жасмин самбак се преплитат с пачули, бял мъх и кехлибар в дървесен ориенталски шедьовър с дълготрайно присъствие.', '150.0', '/images/images (1).jpg', 'Tom Ford', '75ml', 'EDP', 20, 'Unisex', 1, 0, '189.99', 'Връхни: Кардамон, Жасмин Самбак | Сърце: Черна кожа, Бял мъх | База: Кехлибар, Пачули, Дървесни нотки', 'Дървесен Ориенталски');
INSERT OR IGNORE INTO 'Products'(_rowid_, 'Id', 'Name', 'Description', 'Price', 'ImageUrl', 'Brand', 'Size', 'Concentration', 'StockQuantity', 'Category', 'IsBestseller', 'IsFeatured', 'OriginalPrice', 'Notes', 'FragranceFamily') VALUES (5, 'caa9cb34-1b7d-46f7-b33c-4664119dc844', 'Jean Paul Gaultier Le Male Elixir', 'Пламтящ и съблазнителен парфюмен еликсир, по-тъмна и богата итерация на иконичния Le Male. Лавандула и бензоин отварят с топлота, сърцето разкрива ванилия и боб тонка, а основата от мед и тютюн завършва опиянителното усещане в емблематичния златен флакон-торс.', '95.0', '/images/Gemini_Generated_Image_pmsttypmsttypmst.jpg', 'Jean Paul Gaultier', '100ml', 'Parfum', 8, 'Men', 1, 0, '329.99', 'Връхни: Лавандула, Бензоин | Сърце: Ванилия, Боб тонка | База: Мед, Тютюн, Мускус', 'Ориенталски Фужер');
INSERT OR IGNORE INTO 'Products'(_rowid_, 'Id', 'Name', 'Description', 'Price', 'ImageUrl', 'Brand', 'Size', 'Concentration', 'StockQuantity', 'Category', 'IsBestseller', 'IsFeatured', 'OriginalPrice', 'Notes', 'FragranceFamily') VALUES (6, 'f046be11-cb15-4253-9392-3eeadf1140bc', 'Creed Aventus', 'Сензационният и емблематичен аромат на Creed — ода на силата, успеха и победата. Незабравими нотки на бергамот, черен касис, сочен ананас и опушена бреза се разкриват над основа от дъбов мъх, пачули и мускус. Любимец на ценители по целия свят от 2010 година.', '320.0', '/images/Gemini_Generated_Image_8993a18993a18993.jpg', 'Creed', '100ml', 'EDP', 10, 'Luxury Fragrances', 1, 0, NULL, 'Връхни: Бергамот, Черен касис, Ябълка, Лимон, Розов пипер | Сърце: Ананас, Пачули, Мароканска жасмина, Бреза | База: Мускус, Дъбов мъх, Кедър, Амброксан', 'Плодов Шипър');
INSERT OR IGNORE INTO 'Products'(_rowid_, 'Id', 'Name', 'Description', 'Price', 'ImageUrl', 'Brand', 'Size', 'Concentration', 'StockQuantity', 'Category', 'IsBestseller', 'IsFeatured', 'OriginalPrice', 'Notes', 'FragranceFamily') VALUES (7, '973e1103-6b51-4167-a468-840d61563a1e', 'Creed Millésime Impérial', 'Златният стандарт на нишовата парфюмерия. Свеж, морски и цитрусов шедьовър, пренасящ сетивата край слънчевите брегове на Сицилия. Морска сол, бергамот, ирис и мандарина над основа от мускус, сандалово дърво и кехлибар.', '320.0', '/images/Gemini_Generated_Image_ewjzp6ewjzp6ewjz.jpg', 'Creed', '100ml', 'EDP', 8, 'Unisex', 0, 0, NULL, 'Връхни: Ирис, Лимон, Бергамот | Сърце: Морска сол, Морски акорд | База: Сицилиански мандарина, Мускус, Сандалово дърво, Кехлибар', 'Морски Цитрусов');
INSERT OR IGNORE INTO 'Products'(_rowid_, 'Id', 'Name', 'Description', 'Price', 'ImageUrl', 'Brand', 'Size', 'Concentration', 'StockQuantity', 'Category', 'IsBestseller', 'IsFeatured', 'OriginalPrice', 'Notes', 'FragranceFamily') VALUES (8, 'a79cdacd-5889-4fee-ba14-2a33dfa7411d', 'Creed Green Irish Tweed', 'Вечната елегантност на ирландската природа. Изтънчен и мъжествен аромат, съчетаващ свежестта на лимонова вербена и теменужкови листа с ирис, кадифена основа от сандалово дърво и сив кехлибар. Класика на Creed, обичана от поколения мъже с изтънчен вкус.', '320.0', '/images/Gemini_Generated_Image_utb5m6utb5m6utb5.jpg', 'Creed', '100ml', 'EDP', 12, 'Men', 1, 0, NULL, 'Връхни: Лимон, Лимонова вербена | Сърце: Ирис, Теменужкови листа | База: Сандалово дърво, Кехлибар', 'Дървесен Фужер');
INSERT OR IGNORE INTO 'AspNetUserRoles'(_rowid_, 'UserId', 'RoleId') VALUES (1, '702e4769-419b-4119-860a-bc1da6dbca50', '848e9c43-5558-47bd-8c45-ad082ac9af22');
INSERT OR IGNORE INTO 'Orders'(_rowid_, 'Id', 'OrderNumber', 'CustomerName', 'CustomerEmail', 'CustomerPhone', 'ShippingAddress', 'City', 'PostalCode', 'Notes', 'PaymentMethod', 'Subtotal', 'DiscountAmount', 'AppliedCouponCode', 'TotalAmount', 'OrderDate', 'Status') VALUES (1, '2563CF8B-74D5-4C57-93B1-E9FBF7A7DF27', 'GF-20261110-4109', 'ivaylo gerchev', 'gerchevvv12@gmail.com', '0882940251', 'makedoniq 68', 'Sofiq', '4000', NULL, 'Наложен платеж', '219.99', '21.999', 'GERCHEV10', '197.991', '2026-11-10 07:32:13.8951633', 'Confirmed');
INSERT OR IGNORE INTO 'OrderItems'(_rowid_, 'Id', 'OrderId', 'ProductId', 'ProductName', 'ProductBrand', 'ImageUrl', 'UnitPrice', 'Quantity') VALUES (1, 'B3260285-6225-4B38-9DA5-DF0B5D124096', '2563CF8B-74D5-4C57-93B1-E9FBF7A7DF27', '47C57D51-F940-48FE-BD37-6CC466B51433', 'Dior Sauvage Elixir', 'Dior', '/images/images.jpg', '219.99', 1);
DELETE FROM sqlite_sequence;
CREATE INDEX "IX_AspNetRoleClaims_RoleId" ON "AspNetRoleClaims" ("RoleId");
CREATE INDEX "IX_AspNetUserClaims_UserId" ON "AspNetUserClaims" ("UserId");
CREATE INDEX "IX_AspNetUserLogins_UserId" ON "AspNetUserLogins" ("UserId");
CREATE INDEX "IX_AspNetUserRoles_RoleId" ON "AspNetUserRoles" ("RoleId");
CREATE INDEX "EmailIndex" ON "AspNetUsers" ("NormalizedEmail");
CREATE INDEX "IX_OrderItems_OrderId"
                ON "OrderItems" ("OrderId");
CREATE INDEX "IX_ProductVariants_ProductId"
                ON "ProductVariants" ("ProductId");
PRAGMA writable_schema = off;
COMMIT;
