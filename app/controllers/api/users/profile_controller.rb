class Api::Users::ProfileController < ApplicationController
  before_action :authenticate_user!


  def index
    render json: UserProfileSerializer.new(current_user).serializable_hash
  end

  def update_user_profile
    if current_user.update(user_params)
      render json: UserProfileSerializer.new(current_user).serializable_hash
    else
      render json: {message: "Something Went Wrong!"}, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:first_name, :last_name, :nick_name, :dob)
  end

end