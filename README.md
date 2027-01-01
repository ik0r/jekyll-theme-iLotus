## jekyll-theme-iLotus

A split fork version of [pizn/iLotus](https://github.com/pizn/iLotus), packaged as a Jekyll theme gem.

### Requirements

- Ruby 2.7+
- Jekyll 4.3+ (uses Dart Sass and theme data files)

### Installation

Add the theme to your `Gemfile`:

```ruby
gem "jekyll-theme-ilotus"
```

Then run `bundle install`.

Add the theme and its plugins to `_config.yml`:

```yaml
theme: jekyll-theme-ilotus

plugins:
  - jekyll-feed
  - jekyll-seo-tag
```

### Pages

A theme gem cannot ship pages, so create these pages in your site if you want them:

```markdown
---
layout: home
---
```

- `index.html` with `layout: home`
- `archives.html` with `layout: archives` and `permalink: /archives.html`
- `tags.html` with `layout: tags` and `permalink: /tags.html`
- `contact.html` with `layout: page` (linked from the default menu)

See the live demo at <https://isay.me/jekyll-theme-iLotus/>. Its source lives on the `gh-pages` branch and is built and deployed by GitHub Actions.

### Configuration

Theme defaults live in `_data/iLotus.yml`:

```yaml
copyright:
  begin_year: 2011
columns: 1
nav_items:
  - title: 首页
    url: /
    icon: fa-solid fa-house
    class: home
menu_items:
  - title: 关于我
    url: /contact.html
    icon: fa-solid fa-user
```

To override them, create `_data/iLotus.yml` in your site; site data is deep-merged over the theme defaults. Icons use [Font Awesome 7](https://fontawesome.com/) class names (`fa-solid fa-*`).

### Comments

Disqus is supported and only rendered in production (`JEKYLL_ENV=production`):

```yaml
comments:
  provider: disqus
  disqus:
    shortname: your-disqus-shortname
```

Add `comments: true` to the front matter of posts or pages to enable them.

### Development

```sh
bundle install
bundle exec jekyll serve
```
