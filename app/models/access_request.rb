class AccessRequest < ApplicationRecord
  STATUSES = %w[pending approved rejected]

  belongs_to :user
  belongs_to :admin, class_name: "User", optional: true

  validates :status, inclusion: { in: STATUSES }
end
