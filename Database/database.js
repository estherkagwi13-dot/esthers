//connection pool
import pg from 'pg'
import dotenv from  'dotenv'
import chalk from 'chalk'

dotenv.config()

const Pool=pg.Pool // {Pool}
const pool=new Pool({
host: process.env.DB_HOST,//localhost
user:process.env.DB_USER,//postgres
port:process.env.DB_PORT,//postgres port
password:process.env.DB_PASSWORD,//postgres autentication
database:process.env.DB_NAME//database from postgres
})

//success
pool.on('connect',()=>{
    console.log(chalk.bgGreenBright('Database connected successfully'))
})  
pool.on('error',(err)=>{
    console.log(chalk.bgRedBright(`Database connection failed: ${err.message}`))   
})
//forcing a connection
pool.query('SELECT NOW()').catch((err)=>{
    console.log(chalk.bgRedBright(`Database connection failed: ${err.message || err.code}`))
})

export default pool      ;