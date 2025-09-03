class Task < ApplicationRecord
  belongs_to :project
  belongs_to :user

  enum :status, { todo: 0, in_progress: 1, completed: 2 }
  enum :priority, { low: 0, medium: 1, high: 2 }

  validates :title, presence: true, length: { minimum: 2 }

  scope :by_priority, -> { order(:priority) }
  scope :by_due_date, -> { order(:due_date) }
end