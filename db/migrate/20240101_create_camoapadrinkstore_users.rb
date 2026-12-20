class CreateCamoapadrinkstoreUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :email,              null: false, default: ""
      t.string :encrypted_password, null: false, default: ""
      t.string   :reset_password_token
      t.datetime :reset_password_sent_at
      t.boolean  :remember_me,              default: false
      t.datetime :remember_created_at
      t.string :name
      t.timestamps null: false
    end
    add_index :users, :email, unique: true
  end
end