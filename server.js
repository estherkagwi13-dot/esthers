//ALWAYS UPDATE THIS FILE WHEN YOU CREATE A NEW ROUTE
import 'dotenv/config' //loads .env into process.env
import express from 'express'
import chalk from 'chalk'       
import './Database/database.js' //importing the pool file

//update routes 
//import userRoute from './Routes/userRoute.js'

const app = express()
  
app.use(express.json())//middleware

//update
/**
 * app.use('./xxx',routefile)
 * app.use('./user',userRoutes)
 */
//endpoints
app.get('/health', (req, res) => {
    res.json({ status: 'ok' })
})

//create a server  
const port=process.env.PORT
app.listen(port,()=>console.log(chalk.yellow(`server is running on http://localhost:${port}`)))

