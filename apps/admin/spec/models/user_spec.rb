require "rails_helper"

RSpec.describe User, type: :model do
  it "password なしでは保存できない" do
    user = User.new(email: "new@example.com", role: "organizer")

    expect(user.save).to be false
    expect(user.errors.of_kind?(:password, :blank)).to be true
  end

  it "email は必須で、大文字小文字と前後の空白を無視して一意" do
    create(:user, email: "organizer@example.com")
    expect(User.new(email: "", password: "password12345", role: "organizer")).not_to be_valid

    user = User.new(email: "  Organizer@Example.com ", password: "password12345", role: "organizer")
    expect(user).not_to be_valid
    expect(user.errors.of_kind?(:email, :taken)).to be true
  end

  it "role は system_admin か organizer だけ" do
    expect(create(:user, :system_admin)).to be_system_admin
    expect(create(:user)).to be_organizer
    expect(User.new(email: "x@example.com", password: "password12345", role: "guest")).not_to be_valid
    expect(User.new(email: "x@example.com", password: "password12345", role: nil)).not_to be_valid
  end

  it "パスワードは 12 文字以上（システム管理者も主催者も）" do
    %w[organizer system_admin].each do |role|
      short = User.new(email: "short@example.com", password: "a" * 11, role: role)
      expect(short).not_to be_valid, "#{role} の 11 文字は無効"
      expect(short.errors.of_kind?(:password, :too_short)).to be true

      expect(User.new(email: "ok@example.com", password: "a" * 12, role: role)).to be_valid, "#{role} の 12 文字は有効"
    end
  end

  it "パスワードを触らない更新は最小長の検証に引っかからない" do
    user = create(:user)
    user.update!(email: "renamed@example.com")

    expect(user.reload.email).to eq "renamed@example.com"
  end

  it "email を小文字にそろえて保存する" do
    user = User.create!(email: "  MiXed@Example.COM ", password: "password12345", role: "organizer")

    expect(user.reload.email).to eq "mixed@example.com"
  end

  it "パスワードは平文で保存されず、authenticate_by で照合できる" do
    user = create(:user)

    expect(user.password_digest).not_to eq "password12345"
    expect(User.authenticate_by(email: user.email, password: "password12345")).to eq user
    expect(User.authenticate_by(email: user.email, password: "wrong")).to be_nil
  end

  describe "#reorder_questions" do
    let(:user) { create(:user) }
    let(:ids) { create_list(:question, 4, user: user).map(&:id) }

    def current_ids = user.questions.reload.ids

    it "元の順番が今の順番と同じなら、新しい順番にする" do
      to = ids.values_at(3, 0, 2, 1)

      expect(user.reorder_questions(from: ids, to: to)).to be true
      expect(current_ids).to eq to
      expect(user.questions.map(&:position)).to eq [ 1, 2, 3, 4 ]
    end

    it "別の画面で並び替え済みなら、変えない" do
      moved = ids.reverse
      user.reorder_questions(from: ids, to: moved)

      expect(user.reorder_questions(from: ids, to: ids.rotate)).to be false
      expect(current_ids).to eq moved
    end

    it "別の画面で追加・削除済みなら、変えない" do
      before = ids
      added = create(:question, user: user)
      expect(user.reorder_questions(from: before, to: before.reverse)).to be false

      Question.find(before.first).destroy!
      expect(user.reorder_questions(from: before + [ added.id ], to: [ added.id ] + before)).to be false
      expect(current_ids).to eq before.drop(1) + [ added.id ]
    end

    it "他のユーザーの問題は並び替えられない" do
      others = create_list(:question, 2, user: create(:user))

      expect(user.reorder_questions(from: others.map(&:id), to: others.reverse.map(&:id))).to be false
      expect(others.first.user.questions.to_a).to eq others
    end
  end
end
