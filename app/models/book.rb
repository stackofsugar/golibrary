class Book < ApplicationRecord
  has_one_attached :foto

  validates :foto, presence: true
  validates :nama, length: { in: 3..255 }
  validates :deskripsi, length: { in: 3..5000 }
  validates :foto,
    size: { less_than_or_equal_to: 2.megabytes },
    limit: { max: 1 },
    content_type: [ "image/png", "image/jpeg" ]
end
