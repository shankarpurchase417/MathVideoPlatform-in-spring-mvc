package com.mathplatform.service;

import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;
import org.springframework.stereotype.Service;

@Service
public class EmailService {

    public boolean sendOtpEmail(String toEmail, String otp) {
        try {
            Properties props = new Properties();
            props.load(getClass().getClassLoader().getResourceAsStream("mail.properties"));

            String from = props.getProperty("mail.smtp.user");
            String password = props.getProperty("mail.smtp.password");

            Session session = Session.getInstance(props, new Authenticator() {
                @Override
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(from, password);
                }
            });

            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(from));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject("OTP Verification - Math Platform");
            message.setText("Dear user,\n\nYour OTP is: " + otp + "\n\nThanks,\nMath Video Platform");

            Transport.send(message);
            return true;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}

