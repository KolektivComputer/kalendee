-- RSVP is opt-in per event. Existing events stay opted out unless their
-- owner already took an explicit RSVP step: turned on Open RSVP or sent
-- invites. Responses on events that end up opted out are kept but hidden.
ALTER TABLE events ADD COLUMN rsvp_enabled BOOLEAN NOT NULL DEFAULT FALSE;

UPDATE events SET rsvp_enabled = TRUE
WHERE open_rsvp = TRUE
   OR id IN (SELECT event_id FROM event_attendees WHERE invited_by IS NOT NULL);
