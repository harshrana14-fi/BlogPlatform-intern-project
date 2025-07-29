class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    @posts = current_user.posts

    if params[:search].present?
      @posts = @posts.where("title ILIKE ? OR body ILIKE ?", "%#{params[:search]}%", "%#{params[:search]}%")
    end

    if params[:start_date].present?
      @posts = @posts.where("created_at >= ?", params[:start_date])
    end

    if params[:end_date].present?
      @posts = @posts.where("created_at <= ?", params[:end_date])
    end
  end
end
