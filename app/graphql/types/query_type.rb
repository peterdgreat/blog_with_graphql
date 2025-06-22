# frozen_string_literal: true

module Types
  class QueryType < Types::BaseObject
    field :post, Types::PostType, null: true, description: "Fetches an object given its ID." do
      argument :id, ID, required: true, description: "ID of the object."
    end

    def post(id:)
      Post.find(id)
    end

    field :posts, [Types::PostType, null: true], null: false

    def posts
      Post.all
    end

    # Add root-level fields here.
    # They will be entry points for queries on your schema.
  end
end
