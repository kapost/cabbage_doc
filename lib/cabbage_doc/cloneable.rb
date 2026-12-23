require 'yaml'

module CabbageDoc
  module Cloneable
    def clone
      YAML.unsafe_load(YAML.dump(self))
    end
  end
end
