class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :name
      t.string :email
      t.text :address
      t.string :status, default: "pending"
      t.string :stripe_payment_intent_id

      t.timestamps
    end
  end
end
