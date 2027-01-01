## jekyll-theme-iLotus

A split fork version of [pizn/iLotus](https://github.com/pizn/iLotus), packaged as a Jekyll theme gem.

### Requirements

- Ruby 2.7+
- Jekyll 4.3+ (uses Dart Sass and theme data files)

### Installation

The gem is not published on RubyGems yet, so install it from GitHub by adding this to your `Gemfile`:

```ruby
gem "jekyll-theme-ilotus", github: "ik0r/jekyll-theme-iLotus", branch: "master"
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

- `index.html` with `layout: home`
- `archives.html` with `layout: archives` and `permalink: /archives.html`
- `tags.html` with `layout: tags` and `permalink: /tags.html`
- `contact.html` with `layout: page` (linked from the default menu)

Example `index.html`:

```markdown
---
layout: home
---
```

Optional `404.html` using the bundled 404 layout and illustration:

```markdown
---
layout: 404
permalink: /404.html
title: 404 Not Found
---

<p>抱歉，你访问的页面不存在。</p>
```

See the live demo at <https://isay.me/jekyll-theme-iLotus/>. Its source lives on the `gh-pages` branch and is built and deployed by GitHub Actions.

### Configuration

Theme defaults live in `_data/iLotus.yml`:

```yaml
copyright:
  begin_year: 2011

columns: 1

home:
  featured_limit: 4
  recent_limit: 4

labels:
  nav: 主导航
  home: 首页
  archives: 文章归档
  recent_posts: 近期文章
  related_pages: 相关页面
  published: 发布于
  license_notice: "声明: 本文采用"
  license_attribution: "授权。转载请注明转自:"
  license_title: "署名-非商业性使用-相同方式共享"

nav_items:
  - title: 首页
    url: /
    icon: fa-solid fa-house
    class: home
  - title: 文章归档
    url: /archives.html
    icon: fa-solid fa-bars
  - title: 文章标签
    url: /tags.html
    icon: fa-solid fa-tags

menu_items:
  - title: 关于我
    url: /contact.html
    icon: fa-solid fa-user
```

To override them, create `_data/iLotus.yml` in your site; site data is deep-merged over the theme defaults. Icons use [Font Awesome 7](https://fontawesome.com/) class names (`fa-solid fa-*`).

- `columns`: set to `2` to enable two-column post layout on wide screens.
- `home.featured_limit` / `home.recent_limit`: control how many posts appear in the home page blocks.
- `labels`: UI strings, useful for customizing or translating the interface.
- `body_class`: set `body_class: iLight` in `_config.yml` to enable the bundled light theme, or set `body_class` in a page's front matter for a single page.

### Custom includes

The layouts call four empty hook files that you can override in your site's `_includes/` directory:

- `custom-head-pre.html`: inside `<head>`, before `{% seo %}`
- `custom-head-post.html`: inside `<head>`, after the stylesheet
- `custom-body-pre.html`: right after `<body>`
- `custom-body-post.html`: right before `</body>`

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

This repository itself has no pages or posts; the demo site source is on the `gh-pages` branch. To preview the theme locally, check out that branch or build a separate test site that references this repository via `Gemfile`.

```sh
bundle install
bundle exec jekyll build
```

### License

MIT
