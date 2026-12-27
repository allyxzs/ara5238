require "spec"
require "../src/ara5238"

describe Ara5238 do
  it "identifies itself in three languages" do
    Ara5238.summary("en").should contain("ARA 5238")
    Ara5238.summary("pt").should contain("ARA 5238")
    Ara5238.summary("es").should contain("ARA 5238")
  end

  it "has ideas in EN, PT and ES" do
    Ara5238::IDEAS.size.should eq(4)
    Ara5238::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5238.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5238::Task.new("a", true), Ara5238::Task.new("b")]
    Ara5238.tasks_done(tasks).should eq(1)
    guests = [Ara5238::Guest.new("Ana", 1, true), Ara5238::Guest.new("Bob", 2)]
    Ara5238.confirmed_count(guests).should eq(1)
    Ara5238.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5238.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5238::Moment.new("20:00", "toast"), Ara5238::Moment.new("19:00", "arrival")]
    Ara5238.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5238.search_ideas("", "en").size.should eq(4)
    Ara5238.privacy_note("en").should contain("device")
    Ara5238.privacy_note("pt").should contain("aparelho")
    Ara5238.privacy_note("es").should contain("dispositivo")
  end
end
