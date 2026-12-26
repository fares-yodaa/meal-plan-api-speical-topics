CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  role VARCHAR(20) NOT NULL DEFAULT 'shopper' CHECK (role IN ('shopper', 'admin')),
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE recipes (
  id SERIAL PRIMARY KEY,
  title VARCHAR(150) NOT NULL,
  description TEXT NOT NULL DEFAULT '',
  category VARCHAR(80) NOT NULL DEFAULT '',
  image_url TEXT NOT NULL DEFAULT '',
  cost_per_serving NUMERIC(10, 2) NOT NULL CHECK (cost_per_serving >= 0),
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE meal_plans (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name VARCHAR(150) NOT NULL,
  budget NUMERIC(10, 2) NOT NULL CHECK (budget > 0),
  people INTEGER NOT NULL CHECK (people > 0),
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE plan_meals (
  id SERIAL PRIMARY KEY,
  plan_id INTEGER NOT NULL REFERENCES meal_plans(id) ON DELETE CASCADE,
  recipe_id INTEGER NOT NULL REFERENCES recipes(id) ON DELETE RESTRICT,
  day_of_week VARCHAR(20) NOT NULL CHECK (day_of_week IN ('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday')),
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

INSERT INTO recipes (title, description, category, image_url, cost_per_serving) VALUES
('Mansaf', 'Jordanian lamb cooked in fermented dried yogurt and served over rice with shrak bread.', 'Jordanian', '', 4.50),
('Maqluba', 'Upside-down rice layered with chicken, eggplant, and fried vegetables.', 'Jordanian', '', 3.25),
('Mujadara', 'Lentils and rice topped with caramelized onions, a simple everyday plate.', 'Jordanian', '', 1.25),
('Falafel Plate', 'Crisp falafel with tahini, pickles, tomatoes, and warm pita.', 'Street Food', '', 1.75),
('Hummus & Pita', 'Creamy chickpea hummus with olive oil, paprika, and fresh pita.', 'Mezze', '', 1.50),
('Chicken Shawarma Wrap', 'Marinated chicken shawarma wrapped with garlic sauce, pickles, and fries.', 'Street Food', '', 2.00),
('Lentil Soup', 'Hearty red lentil soup with cumin, lemon, and a drizzle of olive oil.', 'Soup', '', 1.40),
('Fattoush Salad', 'Crisp greens, tomatoes, cucumber, radish, and toasted pita with sumac dressing.', 'Salad', '', 1.80),
('Shish Tawook', 'Grilled chicken skewers marinated in yogurt, garlic, and lemon.', 'Grill', '', 3.75),
('Kofta Bil Tahini', 'Baked kofta in tahini sauce with potatoes and toasted pine nuts.', 'Jordanian', '', 4.00),
('Musakhan', 'Roasted chicken on taboon bread with sumac onions and olive oil.', 'Jordanian', '', 4.25),
('Shakshuka', 'Eggs poached in a spiced tomato and pepper sauce, served with bread.', 'Breakfast', '', 2.25),
('Pasta Marinara', 'Spaghetti tossed in a simple tomato, garlic, and basil sauce.', 'Pasta', '', 2.50),
('Grilled Chicken & Rice', 'Grilled chicken breast with seasoned rice and a side of vegetables.', 'Grill', '', 3.50),
('Vegetable Stir Fry', 'Mixed vegetables stir-fried with garlic, soy, and a light sesame finish.', 'Vegetarian', '', 2.40);
