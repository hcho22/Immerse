import Foundation

/// The age 16-or-over rule for signing in and hosting (V2-FR-03), as checked from a birth month and year (open check
/// OC-9). The screen asks for both freely, a neutral age screen in the FTC's words, never a checkbox; the answer stays on
/// the iPhone and only "confirmed" reaches the server. Sixteen because Clerk's terms bar an end user under 16 without
/// verifiable parental consent, which Immersia does not collect (ADR 0028's reconciliation note).
public enum AgeGate {
    public static let minimumAge = 16

    /// Whether someone born in that month and year is 16 or over on `date`. A month and year cannot say which day
    /// someone turns 16, so the rule takes the last day of the birth month: in the month of their sixteenth birthday a
    /// person counts as 15, and from the month after as 16. The month and year are read in the iPhone's own calendar,
    /// and the 16 years are always Gregorian: in a calendar with shorter years, 16 of them pass before age 16.
    public static func isOldEnough(birthYear: Int, birthMonth: Int, on date: Date = .now, calendar: Calendar = .current) -> Bool {
        guard (1...12).contains(birthMonth) else { return false }
        var gregorian = Calendar(identifier: .gregorian)
        gregorian.timeZone = calendar.timeZone
        guard let born = calendar.date(from: DateComponents(year: birthYear, month: birthMonth)),
              let monthAfter = calendar.date(byAdding: .month, value: 1, to: born),
              let oldEnough = gregorian.date(byAdding: .year, value: minimumAge, to: monthAfter)
        else { return false }
        return date >= oldEnough
    }

    /// Whether the age range Apple's Declared Age Range shared, asked with a gate at `minimumAge`, says 16 or over. A
    /// range with no lower bound is everyone under the gate.
    public static func isOldEnough(sharedLowerBound: Int?) -> Bool {
        guard let sharedLowerBound else { return false }
        return sharedLowerBound >= minimumAge
    }

    /// The birth years the screen offers: this year back 120 years.
    public static func selectableYears(on date: Date = .now, calendar: Calendar = .current) -> [Int] {
        let year = calendar.component(.year, from: date)
        return Array((year - 120...year).reversed())
    }
}
