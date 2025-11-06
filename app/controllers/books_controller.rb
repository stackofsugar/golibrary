class BooksController < ApplicationController
  only_admin except: %i[ index show ]

  before_action only: %i[ show edit update ] do
    @book = Book.find(params[:id])
  end

  def index
    @book = Book.all
  end

  def show
  end

  def edit
  end

  def new
    @book = Book.new
  end

  def create
    @book = Book.new(book_params)
    if @book.save
      redirect_to @book, notice: "Buku berhasil dibuat!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @book.update(book_params)
      redirect_to @book, notice: "Buku berhasil diedit"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def book_params
    params.expect(book: [ :nama, :deskripsi, :foto ])
  end
end
