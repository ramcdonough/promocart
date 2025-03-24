# PromoCart

Serves as an e-commerce software platform for businesses to manage their inventory and promotions for their products.

Tailwind CSS was used for quick front-end styling

Run `rails db:seed` to seed the data

## Models

### Item
- Can be sold by weight or quantity (`sold_by` field)
- Belongs to a Category and Brand
- Multiple items can be added to a cart

### Promotion
- Types:
  - Flat fee discount (e.g., $20 off an item)
  - Percentage discount (e.g., 10% off an item)
  - Buy X Get Y discount (e.g., Buy 1 get one free, buy 3 get 1 50% off)
  - Weight threshold discounts (e.g., buy more than 100 grams and get 50% off)
- Can apply to individual items or categories
- Has a start time and optional end time
- Only one promotion per item is applied (the one with the best discount)

### Cart
- Allows adding, removing, and updating items
- Automatically calculates the best possible price given valid promotions

