# Demo source

Source for the demo site at <https://isay.me/jekyll-theme-iLotus/>.

Pushing to the `gh-pages` branch runs the `Build and deploy demo site`
GitHub Actions workflow, which builds with Jekyll 4.x and deploys the
generated `_site` to GitHub Pages.

```sh
bundle install
JEKYLL_ENV=production bundle exec jekyll build
```
