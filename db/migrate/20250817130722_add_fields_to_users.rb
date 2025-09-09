class AddFieldsToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :username, :string, null: false
    add_index :users, :username, unique: true
    add_column :users, :invitation_token, :string
    add_index :users, :invitation_token, unique: true
    add_column :users, :avatar_url, :string
  end
end
