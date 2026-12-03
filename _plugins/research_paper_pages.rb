# Populate only pages that opt in with research_key; the bibliography remains
# the single source for their visible content and Google Scholar metadata.
require "jekyll/scholar"
require "uri"

module Jekyll
  class ResearchPaperPagesGenerator < Generator
    priority :low

    def generate(site)
      pages = site.pages.select { |page| page.data["research_key"] }
      return if pages.empty?

      config = site.config.fetch("scholar")
      source = config.fetch("source").sub(%r{\A/+}, "")
      bibliography = BibTeX.open(File.join(site.source, source, config.fetch("bibliography")))
      bibliography.replace_strings if config.fetch("replace_strings", true)
      bibliography.join if config.fetch("join_strings", true)
      bibliography.parse_names

      pages.each do |page|
        key = page.data.fetch("research_key")
        entry = bibliography[key]
        raise Errors::FatalException, "Unknown research paper: #{key}" unless entry

        missing = %w[title author year abstract pdf].select { |field| entry[field].to_s.strip.empty? }
        unless missing.empty?
          raise Errors::FatalException, "Research paper #{key} is missing: #{missing.join(', ')}"
        end

        entry = entry.convert(*Array(config["bibtex_filters"]))
        authors = entry.author.map do |name|
          %i[first prefix last suffix].map { |part| name[part].to_s.strip }.reject(&:empty?).join(" ")
        end
        paper = %w[title year abstract pdf ssrn].to_h { |field| [field, entry[field].to_s.strip] }
        pdf_url = URI.parse(paper.fetch("pdf"))
        unless pdf_url.is_a?(URI::HTTP) && pdf_url.host
          raise Errors::FatalException, "Research paper #{key} needs an absolute PDF URL"
        end

        paper["authors"] = authors
        paper["author_line"] = authors.length > 1 ? "#{authors[0...-1].join(', ')} and #{authors.last}" : authors.first
        page.data["paper"] = paper
        page.data["title"] = paper.fetch("title")
        page.data["description"] = "Working paper by #{paper.fetch('author_line')}."
      end
    end
  end
end
