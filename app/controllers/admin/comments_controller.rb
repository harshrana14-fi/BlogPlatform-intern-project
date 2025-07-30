module Admin
  class CommentsController < ApplicationController
    def destroy
      @comment = Comment.find(params[:id])
      @comment.destroy
      redirect_back fallback_location: admin_posts_path, notice: "Comment deleted."
    end
  end
end
