import bcrypt from 'bcrypt'
import jwt from 'jsonwebtoken'
import { findUserForLogin } from '../models/userModels.js'

export const loginUser = async (email, passwordHash) => {
    const user = await findUserForLogin(email)
    if (!user || !user.passwordHash) {
        return null
    }
    const match = await bcrypt.compare(passwordHash, user.passwordHash)
    if (!match) {
        return null
    }
    const token = jwt.sign(
        { userid: user.userid, role: user.role },
        process.env.JWT_SECRET,
        { expiresIn: '1hr' }
    )
    return {
        token,
        user: {
            userid: user.userid,
            fullname: user.fullname,
            email: user.email,
            phoneNumber: user.phoneNumber,
            role: user.role
        }
    }
}