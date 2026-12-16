class CreateGroups < ActiveRecord::Migration[7.1]
  def change
    create_table :groups do |t|
      t.string :invite_code, null: false

      t.timestamps
    end

    add_index :groups, :invite_code, unique: true
  end
end
