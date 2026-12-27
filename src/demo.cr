# Command-line demo for ARA 5407 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5407"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5407.summary(lang)
puts Ara5407.privacy_note(lang)
puts
puts "== Ideas =="
Ara5407::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5407.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5407.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5407.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5407::Task.new("venue", true), Ara5407::Task.new("cake")]
guests = [Ara5407::Guest.new("Ana", 1, true), Ara5407::Guest.new("Bob", 1)]
moments = [Ara5407::Moment.new("19:00", "arrival"), Ara5407::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5407.tasks_done(tasks)}/#{tasks.size} (#{Ara5407.progress(Ara5407.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5407.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5407.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5407.budget_share(195.5, guests.size)}"
puts Ara5407.retrospective(moments, lang)
puts Ara5407.welcome("Allyson", lang)
