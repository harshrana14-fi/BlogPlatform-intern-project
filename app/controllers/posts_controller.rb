class PostsController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :set_post, only: [ :edit, :update, :destroy, :show ]

  def index
    @posts = Post.where(status: "published")
    if params[:search].present?
      @posts = @posts.where("title ILIKE ? OR body ILIKE ?", "%#{params[:search]}%", "%#{params[:search]}%")
    end
    if params[:start_date].present? && params[:end_date].present?
      @posts = @posts.where("created_at BETWEEN ? AND ?", params[:start_date], params[:end_date])
    end
  end

  def new
    @post = current_user.posts.build
  end

  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      # Background job removed since Sidekiq is optional
      redirect_to dashboard_path, notice: "Post was successfully created."

    else
      render :new
    end
  end

  def edit
    # This action is now explicitly defined to fix the Rails 7.1 error
  end

  def update
    if @post.update(post_params)
      # Background job removed since Sidekiq is optional
      redirect_to dashboard_path, notice: "Post was successfully updated."

    else
      render :edit
    end
  end

  def destroy
    @post.destroy
    redirect_to dashboard_path, notice: "Post was successfully deleted."
  end

  def show
    @post = Post.find_by(slug: params[:id])
    @comments = @post.comments.includes(:user)
  end

  private

  def set_post
    @post = Post.find_by(slug: params[:id]) || Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :body, :status)
  end
end
