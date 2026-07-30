require 'rails_helper'

RSpec.describe "Api::Expenses", type: :request do
  let!(:food_category) { Category.create!(name: "Food") }
  let!(:transport_category) { Category.create!(name: "Transport") }

  describe "GET /api/expenses" do
  let!(:expense1) { Expense.create!(description: "Lunch", amount: 100.00, category: food_category, date: Date.today) }
  let!(:expense2) { Expense.create!(description: "Taxi", amount: 50.00, category: transport_category, date: Date.today) }

    it "returns all expenses with category information" do
      get "/api/expenses"

      expect(response).to have_http_status(:success)
      json = JSON.parse(response.body)
      expect(json.length).to eq(2)
    end

    it "returns expenses in descending order by created_at" do
      get "/api/expenses"

      json = JSON.parse(response.body)
      expect(json.first["id"]).to eq(expense2.id)
      expect(json.last["id"]).to eq(expense1.id)
    end
  end

  describe "POST /api/expenses" do
    context "with valid parameters" do
      let(:valid_params) do
        {
          expense: {
            description: "Team Lunch",
            amount: 150.50,
            category_id: food_category.id,
            date: Date.today
          }
        }
      end

      it "creates a new expense" do
        expect {
          post "/api/expenses", params: valid_params, as: :json
        }.to change(Expense, :count).by(1)

        expect(response).to have_http_status(:created)
        json = JSON.parse(response.body)
        expect(json["description"]).to eq("Team Lunch")
        expect(json["amount"]).to eq(150.5)
      end
    end

    context "with invalid parameters" do
      it "with negative amounts" do
        invalid_params = {
          expense: {
            description: "Invalid expense",
            amount: -100.00,
            category_id: food_category.id,
            date: Date.today
          }
        }

        expect {
          post "/api/expenses", params: invalid_params, as: :json
        }.to change(Expense, :count).by(0)

        expect(response).to have_http_status(:unprocessable_content)
      end

      it "with empty descriptions" do
        invalid_params = {
          expense: {
            description: "",
            amount: 100.00,
            category_id: food_category.id,
            date: Date.today
          }
        }

        expect {
          post "/api/expenses", params: invalid_params, as: :json
        }.to change(Expense, :count).by(0)

        expect(response).to have_http_status(:unprocessable_content)
      end
    end
  end

  describe "PUT /api/expenses" do
    let!(:expense) { Expense.create description: "description", amount: 1, category: Category.first, date: Date.current }

    context "invalid params" do
      it "returns 422" do
        invalid_params = {
          expense: {
            id: expense.id,
            description: '',
            amount: -1,
            category: nil,
            date: nil
          }
        }

        expect {
          put "/api/expenses/#{expense.id}", params: invalid_params, as: :json
        }.to change(Expense, :count). by(0)

        expect(response).to have_http_status :unprocessable_content
        expect(JSON.parse(response.body)["errors"]).to be_present
      end
    end

    context "valid params" do
      it "returns :ok" do
        valid_params = {
          expense: {
            id: expense.id,
            description: 'new description',
            amount: 1.10,
            category_id: Category.second.id,
            date: Date.current
          }
        }

        put "/api/expenses/#{expense.id}", params: valid_params, as: :json

        expect(response).to have_http_status :ok
      end
    end
  end

  describe "DELETE /api/expenses" do
    let!(:expense) { Expense.create description: "description", amount: 1, category: Category.first, date: Date.current }

    it "returns :no_content" do
      delete "/api/expenses/#{expense.id}", as: :json

      expect(response).to have_http_status :no_content
    end

    it "returns :not_found" do
      NON_EXISTENT_ID = 100
      delete "/api/expenses/#{NON_EXISTENT_ID}", as: :json

      expect(response).to have_http_status :not_found
    end
  end
end
