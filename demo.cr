# Command-line demo for ARA 5533 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5533"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5533.summary(lang)
puts Ara5533.privacy_note(lang)
puts
puts "== Ideas =="
Ara5533::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5533.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5533.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5533.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5533::Task.new("venue", true), Ara5533::Task.new("cake")]
guests = [Ara5533::Guest.new("Ana", 1, true), Ara5533::Guest.new("Bob", 1)]
moments = [Ara5533::Moment.new("19:00", "arrival"), Ara5533::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5533.tasks_done(tasks)}/#{tasks.size} (#{Ara5533.progress(Ara5533.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5533.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5533.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5533.budget_share(195.5, guests.size)}"
puts Ara5533.retrospective(moments, lang)
puts Ara5533.welcome("Allyson", lang)
