class HomeController < ApplicationController
  def index
    # Redirect logged-in users directly to their chats
    redirect_to chats_path if user_signed_in?
  end
end
