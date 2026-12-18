-- RSVP is opt-in per event (#87). Events that were deliberately set up for
-- responses (open RSVP link or owner-sent invites) stay opted in; everything
-- else starts off. Attendee rows are kept either way and hidden while off.
ALTER TABLE events ADD COLUMN rsvp_enabled BOOLEAN NOT NULL DEFAULT FALSE;

UPDATE events SET rsvp_enabled = TRUE
WHERE open_rsvp = TRUE
   OR id IN (SELECT event_id FROM event_attendees WHERE invited_by IS NOT NULL);
