require 'csv'

def input_memo
  puts "メモを入力して「s」を押すと保存されます"
  lines = []

  loop do
    line = gets.chomp

    if line == 's'
      puts "保存されました！"
      break
    else 
      lines << line
    end
  end

  lines.join("\n")
end

 #新規作成
def create_csv
  puts "拡張子を除いたファイル名を入力してください"
  filename = gets.chomp.strip + '.csv'

  content = input_memo #メモ内容

  CSV.open(filename, 'w') do |csv|
    csv << [content]
  end

  puts "#{filename}を保存しました"
end

#既存ファイルの編集
def edit_csv
  puts "編集するファイル名を入力してください"
  filename = gets.chomp.strip
  filename += '.csv' unless filename.end_with? ('.csv')

  unless File.exist?(filename)
    puts "ファイル名が見つかりません。再入力してください"
    return
  end

  content = input_memo

  CSV.open(filename, 'a') do |csv|
    csv << [content]
  end

  puts "メモに追加しました"
end

#メインの処理
loop do
  puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"
  choice = gets.chomp

  case choice
  when "1"
    create_csv
  when "2"
    edit_csv
 else 
   puts "[1か2を入力してください]"
 end
end


