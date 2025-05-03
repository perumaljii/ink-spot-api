class BlogPostSerializer
  include JSONAPI::Serializer
  attributes :id, :user_id, :category_id, :title, :content, :status
end