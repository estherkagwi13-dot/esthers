import express from 'express'
import { getAllUsers, getUserProfile, getUserByRole, addUser, updateUser, deleteUser } from '../controllers/userControllers.js'
import { verifyToken ,authorizeRoles,authorizeSelfOrAdmin} from '../middleware/authMiddleware.js'
const route = express.Router()

//endpoints
//route.get('/all-users',verifyToken,authorizeRoles('organiser'), getAllUsers)
route.get('/all-users',getAllUsers)
route.get('/:id', getUserProfile)
route.get('/role/:role', getUserByRole)
route.post('/add-user', addUser)
route.put('/update/:id', updateUser)
//route.delete('/delete/:id',deleteUser)
route.delete('/delete/:id',verifyToken,authorizeRoles('organiser'), deleteUser)

export default route