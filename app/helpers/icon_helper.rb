# frozen_string_literal: true

module IconHelper
  # Available Phosphor icon styles
  ICON_STYLES = %w[regular bold thin light fill duotone].freeze
  DEFAULT_STYLE = 'regular'

  # Renders a Phosphor icon from the assets/icons directory
  #
  # @param name [String, Symbol] The icon name (without style suffix)
  # @param style [String, Symbol] The icon style (:regular, :bold, :thin, :light, :fill, :duotone)
  # @param options [Hash] Additional HTML attributes for the SVG element
  # @return [String] HTML safe SVG markup
  #
  # Examples:
  #   <%= icon "sun" %>
  #   <%= icon "moon", style: :bold %>
  #   <%= icon "chat-circle", style: :thin, class: "w-4 h-4" %>
  #   <%= icon "arrow-right", style: :fill, class: "w-5 h-5 text-blue-500" %>
  def icon(name, style: DEFAULT_STYLE, **options)
    style = normalize_style(style)
    icon_path = build_icon_path(name, style)
    
    unless icon_exists?(icon_path)
      Rails.logger.warn "Phosphor icon not found: #{icon_path}"
      return missing_icon_fallback(name, options)
    end

    svg_content = read_svg_file(icon_path)
    return missing_icon_fallback(name, options) if svg_content.blank?

    # Apply custom classes and attributes to the SVG
    apply_attributes_to_svg(svg_content, options)
  end

  private

  # Normalize style parameter to string and validate
  def normalize_style(style)
    normalized = style.to_s.downcase
    ICON_STYLES.include?(normalized) ? normalized : DEFAULT_STYLE
  end

  # Build the full path to the icon file
  def build_icon_path(name, style)
    suffix = style == 'regular' ? '' : "-#{style}"
    filename = "#{name}#{suffix}.svg"
    Rails.root.join('app', 'assets', 'icons', style, filename)
  end

  # Check if icon file exists
  def icon_exists?(path)
    File.exist?(path)
  end

  # Read and return SVG file content
  def read_svg_file(path)
    File.read(path)
  rescue => e
    Rails.logger.error "Error reading icon file #{path}: #{e.message}"
    nil
  end

  # Apply HTML attributes to SVG element
  def apply_attributes_to_svg(svg_content, options)
    # Parse the SVG to add attributes
    doc = Nokogiri::HTML::DocumentFragment.parse(svg_content)
    svg_element = doc.at_css('svg')
    
    return svg_content if svg_element.nil?

    # Remove problematic background rect that can cause visible borders
    bg_rect = svg_element.at_css('rect[fill="none"]')
    bg_rect&.remove

    # Apply custom attributes
    options.each do |key, value|
      next if value.blank?
      svg_element[key.to_s.dasherize] = value
    end

    # Ensure clean SVG attributes for proper styling
    svg_element['fill'] = 'none'
    svg_element['stroke'] = 'currentColor'

    doc.to_html.html_safe
  end

  # Fallback for missing icons
  def missing_icon_fallback(name, options)
    default_classes = options[:class] || 'w-4 h-4'
    content_tag :div, 
                "⚠️", 
                class: "inline-flex items-center justify-center #{default_classes} border border-dashed border-gray-400 text-gray-400 text-xs",
                title: "Missing icon: #{name}"
  end
end