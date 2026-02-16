def find_password(rotations)
  zeros_count = 0
  dial = 50
  
  rotations.each do |rotation|
    offset = rotation[1..].to_i
    dial = case rotation[0]
           when "L" then dial - offset
           when "R" then dial + offset
           end
    if dial % 100 == 0
      zeros_count += 1
    end
  end
  zeros_count
end

input = File.readlines("data", chomp: true)
puts find_password(input)
