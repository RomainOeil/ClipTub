require 'net/http'
require 'uri'
require 'json'
require 'byebug'
require 'google/cloud/firestore'
require 'google/cloud/storage'

class PagesController < ApplicationController
  before_action :set_user_data, only: [:signup, :login]
  before_action :authenticate_user, except: [:signup, :login]
  before_action :get_videos_service, only: [:index, :select_game, :select_user]

  def index
    @videos = @videos_service.all
    firestore = Google::Cloud::Firestore.new project_id: "cliptube-6dc76",
            keyfile: Rails.application.credentials.keyfile
    doc_ref = firestore.doc "Users/#{session[:user_id]}"
    user = doc_ref.get
    session[:name] = user.data[:name]
  end

  def select_game
    @videos_service.by_game(params[:game])
    @videos = @videos_service.all
    render :index
  end

  def select_user
    @videos_service.by_user(params[:user])
    @videos = @videos_service.all
    render :index
  end

  def signup
    uri = URI("https://identitytoolkit.googleapis.com/v1/accounts:signUp?key=#{Rails.application.credentials.firebase_api_key}")
    response = Net::HTTP.post_form(uri, "email": @email, "password": @password)
    data = JSON.parse(response.body)
    session[:user_id] = data["localId"]
    session[:data] = data
    byebug
    if response.is_a?(Net::HTTPSuccess)
      firestore = Google::Cloud::Firestore.new project_id: "cliptube-6dc76",
              keyfile: Rails.application.credentials.keyfile
      doc_ref = firestore.doc "Users/#{session[:user_id]}"
      doc_ref.set({
        name: params[:name],
        userId: session[:user_id]
      })
    end
    redirect_to index_path, notice: "You have successfully signed up" if response.is_a?(Net::HTTPSuccess)
  end

  def login
    uri = URI("https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=#{Rails.application.credentials.firebase_api_key}")
    response = Net::HTTP.post_form(uri, "email": @email, "password": @password)
    data = JSON.parse(response.body)
    if response.is_a?(Net::HTTPSuccess)
      session[:user_id] = data["localId"]
      session[:data] = data
      redirect_to index_path, notice: "You have successfully logged in"
    end
  end

  def logout
    session.clear
    redirect_to root_path, notice: "You have successfully logged out"
  end

  private

  def set_user_data
    @email = params[:email]
    @password = params[:password]
  end

  def authenticate_user
    redirect_to root_path, notice: "You must be logged in to access this page" unless current_user
  end

  def get_videos_service
    @videos_service = Videos.new
  end

  def new
    @video = Video.new
  end

  def create
    video = params[:video]
    byebug
    if video
      bucket_name = "cliptube-6dc76.appspot.com"
      storage = Google::Cloud::Storage.new project_id: "cliptube-6dc76",
        keyfile: Rails.application.credentials.keyfile
      bucket = storage.bucket bucket_name
      file = bucket.create_file(video.tempfile, video.original_filename)
      puts "Uploaded #{file.name}"
      render plain: 'Video uploaded successfully'
    else
      render plain: 'No video file provided', status: :unprocessable_entity
    end
  end

end
