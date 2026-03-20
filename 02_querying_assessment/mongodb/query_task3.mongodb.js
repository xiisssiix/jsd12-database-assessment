// Task 3: Stock Replenishment Check
// Before placing the weekly supply order, the manager wants to avoid over-ordering ingredients
// that are already well-stocked. They need a list of every ingredient with a stock level
// of 100 or more so those can be deprioritised in this week's order.
//
// Hint: Write a query to find all ingredients in the ingredients collection that have a stock_level of 100.00 or more.

// Bonus: The dataset is identical in the PostgreSQL database, meaning the same business insight can be retrieved.
// Write the equivalent query for PostgreSQL. See query_task3_bonus.sql

// ---------------------------------------------------------------
// Your thinking process (required)
// ---------------------------------------------------------------
// Before writing your query, explain in your own words how you
// interpreted the task, what data you need, which collection(s)
// are involved, and what MongoDB concepts you plan to use.
// Write in English or Thai. Do not skip this step.
//
// Your thinking:

// โจทย์ต้องการรายชื่อวัตถุดิบที่มีของเหลือในสต็อกตั้งแต่ 100 ชิ้นขึ้นไป
// stock level จะอยู่ในคอลเลกชัน ingredients
// เราต้องใช้คำสั่ง find กับคอลเลกชั่น ingredients เพื่อดูสต็อคสินค้า
// แล้วก็ใช้ $gte เพื่อให้แสดงผลแค่เฉพาะวัตถุดิบที่มีมากกว่า 100 ชิ้นขึ้นไป

db.ingredients.find({
  stock_level: { $gte: 100.00 }
});