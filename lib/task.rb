class Task 
  attr_accessor :name, :args, :block
  def initialize(name, args, block)
    @name = name
    @args = args
    @block = block
  end

  def self.define_task(*args, &blocks)
    name, args = self.parse(args)
    new(name, args, blocks)
  end

  private

  def self.parse(args)
    name = args.shift
    args_names = if args.size == 1 && args.first.respond_to?(:to_ary)
      args.first.to_ary
    else
      args
    end
    [name, args_names]
  end
end

