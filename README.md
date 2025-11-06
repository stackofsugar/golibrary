<div align="center">
    <h1>Golibrary</h1>
</div>

<div align="center">
    <p>E-Library Demo App</p>
</div>

<a name="readme-top"></a>

## 📝 Table of Contents

- [Tech Stack](#stack)
- [Installation](#installation)
- [Demo Account](#account)
- [Requirements Checklist](#checklist)

## Tech Stack <a name="stack"></a>

- Rails 8, Ruby > 3.4.4
- TailwindCSS 4 + DaisyUI 5
- Optional: PostgreSQL > 10

## Installation <a name="installation"></a>

To get started, clone this repository and `cd` to the root directory

```
$ git clone https://github.com/stackofsugar/golibrary
$ cd golibrary/
```

To install backend dependencies, you will need the same versions of Ruby used to build Golibrary, which you can find using the `cat` command as follows:

```
$ cat .ruby-version
<Ruby version number>
```

Then, install [Ruby](https://www.ruby-lang.org/en/documentation/installation/) at that version, or use a version manager (I reccomend [mise](https://mise.jdx.dev/))

### Rails app Configuration

1. Install bundle using `bundle install`. Rebundle if you face problems with `rm -f Gemfile.lock`
1. Create the DB using `bin/rails db:create`
1. Migrate the DB using `bin/rails db:migrate`
1. Seed the DB using `bin/rails db:seed`
1. Run the server using `bin/dev`. If you face any problems with target IP or Port, you can change them in `bin/dev` file.

This app is pre-configured to use SQLite for simplicity, but can be swapped for PostgreSQL by commenting out relevant parts of `database.yml` and adding `pg` gem.

## Demo Account <a name="account"></a>

| Email Address     | Password    | Admin? |
| :---------------- | :---------- | :----- |
| john@example.com  | Password123 | true   |
| doe@example.com   | Password123 | true   |
| bill@example.com  | Password123 | true   |
| andy@example.com  | Password123 | true   |
| chris@example.com | Password123 | true   |
| mary@example.com  | Password123 | true   |
| susie@example.com | Password123 | true   |

## Requirements Checklist <a name="checklist"></a>

- [x] Authentication
- [x] Registrasi
- [x] Navbar
- [x] Upload Konten CRUD

### Additional Features

- Book index/catalog
- Book show and edit
