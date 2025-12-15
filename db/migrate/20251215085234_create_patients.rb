class CreatePatients < ActiveRecord::Migration[8.1]
  def change
    create_table :patients do |t|
      t.string :name
      t.integer :age
      t.integer :mob_num
      t.belongs_to :docter, null: false, foreign_key: true

      t.timestamps
    end
  end
end
