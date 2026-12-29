import bcrypt from 'bcrypt'
import { findAllUsers,findUserByRole,findUserById,insertUser,updateUserById,deleteUserById} from "../models/userModels.js";
import { sendWelcomeEmail } from '../services/emailServices.js';

//all users
export const  listUsers=async()=>{
    const users=await findAllUsers()
    return users
}
//users by role
 export const listUsersByRole=async(role)=>{
    const users=await findUserByRole(role)
    return users
 }
//user by id
export const getUserById=async(id)=>{
    const user=await findUserById(id)
    return user
}
//add user
export const createUser=async(email,fullname,role,passwordHash)=>{
    const hashedPassword=await bcrypt.hash(passwordHash,10)
    const user =await insertUser(email,fullname,role,hashedPassword)
    sendWelcomeEmail(user.email,user.fullname)
    return user
}
//update user
export const editUser=async(id,fullname,email,role,password)=>{
    const hashedPassword=password? await bcrypt.hash(password,10):null
    const user=await updateUserById(id,fullname,email,role,hashedPassword)
    return user
}
//delete user
export const removeUser=async(id)=>{
    const user=await deleteUserById(id)
    return user
}