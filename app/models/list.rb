class List < ApplicationRecord
  def body_items
    body.split(/[\r\n,]+/).map(&:strip).reject(&:empty?)
  end
end
