class CreateConversations < ActiveRecord::Migration[7.1]
  def change
    create_table :conversations do |t|
      t.integer :sender_id, null: false
      t.integer :receiver_id, null: false

      t.timestamps
    end

    add_index :conversations, [:sender_id, :receiver_id], unique: true
    add_index :conversations, [:receiver_id, :sender_id], unique: true
  end
end
