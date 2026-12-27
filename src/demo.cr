# Command-line demo for ARA 5238 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5238"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5238.summary(lang)
puts Ara5238.privacy_note(lang)
puts
puts "== Ideas =="
Ara5238::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5238.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5238.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5238.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5238::Task.new("venue", true), Ara5238::Task.new("cake")]
guests = [Ara5238::Guest.new("Ana", 1, true), Ara5238::Guest.new("Bob", 1)]
moments = [Ara5238::Moment.new("19:00", "arrival"), Ara5238::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5238.tasks_done(tasks)}/#{tasks.size} (#{Ara5238.progress(Ara5238.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5238.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5238.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5238.budget_share(195.5, guests.size)}"
puts Ara5238.retrospective(moments, lang)
puts Ara5238.welcome("Allyson", lang)
