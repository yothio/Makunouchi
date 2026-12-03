class User < ApplicationRecord
  has_secure_password

  has_many :questions, -> { order(:position, :id) }, dependent: :destroy
  has_many :quiz_sessions, -> { order(:id) }, dependent: :destroy

  enum :role, { system_admin: "system_admin", organizer: "organizer" }, validate: true

  normalizes :email, with: ->(email) { email.strip.downcase }

  validates :email, presence: true, uniqueness: true
  # パスワードは最小 12 文字。更新で password を送らないときは検証しない。
  validates :password, length: { minimum: 12 }, allow_nil: true

  # from は並び替える直前に画面に出ていた順番。別の画面で質問が変わっていれば、並び替えずに false を返す。
  def reorder_questions(from:, to:)
    with_lock do
      matched = questions.ids == from
      Question.renumber(to) if matched
      matched
    end
  end
end
