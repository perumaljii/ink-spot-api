namespace :load_blog_category do
  desc "This task for load the category of blog"

  task load_category: :environment do
    puts "______________ task started_____________"
    categories = ["General", "Lifestyle", "Technology", "Health & Fitness", "Business", "Travel"]
    categories.each do |category|
      Category.create(name: category)
    end
    puts "________________ Task Completed _______________"
  end
  
end