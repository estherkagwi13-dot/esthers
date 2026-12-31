//sql queries
import pool from '../Database/database.js'

//all events
export const findAllEvents = async () => {
    const result = await pool.query('SELECT * FROM events')
    return result.rows
}

//single event by id
export const findEventById = async (id) => {
    const result = await pool.query(
        'SELECT * FROM events WHERE eventid=$1',
        [id]
    )
    return result.rows[0]
}

//find ticket types for a specific event
export const findTicketTypesByEventId = async (eventId) => {
    const result = await pool.query(
        'SELECT * FROM ticket_types WHERE eventid=$1',
        [eventId]
    )
    return result.rows
}

//add event
export const insertEvent = async (title, description, venue, eventDate, organiserId) => {
    const result = await pool.query(
        'INSERT INTO events(title, description, venue, eventdate, organiserid) VALUES($1,$2,$3,$4,$5) RETURNING *',
        [title, description, venue, eventDate, organiserId]
    )
    return result.rows[0]
}

//update event
export const updateEventById = async (id, title, description, venue, eventDate) => {
    const result = await pool.query(
        'UPDATE events SET title=COALESCE($1, title), description=COALESCE($2, description), venue=COALESCE($3, venue), eventdate=COALESCE($4, eventdate) WHERE eventid=$5 RETURNING *',
        [title, description, venue, eventDate, id]
    )
    return result.rows[0]
}

//delete event
export const deleteEventById = async (id) => {
    const result = await pool.query(
        'DELETE FROM events WHERE eventid=$1 RETURNING *',
        [id]
    )
    return result.rows[0]
}

//add ticket type for an event
export const insertTicketType = async (eventId, name, price, quantity) => {
    const result = await pool.query(
        'INSERT INTO ticket_types(eventid, name, price, quantity) VALUES($1,$2,$3,$4) RETURNING *',
        [eventId, name, price, quantity]
    )
    return result.rows[0]
}
