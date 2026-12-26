# Command-line demo for ARA 4372 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4372"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4372.summary(lang)
puts Ara4372.privacy_note(lang)
puts
puts "== Ideas =="
Ara4372::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4372.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4372.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4372.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4372::Task.new("venue", true), Ara4372::Task.new("cake")]
guests = [Ara4372::Guest.new("Ana", 1, true), Ara4372::Guest.new("Bob", 1)]
moments = [Ara4372::Moment.new("19:00", "arrival"), Ara4372::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4372.tasks_done(tasks)}/#{tasks.size} (#{Ara4372.progress(Ara4372.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4372.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4372.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4372.budget_share(195.5, guests.size)}"
puts Ara4372.retrospective(moments, lang)
puts Ara4372.welcome("Allyson", lang)
