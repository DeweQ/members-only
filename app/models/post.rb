class Post < ApplicationRecord
    validates :title, :body, :user, presence: true
    validates_associated :user

    belongs_to :user
end
