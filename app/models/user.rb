class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  validates :nickname, presence: true, length: { maximum: 15 }

  has_many :group_members, dependent: :destroy
  has_many :groups, through: :group_members
end