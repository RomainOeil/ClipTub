class Video
    attr_accessor :title, :user, :link, :game, :is_private

    def initialize(video = {})
        @firestore = Google::Cloud::Firestore.new project_id: "cliptube-6dc76",
        keyfile: Rails.application.credentials.keyfile
        self.title = video[:title] unless video.nil?
        self.user = video[:user] unless video.nil?
        self.link = video[:link] unless video.nil?
        self.game = video[:game] unless video.nil?
        self.is_private = video[:private] unless video.nil?
    end

    def save(_title, current_user)
        @firestore.col("Videos").add({title: self.title, user: current_user[:data]["user_id"], link: self.link})
        self.title = _title
        self.user = current_user[:data]["user_id"]
    end
end