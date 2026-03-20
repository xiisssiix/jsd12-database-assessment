-- Task 4: Supplier Dependency Check
-- The manager has just heard that 'Freshest Farm Produce' may be delayed on their next delivery.
-- Before deciding whether to source from an alternative supplier, they need to know exactly
-- which ingredients depend on that supplier, so they can assess the impact on the menu.
--
-- Hint: Write a query to find the names of all ingredients supplied by 'Freshest Farm Produce'.

-- Bonus: The dataset is identical in the MongoDB database, meaning the same business insight can be retrieved.
-- Write the equivalent query for MongoDB. See query_task4_bonus.mongodb.js

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
-- 
-- "โจทย์อยากรู้ว่า 'Freshest Farm Produce' ส่งวัตถุดิบอะไรให้ที่ร้านเราบ้าง 
-- ผมจึงต้องใช้ตารางของ Ingredients และตารางของ Suppliers มา join กัน เพื่อจะได้เห็นว่า Freshest Farm Produce ส่งวัตถุดิบอะไรให้บ้าง
-- โดยการ join จะใช้ supplier_id เป็นตัวเชื่อมระหว่างสองตารางนี้ครับ
-- และใช้ WHERE เพื่อเอาเฉพาะซัพพลายเออร์ที่ชื่อ Freshest Farm Produce เท่านั้นครับ"


SELECT Ingredients.name
FROM Ingredients
JOIN Suppliers ON Ingredients.supplier_id = Suppliers.supplier_id
WHERE Suppliers.name = 'Freshest Farm Produce';