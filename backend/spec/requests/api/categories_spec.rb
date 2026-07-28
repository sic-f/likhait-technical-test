require 'rails_helper'

RSpec.describe "Api::Categories", type: :request do
  describe "GET /api/categories" do
    let!(:food) { Category.create!(name: "Food") }
    let!(:transport) { Category.create!(name: "Transport") }
    let!(:supplies) { Category.create!(name: "Supplies") }

    it "returns all categories" do
      get "/api/categories"

      expect(response).to have_http_status(:success)
      json = JSON.parse(response.body)
      expect(json.length).to eq(3)
      expect(json.map { |c| c["name"] }).to include("Food", "Transport", "Supplies")
    end

    it "returns categories in alphabetical order" do
      get "/api/categories"

      json = JSON.parse(response.body)
      expect(json.map { |c| c["name"] }).to eq([ "Food", "Supplies", "Transport" ])
    end
  end

  describe "POST /api/categories" do
   context "with blank category name" do
     let!(:invalid_params) do { category: { name: "" } } end

      it "returns 422" do
        post "/api/categories", params: invalid_params, as: :json

        expect(response).to have_http_status :unprocessable_content
     end

      it "does not persist data" do
        expect{
          post "/api/categories", params: invalid_params, as: :json
        }.to change(Category, :count).by 0
      end

      it "returns error" do
        post "/api/categories", params: invalid_params, as: :json

        expect(response.body["errors"]).to eq "Name can't be blank."
      end
   end

   it "with category name" do
     valid_params = { category: { name: "category name" } }

     post "/api/categories", params: valid_params, as: :json

     expect(response).to have_http_status :created
   end

  end
end
