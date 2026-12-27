# Command-line demo for ARA 5313 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5313"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5313.summary(lang)
puts Ara5313.privacy_note(lang)
puts
puts "== Ideas =="
Ara5313::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5313.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5313.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5313.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5313::Task.new("venue", true), Ara5313::Task.new("cake")]
guests = [Ara5313::Guest.new("Ana", 1, true), Ara5313::Guest.new("Bob", 1)]
moments = [Ara5313::Moment.new("19:00", "arrival"), Ara5313::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5313.tasks_done(tasks)}/#{tasks.size} (#{Ara5313.progress(Ara5313.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5313.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5313.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5313.budget_share(195.5, guests.size)}"
puts Ara5313.retrospective(moments, lang)
puts Ara5313.welcome("Allyson", lang)
