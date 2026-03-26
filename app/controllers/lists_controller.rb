class ListsController < ApplicationController
  before_action :find_one, only: [ :show, :edit, :update, :destroy ]
  def index
    @list = List.all
  end

  def show
    @list = List.find(params[:id])
  end

  def new
    @list = List.new
  end

  def edit
    @list = List.find(params[:id])
  end
  def update
    @list = List.find(params[:id])
    @list.update(list_params)

    redirect_to list_path(@list)
  end
  def create
    @list = List.create(list_params)
    redirect_to list_path(@list)
  end

  def destroy
    @list = List.find(params[:id])
    @list.destroy

    redirect_to lists_path
  end

  private
  def list_params
    params.require(:list).permit(:title, :body)
  end

  def find_one
    @list = List.find(params[:id])
  end
end
