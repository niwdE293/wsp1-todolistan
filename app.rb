require 'debug'
require "awesome_print"

class App < Sinatra::Base
    register Sinatra::Reloader

    def db
      return @db if @db

      @db = SQLite3::Database.new(DB_PATH)
      @db.results_as_hash = true

      return @db
    end

    get '/todos' do  
        @todos = db.execute('SELECT * FROM todos')
        @categories = db.execute('SELECT * FROM categories')
        ap @todos 
        ap @categories     
        erb(:'todos/index')
    end

    get '/todos/new' do
        @categories = db.execute("SELECT * FROM categories")
        erb(:"todos/new")
    end

    get '/todos/:id' do |id|
        @todo = db.execute('SELECT * FROM todos WHERE id=?', id).first
        @category = db.execute('SELECT * FROM categories WHERE id=?', @todo["category_id"]).first
        ap @todo
        ap @category
        erb(:'todos/show')
    end

    

    post '/todos' do
        ap params
        todo_name = params["todo_name"]
        todo_description = params["todo_description"]
        db.execute('INSERT INTO products (name, description) VALUES (?, ?)', [todo_name, todo_description])
        redirect("/todos")
    end
end
