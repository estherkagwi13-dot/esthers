import { loginUser } from '../services/authServices.js'
//import { forgotPassword, resetPassword } from '../services/passwordServices.js'
export const login = async (req, res) => {
    const { email, passwordHash } = req.body
    if (!email || !passwordHash) {
        return res.status(400).json({ error: 'email and password are required!!' })
    }
    try {
        const result = await loginUser(email, passwordHash)
        if (!result) {
            return res.status(401).json({ error: 'Invalid email or password!!' })
        }
        return res.json({
            message: 'Login Successful!!',
            token: result.token,
            user: result.user
        })
    } catch (err) {
        return res.status(500).json({ error: 'Something went wrong!!' })
    }
}
//user request for reset link
export const forgot = async (req, res) => {
    const { email } = req.body
    if (!email) {
        return res.status(400).json({ error: 'email is required!!' })
    }
    try {
        await forgotPassword(email)
        return res.json({ message: 'Check your email for the reset link.' })
    } catch (err) {
        console.log(err.code, err.message)
        return res.status(500).json({ error: 'Something went wrong!!' })
    }
}
//ne password is created
export const reset = async (req, res) => {
    const { token, newPasswordHash } = req.body
    if (!token || !newPasswordHash) {
        return res.status(400).json({ error: 'Token and new password are required!!' })
    }
    try {
        const ok = await resetPassword(token, newPasswordHash)
        if (!ok) {
            return res.status(400).json({ error: 'Invalid or expired token!!' })
        }
        return res.json({ message: 'Password reset successfully!!' })
    } catch (err) {
        return res.status(500).json({ error: 'Something went wrong!!' })
    }
}
