import transporter from '../config/emailConfig.js'
export const sendWelcomeEmail = async (to, fullname) => {
    try {
        await transporter.sendMail({
            from: process.env.EMAIL_USER,
            to,
            subject: 'Welcome To Events.Com!!',
            text: `Hi ${fullname},
        Your account has been created successfully.
        Have Fun!!`
        })
    } catch (err) {
console.log('Welcome email failed:',err.message)
    }
}
export const sendResetEmail=async(to,fullname,link)=>{
    try {
        await transporter.sendMail({
            from:process.env.EMAIL_USER,
            to,
            subject:'Password Reset',
            text:`Hi ${fullname},\nUse this link to rest your password:${link}\nThe link expires in 20 minutes. If you dint ask for the link,Please ignore this email.`,
        })
    } catch (err) {
        console.log('Reset email failed:',err.message)
    }
}