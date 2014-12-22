class Language
  include Mongoid::Document
  field :lingua, type: String
  field :numero, type: Integer
  field :nome, type: String
  field :link_bandiera, type: String
end
