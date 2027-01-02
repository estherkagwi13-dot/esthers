//sql querys
import pool from '../Database/database.js'

//all users
export const findAllUsers = async () => {
   const result = await pool.query('SELECT * FROM users')
   return result.rows
}
//user role
export const findUserByRole = async (role) => {
   const result = await pool.query(
      'SELECT * FROM users WHERE role=$1',
      [role]
   )
   return result.rows
}
//user profile
export const findUserById = async (id) => {
   const result = await pool.query('SELECT * FROM users WHERE userId=$1',
      [id]
   )
   return result.rows[0]
}
//add user
export const insertUser = async (fullname, email,phoneNumber,passwordHash,role) => {
   const result = await pool.query('INSERT INTO users(fullname,email,phoneNumber,passwordHash,role)VALUES($1,$2,$3,$4,$5)RETURNING *',
      [fullname,email,phoneNumber,passwordHash,role]
   )
   return result.rows[0]
}

//update user 
export const updateUserById = async (id, fullname, email, phoneNumber,hashedPassword,role) => {
   const result = await pool.query(
      'UPDATE users SET fullname=COALESCE($1, fullname),email=COALESCE($2, email),phoneNumber=COALESCE($3,phoneNumber),passwordHash=COALESCE($4,passwordHash),role=COALESCE($5,role) WHERE  userId=$6 RETURNING *',//just the value for editing
      [fullname, email,phoneNumber, hashedPassword,role, id]
   )
   return result.rows[0]
}
//delete user
export const deleteUserById = async (id) => {
   const result = await pool.query(
      'DELETE FROM users WHERE userId=$1 RETURNING *',
      [id]
   )
   return result.rows[0]
}

//find the user by email & password hash for login purposes
export const findUserForLogin = async (email) => {
   const result = await pool.query(
      'SELECT * FROM users WHERE email=$1',
      [email]
   )
   return result.rows[0]
}

//FORGOT PASSWORD 
//find a user by email
export const findUserByEmail = async (email) => {
   const result = await pool.query(
      'SELECT userid,fullname,email FROM users WHERE email=$1',
      [email]
   )
   return result.rows[0]
}
//reset token and expirly time
export const saveResetToken = async (userid, hashedToken, expires) => {
await pool.query(
   'UPDATE users SET resettoken=$1,resettokenexpires=$2 WHERE userid=$3',
   [hashedToken,expires,userid]
)
}
//find a user whose token matches has not expired
export const findUserByResetToken=async(hashedToken)=>{
   const result=await pool.query(
      'SELECT userid,fullname,email FROM users WHERE resettoken=$1 AND resettokenexpires>NOW()',
      [hashedToken]
   )
   return result.rows[0]
}
//save the new passwordand clear the token since the token can only be used ones
export const updatePasswordAndClearToken=async(userid,hashedPassword)=>{
   await pool.query(
      'UPDATE users SET passwordHash=$1, resettoken=NULL, resettokenexpires=NULL WHERE userid=$2',
      [hashedPassword,userid]
   )
}
