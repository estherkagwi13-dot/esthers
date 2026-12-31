import express from 'express'
import {
    getAllEvents,
    getEventDetails,
    addEvent,
    updateEvent,
    deleteEvent,
    addTicketType
} from '../controllers/eventController.js'

const route = express.Router()


// Public routes
router.get('/', getAllEvents)           // GET /api/events
router.get('/:id', getEventDetails)    // GET /api/events/:id

// Organiser-only routes
router.post('/', isOrganiser, addEvent)                      // POST /api/events
router.put('/:id', isOrganiser, updateEvent)                 // PUT /api/events/:id
router.delete('/:id', isOrganiser, deleteEvent)              // DELETE /api/events/:id
router.post('/:id/tickets', isOrganiser, addTicketType)      // POST /api/events/:id/tickets

export default route
