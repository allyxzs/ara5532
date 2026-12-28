# Command-line demo for ARA 5532 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5532"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5532.summary(lang)
puts Ara5532.privacy_note(lang)
puts
puts "== Ideas =="
Ara5532::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5532.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5532.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5532.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5532::Task.new("venue", true), Ara5532::Task.new("cake")]
guests = [Ara5532::Guest.new("Ana", 1, true), Ara5532::Guest.new("Bob", 1)]
moments = [Ara5532::Moment.new("19:00", "arrival"), Ara5532::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5532.tasks_done(tasks)}/#{tasks.size} (#{Ara5532.progress(Ara5532.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5532.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5532.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5532.budget_share(195.5, guests.size)}"
puts Ara5532.retrospective(moments, lang)
puts Ara5532.welcome("Allyson", lang)
