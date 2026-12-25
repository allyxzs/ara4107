require "spec"
require "../src/ara4107"

describe Ara4107 do
  it "identifies itself in three languages" do
    Ara4107.summary("en").should contain("ARA 4107")
    Ara4107.summary("pt").should contain("ARA 4107")
    Ara4107.summary("es").should contain("ARA 4107")
  end

  it "has pet care ideas in EN, PT and ES" do
    Ara4107::IDEAS.size.should eq(4)
    Ara4107::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara4107.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara4107::Task.new("a", true), Ara4107::Task.new("b")]
    Ara4107.tasks_done(tasks).should eq(1)
    guests = [Ara4107::Guest.new("Ana", 1, true), Ara4107::Guest.new("Bob", 2)]
    Ara4107.confirmed_count(guests).should eq(1)
    Ara4107.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara4107.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara4107::Moment.new("20:00", "toast"), Ara4107::Moment.new("19:00", "arrival")]
    Ara4107.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara4107.search_ideas("", "en").size.should eq(4)
    Ara4107.privacy_note("en").should contain("device")
    Ara4107.privacy_note("pt").should contain("aparelho")
    Ara4107.privacy_note("es").should contain("dispositivo")
  end
end
