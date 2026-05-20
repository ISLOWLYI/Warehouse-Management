module FormHelper
  def form_field_with_error(form, attribute, label_text, type: :text_field, required: false, **options)
    has_error = form.object.errors[attribute].any?
    error_messages = form.object.errors[attribute].join(", ")

    choices = options.delete(:choices)
    extra_class = options.delete(:class) || ""

    base_classes = "w-full px-3 py-2 border rounded-md focus:outline-none focus:ring-2 transition"
    error_classes = has_error ? "border-red-500 focus:ring-red-500 bg-red-50" : "border-gray-300 focus:ring-[#2F6B3F]"
    input_classes = "#{base_classes} #{error_classes} #{extra_class}".strip

    label_classes = "block text-sm font-medium text-gray-700 mb-1"
    label_classes += " after:content-['*'] after:text-red-500 after:ml-0.5" if required

    content_tag(:div, class: "mb-1") do
      safe_join([
        form.label(attribute, label_text, class: label_classes),
        case type
        when :text_field then form.text_field(attribute, class: input_classes, required: required, **options)
        when :email_field then form.email_field(attribute, class: input_classes, required: required, **options)
        when :password_field then form.password_field(attribute, class: input_classes, required: required, **options)
        when :number_field then form.number_field(attribute, class: input_classes, required: required, **options)
        when :select then form.select(attribute, choices || [], {}, class: input_classes, required: required, **options)
        else form.text_field(attribute, class: input_classes, required: required, **options)
        end,
        (content_tag(:p, error_messages, class: "text-red-600 text-xs mt-1") if has_error)
      ].compact)
    end
  end
end
