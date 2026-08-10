require "rails_helper"

RSpec.describe Task, type: :model do
  describe "validations" do
    it { is_expected.to validate_presence_of(:title) }
    it { is_expected.to validate_inclusion_of(:priority).in_array(Task::PRIORITIES).allow_blank }

    it "is valid without a description" do
      expect(build(:task, description: nil)).to be_valid
    end

    it "is valid without a due date" do
      expect(build(:task, due_date: nil)).to be_valid
    end

    it "is valid without a priority" do
      expect(build(:task, priority: nil)).to be_valid
    end
  end

  describe "associations" do
    it { is_expected.to belong_to(:category).optional }

    it "can belong to a category" do
      category = create(:category)
      task = create(:task, category: category)
      expect(task.category).to eq(category)
    end

    it "is valid without a category" do
      expect(build(:task, category: nil)).to be_valid
    end
  end

  describe "defaults" do
    it "defaults completed to false" do
      expect(create(:task).completed).to be(false)
    end
  end

  describe "#toggle_completion!" do
    it "flips completed from false to true" do
      task = create(:task, completed: false)
      task.toggle_completion!
      expect(task.reload.completed).to be(true)
    end

    it "flips completed from true to false" do
      task = create(:task, completed: true)
      task.toggle_completion!
      expect(task.reload.completed).to be(false)
    end
  end

  describe "scopes" do
    describe ".newest_first" do
      it "orders by creation date, newest first" do
        older = create(:task)
        newer = create(:task)
        expect(Task.newest_first.to_a).to eq([ newer, older ])
      end
    end

    describe ".by_priority" do
      it "filters by the given priority" do
        high = create(:task, priority: "high")
        low = create(:task, priority: "low")
        none = create(:task)
        expect(Task.by_priority("high")).to include(high)
        expect(Task.by_priority("high")).not_to include(low, none)
      end
    end

    describe ".by_category" do
      it "filters by the given category" do
        work = create(:category)
        personal = create(:category)
        work_task = create(:task, category: work)
        personal_task = create(:task, category: personal)
        expect(Task.by_category(work.id)).to include(work_task)
        expect(Task.by_category(work.id)).not_to include(personal_task)
      end
    end

    describe ".active" do
      it "returns only incomplete tasks" do
        active = create(:task, completed: false)
        done = create(:task, completed: true)
        expect(Task.active).to include(active)
        expect(Task.active).not_to include(done)
      end
    end

    describe ".completed_tasks" do
      it "returns only completed tasks" do
        active = create(:task, completed: false)
        done = create(:task, completed: true)
        expect(Task.completed_tasks).to include(done)
        expect(Task.completed_tasks).not_to include(active)
      end
    end

    describe ".by_due_date" do
      it "sorts by due date with nulls last" do
        later = create(:task, due_date: 1.week.from_now)
        earlier = create(:task, due_date: 1.day.from_now)
        create(:task, due_date: nil)
        sorted = Task.by_due_date.to_a
        expect(sorted.first).to eq(earlier)
        expect(sorted.second).to eq(later)
      end
    end

    describe ".by_priority_order" do
      it "sorts high, then medium, then low" do
        low = create(:task, priority: "low")
        high = create(:task, priority: "high")
        medium = create(:task, priority: "medium")
        sorted = Task.by_priority_order.to_a
        expect(sorted.first).to eq(high)
        expect(sorted.second).to eq(medium)
        expect(sorted.third).to eq(low)
      end
    end
  end
end
