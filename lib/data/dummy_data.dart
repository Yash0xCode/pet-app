import '../models/product_model.dart';
import '../models/pet_model.dart';

const List<Map<String, String>> categories = [
  {
    "name": "Dog",
    "image": "https://images.unsplash.com/photo-1517849845537-4d257902454a"
  },
  {
    "name": "Cat",
    "image": "https://images.unsplash.com/photo-1518791841217-8f162f1e1131"
  },
  {
    "name": "Bird",
    "image": "https://images.unsplash.com/photo-1501706362039-c6e08c6a1b4f"
  },
  {
    "name": "Fish",
    "image": "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee"
  },
  {
    "name": "Rabbit",
    "image": "https://images.unsplash.com/photo-1452857297128-d9c29adba80b"
  },
  {
    "name": "Hamster",
    "image": "https://images.unsplash.com/photo-1555685812-4b943f1cb0eb"
  },
];

const List<Map<String, String>> trendingItems = [
  {
    "name": "Playful Toys",
    "image": "https://images.unsplash.com/photo-1548199973-03cce0bbc87b"
  },
  {
    "name": "Healthy Bowls",
    "image": "https://images.unsplash.com/photo-1494253109108-2e30c049369b"
  },
  {
    "name": "Cozy Beds",
    "image": "https://images.unsplash.com/photo-1517849845537-4d257902454a"
  },
];

const List<String> exploreFilters = [
  "All",
  "Dog",
  "Cat",
  "Bird",
  "Small Pets",
];

const List<Map<String, String>> exploreCategories = [
  {
    "name": "Dog Food",
    "image": "https://images.unsplash.com/photo-1583337130417-3346a1be7dee",
    "color": "E8F5F4"
  },
  {
    "name": "Dog Grooming",
    "image": "https://images.unsplash.com/photo-1517849845537-4d257902454a",
    "color": "F3E9FF"
  },
  {
    "name": "Dog Training",
    "image": "https://images.unsplash.com/photo-1517841905240-472988babdf9",
    "color": "FFF0E6"
  },
  {
    "name": "Dog Treatment",
    "image": "https://images.unsplash.com/photo-1558944351-83c3d1e9076a",
    "color": "EAF4FF"
  },
  {
    "name": "Cat Food",
    "image": "https://images.unsplash.com/photo-1592194996308-7b43878e84a6",
    "color": "FFF3F3"
  },
  {
    "name": "Cat Grooming",
    "image": "https://images.unsplash.com/photo-1518791841217-8f162f1e1131",
    "color": "F1F7FF"
  },
  {
    "name": "Bird Care",
    "image": "https://images.unsplash.com/photo-1501706362039-c6e08c6a1b4f",
    "color": "F7F3E8"
  },
  {
    "name": "Fish Care",
    "image": "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee",
    "color": "E8F3FF"
  },
  {
    "name": "Pet Toys",
    "image": "https://images.unsplash.com/photo-1548199973-03cce0bbc87b",
    "color": "FFF7E8"
  },
  {
    "name": "Pet Beds",
    "image": "https://images.unsplash.com/photo-1519681393784-d120267933ba",
    "color": "E9F5FF"
  },
];

final List<Product> dummyProducts = [
  Product(
    name: "Dog Food",
    image: "https://images.unsplash.com/photo-1583337130417-3346a1be7dee",
    price: "Rs 499",
    description: "Healthy and tasty food for your dog.",
  ),
  Product(
    name: "Cat Food",
    image: "https://images.unsplash.com/photo-1592194996308-7b43878e84a6",
    price: "Rs 399",
    description: "Nutritious meal for cats of all ages.",
  ),
  Product(
    name: "Bird Seeds",
    image: "https://images.unsplash.com/photo-1501706362039-c6e08c6a1b4f",
    price: "Rs 249",
    description: "Seed mix for healthy and active birds.",
  ),
  Product(
    name: "Fish Food",
    image: "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee",
    price: "Rs 199",
    description: "Nutritious food for vibrant fish.",
  ),
  Product(
    name: "Pet Toys",
    image: "https://images.unsplash.com/photo-1548199973-03cce0bbc87b",
    price: "Rs 299",
    description: "Fun toys for playful pets.",
  ),
  Product(
    name: "Pet Beds",
    image: "https://images.unsplash.com/photo-1519681393784-d120267933ba",
    price: "Rs 899",
    description: "Soft bed for comfortable sleep.",
  ),
  Product(
    name: "Grooming Kits",
    image: "https://images.unsplash.com/photo-1558944351-83c3d1e9076a",
    price: "Rs 599",
    description: "Basic grooming kit for home care.",
  ),
];

const List<Map<String, String>> serviceTabs = [
  {"title": "Grooming"},
  {"title": "Sitting"},
  {"title": "Training"},
  {"title": "Medical"},
  {"title": "Walking"},
  {"title": "Boarding"},
];

const List<Map<String, String>> serviceCards = [
  {
    "title": "Bathing & Drying",
    "image": "https://images.unsplash.com/photo-1517849845537-4d257902454a"
  },
  {
    "title": "Dog Sitting",
    "image": "https://images.unsplash.com/photo-1507146426996-ef05306b995a"
  },
  {
    "title": "Hair Styling",
    "image": "https://images.unsplash.com/photo-1517849845537-4d257902454a"
  },
  {
    "title": "Teeth Cleaning",
    "image": "https://images.unsplash.com/photo-1558944351-83c3d1e9076a"
  },
  {
    "title": "Nail Trimming",
    "image": "https://images.unsplash.com/photo-1517849845537-4d257902454a"
  },
  {
    "title": "Vaccination",
    "image": "https://images.unsplash.com/photo-1558944351-83c3d1e9076a"
  },
  {
    "title": "Flea Treatment",
    "image": "https://images.unsplash.com/photo-1558944351-83c3d1e9076a"
  },
  {
    "title": "Pet Boarding",
    "image": "https://images.unsplash.com/photo-1507146426996-ef05306b995a"
  },
  {
    "title": "Pet Training",
    "image": "https://images.unsplash.com/photo-1517841905240-472988babdf9"
  },
];

final List<Pet> myPets = [
  Pet(
    name: "Bruno",
    type: "Dog",
    image: "https://images.unsplash.com/photo-1517849845537-4d257902454a",
  ),
  Pet(
    name: "Kitty",
    type: "Cat",
    image: "https://images.unsplash.com/photo-1518791841217-8f162f1e1131",
  ),
  Pet(
    name: "Coco",
    type: "Bird",
    image: "https://images.unsplash.com/photo-1501706362039-c6e08c6a1b4f",
  ),
];

const List<Map<String, String>> teamMembers = [
  {
    "name": "Aarav Mehta",
    "role": "Trainer",
    "image": "https://images.unsplash.com/photo-1500648767791-00dcc994a43e"
  },
  {
    "name": "Nisha Patel",
    "role": "Groomer",
    "image": "https://images.unsplash.com/photo-1544723795-3fb6469f5b39"
  },
  {
    "name": "Rohit Shah",
    "role": "Vet Assistant",
    "image": "https://images.unsplash.com/photo-1524504388940-b1c1722653e1"
  },
  {
    "name": "Sara Khan",
    "role": "Trainer",
    "image": "https://images.unsplash.com/photo-1524504388940-b1c1722653e1"
  },
];

const List<Map<String, String>> helpSteps = [
  {
    "title": "Schedule consultation",
    "subtitle": "Pick a time and tell us about your pet."
  },
  {
    "title": "Expert visits home",
    "subtitle": "Our expert arrives with tools and care kit."
  },
  {
    "title": "Grooming & care",
    "subtitle": "Safe grooming and comfort for your pet."
  },
];
