module Api
  module V1
    class ProfileController < ApplicationController
      def show
        render json: {
          id: @current_user.id,
          email: @current_user.email,
          role: @current_user.role
        }
      end
    end
  end
end
