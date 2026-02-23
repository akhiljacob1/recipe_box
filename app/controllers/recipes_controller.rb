class RecipesController < ApplicationController
  before_action :set_recipe, only: %i[edit update destroy]

  def index
    @query = params[:query].to_s.strip
    @active_tag = params[:tag].to_s.strip.downcase

    @recipes = Recipe.includes(:tags).order(created_at: :desc)
    @recipes = @recipes.search_by_query(@query) if @query.present?
    @recipes = @recipes.joins(:tags).where(tags: { name: @active_tag }).distinct if @active_tag.present?

    @recipe = Recipe.new
  end

  def new
    @recipe = Recipe.new
    render partial: "recipes/form", locals: { recipe: @recipe }
  end

  def edit
    render partial: "recipes/form", locals: { recipe: @recipe }
  end

  def create
    @recipe = Recipe.new(recipe_params)
    assign_tags(@recipe)

    if @recipe.save
      redirect_to root_path, notice: "Recipe created."
    else
      @query = params[:query].to_s.strip
      @active_tag = params[:tag].to_s.strip.downcase
      @recipes = Recipe.includes(:tags).order(created_at: :desc)
      render :index, status: :unprocessable_entity
    end
  end

  def update
    @recipe.assign_attributes(recipe_params)
    assign_tags(@recipe)

    if @recipe.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to root_path, notice: "Recipe updated." }
      end
    else
      render partial: "recipes/form", locals: { recipe: @recipe }, status: :unprocessable_entity
    end
  end

  def destroy
    @recipe.destroy
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to root_path, notice: "Recipe deleted." }
    end
  end

  private

  def set_recipe
    @recipe = Recipe.find(params[:id])
  end

  def recipe_params
    params.require(:recipe).permit(:name, :url, :notes)
  end

  def assign_tags(recipe)
    names = params.dig(:recipe, :tag_list).to_s.split(",").map { |tag| tag.strip.downcase }.reject(&:blank?).uniq
    recipe.tags = names.map { |name| Tag.find_or_create_by!(name: name) }
  end
end
