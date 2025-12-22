 class SendWelcomeEmailJob < ApplicationJob
    queue_as :default

    def perform(user_id)
      user = User.find(user_id)

      # Simulate sending welcome email
      Rails.logger.info "🎉 Sending welcome email to #{user.name} (#{user.email})"
      Rails.logger.info "📧 Email content: Welcome to the blog, #{user.name}!"
      Rails.logger.info "✅ Welcome email sent successfully!"

      # In real app, you'd use ActionMailer:
      # WelcomeMailer.welcome_email(user).deliver_now
    end
 end
