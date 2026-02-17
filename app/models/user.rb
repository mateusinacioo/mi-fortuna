class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :accounts, dependent: :destroy
  has_many :categories, dependent: :destroy
  has_many :incomes, dependent: :destroy
  has_many :cards, dependent: :destroy
  has_many :expenses, dependent: :destroy

  has_one_attached :avatar
end
