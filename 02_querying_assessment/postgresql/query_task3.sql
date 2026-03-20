-- Task 3: Staff Performance Review
-- At the end of the month, the owner wants to reward the hardest-working cashiers.
-- To decide fairly, they want to see how many orders each staff member has processed,
-- with the busiest staff member appearing at the top of the list.
--
-- Hint: Write a query to find the total number of orders processed by each staff member.
-- The result should show the staff member's full name (concatenated) and their total order count,
-- ordered by the count in descending order.

-- Bonus: The dataset is identical in the MongoDB database, meaning the same business insight can be retrieved.
-- Write the equivalent query for MongoDB. See query_task3_bonus.mongodb.js

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
-- โจทย์ให้หาว่า พนง. คนไหนที่ทำงานหนักที่สุดมีใครบ้าง โจทย์ต้องการชื่อ นามสกุล แล้วก็จำนวน order ที่ทำได้ 
-- โดยเรียงจากมากไปน้อย จากที่ผมไปดูในตาราง staff ผมเห็นว่ามี staff_id ที่เป็น primary key สามารถเชื่อมกับตาราง 
-- orders ได้ และในตาราง orders มี staff_id เป็น foreign key ถ้าเราจะเอาข้อมูลจากทั้งสองตารางมาดู เราต้องใช้ join
-- เพื่อเชื่อมตารางทั้งสองเข้าด้วยกัน แล้วเราจะเห็นว่าใครทำ order ได้เท่าไหร่ จากนั้นเราจะใช้ desc เพื่อเรียงจำนวนออเดอร์จากมากไปน้อย

SELECT 
    Staff.first_name || ' ' || Staff.last_name AS full_name, 
    COUNT(Orders.order_id) AS total_orders
FROM Staff
JOIN Orders ON Staff.staff_id = Orders.staff_id
GROUP BY Staff.staff_id, Staff.first_name, Staff.last_name
ORDER BY total_orders DESC;