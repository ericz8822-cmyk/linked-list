require_relative 'node' # rubocop:disable Style/FrozenStringLiteralComment

class LinkedList # rubocop:disable Style/Documentation
  def initialize
    @head = Node.new
  end

  def get_head # rubocop:disable Naming/AccessorMethodName
    @head
  end

  def append(value)
    if @head.value.nil?
      @head.value = value
    else
      tail = @head
      tail = tail.next_node until tail.next_node.nil?
      new_tail = Node.new(value)
      tail.next_node = new_tail
    end
  end

  def prepend(value)
    if @head.value.nil?
      @head.value = value
    else
      new_head = Node.new(value, @head)
      @head = new_head
    end
  end

  def size # rubocop:disable Metrics/MethodLength
    if @head.value.nil?
      0
    else
      size = 1
      tail = @head
      until tail.next_node.nil?
        tail = tail.next_node
        size += 1
      end
      size
    end
  end

  def head
    return if @head.value.nil?

    @head.value
  end

  def tail
    return if @head.value.nil?

    tail = @head
    tail = tail.next_node until tail.next_node.nil?
    tail.value
  end

  def at(index)
    return if @head.value.nil?

    return if index >= size

    node = @head
    index.times do
      node = node.next_node
    end
    node.value
  end

  def shift
    return if @head.value.nil?

    out = @head.value
    @head = @head.next_node
    out
  end

  def pop # rubocop:disable Metrics/MethodLength
    return if @head.value.nil?

    if size == 1
      @head.value = nil
      return @head.value
    end

    new_tail = @head
    (size - 2).times do
      new_tail = new_tail.next_node
    end
    out = new_tail.next_node.value
    new_tail.next_node = nil
    out
  end

  def contains?(value)
    return false if @head.value.nil?

    node = @head
    return true if node.value == value

    until node.next_node.nil?
      node = node.next_node
      return true if node.value == value
    end
    false
  end

  def index(value)
    return if @head.value.nil?

    node = @head
    i = 0
    return i if node.value == value

    until node.next_node.nil?
      node = node.next_node
      i += 1
      return i if node.value == value
    end
  end

  def insert_at(index, *values) # rubocop:disable Metrics/MethodLength,Metrics/AbcSize
    n = size
    raise IndexError if index > n || index.negative? || !index.is_a?(Integer)

    return if values.empty?

    to_add = LinkedList.new
    values.each do |value|
      to_add.append(value)
    end
    tail = to_add.get_head
    (values.length - 1).times do
      tail = tail.next_node
    end

    if index.zero?
      origin_head = @head
      @head = to_add.get_head
      tail.next_node = origin_head
    elsif index == n
      node = @head
      (n - 1).times do
        node = node.next_node
      end
      node.next_node = to_add.get_head
    else
      node = @head
      (index - 1).times do
        node = node.next_node
      end
      origin_next_node = node.next_node
      node.next_node = to_add.get_head
      tail.next_node = origin_next_node
    end
  end

  def remove_at(index) # rubocop:disable Metrics/MethodLength
    n = size
    raise IndexError if index >= n || index.negative? || !index.is_a?(Integer)

    if index.zero?
      @head = @head.next_node
      return
    end

    node = @head
    (index - 1).times do
      node = node.next_node
    end
    node.next_node = if index == n - 1
                       nil
                     else
                       node.next_node.next_node
                     end
  end

  def to_s # rubocop:disable Metrics/MethodLength
    if @head.value.nil?
      ''
    else
      out = "( #{@head.value} )"
      tail = @head
      until tail.next_node.nil?
        tail = tail.next_node
        out += " -> ( #{tail.value} )"
      end
      out
    end
  end
end
