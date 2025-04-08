class Airline < ApplicationRecord
  has_many :reviews

  # before create data in db, sugify first
  before_create :slugify

  def slugify
    # parameterize -> e.g. Batik Air -> batik-air
    self.slug = name.parameterize
  end

  # method to calculate average score
  def avg_score
    reviews.average(:score).round(2).to_f
  end
end
