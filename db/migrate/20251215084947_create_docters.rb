class CreateDocters < ActiveRecord::Migration[8.1]
  def change
    create_table :docters do |t|
      t.string :name
      t.string :speciality

      t.timestamps
    end
  end
end
