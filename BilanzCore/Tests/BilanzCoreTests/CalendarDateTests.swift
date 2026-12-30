import BilanzCore
import Testing

@Test func acceptsOnlyRealDays() {
    #expect(CalendarDate(year: 2024, month: 2, day: 29) != nil)
    #expect(CalendarDate(year: 2000, month: 2, day: 29) != nil)
    #expect(CalendarDate(year: 1900, month: 2, day: 29) == nil)
    #expect(CalendarDate(year: 2026, month: 2, day: 29) == nil)
    #expect(CalendarDate(year: 2026, month: 4, day: 31) == nil)
    #expect(CalendarDate(year: 2026, month: 13, day: 1) == nil)
    #expect(CalendarDate(year: 2026, month: 1, day: 0) == nil)
    #expect(CalendarDate(year: 10000, month: 1, day: 1) == nil)
}

@Test func convertsToAndFromText() throws {
    let date = try #require(CalendarDate("2026-01-05"))
    #expect(date == CalendarDate(year: 2026, month: 1, day: 5))
    #expect(date.description == "2026-01-05")
}

@Test(arguments: ["", "2026-1-5", "20260105", "2026-01-05T00:00", "2026-02-30", "-026-01-05"])
func rejectsTextThatIsNotADay(text: String) {
    #expect(CalendarDate(text) == nil)
}

@Test func ordersChronologically() throws {
    let dates = try ["2026-12-30", "2025-01-31", "2026-02-01"].map { try date($0) }
    #expect(dates.sorted().map(\.description) == ["2025-01-31", "2026-02-01", "2026-12-30"])
}
