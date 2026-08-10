require "rails_helper"

RSpec.describe "Calendar", type: :request do
  describe "GET /calendar" do
    it "returns success" do
      get calendar_path
      expect(response).to have_http_status(:success)
    end

    %w[month week day].each do |view|
      it "returns success for the #{view} view" do
        get calendar_path, params: { view: view }
        expect(response).to have_http_status(:success)
      end
    end

    it "returns success for a specific date" do
      get calendar_path, params: { date: "2026-04-15" }
      expect(response).to have_http_status(:success)
    end
  end
end
