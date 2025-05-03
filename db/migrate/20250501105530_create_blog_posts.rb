class CreateBlogPosts < ActiveRecord::Migration[8.0]
  def change
    create_table :blog_posts do |t|
      t.references :user, null: false, foreign_key: true, index: true
      t.references :category, null: false, foreign_key: true, index: true
      t.string :title
      t.text :content
      t.integer :status, default: 0
      t.timestamps
    end
  end
end
