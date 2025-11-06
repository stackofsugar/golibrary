PASSWORD_DIGEST = BCrypt::Password.create("Password123", cost: 12)

%w[
  john andy chris doe mary susie bill
].map.with_index do |username, index|
  {
    email_address: username + "@example.com",
    password_digest: PASSWORD_DIGEST,
    admin: (index % 3) == 0
  }
end.tap do |user_arr|
  User.upsert_all(user_arr)
end

[
  "Nectar in a Sieve", "The Widening Gyre", "A Monstrous Regiment of Women", "Noli Me Tangere",
  "Alone on a Wide Wide Sea", "Mr Standfast", "Fear and Trembling", "Number the Stars",
  "Beyond the Mexique Bay", "The Yellow Meads of Asphodel", "The Torment of Others", "A Many-Splendoured Thing",
  "The House of Mirth", "The Skull Beneath the Skin", "Cabbages and Kings", "Stranger in a Strange Land",
  "Moab Is My Washpot", "A Handful of Dust", "Tirra Lirra by the River", "Frequent Hearses",
  "The Line of Beauty", "Nine Coaches Waiting", "The Last Enemy", "Waiting for the Barbarians",
  "For a Breath I Tarry", "Ah Wilderness!", "Time To Murder And Create", "To Sail Beyond the Sunset",
  "Beneath the Bleeding", "This Lime Tree Bower", "The World the Flesh and the Devil", "Vanity Fair",
  "The Moving Toyshop", "The Painted Veil", "This Side of Paradise", "A Scanner Darkly",
  "Blood's a Rover", "Recalled to Life", "The Glory and the Dream", "Clouds of Witness",
  "Cover Her Face", "The Way of All Flesh", "Butter In a Lordly Dish", "Carrion Comfort",
  "A Time to Kill", "Consider Phlebas", "To Your Scattered Bodies Go", "The Man Within",
  "Rosemary Sutcliff", "For Whom the Bell Tolls",
].map do |title|
  {
    nama: title,
    deskripsi: "Buku #{title} akan mengubah kehidupan anda!"
  }
end.tap do |book_arr|
  Book.upsert_all(book_arr)
end
Book.all.each do |book|
  book.foto.attach(io: File.open("storage/_sample/sample.jpg"), filename: "sample.jpg", content_type: "image/jpeg")
end
