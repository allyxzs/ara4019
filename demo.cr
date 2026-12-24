# Command-line demo for ARA 4019 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4019"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4019.summary(lang)
puts Ara4019.privacy_note(lang)
puts
puts "== Ideas =="
Ara4019::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4019.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4019.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4019.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4019::Task.new("venue", true), Ara4019::Task.new("cake")]
guests = [Ara4019::Guest.new("Ana", 1, true), Ara4019::Guest.new("Bob", 1)]
moments = [Ara4019::Moment.new("19:00", "arrival"), Ara4019::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4019.tasks_done(tasks)}/#{tasks.size} (#{Ara4019.progress(Ara4019.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4019.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4019.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4019.budget_share(195.5, guests.size)}"
puts Ara4019.retrospective(moments, lang)
puts Ara4019.welcome("Allyson", lang)
