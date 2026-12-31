import {
    findAllEvents,
    findEventById,
    findTicketTypesByEventId,
    insertEvent,
    updateEventById,
    deleteEventById,
    insertTicketType
} from '../models/eventModel.js'

//listEvents
export const listEvents = async () => {
    return await findAllEvents()
}

//getEventById
export const getEventById = async (id) => {
    const event = await findEventById(id)
    if (!event) return null

    const ticketTypes = await findTicketTypesByEventId(id)
    return {
        ...event,
        ticketTypes
    }
}

//insertEvent
export const createEvent = async (title, description, venue, eventDate, organiserId) => {
    return await insertEvent(title, description, venue, eventDate, organiserId)
}

//editEvent
export const editEvent = async (id, title, description, venue, eventDate) => {
    return await updateEventById(id, title, description, venue, eventDate)
}

//removeEvent
export const removeEvent = async (id) => {
    return await deleteEventById(id)
}

//createTicketType
export const createTicketType = async (eventId, name, price, quantity) => {
    return await insertTicketType(eventId, name, price, quantity)
}
