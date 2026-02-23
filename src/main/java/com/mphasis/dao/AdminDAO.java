package com.mphasis.dao;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.mphasis.model.Admin;
import com.mphasis.util.HibernateUtil;

public class AdminDAO {

    public Admin validateAdmin(String adminId, String password) {

        Transaction tx = null;
        Admin admin = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            tx = session.beginTransaction();

            Query<Admin> query = session.createQuery(
                "FROM Admin WHERE adminId = :id AND password = :pass",
                Admin.class
            );
            query.setParameter("id", adminId);
            query.setParameter("pass", password);

            admin = query.uniqueResult();
            tx.commit();

        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }

        return admin;
    }

    public Admin getAdminById(String adminId) {

    	Session session = HibernateUtil.getSessionFactory().openSession();
        Admin admin = session.get(Admin.class, adminId);
        session.close();
        return admin;
    }
}
