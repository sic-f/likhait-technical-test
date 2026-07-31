require 'rails_helper'

RSpec.describe Category, type: :model do
  context "#name" do
    context "with invalid name" do
      it "blank" do
        category = Category.new

        expect(category).to be_invalid
      end

      it "more than 100 characters" do
        ONE_HUNDRED_ONE_CHARACTERS = "Li Europan lingues es membres del sam familie. Lor separat existentie es un myth. Por scientie, music"

        category = Category.new name: ONE_HUNDRED_ONE_CHARACTERS

        expect(category).to be_invalid
        expect(category.errors.full_messages.first).to eq "Name is too long (maximum is 100 characters)"
      end

      context "duplicate" do
        it "is invalid" do
          Category.create name: "Fashion"
          category = Category.new name: "Fashion"

          expect(category).to be_invalid
          expect(category.errors.full_messages.first).to eq "Name has already been taken"
        end

        it "case-insensitive" do
          Category.create name: "Fashion"
          category = Category.new name: "fashion"

          expect(category).to be_invalid
          expect(category.errors.full_messages.first).to eq "Name has already been taken"
        end
      end
    end

    context "with valid name" do
      it "not blank" do
        category = Category.new name: "category name"

        expect(category).to be_valid
      end
    end
  end
end
