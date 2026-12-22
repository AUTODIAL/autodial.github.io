# frozen_string_literal: true

require "minitest/autorun"
require "nokogiri"
require "set"

class RenderedSiteTest < Minitest::Test
  SITE_ROOT = File.expand_path("../_site", __dir__)
  PRIMARY_PAGES = {
    "index.html" => {
      title: "Home",
      description: "AutoDIAL develops autonomous materials-discovery platforms, high-throughput experiments, and " \
                   "trustworthy AI at the University of Toronto."
    },
    "news.html" => {
      title: "News & Updates",
      description: "News, research updates, publications, and group activities from AutoDIAL."
    },
    "research.html" => {
      title: "Research",
      description: "Explore AutoDIAL research in AI for materials discovery, autonomous experimentation, electrochemistry, " \
                   "and trustworthy scientific AI."
    },
    "publications.html" => {
      title: "Publications",
      description: "Reviewed research publications from the AutoDIAL group."
    },
    "software.html" => {
      title: "Software",
      description: "Explore open-source scientific software developed by the AutoDIAL research group."
    },
    "sdls.html" => {
      title: "Self Driving Labs",
      description: "Explore AutoDIAL self-driving laboratory platforms for corrosion mapping, electrochemistry, " \
                   "and battery research."
    },
    "group_members.html" => {
      title: "Group Members and Alumni",
      description: "Meet the researchers, students, automation specialists, and alumni of the AutoDIAL research group."
    },
    "openings.html" => {
      title: "Openings",
      description: "Current research and employment opportunities with the AutoDIAL group."
    },
    "contact.html" => {
      title: "Contact",
      description: "Contact the AutoDIAL research group at the University of Toronto."
    }
  }.freeze
  EXPECTED_NAVIGATION = {
    "Home" => "/",
    "Research" => "/research",
    "Self Driving Labs" => "/sdls",
    "Group Members" => "/group_members",
    "Publications" => "/publications",
    "Software" => "/software",
    "News" => "/news",
    "Openings" => "/openings",
    "Contact" => "/contact"
  }.freeze
  INLINE_EVENT_ATTRIBUTES = %w[
    onclick ondblclick onkeydown onkeypress onkeyup onmousedown onmouseenter
    onmouseleave onmousemove onmouseout onmouseover onmouseup
  ].freeze

  def setup
    missing_pages = PRIMARY_PAGES.keys.reject { |path| File.file?(File.join(SITE_ROOT, path)) }
    assert_empty missing_pages, "Run `make build` first; missing generated pages: #{missing_pages.join(', ')}"
  end

  def test_primary_pages_have_unique_specific_metadata
    titles = Set.new
    descriptions = Set.new

    each_primary_page do |path, document, expected|
      title = document.at_css("title")&.text&.strip
      description = document.at_css('meta[name="description"]')&.[]("content")&.strip

      assert_includes title, expected.fetch(:title), "#{path} has the wrong document title"
      assert_equal expected.fetch(:description), description, "#{path} has the wrong description"
      assert titles.add?(title), "Duplicate primary-page title: #{title.inspect}"
      assert descriptions.add?(description), "Duplicate primary-page description: #{description.inspect}"
    end
  end

  def test_primary_pages_expose_understandable_landmarks_and_headings
    each_primary_page do |path, document, _expected|
      assert_equal "en-US", document.at_css("html")&.[]("lang"), "#{path} must declare its language"
      assert_equal 1, document.css("main#main_content").length, "#{path} must have one main landmark"
      assert_equal 1, document.css("nav#sidebar").length, "#{path} must have one primary navigation landmark"
      refute_empty document.css("main#main_content h1"), "#{path} must have a visible content heading"

      skip_link = document.at_css('a.skip-link[href="#main_content"]')
      refute_nil skip_link, "#{path} must provide a skip link"
      assert_equal "Skip to main content", skip_link.text.strip
    end
  end

  def test_primary_navigation_is_complete_and_stable
    each_primary_page do |path, document, _expected|
      actual = document.css("nav#sidebar a").to_h { |link| [link.text.strip, link["href"]] }
      assert_equal EXPECTED_NAVIGATION.keys, actual.keys, "#{path} has the wrong navigation order"

      EXPECTED_NAVIGATION.each do |label, href|
        assert_equal href, actual[label], "#{path} has an incorrect #{label.inspect} navigation target"
      end

      current = document.css("nav#sidebar a[aria-current]")
      expected_href = path == "index.html" ? "/" : "/#{File.basename(path, '.html')}"
      assert_equal [expected_href], current.map { |link| link["href"] }, "#{path} must mark only its own navigation link"
      assert_equal "page", current.first["aria-current"]
    end
  end

  def test_news_article_marks_news_as_current_section
    path = Dir.glob(File.join(SITE_ROOT, "news", "**", "index.html")).first
    refute_nil path, "Expected a rendered news article"
    current = Nokogiri::HTML(File.read(path)).css("nav#sidebar a[aria-current]")
    assert_equal ["/news"], current.map { |link| link["href"] }
    assert_equal "location", current.first["aria-current"]
  end

  def test_publication_news_links_to_approved_papers
    document = Nokogiri::HTML(File.read(File.join(SITE_ROOT, "news.html")))
    cards = document.css(".news-card--publication")
    assert_equal 23, cards.length
    cards.each do |card|
      doi = card["data-doi"]
      refute_nil doi
      assert card.at_css('a[href^="/publications#publication-"]'), "Missing bibliography link for #{doi}"
      assert card.at_css('a[href^="https://doi.org/"]'), "Missing DOI link for #{doi}"
    end
    ampere = document.at_css('.news-card[data-doi="10.1039/d4dd00203b"]')
    assert_equal "Daniel", ampere.at_css(".news-card__congratulations a").text.strip
    assert_includes ampere.at_css(".news-card__description").text, "Jehad Abed and Yang Bai"

    cantor = document.at_css('.news-card[data-doi="10.1016/j.apmt.2026.103178"]')
    refute_nil cantor
    assert_equal "April 2026", cantor.at_css("time").text.strip
    assert_equal %w[Changjun Daniel], cantor.css(".news-card__congratulations a").map { |link| link.text.strip }
    assert_equal "/publications#publication-b2cde3e2e9f6", cantor.at_css('a[href^="/publications#publication-"]')["href"]

    trustworthy_ai = document.at_css('.news-card[data-doi="10.1038/s43588-026-01077-8"]')
    refute_nil trustworthy_ai
    assert_equal "December 2026", trustworthy_ai.at_css("time").text.strip
    assert_equal %w[Benhour Ashley], trustworthy_ai.css(".news-card__congratulations a").map { |link| link.text.strip }
    assert_equal ["/group_members#benhour-amirian", "/group_members#ashley-dale"],
                 trustworthy_ai.css(".news-card__congratulations a").map { |link| link["href"] }
    assert_equal "/publications#publication-05de227363de",
                 trustworthy_ai.at_css('a[href^="/publications#publication-"]')["href"]
    assert_equal "https://doi.org/10.1038/s43588-026-01077-8",
                 trustworthy_ai.at_css('a[href^="https://doi.org/"]')["href"]

    bibliography = Nokogiri::HTML(File.read(File.join(SITE_ROOT, "publications.html")))
    journal = bibliography.at_css("#publication-05de227363de")
    assert_equal "journal", journal["data-publication-type"]
    assert_equal "Nature Computational Science", journal.at_css(".publication-card__venue cite").text.strip
    assert_equal "10.1038/s43588-026-01077-8", journal.at_css(".publication-card__doi a").text.strip
    assert_equal 1, bibliography.css("#publication-05de227363de").length

    alumni_papers = {
      "10.1039/d5dd00285k" => ["Shayan", "shayan-mousavi", "October 2025"],
      "10.1039/d4ta00982g" => ["Kangming", "kangming-li", "April 2024"],
      "10.1039/d4dd00159a" => ["Shayan", "shayan-mousavi", "October 2024"],
      "10.1016/j.matt.2023.10.027" => ["Kangming", "kangming-li", "December 2023"]
    }
    alumni_papers.each do |doi, (name, member_id, month)|
      card = document.at_css(%(.news-card[data-doi="#{doi}"]))
      refute_nil card, "Missing news card for #{doi}"
      assert_equal month, card.at_css("time").text.strip
      member_link = card.at_css(".news-card__congratulations a")
      assert_equal name, member_link.text.strip
      assert_equal "/group_members##{member_id}", member_link["href"]
    end
  end

  def test_software_catalog_includes_autorasor_demo_and_resources
    document = Nokogiri::HTML(File.read(File.join(SITE_ROOT, "software.html")))
    assert_equal 3, document.css(".software-card").length
    assert document.at_css('a[href="https://autodiallab.ca/AutoEIS/"]')
    assert document.at_css('img[src="/assets/images/software/autoeis.svg"]')
    assert document.at_css('img[src="/assets/images/software/autorec.svg"]')
    autorasor = document.at_css("#software-autorasor")
    refute_nil autorasor
    assert autorasor.at_css('img[src="/assets/images/software/autorasor-overview-800.webp"]')
    disclosure = autorasor.at_css("details.software-card__demo")
    refute_nil disclosure
    assert_equal "Watch demonstration (2:48)", disclosure.at_css("summary").text.strip
    refute disclosure.has_attribute?("open")
    video = disclosure.at_css('video[controls][preload="none"]')
    refute_nil video
    assert_equal "/assets/images/software/autorasor-demo-poster.webp", video["poster"]
    assert_equal "/assets/videos/software/autorasor-demo.mp4", video.at_css("source")["src"]
    assert autorasor.at_css('a[href="https://github.com/zzy-kevin/AutoRASOR"]')
    assert autorasor.at_css('a[href="https://arxiv.org/abs/2609.22411"]')
    assert_match(/SEM-FASTGym/, autorasor.at_css(".software-card__demo figcaption").text)
    assert document.at_css('script[src="/assets/js/software.js"]')
  end

  def test_home_research_overview_reaches_illustrated_research_areas
    home = parse("index.html")
    research = parse("research.html")
    sections = research.css("section.research-area")
    cards = home.css(".home-research__card")

    assert_equal 4, sections.length
    assert_equal sections.map { |section| "/research##{section['id']}" }, cards.map { |card| card["href"] }
    assert_equal "/research", home.at_css(".home-research__all a")&.[]("href")

    sections.each do |section|
      assert section.at_css("h2"), "#{section['id']} has no heading"
      assert section.at_css(".research-area__topics li"), "#{section['id']} has no research directions"
      figure = section.at_css("figure.research-area__figure")
      assert figure&.at_css("img"), "#{section['id']} has no research figure"
      assert figure.at_css('figcaption a[href^="https://doi.org/"]'), "#{section['id']} has no figure source"
      assert figure.at_css('figcaption a[href^="/assets/images/research/"]'), "#{section['id']} has no larger figure link"
    end
  end

  def test_contact_page_pairs_visit_details_with_a_pinned_map
    document = parse("contact.html")
    assert document.at_css('.contact-intro a[href="mailto:jason.hattrick.simpers@utoronto.ca"]')
    assert_includes document.at_css(".contact-visit address").text, "184 College Street"

    map = document.at_css(".contact-visit__map iframe")
    refute_nil map
    assert_equal "lazy", map["loading"]
    assert_includes map["title"], "MJ54+M3"
    assert_includes map["src"], "q=MJ54%2BM3%2C%20Toronto%2C%20Ontario"
    assert document.at_css('a[href^="https://www.google.com/maps/dir/?api=1"]'), "Missing directions link outside the map"
  end

  def test_interactive_controls_have_accessible_names_and_safe_new_tabs
    each_primary_page do |path, document, _expected|
      document.css("a, button").each do |control|
        accessible_name = control["aria-label"].to_s.strip
        accessible_name = control.text.strip if accessible_name.empty?
        if accessible_name.empty?
          accessible_name = control.at_css("img")&.[]("alt").to_s.strip
        end

        refute_empty accessible_name, "#{path} has an unnamed #{control.name}: #{control}"

        next unless control.name == "a" && control["target"] == "_blank"

        rel_values = control["rel"].to_s.split
        assert_includes rel_values, "noopener", "#{path} has an unsafe target=_blank link"
        assert_includes rel_values, "noreferrer", "#{path} has an unsafe target=_blank link"
      end
    end
  end

  def test_images_reserve_space_and_have_alternative_text
    each_primary_page do |path, document, _expected|
      document.css("img").each do |image|
        refute_empty image["alt"].to_s.strip, "#{path} has an image without alternative text: #{image['src']}"
        assert_match(/\A\d+\z/, image["width"].to_s, "#{path} image is missing numeric width: #{image['src']}")
        assert_match(/\A\d+\z/, image["height"].to_s, "#{path} image is missing numeric height: #{image['src']}")
      end
    end
  end

  def test_primary_pages_have_no_duplicate_ids_or_inline_event_handlers
    each_primary_page do |path, document, _expected|
      duplicate_ids = document.xpath("//*[@id]").map { |node| node["id"] }.tally.select { |_id, count| count > 1 }
      assert_empty duplicate_ids, "#{path} has duplicate IDs: #{duplicate_ids.keys.join(', ')}"

      selector = INLINE_EVENT_ATTRIBUTES.map { |attribute| "//*[@#{attribute}]" }.join(" | ")
      inline_handlers = document.xpath(selector)
      assert_empty inline_handlers, "#{path} uses inline event handlers; bind behavior from a script instead"
    end
  end

  def test_member_dialogs_have_complete_accessibility_relationships
    document = parse("group_members.html")

    document.css(".person-trigger").each do |trigger|
      dialog_id = trigger["aria-controls"]
      dialog = document.at_css("##{dialog_id}")

      assert_equal "dialog", trigger["aria-haspopup"]
      refute_nil dialog, "Missing dialog controlled by #{trigger['data-member-id']}"
      assert_equal "dialog", dialog["role"]
      assert_equal "true", dialog["aria-modal"]
      assert dialog.key?("hidden"), "#{dialog_id} must be hidden before interaction"
      refute_nil document.at_css("##{dialog['aria-labelledby']}"), "#{dialog_id} has a broken aria-labelledby"
      refute_nil document.at_css("##{dialog['aria-describedby']}"), "#{dialog_id} has a broken aria-describedby"
    end
  end

  def test_corrosion_map_video_has_a_clear_browser_contract
    document = parse("sdls.html")
    video = document.at_css("video")

    refute_nil video, "Self Driving Labs page must contain the CorrosionMAP video"
    assert video.key?("controls"), "CorrosionMAP video must expose browser controls"
    assert video.key?("playsinline"), "CorrosionMAP video must play inline on mobile"
    assert_equal "metadata", video["preload"]
    assert_equal "/assets/images/lab/corrosion_map_1-poster.webp", video["poster"]

    source = video.at_css('source[type="video/mp4"]')
    refute_nil source, "CorrosionMAP video must declare an MP4 source"
    assert_equal "/assets/images/lab/corrosion_map_1.mp4", source["src"]
  end

  private

  def each_primary_page
    PRIMARY_PAGES.each do |path, expected|
      yield path, parse(path), expected
    end
  end

  def parse(path)
    Nokogiri::HTML(File.read(File.join(SITE_ROOT, path)))
  end
end
