class Docter < ApplicationRecord
  has_many :patients, dependent: :destroy
  accepts_nested_attributes_for :patients
end
