mail_password='skdu wfas pvvn bjxe'
import smtplib
from email.message import EmailMessage
def send_mail(to,subject,body):
    server=smtplib.SMTP_SSL('smtp.gmail.com',465)
    server.login('komarthiharshith@gmail.com','skdu wfas pvvn bjxe')
    msg=EmailMessage()
    msg['From']='komarthiharshith@gmail.com'
    msg['To']=to
    msg['SUBJECT']=subject
    msg.set_content(body)
    server.send_message(msg)
    print('msg sent')
    server.close()