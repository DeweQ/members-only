class PostsController < ApplicationController
    before_action :authenticate_user!, only: [ :new, :create ]
    def new
        @post = Post.new
    end

    def create
        @post = current_user.posts.build(post_params)
        if @post.save
            flash[:success] = "Successfully created post"
            redirect_to posts_path
        else
            # flash.now[:error] = "Error have occurred"
            render :new, status: :unprocessable_entity
        end
    end

    def index
        @posts = Post.all
    end

    private
    def post_params
        params.expect(post: [ :title, :body ])
    end
end
