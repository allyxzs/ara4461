# Command-line demo for ARA 4461 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4461"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4461.summary(lang)
puts Ara4461.privacy_note(lang)
puts
puts "== Ideas =="
Ara4461::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4461.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4461.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4461.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4461::Task.new("venue", true), Ara4461::Task.new("cake")]
guests = [Ara4461::Guest.new("Ana", 1, true), Ara4461::Guest.new("Bob", 1)]
moments = [Ara4461::Moment.new("19:00", "arrival"), Ara4461::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4461.tasks_done(tasks)}/#{tasks.size} (#{Ara4461.progress(Ara4461.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4461.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4461.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4461.budget_share(195.5, guests.size)}"
puts Ara4461.retrospective(moments, lang)
puts Ara4461.welcome("Allyson", lang)
