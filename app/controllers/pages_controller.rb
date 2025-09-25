class PagesController < ApplicationController
  def show
    AppTracer.in_span("http.pages.show") do |span|
      span.add_attributes({"page_id" => params[:id]})
      @page = Page.find(params[:id])
    end
  end
end
