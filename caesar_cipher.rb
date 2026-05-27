# cifra de Cesar

def caesar_cipher (mensagem, id_desloc)
  id_desloc = id_desloc.to_i
  alfabeto = "a".upto("z").to_a
  msg_cripto = ''
  
  mensagem.each_char do |charact|
    letra_downcase = charact.downcase
    if alfabeto.include?(letra_downcase)
      posicao_letra_alfa = alfabeto.find_index(letra_downcase) - 26 #inteiro negativo em relação a posição da letra até o z no alfabeto
      subs_letra = alfabeto[posicao_letra_alfa + id_desloc]
      
      if (letra_downcase == charact) == false
        subs_letra = subs_letra.upcase
      end
      charact = subs_letra
    end
    
    msg_cripto << charact
  
  end
  
  # puts msg_cripto
  return msg_cripto

end

# example: caesar_cipher('what', 3)