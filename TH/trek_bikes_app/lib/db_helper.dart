import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_common_ffi.dart';

class DbHelper {
  DbHelper._init();
  static DbHelper instance = DbHelper._init();
  Database? _database;

  Future<void> _createDb(Database db) async {
    await db.execute("""
      CREATE TABLE role(
        id INT NOT NULL PRIMARY KEY,
        name TEXT NOT NULL UNIQUE
      );
    """);

    await db.execute("""
      INSERT INTO role(id, name) VALUES
      (238742743, 'member'), (182734821, 'customer'), (234794872, 'admin');
    """);

    await db.execute("""
      CREATE TABLE member(
        id TEXT NOT NULL PRIMARY KEY,
        roleId INT NOT NULL REFERENCES role(id),
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        givenName TEXT NOT NULL,
        surname TEXT NOT NULL
      );
    """);

    await db.execute("""
      CREATE TABLE category(
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        title TEXT NOT NULL UNIQUE,
        description TEXT NOT NULL,
        icon TEXT NOT NULL
      );
    """);

    await db.execute("""
      INSERT INTO category (id, name, title, description, icon) VALUES
      (1, 'Road', 'Trek Road Bikes – Fast and Lightweight Road Bicycles', 'Explore Trek road bikes designed for speed, efficiency, and long-distance cycling. Find lightweight road bicycles for racing, fitness riding, commuting, and experienced cyclists looking for a smooth and fast ride.', 'road.png'),
      (2, 'City', 'Trek City Bikes – Comfortable Bikes for Urban Riding', 'Discover Trek city bikes built for comfortable and practical urban cycling. Perfect for commuting, everyday transportation, recreational rides, and getting around the city with a smooth and reliable bicycle.', 'city.png'),
      (3, 'Mountain', 'Trek Mountain Bikes – MTB Bikes for Trails and Off-Road Riding', 'Explore Trek mountain bikes designed for trail riding, off-road adventures, and challenging terrain. Choose a durable MTB with reliable handling and performance for mountain trails, gravel paths, and outdoor cycling.', 'mountain.png');
    """);

    await db.execute("""
      CREATE TABLE subCategory(
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        categoryId INTEGER NOT NULL REFERENCES category(id),
        name TEXT NOT NULL,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        imageUrl TEXT NOT NULL
      );
    """);

    await db.execute("""
      INSERT INTO subCategory (id, categoryId, name, title, description, imageUrl) VALUES
      (1, 1, 'Madone Carbon', 'Madone Road Bikes Explained: Fast & Lightweight', 'Ride faster with Trek Madone road bikes combining advanced aerodynamics, responsive handling and all-day comfort.', 'madone-carbon.png'),
      (2, 1, 'Domane Carbon', 'Domane Bikes Online | All Domane Models Collection', 'Browse Trek Domane road bikes with road-smoothing tech and endurance design. Explore models built for speed, comfort, and versatility.', 'domane-carbon.png'),
      (3, 1, 'Domane AL', 'Domane AL all-road aluminum bikes – Trek Bikes', 'Domane AL is a versatile and affordable road bike that’s made for long endurance rides, pacelines, and light gravel. See the bike online and in-store.', 'domane-al.png'),
      (4, 2, 'FX sport', 'FX Sport carbon fitness bike – Trek Bikes', 'FX Sport is a carbon fitness bike built for performance on or off the pavement. Ride with confidence on roads, unpaved trails, gravel, and more. Shop now.', 'trek-fx-sport.png'),
      (5, 2, 'FX', 'FX lightweight hybrid bike – Trek Bikes', 'FX is a lightweight hybrid bike made for riders who want one bike for fitness, commuting, and everyday speed. Shop now.', 'trek-fx.png'),
      (6, 3, 'Fuel', 'Shop Fuel – The adaptable trail bike', 'Want an adaptable trail MTB built for big climbs, fast descents, and everything in between? Fuel delivers three setups and endless ways to ride', 'fuel.png'),
      (7, 3, 'Fuel+', 'Shop Fuel+ - The adaptable mid-power trail e-MTB', 'Looking for a trail MTB with natural-feeling assist and a dialed fit for any ride style? Fuel+ delivers three setups and endless versatility.', 'fuel-plus.png'),
      (8, 3, 'Slash', 'Slash Bikes Online | Slash Enduro MTB for Long Travel', 'Ride Trek Slash, an enduro mountain bike built for aggressive descents and tough climbs. Fast, capable and ready for any trail.', 'slash.png'),
      (9, 3, 'Slash+', 'Lap it up with Trek’s lightweight enduro e-bike – Slash+', 'Chase down long days and extra laps on Slash+. Capable, quiet, and with tons of travel, it’s the lightweight enduro e-MTB ready for anything. Shop now!', 'slash-plus.png'),
      (10, 3, 'Rail+', 'Shop for Rail+ eMTB | Rail+ Electric Mountain Bike Collection', 'Browse Trek Rail+ electric mountain bikes. Full-powered enduro e-MTBs built for range, speed and control on rugged terrain.', 'rail-plus.png');
    """);

    await db.execute("""
      CREATE TABLE bike(
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        subCategoryId INTEGER NOT NULL REFERENCES subCategory(id),
        name TEXT NOT NULL,
        imageUrl TEXT NOT NULL,
        price REAL NOT NULL,
        description TEXT NOT NULL,
        frame TEXT,
        weight TEXT,
        drivetrain TEXT,
        wheels TEXT,
        fork TEXT,
        rearShock TEXT,
        tires TEXT,
        brakes TEXT
      );
    """);

    await db.execute("""
      INSERT INTO bike(id, subCategoryId, name, price, imageUrl, frame, weight, drivetrain, wheels, description) VALUES
      (5339362, 1, 'Madone SLR 9 AXS Gen 8', 13499.99, 'madone-slr-9-axs-gen-8.png',
       '900 Series OCLV Carbon', 'ML - 7.00 kg / 15.44 lbs',
       'SRAM RED AXS E1, 2x12, power meter', 'Bontrager Aeolus RSL 51, OCLV Carbon',
       'The Trek Madone SLR 9 AXS Gen 8 is a premium carbon road bike built for speed and high-performance riding. Featuring a 900 Series OCLV Carbon frame, SRAM RED AXS E1 2x12 drivetrain with power meter, and Bontrager Aeolus RSL 51 carbon wheels, it is designed for serious road cyclists and racing.'),
      (5339146, 1, 'Madone SLR 7 AXS Gen 8', 9499.99, 'madone-slr-7-axs-gen-8.png',
       '900 Series OCLV Carbon', 'ML - 7.22 kg / 15.92 lbs',
       'SRAM Force AXS E1, 2x12, power meter', 'Bontrager Aeolus Pro 51, OCLV Carbon',
       'The Trek Madone SLR 7 AXS Gen 8 is a high-performance carbon road bike featuring a 900 Series OCLV Carbon frame, SRAM Force AXS E1 2x12 electronic drivetrain with power meter, and Bontrager Aeolus Pro 51 carbon wheels. Ideal for fast road riding, training, and racing.'),
      (5344411, 1, 'Madone SLR 9 AXS 1x Gen 8', 12999.99, 'madone-slr-9-axs-1x-gen-8.png',
       '900 Series OCLV Carbon', 'ML - 6.40 kg / 14.11 lbs',
       'SRAM RED AXS E1, 1x12', 'Bontrager Aeolus RSL 37, OCLV Carbon',
       'The Trek Madone SLR 9 AXS 1x Gen 8 is an ultra-lightweight carbon road bike designed for speed and performance. It combines a 900 Series OCLV Carbon frame with a SRAM RED AXS E1 1x12 drivetrain and Bontrager Aeolus RSL 37 carbon wheels for fast and responsive road riding.'),
      (5339290, 1, 'Madone SLR 9 Gen 8', 12899.99, 'madone-slr-9-gen-8.png',
       '900 Series OCLV Carbon', 'ML - 7.05 kg / 15.55 lbs (with TLR sealant, no tubes, no bottles/cages)',
       'Shimano Dura-Ace Di2, 2x12', 'Bontrager Aeolus RSL 51, OCLV Carbon',
       'The Trek Madone SLR 9 Gen 8 is a premium racing road bike featuring a 900 Series OCLV Carbon frame, Shimano Dura-Ace Di2 2x12 electronic drivetrain, and Bontrager Aeolus RSL 51 carbon wheels. Built for cyclists seeking exceptional speed, precision, and high-end road performance.'),
      (5337861, 1, 'Madone SL 5 Gen 8', 2999.99, 'madone-sl-5-gen-8.png',
       '500 Series OCLV Carbon', 'ML - 8.64 kg / 19.05 lbs',
       'Shimano 105, 2x12', 'Bontrager Paradigm 23, alloy',
       'The Trek Madone SL 5 Gen 8 is a versatile carbon road bike featuring a 500 Series OCLV Carbon frame and Shimano 105 2x12 drivetrain. With a lightweight performance-focused design, it is an excellent choice for road cycling, training, fitness, and riders looking for a fast and reliable road bike.'),
      (5337997, 1, 'Madone SL 6 AXS Gen 8', 4999.99, 'madone-sl-6-axs-gen-8.png',
       '500 Series OCLV Carbon', 'ML - 8.11 kg / 17.88 lbs',
       'SRAM Rival AXS E1, 2x12', 'Bontrager Aeolus Elite 50, OCLV Carbon',
       'The Trek Madone SL 6 AXS Gen 8 is a high-performance carbon road bike equipped with a 500 Series OCLV Carbon frame, SRAM Rival AXS E1 2x12 electronic drivetrain, and Bontrager Aeolus Elite 50 carbon wheels. A great option for fast road riding and performance-focused cyclists.'),
      (5337943, 1, 'Madone SL 6 Gen 8', 5299.99, 'madone-sl-6-gen-8.png',
       '500 Series OCLV Carbon', 'ML - 8.16 kg / 17.99 lbs',
       'Shimano 105 Di2, 2x12', 'Bontrager Aeolus Elite 50, OCLV Carbon',
       'The Trek Madone SL 6 Gen 8 is a carbon road bike featuring a 500 Series OCLV Carbon frame, Shimano 105 Di2 2x12 electronic drivetrain, and Bontrager Aeolus Elite 50 carbon wheels. Designed for riders who want responsive handling, efficient performance, and modern electronic shifting.'),
      (5338023, 1, 'Madone SL 7 Gen 8', 5999.99, 'madone-sl-7-gen-8.png',
       '500 Series OCLV Carbon', 'ML - 7.87 kg / 17.36 lbs',
       'Shimano Ultegra Di2, 2x12', 'Bontrager Aeolus Pro 51, OCLV Carbon',
       'The Trek Madone SL 7 Gen 8 is a performance-focused carbon road bike with a 500 Series OCLV Carbon frame, Shimano Ultegra Di2 2x12 drivetrain, and Bontrager Aeolus Pro 51 carbon wheels. Built for cyclists who demand speed, responsive handling, and reliable performance on the road.'),
      (5339074, 1, 'Madone SLR 7 Gen 8', 8999.99, 'madone-slr-7-gen-8.png',
       '900 Series OCLV Carbon', 'ML - 7.52 kg / 16.58 lbs (with TLR sealant, no tubes, no bottles/cages)',
       'Shimano Ultegra Di2, 2x12', 'Bontrager Aeolus Pro 51, OCLV Carbon',
       'The Trek Madone SLR 7 Gen 8 is a premium carbon road bike featuring a 900 Series OCLV Carbon frame, Shimano Ultegra Di2 2x12 electronic drivetrain, and Bontrager Aeolus Pro 51 carbon wheels. Designed for high-speed road cycling, training, and competitive performance.'),
      (5352731, 2, 'Domane SLR 9 AXS No. 76 Gen 5', 14499.99, 'domane-slr-9-axs-no-76-gen-5.png',
       '900 Series OCLV Carbon', 'ML - 7.19 kg / 15.86 lbs (with tubes)',
       'SRAM RED AXS, 2x12, power meter', 'Bontrager Aeolus RSL 37, OCLV Carbon',
       'The Trek Domane SLR 9 AXS No. 76 Gen 5 is a premium endurance road bike built for long-distance performance and comfort. It features a 900 Series OCLV Carbon frame, SRAM RED AXS 2x12 drivetrain with power meter, and Bontrager Aeolus RSL 37 carbon wheels.'),
      (5350058, 2, 'Domane SLR 9 AXS Gen 5', 11499.99, 'domane-slr-9-axs-no-76-gen-5.png',
       '900 Series OCLV Carbon', 'ML - 7.29 kg / 16.08 lbs (with tubes)',
       'SRAM RED AXS, 2x12, power meter', 'Bontrager Aeolus RSL 51, OCLV Carbon',
       'The Trek Domane SLR 9 AXS Gen 5 is a premium endurance road bike with a 900 Series OCLV Carbon frame, SRAM RED AXS 2x12 drivetrain with power meter, and Bontrager Aeolus RSL 51 carbon wheels. Designed for long rides, endurance cycling, and riders seeking high-performance comfort.'),
      (5350527, 2, 'Domane SLR 9 AXS 1x Gen 5', 11499.99, 'domane-slr-9-axs-1x-gen-5.png',
       '900 Series OCLV Carbon', 'ML - 6.63 kg / 14.62 lbs (with tubes)',
       'SRAM RED AXS, 1x13, power meter', 'Bontrager Aeolus RSL 37, OCLV Carbon',
       'The Trek Domane SLR 9 AXS 1x Gen 5 is a lightweight premium endurance road bike featuring a 900 Series OCLV Carbon frame, SRAM RED AXS 1x13 drivetrain with power meter, and Bontrager Aeolus RSL 37 carbon wheels. Ideal for long-distance road cycling and performance-focused riders.'),
      (5349962, 2, 'Domane SLR 9 Gen 5', 10999.99, 'domane-slr-9-gen-5.png',
       '900 Series OCLV Carbon', 'ML - 7.34 kg / 16.19 lbs (with tubes)',
       'Shimano Dura-Ace Di2, 2x12', 'Bontrager Aeolus RSL 51, OCLV Carbon',
       'The Trek Domane SLR 9 Gen 5 is a premium endurance road bike equipped with a 900 Series OCLV Carbon frame, Shimano Dura-Ace Di2 2x12 drivetrain, and Bontrager Aeolus RSL 51 carbon wheels. Designed for long-distance rides, efficient performance, and demanding road cyclists.'),
      (5350776, 3, 'Domane AL 5 Gen 4', 1999.99, 'domane-al-5-gen-4.png',
       'Alpha 100 Aluminum', '56 - 9.80 kg / 21.61 lbs',
       'Shimano 105, 2x12', 'Bontrager Paradigm 23, alloy',
       'The Trek Domane AL 5 Gen 4 is an aluminum endurance road bike featuring an Alpha 100 Aluminum frame, Shimano 105 2x12 drivetrain, and Bontrager Paradigm 23 alloy wheels. A practical and versatile choice for road cycling, fitness, training, and long-distance rides.'),
      (5350575, 3, 'Domane AL 2 Gen 4', 1199.99, 'domane-al-2-gen-4.png',
       'Alpha 100 Aluminum', '56 - 10.35 kg / 22.82 lbs',
       'Shimano Claris, 2x8', 'Bontrager Paradigm 23, alloy',
       'The Trek Domane AL 2 Gen 4 is an accessible aluminum endurance road bike with an Alpha 100 Aluminum frame, Shimano Claris 2x8 drivetrain, and Bontrager Paradigm 23 alloy wheels. It is a practical choice for beginners, everyday road cycling, training, and longer rides.'),
      (5345591, 3, 'Domane AL 4 Gen 4', 1599.99, 'domane-al-4-gen-4.png',
       'Alpha 100 Aluminum', '56 - 10.10 kg / 22.27 lbs',
       'Shimano Tiagra, 2x11', 'Bontrager Paradigm 23, alloy',
       'The Trek Domane AL 4 Gen 4 is an aluminum endurance road bike featuring an Alpha 100 Aluminum frame, Shimano Tiagra 2x11 drivetrain, and Bontrager Paradigm 23 alloy wheels. Designed for road cycling, training, commuting, and comfortable long-distance rides.'),
      (5339884, 4, 'FX Sport AL 3', 999.99, 'fx-sport-al-3.png',
       'Alpha Gold Aluminum', 'M - 11.10 kg / 24.48 lbs',
       'Bontrager Girona Comp, 700x42mm', 'Bontrager Girona Comp, 700x42mm',
       'The Trek FX Sport AL 3 is a versatile aluminum fitness bike featuring an Alpha Gold Aluminum frame and 700x42mm Bontrager Girona Comp wheels. It is designed for fitness riding, commuting, everyday cycling, and riders looking for a comfortable and sporty bike.'),
      (5323697, 4, 'FX Sport SL 4', 1999.99, 'fx-sport-sl-4.png',
       '400 Series OCLV Carbon', 'M - 10.50 kg / 23.15 lbs',
       'Shimano CUES, 10-speed', 'Bontrager GR1 Expert, 700x40mm',
       'The Trek FX Sport SL 4 is a lightweight carbon fitness bike with a 400 Series OCLV Carbon frame, Shimano CUES 10-speed drivetrain, and Bontrager GR1 Expert 700x40mm wheels. Ideal for fitness training, commuting, everyday rides, and versatile road cycling.'),
      (5323991, 4, 'FX Sport SL 6', 3499.99, 'fx-sport-sl-6.png',
       '400 Series OCLV Carbon', 'M - 9.50 kg / 20.95 lbs',
       'SRAM Apex XPLR AXS, 12-speed', 'Bontrager Girona Pro, 700x42mm',
       'The Trek FX Sport SL 6 is a premium carbon fitness bike featuring a 400 Series OCLV Carbon frame, SRAM Apex XPLR AXS 12-speed drivetrain, and Bontrager Girona Pro 700x42mm wheels. A lightweight and versatile option for fitness, commuting, and long-distance cycling.'),
      (5348151, 4, 'FX Sport SL 6', 3499.99, 'fx-sport-sl-6.png',
       '400 Series OCLV Carbon', 'M - 9.80 kg / 21.61 lbs',
       'SRAM Apex XPLR AXS, 12-speed', 'Bontrager Girona Pro, 700x42mm',
       'The Trek FX Sport SL 6 is a high-performance carbon fitness bike equipped with a 400 Series OCLV Carbon frame, SRAM Apex XPLR AXS 12-speed drivetrain, and Bontrager Girona Pro 700x42mm wheels. Perfect for fitness riding, commuting, and versatile everyday cycling.'),
      (5348195, 4, 'FX Sport SL 5', 2299.99, 'fx-sport-sl-5.png',
       '400 Series OCLV Carbon', 'M - 10.60 kg / 23.37 lbs',
       'SRAM Apex, 11-speed', 'Bontrager GR1 Expert, 700x40mm',
       'The Trek FX Sport SL 5 is a carbon fitness bike featuring a 400 Series OCLV Carbon frame, SRAM Apex 11-speed drivetrain, and Bontrager GR1 Expert 700x40mm wheels. It offers a versatile setup for fitness training, commuting, everyday cycling, and recreational rides.'),
      (5348085, 4, 'FX Sport SL 4', 1999.99, 'fx-sport-sl-4-red.png',
       '400 Series OCLV Carbon', 'M - 10.90 kg / 24.04 lbs',
       'Shimano CUES, 10-speed', 'Bontrager GR1 Expert, 700x40mm',
       'The Trek FX Sport SL 4 is a carbon fitness bike built with a 400 Series OCLV Carbon frame, Shimano CUES 10-speed drivetrain, and Bontrager GR1 Expert 700x40mm wheels. Designed for fitness, commuting, everyday cycling, and riders who want a fast and versatile bike.');
    """);

    await db.execute("""
      INSERT INTO bike(id, subCategoryId, name, price, imageUrl, fork, brakes, weight, drivetrain, wheels, description) VALUES
      (5336620, 5, 'FX 1', 649.99, 'fx-1.png',
       'Rigid steel', 'Mechanical disc brakes', 'M - 13.00 kg / 28.67 lbs',
       'Shimano Acera, 8-speed', 'Bontrager 700x35mm',
       'The Trek FX 1 is a versatile hybrid fitness bike designed for everyday cycling, commuting, and recreational rides. Featuring a durable rigid steel fork, mechanical disc brakes, Shimano Acera 8-speed drivetrain, and Bontrager 700x35mm wheels, the FX 1 offers reliable performance and confident handling for daily rides.'),
      (5336668, 5, 'FX 2', 799.99, 'fx-2.png',
       'Rigid steel', 'Mechanical disc brakes', 'M - 12.10 kg / 26.68 lbs',
       'Shimano CUES, 9-speed', 'Bontrager 700x35mm',
       'The Trek FX 2 is a versatile hybrid fitness bike built for commuting, fitness, and everyday cycling. It features a rigid steel fork, mechanical disc brakes, Shimano CUES 9-speed drivetrain, and Bontrager 700x35mm wheels, providing a practical combination of comfort, control, and dependable performance.'),
      (5336698, 5, 'FX 2 Midstep', 799.99, 'fx-2-midstep.png',
       'Rigid alloy', 'Hydraulic disc brakes', 'M - 11.95 kg / 26.35 lbs',
       'Shimano CUES, 9-speed', 'Bontrager 700x35mm',
       'The Trek FX 2 Midstep is a versatile hybrid fitness bike with a convenient midstep design for easier mounting and everyday use. Equipped with a rigid alloy fork, hydraulic disc brakes, Shimano CUES 9-speed drivetrain, and Bontrager 700x35mm wheels, it is ideal for commuting, fitness rides, and recreational cycling.');
    """);

    await db.execute("""
      INSERT INTO bike(id, subCategoryId, name, price, imageUrl, frame, fork, rearShock, wheels, description) VALUES
      (5351707, 6, 'Fuel LX 9.8 Eagle 90 Gen 7', 6699.99, 'fuel-lx-9-9-x0-axs-gen-7.png',
       'OCLV Mountain Carbon', 'Rockshox ZEB Ultimate B1, 170mm', 'RockShox Vivid Ultimate D1', 'Bontrager Line Comp 30',
       'The Trek Fuel LX 9.8 Eagle 90 Gen 7 is a high-performance full-suspension mountain bike built for aggressive trail riding and demanding terrain. Featuring an OCLV Mountain Carbon frame, RockShox ZEB Ultimate 170mm fork, RockShox Vivid Ultimate rear shock, and Bontrager Line Comp 30 wheels, it delivers capable suspension and confident control on technical trails.'),
      (5351879, 6, 'Fuel MX 9.9 X0 AXS Gen 7', 8999.99, 'fuel-mx-9-9-x0-axs-gen-7.png',
       'OCLV Mountain Carbon', 'RockShox Vivid Ultimate D1', 'RockShox Vivid Ultimate D1', 'Bontrager Line Pro 30',
       'The Trek Fuel MX 9.9 X0 AXS Gen 7 is a premium full-suspension mountain bike designed for fast and technical trail riding. Built with an OCLV Mountain Carbon frame, RockShox Vivid Ultimate suspension, and Bontrager Line Pro 30 wheels, this high-end trail bike is ready for challenging terrain and demanding mountain adventures.'),
      (5333379, 6, 'Fuel EX 9.9 X0 AXS Gen 7', 8499.99, 'fuel-ex-9-9-x0-axs-gen-7.png',
       'OCLV Mountain Carbon, 145mm', 'Lyrik Ultimate, 150mm', 'RockShox Deluxe Ultimate RC2T', 'Bontrager Line Pro 30',
       'The Trek Fuel EX 9.9 X0 AXS Gen 7 is a premium full-suspension trail mountain bike featuring an OCLV Mountain Carbon frame with 145mm of travel. With a Lyrik Ultimate 150mm fork, RockShox Deluxe Ultimate RC2T rear shock, and Bontrager Line Pro 30 wheels, it is built for versatile trail riding, technical climbs, and fast descents.'),
      (5348980, 6, 'Fuel EX 9.9 X0 AXS Gen 7', 8499.99, 'fuel-ex-9-9-x0-axs-gen-7.png',
       'OCLV Mountain Carbon, 145mm', 'Fork RockShox Lyrik Ultimate, 150mm', 'RockShox Deluxe Ultimate RC2T', 'Bontrager Line Pro 30',
       'The Trek Fuel EX 9.9 X0 AXS Gen 7 is a high-end carbon trail bike designed for riders who want versatile full-suspension performance. Its OCLV Mountain Carbon frame, RockShox Lyrik Ultimate 150mm fork, Deluxe Ultimate RC2T rear shock, and Bontrager Line Pro 30 wheels provide a capable setup for technical trails and demanding off-road riding.'),
      (5341004, 7, 'Fuel+ LX 9.8 Eagle 90 Gen 2', 8699.97, 'fuel+-lx-9-8-eagle-90-gen-2.png',
       'OCLV Mountain Carbon, 160mm', 'Fox Factory 38, 170mm', 'shock Fox DHX2, coil', 'Bontrager Line Comp 30',
       'The Trek Fuel+ LX 9.8 Eagle 90 Gen 2 is a high-performance electric mountain bike designed for aggressive trail and enduro riding. It features an OCLV Mountain Carbon frame with 160mm of travel, a Fox Factory 38 170mm fork, Fox DHX2 coil shock, and Bontrager Line Comp 30 wheels for confident control on demanding terrain.'),
      (5340808, 7, 'Fuel+ LX 9.8 Eagle 90 Gen 2', 8199.97, 'fuel+-ex-9-8-eagle-90-gen-2.png',
       'OCLV Mountain Carbon, 145mm', 'RockShox Lyrik Ultimate, 150mm', 'RockShox Deluxe Ultimate RC2T', 'Bontrager Line Comp 30',
       'The Trek Fuel+ LX 9.8 Eagle 90 Gen 2 is a premium electric mountain bike with an OCLV Mountain Carbon frame and 145mm of suspension travel. Equipped with a RockShox Lyrik Ultimate 150mm fork, Deluxe Ultimate RC2T rear shock, and Bontrager Line Comp 30 wheels, it is built for versatile trail riding and technical off-road adventures.'),
      (5333332, 8, 'Slash 9.9 X0 AXS T-Type Gen 6', 7799.93, 'fuel+-ex-9-8-eagle-90-gen-2.png',
       'OCLV Mountain Carbon, 170mm', 'RockShox ZEB Ultimate, 170mm', 'RockShox Vivid Ultimate', 'Bontrager Line Comp 30',
       'The Trek Slash 9.9 X0 AXS T-Type Gen 6 is a premium enduro mountain bike built for aggressive riding and challenging downhill terrain. Its OCLV Mountain Carbon frame with 170mm travel, RockShox ZEB Ultimate 170mm fork, Vivid Ultimate rear shock, and Bontrager Line Comp 30 wheels provide a capable setup for technical trails and high-speed descents.'),
      (5333251, 8, 'Slash 9.8 XT Di2 Gen 6', 5999.93, 'slash-9-9-x0-axs-gen-6.png',
       'OCLV Mountain Carbon, 170mm', 'RockShox ZEB Select+, 170mm', 'RockShox Vivid Select+', 'Bontrager Line Comp 30',
       'The Trek Slash 9.8 XT Di2 Gen 6 is a carbon enduro mountain bike designed for aggressive trail riding and technical terrain. Featuring an OCLV Mountain Carbon frame with 170mm travel, RockShox ZEB Select+ fork, Vivid Select+ rear shock, and Bontrager Line Comp 30 wheels, it offers a balanced setup for demanding climbs and fast descents.'),
      (5337464, 9, 'Slash+ 9.7', 7999.93, 'slash+-9-7.png',
       'OCLV Mountain Carbon, 170mm', 'Fox Rhythm 38, 170mm', 'Fox Performance Float X', 'Bontrager Line Comp 30',
       'The Trek Slash+ 9.7 is a high-performance electric enduro mountain bike built for aggressive off-road riding. With an OCLV Mountain Carbon frame, 170mm of suspension travel, Fox Rhythm 38 fork, Fox Performance Float X rear shock, and Bontrager Line Comp 30 wheels, it is designed for technical trails, steep descents, and demanding mountain terrain.'),
      (5337753, 9, 'Slash+ 9.9', 10499.93, 'slash+-9-9.png',
       'OCLV Mountain Carbon, 170mm', 'RockShox ZEB Ultimate, 170mm', 'RockShox Vivid Ultimate', 'Bontrager Line Comp 30',
       'The Trek Slash+ 9.9 is a premium electric enduro mountain bike designed for serious trail and downhill performance. Its OCLV Mountain Carbon frame, RockShox ZEB Ultimate 170mm fork, Vivid Ultimate rear shock, and Bontrager Line Comp 30 wheels provide a high-performance suspension setup for aggressive and technical mountain riding.'),
      (5328981, 10, 'Rail+ 9.8 GX AXS T-Type Gen 5', 8499.93, 'rail+-9-8-gx-axs-gen-5.png',
       'OCLV Mountain Carbon, 160mm', 'For Performance Elite Float 38, 160mm', 'Fox Performance Elite Float X', 'Bontrager Line Comp 30',
       'The Trek Rail+ 9.8 GX AXS T-Type Gen 5 is a premium electric mountain bike designed for powerful trail and enduro riding. Featuring an OCLV Mountain Carbon frame with 160mm travel, Fox Performance Elite Float 38 fork, Float X rear shock, and Bontrager Line Comp 30 wheels, it is built for technical terrain and long mountain adventures.'),
      (5348379, 10, 'Rail+ 8 Gen 5', 5999.93, 'rail-8-gen-5.png',
       'Alpha Platinum Aluminum, 160mm', 'RockShox Lyrik, 160mm', 'RockShox Super Deluxe', 'Bontrager Line TLR 30',
       'The Trek Rail+ 8 Gen 5 is a versatile electric mountain bike with an Alpha Platinum Aluminum frame and 160mm of suspension travel. Equipped with a RockShox Lyrik 160mm fork, Super Deluxe rear shock, and Bontrager Line TLR 30 wheels, it is built for trail riding, technical climbs, and challenging off-road adventures.');
    """);
    await db.execute("""
    CREATE TABLE Cart(
      id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
      memberId TEXT NOT NULL REFERENCES member(id),
      bikeId INTEGER NOT NULL REFERENCES bike(id),
      quantity INTEGER NOT NULL 
    );""");
    await db.execute("""
    CREATE TABLE status(
      id INTEGER NOT NULL PRIMARY KEY ,
      name TEXT NOT NULL 
    );""");
    await db.execute("""
      INSERT INTO status (id, name) values
      (0, 'Cancel'), (1,'Waiting'), (2, 'Accepted'), (3, 'Shipping'), (4, 'Finished')
""");
    await db.execute("""
    CREATE TABLE invoice(
      id INTEGER NOT NULL PRIMARY KEY ,
      memberId TEXT NOT NULL REFERENCES member(id),
      statusId INTEGER NOT NULL REFERENCES status(id),
      invoiceDate TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
    );""");
    await db.execute("""
    CREATE TABLE invoiceDetails(
      invoiceId INTEGER NOT NULL REFERENCES invoice(id) ,
      bikeId INTEGER NOT NULL REFERENCES bike(id),
      quantity INT NOT NULL,
      price DOUBLE NOT NULL
    );""");
  }

  Future<Database> _initDb() async {
    String path = join(await getDatabasesPath(), "trekBikes.db");
    return await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, version) async => await _createDb(db),
    );
  }

  Future<Database> get database async {
    _database ??= await _initDb();
    return _database!;
  }
}
