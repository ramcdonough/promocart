# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Clean up existing data
puts "Cleaning database..."
CartItem.destroy_all
Cart.destroy_all
PromotionItem.destroy_all
Promotion.destroy_all
Item.destroy_all
Category.destroy_all
Brand.destroy_all

# Create Brands
puts "Creating brands..."
electronics_brands = [
  { name: 'Apple' },
  { name: 'Samsung' },
  { name: 'Sony' },
  { name: 'LG' }
]

food_brands = [
  { name: 'Organic Farms' },
  { name: 'Nature\'s Best' },
  { name: 'Wholesome Foods' }
]

clothing_brands = [
  { name: 'Nike' },
  { name: 'Adidas' },
  { name: 'Hanes' }
]

created_brands = {}

(electronics_brands + food_brands + clothing_brands).each do |brand_attrs|
  brand = Brand.create!(brand_attrs)
  created_brands[brand.name] = brand
  puts "Created brand: #{brand.name}"
end

# Create Categories
puts "Creating categories..."
categories = [
  { name: 'Electronics' },
  { name: 'Food' },
  { name: 'Clothing' }
]

created_categories = {}

categories.each do |category_attrs|
  category = Category.create!(category_attrs)
  created_categories[category.name] = category
  puts "Created category: #{category.name}"
end

# Create Items
puts "Creating items..."
items = [
  # Electronics
  {
    name: 'iPhone 15',
    price: 999.99,
    sold_by: 'quantity',
    brand: created_brands['Apple'],
    category: created_categories['Electronics']
  },
  {
    name: 'Samsung Galaxy S24',
    price: 899.99,
    sold_by: 'quantity',
    brand: created_brands['Samsung'],
    category: created_categories['Electronics']
  },
  {
    name: 'MacBook Pro',
    price: 1499.99,
    sold_by: 'quantity',
    brand: created_brands['Apple'],
    category: created_categories['Electronics']
  },
  {
    name: 'Sony XM4 Headphones',
    price: 349.99,
    sold_by: 'quantity',
    brand: created_brands['Sony'],
    category: created_categories['Electronics']
  },
  {
    name: 'LG Gram Laptop',
    price: 1299.99,
    sold_by: 'quantity',
    brand: created_brands['LG'],
    category: created_categories['Electronics']
  },
  {
    name: 'iPhone 14',
    price: 799.99,
    sold_by: 'quantity',
    brand: created_brands['Apple'],
    category: created_categories['Electronics']
  },
  {
    name: 'Samsung Galaxy Tab',
    price: 649.99,
    sold_by: 'quantity',
    brand: created_brands['Samsung'],
    category: created_categories['Electronics']
  },
  {
    name: 'AirPods Pro',
    price: 249.99,
    sold_by: 'quantity',
    brand: created_brands['Apple'],
    category: created_categories['Electronics']
  },
  {
    name: 'Sony Bravia TV',
    price: 899.99,
    sold_by: 'quantity',
    brand: created_brands['Sony'],
    category: created_categories['Electronics']
  },
  {
    name: 'LG Ultra Monitor',
    price: 499.99,
    sold_by: 'quantity',
    brand: created_brands['LG'],
    category: created_categories['Electronics']
  },
  
  # Food
  {
    name: 'Apples',
    price: 2.99,
    sold_by: 'weight',
    brand: created_brands['Organic Farms'],
    category: created_categories['Food']
  },
  {
    name: 'Bananas',
    price: 1.99,
    sold_by: 'weight',
    brand: created_brands['Organic Farms'],
    category: created_categories['Food']
  },
  {
    name: 'Strawberries',
    price: 4.99,
    sold_by: 'weight',
    brand: created_brands['Nature\'s Best'],
    category: created_categories['Food']
  },
  {
    name: 'Blueberries',
    price: 3.99,
    sold_by: 'weight',
    brand: created_brands['Nature\'s Best'],
    category: created_categories['Food']
  },
  {
    name: 'Milk',
    price: 3.99,
    sold_by: 'quantity',
    brand: created_brands['Wholesome Foods'],
    category: created_categories['Food']
  },
  {
    name: 'Cheddar Cheese',
    price: 5.99,
    sold_by: 'quantity',
    brand: created_brands['Wholesome Foods'],
    category: created_categories['Food']
  },
  
  # Clothing
  {
    name: 'Running Shoes',
    price: 89.99,
    sold_by: 'quantity',
    brand: created_brands['Nike'],
    category: created_categories['Clothing']
  },
  {
    name: 'Cotton T-Shirt',
    price: 19.99,
    sold_by: 'quantity',
    brand: created_brands['Hanes'],
    category: created_categories['Clothing']
  },
  {
    name: 'Running Shorts',
    price: 49.99,
    sold_by: 'quantity',
    brand: created_brands['Nike'],
    category: created_categories['Clothing']
  },
  {
    name: 'Striped Sweater',
    price: 29.99,
    sold_by: 'quantity',
    brand: created_brands['Hanes'],
    category: created_categories['Clothing']
  }
]

created_items = {}

items.each do |item_attrs|
  item = Item.create!(item_attrs)
  created_items[item.name] = item
  puts "Created item: #{item.name}"
end

# Create Promotions
puts "Creating promotions..."
promotions = [
  # Flat fee discounts
  {
    name: '$100 off iPhones',
    discount_type: 'flat_fee',
    discount_value: 100,
    start_time: 1.day.ago,
    end_time: 30.days.from_now
  },
  {
    name: '$50 off Samsung Products',
    discount_type: 'flat_fee',
    discount_value: 50,
    start_time: 5.days.ago,
    end_time: 45.days.from_now
  },
  
  # Percentage discounts
  {
    name: '10% off all Electronics',
    discount_type: 'percentage',
    discount_value: 10,
    start_time: 10.days.ago,
    end_time: 20.days.from_now
  },
  {
    name: '15% off all Clothing',
    discount_type: 'percentage',
    discount_value: 15,
    start_time: 7.days.ago,
    end_time: 14.days.from_now
  },
  
  # Buy X Get Y discounts
  {
    name: 'Buy 1 Get 1 50% off Headphones',
    discount_type: 'buy_x_get_y',
    discount_value: 50,
    buy_x_quantity: 1,
    get_y_quantity: 1,
    start_time: 2.days.from_now, # Future promotion that hasn't started yet
    end_time: 60.days.from_now
  },
  {
    name: 'Buy 2 Get 1 Free on Apple Products',
    discount_type: 'buy_x_get_y',
    discount_value: 100,
    buy_x_quantity: 2,
    get_y_quantity: 1,
    start_time: 7.days.ago,
    end_time: 14.days.from_now
  },
  
  # Weight threshold discounts
  {
    name: '30% off when you buy more than 5 lbs of food',
    discount_type: 'weight_threshold',
    discount_value: 30,
    weight_threshold: 5,
    start_time: 15.days.ago,
    end_time: nil # Ongoing promotion with no end date
  },
  {
    name: '20% off when you buy more than 3 lbs of fruit',
    discount_type: 'weight_threshold',
    discount_value: 20,
    weight_threshold: 3,
    start_time: 60.days.ago,
    end_time: 10.days.ago # Another expired promotion
  }
]

created_promotions = []

promotions.each do |promotion_attrs|
  promotion = Promotion.create!(promotion_attrs)
  created_promotions << promotion
  puts "Created promotion: #{promotion.name}"
end

# Link promotions to items/categories
puts "Creating promotion associations..."

# $100 off iPhones (direct item promotion)
PromotionItem.create!(
  promotion: created_promotions[0],
  promotable: created_items['iPhone 15']
)
PromotionItem.create!(
  promotion: created_promotions[0],
  promotable: created_items['iPhone 14']
)

# $50 off Samsung Products
PromotionItem.create!(
  promotion: created_promotions[1],
  promotable: created_items['Samsung Galaxy S24']
)

PromotionItem.create!(
  promotion: created_promotions[1],
  promotable: created_items['Samsung Galaxy Tab']
)

# 10% off all Electronics (category promotion)
PromotionItem.create!(
  promotion: created_promotions[2],
  promotable: created_categories['Electronics']
)

# 15% off all Clothing (category promotion)
PromotionItem.create!(
  promotion: created_promotions[3],
  promotable: created_categories['Clothing']
)

# Buy 1 Get 1 50% off Headphones (direct item promotion)
PromotionItem.create!(
  promotion: created_promotions[4],
  promotable: created_items['Sony XM4 Headphones']
)

# Buy 2 Get 1 Free on Apple Products (item-based)
PromotionItem.create!(
  promotion: created_promotions[5],
  promotable: created_items['iPhone 15']
)

PromotionItem.create!(
  promotion: created_promotions[5],
  promotable: created_items['iPhone 14']
)

PromotionItem.create!(
  promotion: created_promotions[5],
  promotable: created_items['MacBook Pro']
)

PromotionItem.create!(
  promotion: created_promotions[5],
  promotable: created_items['AirPods Pro']
)

# 30% off 5+ weight lbs of food (category promotion)
PromotionItem.create!(
  promotion: created_promotions[6],
  promotable: created_categories['Food']
)

# 20% off 3+ weight lbs  fruit (specific food items)
PromotionItem.create!(
  promotion: created_promotions[7],
  promotable: created_items['Apples']
)

PromotionItem.create!(
  promotion: created_promotions[7],
  promotable: created_items['Strawberries']
)

PromotionItem.create!(
  promotion: created_promotions[7],
  promotable: created_items['Bananas']
)

PromotionItem.create!(
  promotion: created_promotions[7],
  promotable: created_items['Blueberries']
)

puts "Seeding complete"
