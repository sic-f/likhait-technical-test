require 'rails_helper'

RSpec.describe Expense, type: :model do
  context "#amount" do
    it "non-negative value" do
      expense = Expense.new amount: -1, category: Category.new
      
      expect(expense).to be_invalid
      expect(expense.errors.attribute_names.first).to eq :amount
    end
  end

  context "#description" do
    it "blank" do
      expense = Expense.new description: '', amount: 0, category: Category.new

      expect(expense).to be_invalid
      expect(expense.errors.attribute_names.first).to eq :description
    end
  end
end