class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :nama, null: false
      t.text :deskripsi, null: false
      t.timestamps
    end
  end
end
