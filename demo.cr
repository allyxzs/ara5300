# Command-line demo for ARA 5300 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5300"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5300.summary(lang)
puts Ara5300.privacy_note(lang)
puts
puts "== Ideas =="
Ara5300::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5300.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5300.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5300.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5300::Task.new("venue", true), Ara5300::Task.new("cake")]
guests = [Ara5300::Guest.new("Ana", 1, true), Ara5300::Guest.new("Bob", 1)]
moments = [Ara5300::Moment.new("19:00", "arrival"), Ara5300::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5300.tasks_done(tasks)}/#{tasks.size} (#{Ara5300.progress(Ara5300.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5300.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5300.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5300.budget_share(195.5, guests.size)}"
puts Ara5300.retrospective(moments, lang)
puts Ara5300.welcome("Allyson", lang)
