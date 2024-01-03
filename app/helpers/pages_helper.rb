require 'net/http'
require 'uri'
require 'json'
require 'byebug'
require 'google/cloud/firestore'
require 'google/cloud/storage'

module PagesHelper
    def findUserName(user)
        return user.get.data[:name]
    end
end
