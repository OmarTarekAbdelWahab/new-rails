class ArticlesController < ApplicationController
  def index
    # @articles = Article.all
    @articles = [
      {id: 1, title: "First Article", content: "This is the first article."},
      {id: 2, title: "Second Article", content: "This is the second article."},
      {id: 3, title: "Third Article", content: "This is the third article."}
    ]
  end

  private
end
