# Command-line demo for ARA 4134 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4134"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4134.summary(lang)
puts Ara4134.privacy_note(lang)
puts
puts "== Ideas =="
Ara4134::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4134.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4134.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4134.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4134::Task.new("venue", true), Ara4134::Task.new("cake")]
guests = [Ara4134::Guest.new("Ana", 1, true), Ara4134::Guest.new("Bob", 1)]
moments = [Ara4134::Moment.new("19:00", "arrival"), Ara4134::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4134.tasks_done(tasks)}/#{tasks.size} (#{Ara4134.progress(Ara4134.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4134.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4134.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4134.budget_share(195.5, guests.size)}"
puts Ara4134.retrospective(moments, lang)
puts Ara4134.welcome("Allyson", lang)
