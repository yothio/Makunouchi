class AddPositionToQuestions < ActiveRecord::Migration[8.1]
  def up
    add_column :questions, :position, :integer
    execute <<~SQL
      UPDATE questions
      SET position = numbered.position
      FROM (SELECT id, ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY id) AS position FROM questions) AS numbered
      WHERE questions.id = numbered.id
    SQL
    change_column_null :questions, :position, false
  end

  def down
    remove_column :questions, :position
  end
end
