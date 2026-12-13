# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name     = "minimal"
  spec.version  = "0"
  spec.authors  = ["Ruoyu Zhong"]
  spec.email    = ["zhongruoyu@outlook.com"]
  spec.summary  = "A minimalist Jekyll blog theme."
  spec.homepage = "https://github.com/ZhongRuoyu/jekyll-minimal"
  spec.license  = "MIT"
  spec.metadata = {
    "rubygems_mfa_required" => "true"
  }

  # Liquid 4.0.4 requires bigdecimal without declaring it as a dependency.
  # https://github.com/Shopify/liquid/pull/2163
  spec.add_dependency "bigdecimal"
  spec.add_dependency "jekyll", "~> 4"
  spec.add_dependency "jekyll-seo-tag"

  spec.files =
    `git ls-files -z`
    .split("\x0")
    .select do |f|
      f.match?(%r{^(
        _data/|
        _includes/|
        _layouts/|
        _sass/|
        assets/|
        _config\.yml$|
        LICENSE$|
        README\.md$
      )}x)
    end
end
