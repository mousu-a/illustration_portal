class User < ApplicationRecord
  self.ignored_columns += [ "email" ]

  has_many :reference_archives, dependent: :destroy

  validates :provider, :uid, :name, presence: true
  validates :uid, uniqueness: { scope: :provider }
end
