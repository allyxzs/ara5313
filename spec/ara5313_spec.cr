require "spec"
require "../src/ara5313"

describe Ara5313 do
  it "identifies itself in three languages" do
    Ara5313.summary("en").should contain("ARA 5313")
    Ara5313.summary("pt").should contain("ARA 5313")
    Ara5313.summary("es").should contain("ARA 5313")
  end

  it "has ideas in EN, PT and ES" do
    Ara5313::IDEAS.size.should eq(4)
    Ara5313::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5313.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5313::Task.new("a", true), Ara5313::Task.new("b")]
    Ara5313.tasks_done(tasks).should eq(1)
    guests = [Ara5313::Guest.new("Ana", 1, true), Ara5313::Guest.new("Bob", 2)]
    Ara5313.confirmed_count(guests).should eq(1)
    Ara5313.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5313.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5313::Moment.new("20:00", "toast"), Ara5313::Moment.new("19:00", "arrival")]
    Ara5313.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5313.search_ideas("", "en").size.should eq(4)
    Ara5313.privacy_note("en").should contain("device")
    Ara5313.privacy_note("pt").should contain("aparelho")
    Ara5313.privacy_note("es").should contain("dispositivo")
  end
end
