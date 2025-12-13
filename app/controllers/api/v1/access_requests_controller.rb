class Api::V1::AccessRequestsController < ApplicationController
  def create
    access_request = AccessRequest.new(access_request_params)
    access_request.status = "pending"

    if access_request.save
      render json: { message: "Access request submitted" }, status: :created
    else
      render json: { errors: access_request.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  private

  def access_request_params
    params.require(:access_request).permit(:name, :email, :purpose)
  end
end
