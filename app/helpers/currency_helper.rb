module CurrencyHelper
  def format_brl(value)
    number_to_currency(value || 0, unit: "R$ ", separator: ",", delimiter: ".")
  end
end
