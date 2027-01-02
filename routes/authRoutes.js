import express from 'express'
import { login,forgot,reset } from '../controllers/authControllers.js'

const route=express.Router()

route.post('/login',login)
route.post('/forgot-password',forgot)
route.post('/reset-password',reset)

export default route