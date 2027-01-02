import transporter from "./config/emailConfig.js";
try {
    const info =await transporter.sendMail({
        from:process.env.EMAIL_USER,
        to:process.env.EMAIL_USER,
        subject:'Test from pg-node',
        text:'Did this email get to you???'
    })
    console.log('Email sent:',info.messageId)
} catch (err) {
    console.log('Email Failed:',err.message)
}