// Task 1: Budget Meal Deal
// The owner wants to introduce a budget-friendly meal deal promotion and needs to identify
// which menu items could be included. To qualify, an item must be priced under $10.00,
// so they can offer good value without cutting too deep into margins.
//
// Hint: Write a query to find all menu items in the menu_items collection that have a price less than 10.00.

// Bonus: The dataset is identical in the PostgreSQL database, meaning the same business insight can be retrieved.
// Write the equivalent query for PostgreSQL. See query_task1_bonus.sql

// ---------------------------------------------------------------
// Your thinking process (required)
// ---------------------------------------------------------------
// Before writing your query, explain in your own words how you
// interpreted the task, what data you need, which collection(s)
// are involved, and what MongoDB concepts you plan to use.
// Write in English or Thai. Do not skip this step.
//
// Your thinking:
//
// โจทย์ให้เราหาเมนูที่ราคาถูกกว่า 10 เหรียญ เพื่อทำโปรโมชั่น ข้อมูลที่ผมต้องการคือรายการอาหารทั้งหมดจากคอลเลกชัน menu_items
// เราจะใช้คำสั่ง find กับคอลเลกชัน menu_items เพื่อดูว่ามีรายการอาหารอะไรบ้าง โดยใช้เงื่อนไข $lt: 10.00 เพื่อกรองเอาเฉพาะรายการที่ราคาต่ำกว่า 10 เหรียญออกมาดู


db.menu_items.find({
  price: { $lt: 10.00 }
});