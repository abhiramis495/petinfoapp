USE petdb;

CREATE TABLE if not exists breed_info (
    breed VARCHAR(50) NOT NULL,
    min_age INT NOT NULL,
    max_age INT NOT NULL,
    diet_plan TEXT,
    feeding_schedule TEXT,
    vaccinations TEXT,
    PRIMARY KEY (breed, min_age, max_age)
);

-- Example data for breed_info table - new comment:
INSERT INTO breed_info (breed, min_age, max_age, diet_plan, feeding_schedule, vaccinations) VALUES
-- 🐶 Dog Breeds
('Labrador', 0, 5, 'High protein diet', 'Twice a day', 'Parvovirus, Rabies, Distemper'),
('German Shepherd', 0, 5, 'Balanced diet with calcium', 'Twice a day', 'Parvovirus, Rabies, Distemper, Hepatitis'),
('Golden Retriever', 0, 5, 'Grain-free with fish oils', 'Twice a day', 'Parvovirus, Rabies, Influenza'),
('Beagle', 0, 5, 'Protein-rich diet with carbs', 'Twice a day', 'Rabies, Distemper, Hepatitis'),
('Pomeranian', 0, 5, 'Small portions high in protein', 'Thrice a day', 'Parvovirus, Rabies, Influenza'),

-- 🐱 Cat Breeds
('Persian Cat', 0, 5, 'High-protein soft food with taurine', 'Twice a day', 'Rabies, Feline Panleukopenia, Feline Herpesvirus'),
('Siamese Cat', 0, 5, 'Dry kibble with chicken and fish', 'Twice a day', 'Rabies, Feline Calicivirus'),
('Maine Coon', 0, 5, 'Protein-rich diet with omega-3', 'Twice a day', 'Rabies, Feline Leukemia Virus'),
('Bengal Cat', 0, 5, 'Grain-free diet with raw meat', 'Twice a day', 'Rabies, Feline Herpesvirus'),
('Ragdoll Cat', 0, 5, 'High-protein, low-carb diet', 'Twice a day', 'Rabies, Feline Calicivirus'),

-- 🐰 Rabbit Breeds
('Dutch Rabbit', 0, 5, 'Fresh hay, pellets, and vegetables', 'Twice a day', 'Myxomatosis, Rabbit Hemorrhagic Disease'),
('Lop Rabbit', 0, 5, 'Timothy hay, greens, and carrot treats', 'Twice a day', 'Myxomatosis, RHDV'),
('Angora Rabbit', 0, 5, 'High-fiber diet with fresh hay', 'Thrice a day', 'Myxomatosis, RHDV'),
('Rex Rabbit', 0, 5, 'Pellets and leafy vegetables', 'Twice a day', 'Myxomatosis, RHDV'),
('Lionhead Rabbit', 0, 5, 'Hay-based diet with apple treats', 'Twice a day', 'Myxomatosis, RHDV'),

-- 🐦 Bird Species
('Parrot', 0, 5, 'Mixed seeds, nuts, and fruits', 'Twice a day', 'Avian Polyomavirus, Pacheco’s Disease'),
('Cockatiel', 0, 5, 'Millet, fruits, and leafy greens', 'Twice a day', 'Avian Pox, Polyomavirus'),
('Lovebird', 0, 5, 'Seed mix, fresh fruit, and vegetables', 'Twice a day', 'Avian Influenza'),
('Budgerigar', 0, 5, 'Grain mix and leafy greens', 'Twice a day', 'Avian Polyomavirus'),
('Canary', 0, 5, 'Seeds and fruit-based diet', 'Twice a day', 'Avian Pox'),

-- 🐠 Fish Species
('Goldfish', 0, 5, 'Flake food with algae supplements', 'Twice a day', 'Ich (White Spot), Fin Rot'),
('Betta Fish', 0, 5, 'Protein pellets and live food', 'Once a day', 'Velvet Disease, Fin Rot'),
('Guppy', 0, 5, 'Flake food and live brine shrimp', 'Twice a day', 'Ich, Fin Rot'),
('Angelfish', 0, 5, 'Pellets with frozen worms', 'Twice a day', 'Hole-in-the-Head Disease'),
('Molly', 0, 5, 'Vegetable flakes and algae wafers', 'Twice a day', 'Ich, Fin Rot'),

-- 🐹 Hamster Breeds
('Syrian Hamster', 0, 5, 'Grains, seeds, and small fruits', 'Once a day', 'No vaccinations required'),
('Dwarf Hamster', 0, 5, 'Pellets, veggies, and fruits', 'Once a day', 'No vaccinations required'),
('Roborovski Hamster', 0, 5, 'Grain mix and vegetables', 'Once a day', 'No vaccinations required'),
('Chinese Hamster', 0, 5, 'Seeds, nuts, and apple pieces', 'Once a day', 'No vaccinations required'),
('Teddy Bear Hamster', 0, 5, 'Pellets and occasional fruit treats', 'Once a day', 'No vaccinations required');
select * from breed_info;
