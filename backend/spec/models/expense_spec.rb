require 'rails_helper'

RSpec.describe Expense, type: :model do
  let(:category) { Category.create!(name: "Food") }

  it "is valid with valid attributes" do
    expense = Expense.new(
      description: "Lunch",
      amount: 50.00,
      category: category,
      date: Date.today
    )
    expect(expense).to be_valid
  end

  it "is invalid if date is in the future" do
    expense = Expense.new(
      description: "Future Lunch",
      amount: 50.00,
      category: category,
      date: Date.today + 1.day
    )
    expect(expense).not_to be_valid
    expect(expense.errors[:date]).to include("cannot be in the future")
  end

  it "is invalid with negative or zero amount" do
    expense = Expense.new(
      description: "Lunch",
      amount: 0.00,
      category: category,
      date: Date.today
    )
    expect(expense).not_to be_valid

    expense.amount = -10.00
    expect(expense).not_to be_valid
  end

  it "is invalid without description" do
    expense = Expense.new(
      description: "",
      amount: 50.00,
      category: category,
      date: Date.today
    )
    expect(expense).not_to be_valid
  end
end
