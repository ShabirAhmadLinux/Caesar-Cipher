def caesar_cipher(string,shift)
  alphabets_lower="abcdefghijklmnopqrstuvwxyz"
  alphabets_upper=alphabets_lower.upcase
  characters=string.split('')
  characters=characters.map do|character|
    if character>='a' and character<='z'
       alphabets_lower[(character.ord-97+shift)%26]
    elsif character>='A' and character<='Z'
      alphabets_upper[(character.ord-65+shift)%26]
    else
      character
    end
  end
  return characters.join('')
end

puts caesar_cipher("What a string!",5)