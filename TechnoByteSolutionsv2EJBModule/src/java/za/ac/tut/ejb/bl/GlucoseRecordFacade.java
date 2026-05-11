/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package za.ac.tut.ejb.bl;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import za.ac.tut.entities.GlucoseRecord;

/**
 *
 * @author USER
 */
@Stateless
public class GlucoseRecordFacade extends AbstractFacade<GlucoseRecord> implements GlucoseRecordFacadeLocal {

    @PersistenceContext(unitName = "TechnoByteSolutionsv2EJBModulePU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public GlucoseRecordFacade() {
        super(GlucoseRecord.class);
    }

    @Override
    public String determineCategory(Double reading) {
        if(reading >= 0 && reading <= 5){
            return "good";
        }else if(reading >= 6 && reading <= 10){
            return "acceptable";
        }else{
            return "concerning";
        }
        
    }

    @Override
    public List<GlucoseRecord> findByCategory(String category) {
        Query query = em.createQuery("SELECT g FROM GlucoseRecord g WHERE g.category = :category");
        query.setParameter("category", category);
        List<GlucoseRecord> record = query.getResultList();
        return record;
    }

    @Override
    public List<GlucoseRecord> highestReading() {
        Query query = em.createQuery("SELECT g FROM GlucoseRecord g ORDER BY g.reading DESC");
        query.setMaxResults(1);
        List<GlucoseRecord> record = query.getResultList();
        return record;
    }

    @Override
    public Double averageReading(Long id) {
        Query query = em.createQuery("SELECT AVG(g.reading) FROM GlucoseRecord g WHERE g.id = :id");
        query.setParameter("id", id);
       
        return (Double) query.getSingleResult();
    }

    @Override
    public List<GlucoseRecord> findRange(Double min, Double max) {
         Query query = em.createQuery("SELECT g FROM GlucoseRecord g WHERE g.reading BETWEEN :min AND :max");
         query.setParameter("min", min);
         query.setParameter("max", max);
         List<GlucoseRecord> record = query.getResultList();
         return record;
    }
    
}
