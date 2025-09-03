class HomeController < ApplicationController
  def index
    @projects = current_user.projects.includes(:tasks)
    @recent_tasks = current_user.tasks.includes(:project).limit(5).order(created_at: :desc)
    @stats = {
      total_projects: current_user.projects.count,
      total_tasks: current_user.tasks.count,
      completed_tasks: current_user.tasks.completed.count,
      pending_tasks: current_user.tasks.where.not(status: :completed).count
    }
  end
end