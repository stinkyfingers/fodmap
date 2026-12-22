# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
categories = [
  # FODMAPs
  {
    code: "fructans",
    name: "Oligosaccharides (Fructans)",
    fodmap_group: "oligosaccharides",
    description: "Found in wheat, rye, barley, garlic, onion, and some vegetables. Humans lack the enzymes to digest fructans, so they are fermented by gut bacteria."
  },
  {
    code: "gos",
    name: "Oligosaccharides (GOS)",
    fodmap_group: "oligosaccharides",
    description: "Galacto-oligosaccharides found primarily in legumes, beans, lentils, chickpeas, and some nuts. They are poorly absorbed and readily fermented by gut bacteria."
  },
  {
    code: "lactose",
    name: "Disaccharides (Lactose)",
    fodmap_group: "disaccharides",
    description: "Found in milk and dairy products. Lactose can cause symptoms when the small intestine produces insufficient lactase to digest it."
  },
  {
    code: "excess_fructose",
    name: "Monosaccharides (Excess Fructose)",
    fodmap_group: "monosaccharides",
    description: "Found in foods containing more fructose than glucose, including apples, pears, honey, and some fruit juices. Excess fructose can be poorly absorbed in the small intestine."
  },
  {
    code: "sorbitol",
    name: "Polyols (Sorbitol)",
    fodmap_group: "polyols",
    description: "Naturally present in fruits such as apples, pears, peaches, and stone fruits. Also used as a sugar substitute. Poorly absorbed and can draw water into the intestine."
  },
  {
    code: "mannitol",
    name: "Polyols (Mannitol)",
    fodmap_group: "polyols",
    description: "Found in mushrooms, cauliflower, sweet potatoes, and some other vegetables. Poorly absorbed and can contribute to intestinal water retention and fermentation."
  },

  # Other IBS triggers
  {
    code: "alcohol",
    name: "Alcohol",
    fodmap_group: nil,
    description: "Alcoholic beverages, including beer, wine, and spirits. Alcohol can affect intestinal motility, increase intestinal permeability, and irritate the gastrointestinal tract."
  },
  {
    code: "caffeine",
    name: "Caffeine",
    fodmap_group: nil,
    description: "Found in coffee, tea, energy drinks, chocolate, and some soft drinks. Caffeine can stimulate colonic contractions and increase bowel urgency."
  },
  {
    code: "high_fat",
    name: "High Fat",
    fodmap_group: nil,
    description: "Foods high in fat, including fried foods, fatty meats, butter, cream, and oils. High-fat meals can stimulate colonic contractions and exacerbate digestive symptoms in some people."
  },
  {
    code: "spicy",
    name: "Spicy Foods",
    fodmap_group: nil,
    description: "Foods containing capsaicin and other pungent compounds, particularly chili peppers and hot sauces. These compounds can stimulate gastrointestinal sensory receptors and increase pain, burning, and urgency."
  },
  {
    code: "carbonation",
    name: "Carbonation",
    fodmap_group: nil,
    description: "Carbonated beverages, including soda, sparkling water, and beer. Carbonation can increase belching, bloating, and perceived intestinal gas."
  },
  {
    code: "artificial_sweeteners",
    name: "Artificial Sweeteners",
    fodmap_group: nil,
    description: "Sugar substitutes such as sorbitol, mannitol, xylitol, and maltitol. Some are polyols classified as FODMAPs, while others can cause gastrointestinal symptoms through different mechanisms."
  },
  {
    code: "large_meals",
    name: "Large Meals",
    fodmap_group: nil,
    description: "Large meal portions that increase gastrointestinal workload and stimulate the gastrocolic reflex, potentially triggering intestinal contractions and urgency."
  },
  {
    code: "high_fiber",
    name: "High Fiber",
    fodmap_group: nil,
    description: "Foods particularly high in dietary fiber, especially insoluble fiber. Large quantities can increase intestinal transit, gas, bloating, and stool frequency in susceptible individuals."
  },
  {
    code: "processed_foods",
    name: "Processed Foods",
    fodmap_group: nil,
    description: "Highly processed foods containing combinations of additives, emulsifiers, preservatives, and other ingredients that may contribute to digestive symptoms in some individuals."
  },
  {
    code: "acidic_foods",
    name: "Acidic Foods",
    fodmap_group: nil,
    description: "Foods and beverages with high acidity, including citrus fruits, tomatoes, vinegar, and certain juices. These may aggravate upper gastrointestinal symptoms such as reflux or heartburn."
  },
  {
    code: "high_sugar",
    name: "High Sugar",
    fodmap_group: nil,
    description: "Foods and beverages containing high concentrations of simple sugars, including sweets, desserts, syrups, and sugary drinks. Large quantities may contribute to gastrointestinal symptoms through osmotic effects or incomplete absorption."
  },
  {
    code: "dairy_protein",
    name: "Dairy Proteins",
    fodmap_group: nil,
    description: "Milk proteins, including casein and whey. These are distinct from lactose and may be relevant when digestive symptoms occur after consuming lactose-free dairy products."
  },
  {
    code: "meal_timing",
    name: "Meal Timing",
    fodmap_group: nil,
    description: "The timing, frequency, and spacing of meals. Gastrointestinal motility and the gastrocolic reflex follow physiological rhythms, and symptoms may be influenced by meal timing independently of specific food ingredients."
  }
]

categories.each do |attributes|
  Category.find_or_create_by!(code: attributes[:code]) do |category|
    category.assign_attributes(attributes)
  end
end

ratings = [
  {
    value: 0,
    description: "Unknown"
  },
  {
    value: 1,
    description: "Safe"
  },
  {
    value: 2,
    description: "Low Risk"
  },
  {
    value: 3,
    description: "Moderate"
  },
  {
    value: 4,
    description: "High Risk"
  },
  {
    value: 5,
    description: "Severe Risk"
  }
]

ratings.each do |attributes|
  Rating.find_or_create_by!(value: attributes[:value]) do |rating|
    rating.assign_attributes(attributes)
  end
end


foods = JSON.parse(File.read(Rails.root.join('db', 'data', 'foods.json')))
foods.each do |attributes|
  rating = Rating.find_by!(value: attributes["rating_value"])
  categories = Category.where(code: attributes["category_codes"])
  Food.find_or_create_by!(name: attributes["name"].downcase) do |food|
    food.name = attributes["name"].downcase
    food.short_description = attributes["short_description"]
    food.long_description = attributes["long_description"]
    food.rating = rating
    food.categories = categories
  end
end
