require_relative './task'

module DSL 
  def task(*args, &blocks)
    Task.define_task(*args, &blocks)
  end
end
