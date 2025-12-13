class AccessRequest < ApplicationRecord
  STATUSES = %w[pending approved rejected]

  validates :name, :email, presence: true
  validates :status, inclusion: { in: STATUSES }
end
