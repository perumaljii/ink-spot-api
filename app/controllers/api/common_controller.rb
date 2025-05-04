class Api::CommonController < ApplicationController
  before_action :authenticate_user!

  def category_list
    category_lists = Category.order(created_at: :asc)
    render json: category_lists
  end

end