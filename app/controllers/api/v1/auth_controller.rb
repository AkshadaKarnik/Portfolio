class Api::V1::AuthController < ApplicationController
  skip_before_action :authenticate_request, only: [:login]

  def login
    user = User.find_by(email: params[:email])

    if user&.valid_password?(params[:password]) && user.approved?
      token = JwtService.encode(user_id: user.id)
      render json: { token: token }, status: :ok
    else
      render json: { error: "Invalid credentials or not approved" },
             status: :unauthorized
    end
  end
end
