class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :access_requests, dependent: :destroy
  has_many :approved_requests,
           class_name: "AccessRequest",
           foreign_key: :admin_id

  validates :role, presence: true
end
