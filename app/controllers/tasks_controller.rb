class TasksController < ApplicationController
  before_action :set_project, only: [:new, :create]
  before_action :set_task, only: [:show, :edit, :update, :destroy]

  def index
    @tasks = current_user.tasks.includes(:project)
  end

  def show
  end

  def new
    @task = @project.tasks.build
  end

  def create
    @task = @project.tasks.build(task_params)
    @task.user = current_user
    
    if @task.save
      redirect_to @project, notice: 'Task was successfully created.'
    else
      render :new
    end
  end

  def edit
    @project = @task.project
  end

  def update
    if @task.update(task_params)
      redirect_to @task.project, notice: 'Task was successfully updated.'
    else
      @project = @task.project
      render :edit
    end
  end

  def destroy
    project = @task.project
    @task.destroy
    redirect_to project, notice: 'Task was successfully deleted.'
  end

  private

  def set_project
    @project = current_user.projects.find(params[:project_id]) if params[:project_id]
  end

  def set_task
    @task = current_user.tasks.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :description, :status, :priority, :due_date)
  end
end