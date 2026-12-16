
projects = [
  {
    title: "OdinBook — Social Networking Platform",
    description: "A production-deployed social networking platform featuring secure authentication, personalized profiles, social feeds, friendships, notifications, and private image storage. Includes an isolated, read-only recruiter demo, 122 automated tests, sensitive URL logging protection, and a continuous integration and deployment pipeline.",
    technologies: [
      "Ruby",
      "Ruby on Rails",
      "PostgreSQL",
      "JavaScript",
      "Hotwire",
      "Active Storage",
      "Supabase",
      "CI/CD"
    ],
    github_url: "https://github.com/jameshsims91/odin-book",
    live_url: "https://odinbook.jameshsims.tech/",
    image_url: "/projects/odin-book.webp",
    featured: true,
    position: 1
  },
  {
    title: "Full-Stack Messaging App",
    description: "A full-stack messaging application built with Ruby on Rails and React. Features user authentication, customizable profiles, conversations, message history, and RESTful API communication.",
    technologies: [
      "Ruby",
      "Ruby on Rails",
      "React",
      "JavaScript",
      "PostgreSQL",
      "REST API"
    ],
    github_url: "https://github.com/jameshsims91/messaging-app",
    live_url: "https://messaging-app-kuax.onrender.com/",
    image_url: "/projects/messaging-app.webp",
    featured: true,
    position: 2
  },
  {
    title: "STACK / SUPPLY — Full-Stack E-Commerce Platform",
    description: "A full-stack e-commerce platform featuring a responsive product catalog, persistent shopping cart, secure Stripe Sandbox checkout, verified order processing, and recurring membership billing. Includes signed webhook processing, a customer billing portal, PostgreSQL persistence, and 1,306 passing automated tests.",
    technologies: [
      "React",
      "JavaScript",
      "Ruby",
      "Ruby on Rails",
      "PostgreSQL",
      "Stripe",
      "REST API",
      "Vitest",
      "Minitest",
      "CI/CD",
      "Render"
    ],
    github_url: "https://github.com/jameshsims91/shopping-cart",
    live_url: "https://shop.jameshsims.tech/",
    image_url: "/projects/shopping-cart.webp",
    featured: true,
    position: 3
  },
  {
    title: "Weather Dashboard",
    description: "A responsive weather dashboard with location search, current weather conditions, multi-day forecasts, weather icons, and external API integration using JavaScript and Webpack.",
    technologies: [
      "JavaScript",
      "HTML",
      "CSS",
      "Webpack",
      "REST API"
    ],
    github_url: "https://github.com/jameshsims91/weather-app",
    live_url: "https://jameshsims.me/weather-app/",
    image_url: "/projects/weather-app.webp",
    featured: true,
    position: 4
  }
]

projects.each do |attributes|
  project = if attributes[:github_url] == "https://github.com/jameshsims91/shopping-cart"
    Project.find_or_initialize_by(github_url: attributes[:github_url])
  else
    Project.find_or_initialize_by(title: attributes[:title])
  end

  project.assign_attributes(attributes)
  project.save!

  puts "Seeded: #{project.title}"
end

Project.where(title: "Photo Tagging Game").update_all(featured: false)

puts "Total projects: #{Project.count}"
puts "Featured projects: #{Project.featured.count}"
