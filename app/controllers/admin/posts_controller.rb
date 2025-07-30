module Admin
  class PostsController < ApplicationController
    def index
      @posts = Post.includes(:user).order(created_at: :desc)
    end

    def destroy
  @post = Post.friendly.find(params[:id])
  @post.destroy
  redirect_to admin_posts_path, notice: "Post deleted successfully."
end

  end
end
