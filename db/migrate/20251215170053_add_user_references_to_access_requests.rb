class AddUserReferencesToAccessRequests < ActiveRecord::Migration[8.0]
  def change
    # user_id for requester
    add_reference :access_requests, :user, foreign_key: true

    # admin_id for approver
    add_reference :access_requests, :admin, foreign_key: { to_table: :users }
  end
end
