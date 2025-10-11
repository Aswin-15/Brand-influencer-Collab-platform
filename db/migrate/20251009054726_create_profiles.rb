class CreateProfiles < ActiveRecord::Migration[8.0]
  def change
    create_table :profiles do |t|
      t.references :user, null: false, foreign_key: true
      t.text :bio
      t.string :profile_url
      t.integer :followers
      t.string :social_media

      t.timestamps
    end
  end
end
