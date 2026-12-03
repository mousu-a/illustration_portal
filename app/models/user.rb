class User < ApplicationRecord
  has_many :reference_archives, dependent: :destroy

  validates :provider, :uid, :name, presence: true
  validates :uid, uniqueness: { scope: :provider }
end
