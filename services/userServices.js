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
export const createUser=async(fullname,email,phoneNumber,passwordHash,role)=>{
    const hashedPassword=await bcrypt.hash(passwordHash,10)
    const user =await insertUser(fullname,email,phoneNumber,hashedPassword,role)
    sendWelcomeEmail(user.email,user.fullname)
    return user
}
//update user
export const editUser=async(id,fullname,email,phoneNumber,password,role)=>{
    const hashedPassword=password? await bcrypt.hash(password,10):null
    const user=await updateUserById(id,fullname,email,phoneNumber,hashedPassword,role)
    return user
}
//delete user
export const removeUser=async(id)=>{
    const user=await deleteUserById(id)
    return user
}