class Api::FollowersController < ApplicationController
  before_action :authenticate_user!
  before_action :find_follower, only: [:create_follower]

  def create_follower
    return render json: {message: "Follower Not Found"}, status: :not_found  if @follower.nil?

    new_follower = Follow.new(follower_id: current_user&.id, followed_id: params[:followed_id])
    if new_follower.save
      render json: {message: "Follower Created Sucessfully!"}, status: :created
    else
       render json: new_follower.errors, status: :unprocessable_entity
    end
  end


  def destroy_following
    following_user = Follow.where(follower_id: current_user&.id, followed_id: params[:followed_id]).last
    return render json: {message: "Follower Not Found"}, status: :not_found  if following_user.nil?

    if following_user.destroy
      render json: {message: "Follower Created Sucessfully!"}, status: :ok
    else
      render json: new_follower.errors, status: :unprocessable_entity
    end

  end



  private

  def find_follower
    @follower = User.find_by(id: params[:followed_id])
  end
  
end




