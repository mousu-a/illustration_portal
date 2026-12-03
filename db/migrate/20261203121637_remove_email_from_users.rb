class RemoveEmailFromUsers < ActiveRecord::Migration[8.1]
  def change
    remove_index :users, :email, unique: true
    remove_column :users, :email, :string
  end
end
