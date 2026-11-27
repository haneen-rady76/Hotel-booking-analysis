-- =========================================================
-- 1. Overall Reservation Status
SELECT
    reservation_status,
    COUNT(*) AS TotalBookings
FROM HotelBooking
GROUP BY reservation_status
ORDER BY TotalBookings DESC;

/* INSIGHT:
   The dataset contains 75,163 Check-Out bookings, 43,011 Canceled bookings,
   and 1,207 No-Show bookings.

   RECOMMENDATION:
   Hotels should monitor cancellations and no-shows separately because they are
   different reservation outcomes.
*/


-- =========================================================
-- 2. Booking Outcome by Hotel
SELECT
    hotel,
    is_canceled,
    COUNT(*) AS TotalBookings
FROM HotelBooking
GROUP BY hotel, is_canceled
ORDER BY hotel, is_canceled;

/* INSIGHT:
   City Hotel has 33,096 bookings with is_canceled = 1 out of 79,322 bookings
   (about 41.72%). 
   Resort Hotel has 11,122 out of 40,059 (about 27.76%).
   
   -> City Hotel has the higher cancellation/no-show rate.

   RECOMMENDATION:
   City Hotel should review its booking and cancellation process and consider
   closer follow-up for reservations that may be at risk.
*/


-- =========================================================
-- 3. Average Lead Time by Booking Outcome

SELECT
    is_canceled,
    COUNT(*) AS TotalBookings,
    AVG(lead_time) AS AverageLeadTime
FROM HotelBooking
GROUP BY is_canceled
ORDER BY is_canceled;

/* INSIGHT:
   The average lead time is about 144.86 days for is_canceled = 1 bookings,
   compared with about 79.98 days for bookings that resulted in a stay.
   This shows an association between longer lead time and cancellation/no-show.
   It does not prove that long lead time causes cancellation.

   RECOMMENDATION:
   Hotels can pay closer attention to reservations made far in advance and send
   confirmation or reminder messages before the arrival date.
*/


-- =========================================================
-- 4. Booking Outcome by Market Segment

SELECT
    market_segment,
    is_canceled,
    COUNT(*) AS TotalBookings
FROM HotelBooking
GROUP BY market_segment, is_canceled
ORDER BY market_segment, is_canceled;

/* INSIGHT:
   Groups has the highest cancellation/no-show rate among the listed segments
   (about 61.06%). Online TA is about 36.72%, while Direct is about 15.34%.

   RECOMMENDATION:
   Hotels should review group-booking terms and confirm group reservations
   earlier, while continuing to understand what makes Direct bookings perform well.
*/


-- =========================================================
-- 5. Booking Outcome by Deposit Type
SELECT
    deposit_type,
    is_canceled,
    COUNT(*) AS TotalBookings
FROM HotelBooking
GROUP BY deposit_type, is_canceled
ORDER BY deposit_type, is_canceled;

/* INSIGHT:
   Non Refund bookings have a very high cancellation/no-show rate (about 99.36%),
   compared with No Deposit (about 28.38%) and Refundable (about 22.22%).

   RECOMMENDATION:
   Hotels should investigate why the Non Refund category has such a high rate
   and check the booking conditions and data before changing the deposit policy.
*/


-- =========================================================
-- 6. New vs Returning Guests

SELECT
    is_repeated_guest,
    is_canceled,
    COUNT(*) AS TotalBookings
FROM HotelBooking
GROUP BY is_repeated_guest, is_canceled
ORDER BY is_repeated_guest, is_canceled;

/* INSIGHT:
   New guests have a cancellation/no-show rate of about 37.78%,
   while returning guests have a rate of about 14.49%.

   RECOMMENDATION:
   Hotels can focus on building guest loyalty and encouraging satisfied guests
   to return, while sending clear booking details to new guests.
*/


-- =========================================================
-- 7. Monthly Booking Outcome

SELECT
    arrival_date_month,
    is_canceled,
    COUNT(*) AS TotalBookings
FROM HotelBooking
GROUP BY arrival_date_month, arrival_month_num, is_canceled
ORDER BY arrival_month_num, is_canceled;

/* INSIGHT:
   August has the highest total booking demand in the dataset.
   June has the highest cancellation/no-show rate (about 41.46%).
   The figures combine all years in the dataset.

   RECOMMENDATION:
   Hotels can plan staffing and room-related resources ahead of high-demand months
   such as August, and review cancellation patterns before June.
*/


-- =========================================================
-- 8. Different Room Assignment (Stayed Bookings Only)

SELECT
    reserved_room_type,
    assigned_room_type,
    COUNT(*) AS TotalBookings
FROM HotelBooking
WHERE is_canceled = 0
  AND reserved_room_type <> assigned_room_type
GROUP BY reserved_room_type, assigned_room_type
ORDER BY TotalBookings DESC;

/* INSIGHT:
   14,115 stayed bookings had an assigned room type different from the reserved
   room type. This is about 18.78% of all 75,163 stayed bookings.
   The room types are anonymized, so the data does not tell us whether the change
   was an upgrade or a downgrade.

   RECOMMENDATION:
   Hotels should monitor room-assignment changes and make sure guests are informed
   when the assigned room type differs from the reserved one.
*/