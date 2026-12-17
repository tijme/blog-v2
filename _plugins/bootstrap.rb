require "bootstrap"

# The bootstrap gem only registers its SCSS with the legacy Ruby `sass` gem, not with Dart Sass.
Jekyll::Hooks.register :site, :after_init do |site|
  sass = site.config["sass"] ||= {}
  sass["load_paths"] = Array(sass["load_paths"]) | [Bootstrap.stylesheets_path]
end
