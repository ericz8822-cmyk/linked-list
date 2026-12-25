require_relative 'linked_list' # rubocop:disable Style/FrozenStringLiteralComment

list = LinkedList.new
puts list.size
puts list.head
puts list.tail
list.append('dog')
list.append('cat')
puts list.at(3)
puts list.at(1)
list.prepend('parrot')
list.prepend('hamster')
puts list.at(1)
puts list
puts list.size
puts list.head
puts list.tail
puts list.shift
puts list.size
puts list.head
puts list.pop
puts list.size
puts list.tail

list2 = LinkedList.new
puts list.pop
list2.append('dog')
puts list.pop
puts list.size
list2.append('alley')
list2.append('dhilan')
puts list2.contains?('dhilan')
puts list2.contains?('eric')
puts list2.index('alley')
puts list2.index('dhilan')
puts list2.index('dog')
puts list2.index('eric')

list3 = LinkedList.new
[*0..10].each do |i|
  list3.append(i)
end
puts list3
list3.remove_at(3)
puts list3
list3.remove_at(0)
puts list3
list3.remove_at(8)
puts list3
list3.remove_at(5)
puts list3

list3.insert_at(0, 1)
puts list3
list3.remove_at(0)
puts list3
list3.insert_at(0, 1, 2, 3)
puts list3
puts list3.size
list3.insert_at(10, 10, 11, 12, 13)
puts list3
puts list3.size
list3.pop
puts list3
list3.insert_at(3, 0, 0, 0, 0)
puts list3
list3.insert_at(9, 3)
puts list3
7.times do
  list3.remove_at(0)
end
puts list3
list3.insert_at(6, 7)
puts list3
