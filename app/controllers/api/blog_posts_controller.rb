class Api::BlogPostsController < ApplicationController

  before_action :authenticate_user!
  before_action :set_post, only: [:show, :update, :destroy]

  def index
    @posts = BlogPost.order(created_at: :desc)
    render json: BlogPostSerializer.new(@posts).serializable_hash, status: :ok
  end


  def show
    if @post
      render json: BlogPostSerializer.new(@post).serializable_hash, status: :ok
    else
      render json: {message: "Blog Post Not Found"}, status: :not_found
    end
  end

  def create
    @post = current_user.blog_posts.new(post_params)
    if @post.save
      render json:BlogPostSerializer.new(@post).serializable_hash, status: :created
    else
      render json: @post.errors, status: :unprocessable_entity
    end
  end


  def update
    if @post.update(post_params)
      render json: BlogPostSerializer.new(@post).serializable_hash, status: :ok
    else
      render json: @post.errors, status: :unprocessable_entity
    end
  end


  def destroy
    if @post && @post.destroy
      render json: {message: "Blog Post Deleted Sucessfully!"}, status: :ok
    else
      render json: {message: "Something Went Wrong!"}, status: :unprocessable_entity
    end
  end


  private

  def set_post
    @post = BlogPost.find_by(id: params[:id])
  end

  def post_params
    params.require(:blog_post).permit(:user_id, :category_id, :title, :content, :status)
  end

end