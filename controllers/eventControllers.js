import pool from '../Database/database.js'
import bcrypt from 'bcrypt'
import {
    listEvents,
    getEventById,
    createEvent,
    editEvent,
    removeEvent,
    createTicketType
} from '../services/eventServices.js'

// Get all events (Public)
export const getAllEvents = async (req, res) => {
    try {
        const events = await listEvents()
        return res.json(events)
    } catch (err) {
        console.log(err.message)
        return res.status(500).json({ error: 'Something went wrong!' })
    }
}

// Get single event + ticket types
export const getEventDetails = async (req, res) => {
    const id = req.params.id
    try {
        const event = await getEventById(id)
        if (!event) {
            return res.status(404).json({ error: 'Event Not found!!' })
        }
        return res.json(event)
    } catch (err) {
        if (err.code === '22P02') {
            return res.status(400).json({ error: 'Invalid event Id!' })
        }
        console.log(err.message)
        return res.status(500).json({ error: 'Something went wrong!!' })
    }
}

// Create a new event (Organiser only)
export const addEvent = async (req, res) => {
    const { title, description, venue, eventDate, organiserId } = req.body
    if (!title || !venue || !eventDate || !organiserId) {
        return res.status(400).json({ error: 'All required fields must be filled!' })
    }
    try {
        const event = await createEvent(title, description, venue, eventDate, organiserId)
        return res.status(201).json({
            message: 'New event added successfully!',
            event
        })
    } catch (err) {
        if (err.code === '22001') {
            return res.status(400).json({ error: 'Invalid values' })
        }
        if (err.code === '23503') {
            return res.status(400).json({ error: 'Invalid organiser Id!' })
        }
        console.log(err.message)
        return res.status(500).json({ error: 'Something went wrong!!' })
    }
}

// Update an event (Organiser only)
export const updateEvent = async (req, res) => {
    const id = req.params.id
    const { title, description, venue, eventDate } = req.body
    try {
        const event = await editEvent(id, title, description, venue, eventDate)
        if (!event) {
            return res.status(404).json({ error: 'Event Not found!!' })
        }
        return res.json(event)
    } catch (err) {
        if (err.code === '22P02') {
            return res.status(400).json({ error: 'Invalid Event Id!!' })
        }
        console.log(err.message)
        return res.status(500).json({ error: 'Something went wrong!!' })
    }
}

// Delete an event (Organiser only)
export const deleteEvent = async (req, res) => {
    const id = req.params.id
    try {
        const event = await removeEvent(id)
        if (!event) {
            return res.status(404).json({ error: 'Event Does not exist!!' })
        }
        return res.json({
            message: 'Event Deleted Successfully!!',
            event
        })
    } catch (err) {
        if (err.code === '22P02') {
            return res.status(400).json({ error: 'Invalid Event Id!!' })
        }
        if (err.code === '23503') {
            return res.status(409).json({ error: 'This event has linked tickets or bookings!!' })
        }
        console.log(err.message)
        return res.status(500).json({ error: 'Something Went Wrong!!' })
    }
}

// Setup ticket types for an event (Organiser only)
export const addTicketType = async (req, res) => {
    const eventId = req.params.id
    const { name, price, quantity } = req.body
    if (!name || price === undefined || !quantity) {
        return res.status(400).json({ error: 'Ticket name, price, and quantity are required!' })
    }
    try {
        const ticketType = await createTicketType(eventId, name, price, quantity)
        return res.status(201).json({
            message: 'Ticket type created successfully!',
            ticketType
        })
    } catch (err) {
        if (err.code === '22P02') {
            return res.status(400).json({ error: 'Invalid Event Id!!' })
        }
        if (err.code === '23503') {
            return res.status(404).json({ error: 'Event Not found!!' })
        }
        console.log(err.message)
        return res.status(500).json({ error: 'Something went wrong!!' })
    }
}
