package com.mphasis.model;


	


import org.hibernate.Session;
import org.hibernate.Transaction;

import com.mphasis.util.HibernateUtil;

public class Adminmain {

	public static void main(String[] args) {
		Session session = HibernateUtil.getSessionFactory().openSession();
		//open session object 
				Transaction tx = null;

				try {
				    tx = session.beginTransaction();   // 1️⃣ Start transaction

				    Admin emp = new Admin();
				    emp.setAdminId("2668649");
				    emp.setPassword("Sr");
				    emp.setEmail("srivathsand2929@gmail.com");
				    session.save(emp);                 // 2️⃣ Do DB operation(s)
				    
				    tx.commit();                       // 3️⃣ Commit transaction
				    System.out.println("Employee saved successfully!");
				} catch (Exception e) {
				 System.out.println(e.getMessage());
				} finally {
				    session.close();                   // 5️⃣ Always close session
				}

		}
}
