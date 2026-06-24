import express from 'express';

const app=express()

const PORT=process.env.PORT || 3000


app.get('/',(req,res)=>{
    res.json({ message: "Secure Supply Chain Demo API is running safely!" });
})

app.get('/health', (req, res) => {
    res.status(200).json({ status: "UP", timestamp: new Date() });
});

app.listen(PORT, () => {
    console.log(`Application started on port ${PORT}`);
});