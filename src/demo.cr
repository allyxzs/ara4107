# Command-line demo for ARA 4107 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4107"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4107.summary(lang)
puts Ara4107.privacy_note(lang)
puts
puts "== Ideas =="
Ara4107::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4107.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4107.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4107.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4107::Task.new("venue", true), Ara4107::Task.new("cake")]
guests = [Ara4107::Guest.new("Ana", 1, true), Ara4107::Guest.new("Bob", 1)]
moments = [Ara4107::Moment.new("19:00", "arrival"), Ara4107::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4107.tasks_done(tasks)}/#{tasks.size} (#{Ara4107.progress(Ara4107.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4107.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4107.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4107.budget_share(195.5, guests.size)}"
puts Ara4107.retrospective(moments, lang)
puts Ara4107.welcome("Allyson", lang)
