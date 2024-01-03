class User
    attr_accessor :name, :id

    def initialize(user = {})
        @firestore = Google::Cloud::Firestore.new project_id: "cliptube-6dc76",
            keyfile: Rails.application.credentials.keyfile
        self.name = user[:name] unless user.nil?
        self.id = user[:id] unless user.nil?
    end
end