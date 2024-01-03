require 'google/cloud/firestore'

class Videos
    attr_accessor :all

    def initialize
        @firestore = Google::Cloud::Firestore.new project_id: "cliptube-6dc76",
            keyfile: Rails.application.credentials.keyfile

        get_videos
    end

    def get_videos
        self.all = []

        videos_ref = @firestore.col("Videos").order(:title, :desc)
        videos_ref.get do |video_ref|
            all << Video.new(video_ref)
        end
    end

    def by_game(game)
        self.all = []

        videos_ref = @firestore.col("Videos").where("game", "==", game).order(:title, :desc)
        videos_ref.get do |video_ref|
            all << Video.new(video_ref)
        end
    end

    def by_user(user)
        self.all = []
        videos_ref = @firestore.col("Videos").order(:title, :desc)
        videos_ref.get do |video_ref|
            if video_ref.data[:user].get.data[:name] == user
                all << Video.new(video_ref)
            end
        end
    end
end