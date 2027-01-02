//middleware is a function that runs between a request arriving and a controller running(checkpoint)
import jwt from 'jsonwebtoken'

export const verifyToken = (req, res, next) => {
    const header = req.headers.authorization
    if (!header || !header.startsWith('Bearer')) {
        return res.status(401).json({ error: 'No token provided!!' })
    }
    const token = header.split(' ')[1]
    try {
        const decoded = jwt.verify(token, process.env.JWT_SECRET)
        req.user = decoded
        next()
    } catch (err) {
        return res.status(401).json({ error: 'Invalid or Expired token!!' })
    }
}

export const authorizeRoles=(...roles)=>(req,res,next)=>{
    if(!req.user||!roles.includes(req.user.role)){
        return res.status(403).json({error:'Access Denied!!'})
    }
    next()
}
//allows  owner access & admin access only
export const authorizeSelfOrAdmin=(paramName)=>(req,res,next)=>{
    if(!req.user){
        return res.status(401).json({error:'Not logged In!!'})
    }
    const ownerId=String(req.params[paramName]).toLowerCase()
    const callerId=String(req.user.userid).toLowerCase()
    if(req.user.role !=='organiser' && ownerId !==callerId){
        return res.status(403).json({error:'Access Denied!!!'})
    }
    next()
}