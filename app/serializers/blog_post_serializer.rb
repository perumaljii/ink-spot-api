class BlogPostSerializer
  include JSONAPI::Serializer
  attributes :id, :user_id, :category_id, :title, :content, :status, :created_at

  attribute :created_at do |object|
    object.created_at.to_date.strftime("%a, %b %-d")
  end

  attribute :created_by do |object|
    "#{object&.user.first_name} #{object&.user.last_name}"
  end

end