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

        error = JSON.parse(response.body)["errors"]["name"][0]

        expect(error).to eq "can't be blank"
      end
    end

    context "with more than 100 characters" do
        ONE_HUNDRED_ONE_CHARACTERS = "Li Europan lingues es membres del sam familie. Lor separat existentie es un myth. Por scientie, music"
      let!(:invalid_params) do { category: { name: ONE_HUNDRED_ONE_CHARACTERS } } end

      it "returns 422" do
        post "/api/categories", params: invalid_params, as: :json

        expect(response).to have_http_status :unprocessable_content
      end

      it "returns error" do
        post "/api/categories", params: invalid_params, as: :json

        error = JSON.parse(response.body)["errors"]["name"][0]

        expect(error).to eq "is too long (maximum is 100 characters)"
      end
    end

    context "with category name" do
      it "returns :created" do
        valid_params = { category: { name: "category name" } }

        post "/api/categories", params: valid_params, as: :json

        expect(response).to have_http_status :created
     end

      context "with duplicate case-insensitive name" do
        it "returns 422" do
          invalid_params = { category: { name: "fashion" } }

          Category.create name: "Fashion"

          post "/api/categories", params: invalid_params, as: :json

          expect(response).to have_http_status :unprocessable_content
        end

        it "returns error" do
          invalid_params = { category: { name: "fashion" } }

          Category.create name: "Fashion"

          post "/api/categories", params: invalid_params, as: :json

          error = JSON.parse(response.body)["errors"]["name"][0]

          expect(error).to eq "has already been taken"
        end
      end
   end
  end
end
