require "rails_helper"

RSpec.describe "Tasks", type: :request do
  let!(:task) { create(:task, title: "Existing task", description: "Some details", due_date: "2026-03-01") }

  describe "GET /tasks" do
    it "returns success" do
      get tasks_path
      expect(response).to have_http_status(:success)
    end

    it "filters by priority" do
      create(:task, title: "High priority", priority: "high")
      create(:task, title: "Low priority", priority: "low")

      get tasks_path, params: { priority: "high" }

      expect(response).to have_http_status(:success)
      expect(response.body).to include("High priority")
      expect(response.body).not_to include("Low priority")
    end

    it "filters by category" do
      work = create(:category, name: "Work")
      personal = create(:category, name: "Personal")
      create(:task, title: "Work task", category: work)
      create(:task, title: "Personal task", category: personal)

      get tasks_path, params: { category: work.id }

      expect(response).to have_http_status(:success)
      expect(response.body).to include("Work task")
      expect(response.body).not_to include("Personal task")
    end

    it "returns only active tasks when status is active" do
      create(:task, title: "Active task", completed: false)
      create(:task, title: "Completed task", completed: true)

      get tasks_path, params: { status: "active" }

      expect(response.body).to include("Active task")
      expect(response.body).not_to include("Completed task")
    end

    it "returns only completed tasks when status is completed" do
      create(:task, title: "Active task", completed: false)
      create(:task, title: "Completed task", completed: true)

      get tasks_path, params: { status: "completed" }

      expect(response.body).to include("Completed task")
      expect(response.body).not_to include("Active task")
    end

    it "sorts by due date" do
      create(:task, title: "Later task", due_date: 1.week.from_now)
      create(:task, title: "Earlier task", due_date: 1.day.from_now)

      get tasks_path, params: { sort: "due_date" }

      expect(response.body.index("Earlier task")).to be < response.body.index("Later task")
    end

    it "sorts by priority" do
      create(:task, title: "Low task", priority: "low")
      create(:task, title: "High task", priority: "high")

      get tasks_path, params: { sort: "priority" }

      expect(response.body.index("High task")).to be < response.body.index("Low task")
    end
  end

  describe "GET /tasks/:id" do
    it "returns success" do
      get task_path(task)
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /tasks/new" do
    it "returns success" do
      get new_task_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /tasks" do
    it "creates a task and redirects" do
      expect do
        post tasks_path, params: { task: { title: "New task", description: "Details", due_date: "2026-04-01" } }
      end.to change(Task, :count).by(1)

      expect(response).to redirect_to(tasks_path)
    end

    it "renders unprocessable entity with a blank title" do
      expect do
        post tasks_path, params: { task: { title: "", description: "Details" } }
      end.not_to change(Task, :count)

      expect(response).to have_http_status(:unprocessable_entity)
    end

    it "creates a task with a priority" do
      post tasks_path, params: { task: { title: "Important task", priority: "high" } }

      expect(response).to redirect_to(tasks_path)
      expect(Task.last.priority).to eq("high")
    end

    it "creates a task with a category" do
      category = create(:category, name: "Work")

      post tasks_path, params: { task: { title: "Work task", category_id: category.id } }

      expect(response).to redirect_to(tasks_path)
      expect(Task.last.category).to eq(category)
    end
  end

  describe "GET /tasks/:id/edit" do
    it "returns success" do
      get edit_task_path(task)
      expect(response).to have_http_status(:success)
    end
  end

  describe "PATCH /tasks/:id" do
    it "updates the task and redirects" do
      patch task_path(task), params: { task: { title: "Updated title" } }

      expect(response).to redirect_to(task_path(task))
      expect(task.reload.title).to eq("Updated title")
    end

    it "renders unprocessable entity with a blank title" do
      patch task_path(task), params: { task: { title: "" } }

      expect(response).to have_http_status(:unprocessable_entity)
    end

    it "preserves completed status on update" do
      task.update!(completed: true)

      patch task_path(task), params: { task: { title: "New title" } }
      task.reload

      expect(task.completed).to be(true)
      expect(task.title).to eq("New title")
    end
  end

  describe "PATCH /tasks/:id/toggle_complete" do
    it "marks an incomplete task as completed" do
      expect(task.completed).to be(false)

      patch toggle_complete_task_path(task)

      expect(response).to redirect_to(tasks_path)
      expect(task.reload.completed).to be(true)
    end

    it "marks a completed task as incomplete" do
      task.update!(completed: true)

      patch toggle_complete_task_path(task)

      expect(response).to redirect_to(tasks_path)
      expect(task.reload.completed).to be(false)
    end
  end

  describe "DELETE /tasks/:id" do
    it "destroys the task and redirects" do
      expect { delete task_path(task) }.to change(Task, :count).by(-1)
      expect(response).to redirect_to(tasks_path)
    end
  end
end
