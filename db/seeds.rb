# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
PostEditor.destroy_all
Post.destroy_all
User.destroy_all

users = User.create!([
  { name: "Omar", email: "omar@test.com", address: "Damietta" },
  { name: "Ali", email: "ali@test.com", address: "Cairo" },
  { name: "Mona", email: "mona@test.com", address: "Alex" }
])

posts = Post.create!([
  { title: "Post 1", content: "Hello", user_id: users[0].id },
  { title: "Post 2", content: "Rails", user_id: users[1].id }
])

PostEditor.create!([
  { post: posts[0], user: users[1] },
  { post: posts[0], user: users[2] },
  { post: posts[1], user: users[0] }
])