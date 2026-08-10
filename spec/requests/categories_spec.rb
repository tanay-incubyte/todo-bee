require "rails_helper"

RSpec.describe "Categories", type: :request do
  let!(:category) { create(:category, name: "Work") }

  describe "GET /categories" do
    it "returns success" do
      get categories_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /categories/new" do
    it "returns success" do
      get new_category_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /categories" do
    it "creates a category and redirects" do
      expect do
        post categories_path, params: { category: { name: "Personal" } }
      end.to change(Category, :count).by(1)

      expect(response).to redirect_to(categories_path)
    end

    it "renders unprocessable entity with a blank name" do
      expect do
        post categories_path, params: { category: { name: "" } }
      end.not_to change(Category, :count)

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "GET /categories/:id/edit" do
    it "returns success" do
      get edit_category_path(category)
      expect(response).to have_http_status(:success)
    end
  end

  describe "PATCH /categories/:id" do
    it "updates the category and redirects" do
      patch category_path(category), params: { category: { name: "Updated" } }

      expect(response).to redirect_to(categories_path)
      expect(category.reload.name).to eq("Updated")
    end
  end

  describe "DELETE /categories/:id" do
    it "destroys the category and redirects" do
      expect { delete category_path(category) }.to change(Category, :count).by(-1)
      expect(response).to redirect_to(categories_path)
    end
  end
end
