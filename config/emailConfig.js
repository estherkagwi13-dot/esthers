//sets up the connection
import nodemailer from "nodemailer";
import dotenv from 'dotenv'
dotenv.config()
//a transporter sends the email
const transporter=nodemailer.createTransport({
    service:'gmail',
    auth:{
        user:process.env.EMAIL_USER,
        pass:process.env.EMAIL_PASS
    }
})

export default transporter
