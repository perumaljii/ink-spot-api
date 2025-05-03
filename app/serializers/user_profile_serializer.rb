class UserProfileSerializer
  include JSONAPI::Serializer
  attributes :id, :email, :first_name, :last_name, :nick_name, :dob
end
