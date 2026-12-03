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

ActiveRecord::Schema[8.1].define(version: 2026_12_03_090000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "questions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "title", null: false
    t.string "choice_a", null: false
    t.string "choice_b", null: false
    t.string "choice_c", null: false
    t.string "choice_d", null: false
    t.integer "correct_index", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "position", null: false
    t.index ["user_id"], name: "index_questions_on_user_id"
    t.check_constraint "correct_index >= 0 AND correct_index <= 3", name: "questions_correct_index_check"
  end

  create_table "quiz_sessions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "public_id", null: false
    t.string "title", null: false
    t.jsonb "quiz_snapshot", null: false
    t.string "status", default: "pending", null: false
    t.string "host_login_id", null: false
    t.text "host_password", null: false
    t.string "host_password_hash", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["public_id"], name: "index_quiz_sessions_on_public_id", unique: true
    t.index ["user_id"], name: "index_quiz_sessions_on_user_id"
    t.check_constraint "status::text = ANY (ARRAY['pending'::character varying, 'ready'::character varying, 'host_missing'::character varying]::text[])", name: "quiz_sessions_status_check"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", null: false
    t.string "password_digest", null: false
    t.string "role", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "sessions_valid_after"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.check_constraint "role::text = ANY (ARRAY['system_admin'::character varying::text, 'organizer'::character varying::text])", name: "users_role_check"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "questions", "users"
  add_foreign_key "quiz_sessions", "users"
end
