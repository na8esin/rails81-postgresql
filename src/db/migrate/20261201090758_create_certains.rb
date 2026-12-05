class CreateCertains < ActiveRecord::Migration[8.1]
  def change
    create_table :certains do |t|
      t.bigint :some_id

      t.timestamps
    end
  end
end
