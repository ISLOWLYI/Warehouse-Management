# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_05_20_141000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "product_logs", force: :cascade do |t|
    t.string "action", null: false
    t.datetime "created_at", null: false
    t.text "details"
    t.string "product_sku"
    t.string "sku"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.bigint "warehouse_id", null: false
    t.index ["action"], name: "index_product_logs_on_action"
    t.index ["created_at"], name: "index_product_logs_on_created_at"
    t.index ["product_sku"], name: "index_product_logs_on_product_sku"
    t.index ["user_id"], name: "index_product_logs_on_user_id"
    t.index ["warehouse_id"], name: "index_product_logs_on_warehouse_id"
  end

  create_table "products", primary_key: "sku", id: :string, force: :cascade do |t|
    t.string "category", null: false
    t.datetime "created_at", null: false
    t.string "location"
    t.string "name", null: false
    t.integer "quantity", default: 0, null: false
    t.integer "status", default: 0, null: false
    t.string "unit_of_measure", default: "шт", null: false
    t.datetime "updated_at", null: false
    t.bigint "warehouse_id", null: false
    t.index ["warehouse_id"], name: "index_products_on_warehouse_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "encrypted_password", default: "", null: false
    t.string "name"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "role", default: 1, null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "warehouse_users", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.string "invitation_token"
    t.integer "role", default: 1, null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.bigint "warehouse_id", null: false
    t.index ["invitation_token"], name: "index_warehouse_users_on_invitation_token", unique: true
    t.index ["user_id", "warehouse_id"], name: "index_warehouse_users_on_user_id_and_warehouse_id", unique: true
    t.index ["user_id"], name: "index_warehouse_users_on_user_id"
    t.index ["warehouse_id"], name: "index_warehouse_users_on_warehouse_id"
  end

  create_table "warehouses", force: :cascade do |t|
    t.string "address"
    t.decimal "area", precision: 10, scale: 2
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.string "owner_name", null: false
    t.integer "racks_count", default: 0, null: false
    t.datetime "updated_at", null: false
    t.integer "zones_count", default: 0, null: false
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "product_logs", "products", column: "product_sku", primary_key: "sku"
  add_foreign_key "product_logs", "users"
  add_foreign_key "product_logs", "warehouses"
  add_foreign_key "products", "warehouses"
  add_foreign_key "warehouse_users", "users"
  add_foreign_key "warehouse_users", "warehouses"
end
