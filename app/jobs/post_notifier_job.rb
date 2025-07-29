class PostNotifierJob < ApplicationJob
  queue_as :default

  def perform(post_id)
    post = Post.find_by(id: post_id)
    return unless post

    # Simulate sending email or notification
    Rails.logger.info "Email simulated: Post '#{post.title}' published by #{post.user.email}"

    # Optional: log to notifications table if created
    # Notification.create(user: post.user, message: "Your post '#{post.title}' was published.")
  end
end
