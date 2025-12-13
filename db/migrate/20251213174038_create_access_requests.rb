class CreateAccessRequests < ActiveRecord::Migration[8.0]
  def change
    create_table :access_requests do |t|
      t.string :name
      t.string :email
      t.text :purpose
      t.string :status

      t.timestamps
    end
  end
end
