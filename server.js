//ALWAYS UPDATE THIS FILE WHEN YOU CREATE A NEW ROUTE
import 'dotenv/config' //loads .env into process.env
import express from 'express'
import chalk from 'chalk'       
import './Database/database.js' //importing the pool file

//update routes 
import userRoutes from './routes/userRoutes.js'
import authRoutes from './routes/authRoutes.js'
const app = express()
  
app.use(express.json())//middleware

//update app
app.use('/users',userRoutes)
app.use('/auth',authRoutes)
/**
 * app.use('/xxx',routefile)
 */

//endpoint
app.get('/health', (req, res) => {
    res.json({ status: 'oky' })
})

//create a server  
const port=process.env.PORT
app.listen(port,()=>console.log(chalk.yellow(`server is running on http://localhost:${port}`)))

