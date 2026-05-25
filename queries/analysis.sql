-- =========================================
-- SQL Sales Data Analysis Project
-- =========================================


-- =========================================
-- Ver las primeras 5 filas 
-- =========================================

SELECT *
FROM superstore
LIMIT 5;


-- =========================================
-- Ver solo Productos y ventas 
-- =========================================

SELECT "Product Name", Sales
FROM superstore
LIMIT 10;


-- =========================================
-- Agrupacion de Categorias y Suma de Ventas 
-- =========================================

SELECT "Product Name",
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY "Product Name"
ORDER BY Total_Sales DESC
LIMIT 10;


-- =========================================
-- Ventas por Categoria
-- =========================================

SELECT Category,
       SUM(Sales) AS Revenue
FROM superstore
GROUP BY Category
ORDER BY Revenue DESC;


-- =========================================
-- Mayores Ventas por Ciudad
-- =========================================

SELECT City,
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY City
ORDER BY Total_Sales DESC
LIMIT 10;


-- =========================================
-- Promedio de Ventas
-- =========================================

SELECT AVG(Sales) AS Average_Sales
FROM superstore;


-- =========================================
-- Total de Ordenes Por Region 
-- =========================================

SELECT Region,
       COUNT("Order ID") AS Total_Orders
FROM superstore
GROUP BY Region
ORDER BY Total_Orders DESC;


-- =========================================
-- Productos de maxima rentabilidad
-- =========================================

SELECT "Product Name",
       SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY "Product Name"
ORDER BY Total_Profit DESC
LIMIT 10;


-- =========================================
-- Productos con menor rentabilidad
-- =========================================

SELECT "Product Name",
       SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY "Product Name"
ORDER BY Total_Profit ASC
LIMIT 10;


-- =========================================
-- Ventas por modo de envío
-- =========================================

SELECT "Ship Mode",
       SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY "Ship Mode"
ORDER BY Total_Sales DESC;