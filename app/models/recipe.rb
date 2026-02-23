class Recipe < ApplicationRecord
  include PgSearch::Model

  has_many :taggings, dependent: :destroy
  has_many :tags, through: :taggings

  validates :name, presence: true

  pg_search_scope :search_by_query,
    against: :name,
    associated_against: {
      tags: :name
    },
    using: {
      tsearch: {
        prefix: true
      }
    }

  def tag_list
    tags.order(:name).pluck(:name).join(", ")
  end
end
