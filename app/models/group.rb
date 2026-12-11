class Group < ApplicationRecord
  has_many :group_members, dependent: :destroy
  has_many :users, through: :group_members

  before_validation :generate_invite_code, on: :create

  validates :invite_code, presence: true, uniqueness: true

  private
  def generate_invite_code
    return if invite_code.present?

    loop do
      self.invite_code = SecureRandom.alphanumeric(8)

      break unless Group.exists?(
        invite_code: invite_code
     )
    end
  end
end
