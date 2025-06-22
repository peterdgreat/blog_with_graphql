# frozen_string_literal: true

module Types
  class MutationType < Types::BaseObject
    field :create_post, Types::PostType, null: false do
      argument :title, String, required: true
      argument :content, String, required: false
    end
    def create_post(title:, content:)
      Post.create!(title: title, content: content)
    end

    field :create_comment, Types::CommentType, null: false do
      argument :post_id, ID, required: true
      argument :user, String, required: true
      argument :content, String, required: true
    end

    def create_comment(content:, post_id:, user:)
      Comment.create!(content: content, post_id: post_id, user: user)
    end
  end
end
