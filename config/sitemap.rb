# Set the host name for URL creation
SitemapGenerator::Sitemap.default_host = "https://www.boggy.jp"

SitemapGenerator::Sitemap.create do
  add homes_about_path
  add homes_access_path, priority: 0.7
  add homes_accident_repair_reception_path
  add homes_inspection_path, priority: 0.7
  add homes_repair_reception_path, priority: 0.7
end
