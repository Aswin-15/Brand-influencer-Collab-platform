class ReviewsController < ApplicationController
  before_action :require_login, only: [:new, :create]

  def index
    @reviews = Review.order(created_at: :desc)
  end

  def new
    @review = Review.new
  end

  def create
    # Attach the review to the current logged-in user
    @review = current_user.reviews.new(review_params)
    
    if @review.save
      redirect_to reviews_path, notice: "Thank you for sharing your experience!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def review_params
    params.require(:review).permit(:comment, :rating)
  end
end
