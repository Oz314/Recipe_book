-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Nov 04, 2024 at 08:32 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `project`
--

-- --------------------------------------------------------

--
-- Table structure for table `Ingredients`
--

CREATE TABLE `Ingredients` (
  `ingredient_id` int(11) NOT NULL,
  `ingredient_name` varchar(100) DEFAULT NULL,
  `recipe_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Ingredients`
--

INSERT INTO `Ingredients` (`ingredient_id`, `ingredient_name`, `recipe_id`) VALUES
(1, 'Spaghetti', 1),
(2, 'Eggs', 1),
(3, 'Pancetta', 1),
(4, 'Parmesan Cheese', 1),
(5, 'Romaine Lettuce', 2),
(6, 'Croutons', 2),
(7, 'Caesar Dressing', 2),
(8, 'Grilled Chicken Breast', 3),
(9, 'Mixed Greens', 3),
(10, 'Avocado', 3),
(11, 'Cherry Tomatoes', 3),
(12, 'Olive Oil', 3),
(13, 'Balsamic Vinegar', 3),
(14, 'Beef Sirloin', 4),
(15, 'Red Bell Pepper', 4),
(16, 'Onion', 4),
(17, 'Soy Sauce', 4),
(18, 'Sesame Oil', 4),
(19, 'Garlic', 4),
(20, 'Whole-Grain Bread', 5),
(21, 'Avocado', 5),
(22, 'Egg', 5),
(23, 'Chili Flakes', 5),
(24, 'Dark Chocolate', 6),
(25, 'Butter', 6),
(26, 'Eggs', 6),
(27, 'Sugar', 6),
(28, 'Flour', 6),
(29, 'Mango', 7),
(30, 'Yogurt', 7),
(31, 'Milk', 7),
(32, 'Honey', 7);

-- --------------------------------------------------------

--
-- Table structure for table `JoinTable`
--

CREATE TABLE `JoinTable` (
  `join_id` int(11) NOT NULL,
  `recipes_id` int(11) DEFAULT NULL,
  `ingredients_id` int(11) DEFAULT NULL,
  `quantity` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `JoinTable`
--

INSERT INTO `JoinTable` (`join_id`, `recipes_id`, `ingredients_id`, `quantity`) VALUES
(1, 1, 1, 200.00),
(2, 1, 2, 3.00),
(3, 1, 3, 100.00),
(4, 1, 4, 50.00),
(5, 2, 5, 150.00),
(6, 2, 6, 50.00),
(7, 2, 7, 30.00);

-- --------------------------------------------------------

--
-- Table structure for table `Quantity`
--

CREATE TABLE `Quantity` (
  `quantity_id` int(11) NOT NULL,
  `recipe_id` int(11) DEFAULT NULL,
  `ingredient_id` int(11) DEFAULT NULL,
  `ingredient_quantity` decimal(10,2) DEFAULT NULL,
  `ingredient_measurement` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Quantity`
--

INSERT INTO `Quantity` (`quantity_id`, `recipe_id`, `ingredient_id`, `ingredient_quantity`, `ingredient_measurement`) VALUES
(1, 1, 1, 200.00, 'grams'),
(2, 1, 2, 3.00, 'pieces'),
(3, 1, 3, 100.00, 'grams'),
(4, 1, 4, 50.00, 'grams'),
(5, 2, 5, 150.00, 'grams'),
(6, 2, 6, 50.00, 'grams'),
(7, 2, 7, 30.00, 'milliliters'),
(8, 3, 8, 1.00, 'breast'),
(9, 3, 9, 2.00, 'cups'),
(10, 3, 10, 1.00, 'whole'),
(11, 3, 11, 0.25, 'cup'),
(12, 3, 12, 2.00, 'tbsp'),
(13, 3, 13, 1.00, 'tbsp'),
(14, 4, 14, 300.00, 'grams'),
(15, 4, 15, 1.00, 'whole'),
(16, 4, 16, 1.00, 'whole'),
(17, 4, 17, 2.00, 'tbsp'),
(18, 4, 18, 1.00, 'tbsp'),
(19, 4, 19, 1.00, 'clove'),
(20, 5, 20, 1.00, 'slice'),
(21, 5, 21, 0.50, 'whole'),
(22, 5, 22, 1.00, 'whole'),
(23, 5, 23, 1.00, 'pinch'),
(24, 6, 24, 100.00, 'grams'),
(25, 6, 25, 100.00, 'grams'),
(26, 6, 26, 2.00, 'whole'),
(27, 6, 27, 50.00, 'grams'),
(28, 6, 28, 30.00, 'grams'),
(29, 7, 29, 1.00, 'whole'),
(30, 7, 30, 0.50, 'cup'),
(31, 7, 31, 0.50, 'cup'),
(32, 7, 32, 1.00, 'tbsp');

-- --------------------------------------------------------

--
-- Table structure for table `Recipe`
--

CREATE TABLE `Recipe` (
  `recipe_id` int(11) NOT NULL,
  `recipe_name` varchar(100) DEFAULT NULL,
  `recipe_description` text DEFAULT NULL,
  `course` varchar(50) DEFAULT NULL,
  `food_category` varchar(50) DEFAULT NULL,
  `cuisine` varchar(50) DEFAULT NULL,
  `prep_time` int(11) DEFAULT NULL,
  `cook_time` int(11) DEFAULT NULL,
  `cooker` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Recipe`
--

INSERT INTO `Recipe` (`recipe_id`, `recipe_name`, `recipe_description`, `course`, `food_category`, `cuisine`, `prep_time`, `cook_time`, `cooker`) VALUES
(1, 'Spaghetti Carbonara', 'A classic Italian pasta dish with eggs, cheese, pancetta, and pepper.', 'Main Course', 'Pasta', 'Italian', 15, 20, 'Soro'),
(2, 'Caesar Salad', 'A refreshing salad with romaine, croutons, and Caesar dressing.', 'Appetizer', 'Salad', 'American', 10, 5, 'Soro'),
(3, 'Grilled Chicken Salad', 'A light, refreshing salad with grilled chicken, mixed greens, avocado, and a tangy vinaigrette dressing.', 'Lunch', 'Salad', 'American', 15, 10, 'Soro'),
(4, 'Beef Stir-Fry', 'A quick stir-fry with tender beef slices, fresh vegetables, and a soy-based sauce served over rice.', 'Dinner', 'Stir-Fry', 'Asian', 15, 15, 'Soro'),
(5, 'Avocado Toast with Poached Egg', 'Simple yet nutritious toast topped with mashed avocado, a poached egg, and a sprinkle of chili flakes.', 'Breakfast', 'Toast', 'American', 10, 5, 'Soro'),
(6, 'Chocolate Lava Cake', 'A rich, molten-centered chocolate cake that\'s decadent and perfect for dessert.', 'Dessert', 'Cake', 'French', 15, 12, 'Soro'),
(7, 'Mango Smoothie', 'A refreshing and creamy mango smoothie perfect for breakfast or a snack.', 'Drinks', 'Smoothie', 'International', 5, 0, 'Soro');

-- --------------------------------------------------------

--
-- Table structure for table `Recipe_Steps`
--

CREATE TABLE `Recipe_Steps` (
  `step_id` int(11) NOT NULL,
  `step_description` text DEFAULT NULL,
  `recipe_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Recipe_Steps`
--

INSERT INTO `Recipe_Steps` (`step_id`, `step_description`, `recipe_id`) VALUES
(1, 'Boil water and cook spaghetti until al dente.', 1),
(2, 'In a bowl, beat eggs and mix in cheese.', 1),
(3, 'Fry pancetta until crispy.', 1),
(4, 'Combine spaghetti with pancetta, then mix in egg and cheese mixture.', 1),
(5, 'Toss romaine lettuce with Caesar dressing and add croutons.', 2),
(8, 'Grill the chicken breast until cooked through, then slice.', 3),
(9, 'Mix greens, avocado, and cherry tomatoes in a bowl.', 3),
(10, 'Whisk olive oil and balsamic vinegar for the dressing, and toss with the salad.', 3),
(11, 'Heat oil and stir-fry beef until browned, add vegetables and sauce, and cook until tender.', 4),
(12, 'Toast the bread, mash the avocado, and poach the egg. Assemble and season with chili flakes.', 5),
(13, 'Melt chocolate and butter, mix with eggs, sugar, and flour, and bake.', 6),
(14, 'Blend mango, yogurt, milk, and honey until smooth.', 7);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Ingredients`
--
ALTER TABLE `Ingredients`
  ADD PRIMARY KEY (`ingredient_id`),
  ADD KEY `recipe_id` (`recipe_id`);

--
-- Indexes for table `JoinTable`
--
ALTER TABLE `JoinTable`
  ADD PRIMARY KEY (`join_id`),
  ADD KEY `recipes_id` (`recipes_id`),
  ADD KEY `ingredients_id` (`ingredients_id`);

--
-- Indexes for table `Quantity`
--
ALTER TABLE `Quantity`
  ADD PRIMARY KEY (`quantity_id`),
  ADD KEY `recipe_id` (`recipe_id`),
  ADD KEY `ingredient_id` (`ingredient_id`);

--
-- Indexes for table `Recipe`
--
ALTER TABLE `Recipe`
  ADD PRIMARY KEY (`recipe_id`);

--
-- Indexes for table `Recipe_Steps`
--
ALTER TABLE `Recipe_Steps`
  ADD PRIMARY KEY (`step_id`),
  ADD KEY `recipe_id` (`recipe_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Ingredients`
--
ALTER TABLE `Ingredients`
  MODIFY `ingredient_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `JoinTable`
--
ALTER TABLE `JoinTable`
  MODIFY `join_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `Quantity`
--
ALTER TABLE `Quantity`
  MODIFY `quantity_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `Recipe`
--
ALTER TABLE `Recipe`
  MODIFY `recipe_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `Recipe_Steps`
--
ALTER TABLE `Recipe_Steps`
  MODIFY `step_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Ingredients`
--
ALTER TABLE `Ingredients`
  ADD CONSTRAINT `ingredients_ibfk_1` FOREIGN KEY (`recipe_id`) REFERENCES `Recipe` (`recipe_id`);

--
-- Constraints for table `JoinTable`
--
ALTER TABLE `JoinTable`
  ADD CONSTRAINT `jointable_ibfk_1` FOREIGN KEY (`recipes_id`) REFERENCES `Recipe` (`recipe_id`),
  ADD CONSTRAINT `jointable_ibfk_2` FOREIGN KEY (`ingredients_id`) REFERENCES `Ingredients` (`ingredient_id`);

--
-- Constraints for table `Quantity`
--
ALTER TABLE `Quantity`
  ADD CONSTRAINT `quantity_ibfk_1` FOREIGN KEY (`recipe_id`) REFERENCES `Recipe` (`recipe_id`),
  ADD CONSTRAINT `quantity_ibfk_2` FOREIGN KEY (`ingredient_id`) REFERENCES `Ingredients` (`ingredient_id`);

--
-- Constraints for table `Recipe_Steps`
--
ALTER TABLE `Recipe_Steps`
  ADD CONSTRAINT `recipe_steps_ibfk_1` FOREIGN KEY (`recipe_id`) REFERENCES `Recipe` (`recipe_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
