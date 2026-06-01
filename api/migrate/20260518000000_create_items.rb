class CreateItems < ActiveRecord::Migration[8.0]
  def change
    create_table :items do |t|
      t.string :nombre, null: false
      t.timestamps
    end
  end
end
