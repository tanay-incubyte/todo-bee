require "rails_helper"

RSpec.describe Category, type: :model do
  describe "validations" do
    it { is_expected.to validate_presence_of(:name) }
  end

  describe "associations" do
    it { is_expected.to have_many(:tasks).dependent(:nullify) }

    it "nullifies its tasks' category when destroyed" do
      category = create(:category)
      task = create(:task, category: category)
      category.destroy
      expect(task.reload.category_id).to be_nil
    end
  end
end
