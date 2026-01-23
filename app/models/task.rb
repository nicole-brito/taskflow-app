class Task < ApplicationRecord
  enum status: { pending: 0, in_progress: 1, completed: 2 }

  validates :title, presence: true, length: { minimum: 5 }
  validates :description, presence: true
end
