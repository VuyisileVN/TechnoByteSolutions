
package za.ac.tut.ejb.bl;

import java.util.List;
import javax.ejb.Local;
import za.ac.tut.entities.GlucoseRecord;


@Local
public interface GlucoseRecordFacadeLocal {

    void create(GlucoseRecord glucoseRecord);
    
    public String determineCategory(Double reading);
    public List<GlucoseRecord> findByCategory(String category);
    public List<GlucoseRecord> highestReading();
    public Double averageReading(Long id);

    void edit(GlucoseRecord glucoseRecord);

    void remove(GlucoseRecord glucoseRecord);

    GlucoseRecord find(Object id);

    List<GlucoseRecord> findAll();

    public List<GlucoseRecord> findRange(Double min, Double max);

    int count();
    
}
