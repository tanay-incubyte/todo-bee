require "rails_helper"

RSpec.describe "Calendar", type: :system do
  let(:today) { Date.today }
  let!(:task_today) { create(:task, title: "Today's task", due_date: today) }
  let!(:task_tomorrow) { create(:task, title: "Tomorrow's task", due_date: today + 1.day) }
  let!(:task_next_week) { create(:task, title: "Next week task", due_date: today + 7.days) }

  it "views tasks on the calendar month view" do
    visit calendar_path

    expect(page).to have_text("Today's task")
    expect(page).to have_selector(".calendar-grid")
  end

  it "navigates to the next month" do
    visit calendar_path

    find("[aria-label='Next month']").click

    expect(page).to have_text(today.next_month.strftime("%B %Y"))
  end

  it "switches to the week view" do
    visit calendar_path

    click_on "Week"

    expect(page).to have_selector(".week-view")
  end

  it "switches to the day view" do
    visit calendar_path

    click_on "Day"

    expect(page).to have_selector(".day-view")
  end

  it "clicks a task to view its details" do
    visit calendar_path

    click_on "Today's task"

    expect(page).to have_current_path(task_path(task_today))
  end

  it "shows the calendar link in navigation" do
    visit root_path

    within("nav") do
      expect(page).to have_link("Calendar")
    end
  end
end
