require "rails_helper"

RSpec.describe "Tasks", type: :system do
  let!(:task) { create(:task, title: "Existing task", description: "Some details", due_date: "2026-03-15") }

  it "creates a task and shows it in the list" do
    visit tasks_path

    within("nav") { click_on "New Task" }

    fill_in "Title", with: "Buy groceries"
    fill_in "Description", with: "Milk, eggs, bread"
    execute_script("document.getElementById('task_due_date').value = '2026-03-01'")

    click_on "Create Task"

    expect(page).to have_text("Buy groceries")

    click_on "Buy groceries"

    expect(page).to have_text("Buy groceries")
    expect(page).to have_text("Milk, eggs, bread")
    expect(page).to have_text("March 01, 2026")
  end

  it "shows an error when creating a task without a title" do
    visit new_task_path

    fill_in "Title", with: ""
    click_on "Create Task"

    expect(page).to have_text("Title can't be blank")
  end

  it "shows an error when editing a task to a blank title" do
    visit edit_task_path(task)

    fill_in "Title", with: ""
    click_on "Update Task"

    expect(page).to have_text("Title can't be blank")
  end

  it "toggles task completion from the list" do
    visit tasks_path

    expect(page).to have_no_selector("#task_#{task.id}.task-completed")

    within("#task_#{task.id}") { click_button "Mark complete" }

    expect(page).to have_selector("#task_#{task.id}.task-completed")

    within("#task_#{task.id}") { click_button "Mark incomplete" }

    expect(page).to have_no_selector("#task_#{task.id}.task-completed")
  end

  it "deletes a task with confirmation" do
    visit task_path(task)

    accept_confirm("Are you sure you want to delete this task?") do
      click_on "Delete"
    end

    expect(page).to have_current_path(tasks_path)
    expect(page).to have_no_text("Existing task")
  end

  it "creates a task with a priority and shows a priority badge" do
    visit new_task_path

    fill_in "Title", with: "Urgent meeting prep"
    select "High", from: "Priority"
    click_on "Create Task"

    expect(page).to have_text("Urgent meeting prep")
    expect(page).to have_selector(".priority-high")
  end

  it "filters tasks by priority" do
    create(:task, title: "High priority task", priority: "high")
    create(:task, title: "Low priority task", priority: "low")

    visit tasks_path(priority: "high")

    expect(page).to have_text("High priority task")
    expect(page).to have_no_text("Low priority task")
  end

  it "creates a category and assigns it to a task" do
    visit categories_path
    click_on "New Category"

    fill_in "Name", with: "Work"
    click_on "Create Category"

    expect(page).to have_text("Work")

    visit new_task_path
    fill_in "Title", with: "Finish report"
    select "Work", from: "Category"
    click_on "Create Task"

    expect(page).to have_text("Finish report")
    expect(page).to have_selector(".category-badge", text: "Work")
  end

  it "filters tasks by category" do
    work = create(:category, name: "Work")
    personal = create(:category, name: "Personal")
    create(:task, title: "Work task", category: work)
    create(:task, title: "Personal task", category: personal)

    visit tasks_path(category: work.id)

    expect(page).to have_text("Work task")
    expect(page).to have_no_text("Personal task")
  end

  it "filters tasks using the filter bar" do
    work = create(:category, name: "Work")
    create(:task, title: "High work task", priority: "high", category: work)
    create(:task, title: "Low personal task", priority: "low")

    visit tasks_path(priority: "high", category: work.id)

    expect(page).to have_text("High work task")
    expect(page).to have_no_text("Low personal task")
  end

  it "sorts tasks by due date" do
    create(:task, title: "Later task", due_date: 1.week.from_now)
    create(:task, title: "Earlier task", due_date: 1.day.from_now)

    visit tasks_path(sort: "due_date")

    expect(page.body.index("Earlier task")).to be < page.body.index("Later task")
  end

  it "views only completed tasks" do
    create(:task, title: "Active task", completed: false)
    create(:task, title: "Done task", completed: true)

    visit tasks_path(status: "completed")

    expect(page).to have_text("Done task")
    expect(page).to have_no_text("Active task")
  end
end
