class CreateFollows < ActiveRecord::Migration[8.0]
  def change
    create_table :follows do |t|
      t.references :follower, null: false, foreign_key: { to_table: :users }, index: true
      t.references :followed, null: false, foreign_key: { to_table: :users }, index: true
      t.timestamps
    end
  end
end
