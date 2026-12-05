require 'cgi'
require 'rdoc'
require 'rdoc/markdown'
require 'rdoc/markup/to_html'

docs = File.expand_path('../docs', __dir__)
source = File.read(File.join(docs, 'report.md'), encoding: 'UTF-8')
section_start = /(?=^<a id="[a-z0-9-]+"><\/a>\r?\n\r?\n## )/
intro, *sections = source.split(section_start)
options = RDoc::Options.new
options.output_decoration = false
options.pipe = true
render = lambda do |markdown|
  RDoc::Markdown.parse(markdown).accept(RDoc::Markup::ToHtml.new(options)).strip
end

navigation = sections.map do |section|
  id, title = section.match(/\A<a id="([a-z0-9-]+)"><\/a>\s+## ([^\r\n]+)/).captures
  %(<a href="##{id}">#{CGI.escapeHTML(title)}</a>)
end.join("\n    ")
content = sections.map { |section| "<section>\n#{render.call(section)}\n</section>" }.join("\n\n")

html = <<~HTML
  <!doctype html>
  <!-- Generated from report.md by scripts/render-report.rb. -->
  <html lang="ko">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width,initial-scale=1">
    <meta name="description" content="Pickle AI 미니앱 실행 환경, 데이터, 공유·배포 및 자동화에 관한 기술 조사 보고서">
    <title>피클 미니앱 시스템 조사 보고서 | Pick-le</title>
    <link rel="stylesheet" href="style.css">
  </head>
  <body>
  <a class="skip" href="#main">본문으로 이동</a>
  <aside>
    <a class="logo" href="#top">Pick<span>–</span>le <small>RESEARCH LAB</small></a>
    <nav aria-label="보고서 목차">
      #{navigation}
      <a class="nav-detail" href="report.md" download>Markdown 원본 다운로드</a>
    </nav>
  </aside>
  <main id="main" class="report">
    <header id="top">
  #{render.call(intro)}
    </header>
  #{content}
    <footer>Pick-le Research Lab · 공개 자료 기반 독립 조사 · <a href="https://github.com/isurit/Pick-le">GitHub 저장소</a></footer>
  </main>
  </body>
  </html>
HTML

destination = File.join(docs, 'index.html')
if ARGV == ['--check']
  abort 'docs/index.html is out of date. Run ruby scripts/render-report.rb.' unless File.read(destination, encoding: 'UTF-8') == html
else
  File.write(destination, html, encoding: 'UTF-8')
end
