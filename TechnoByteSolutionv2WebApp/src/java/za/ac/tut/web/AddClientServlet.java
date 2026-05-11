
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.tut.ejb.bl.GlucoseRecordFacadeLocal;
import za.ac.tut.entities.GlucoseRecord;


public class AddClientServlet extends HttpServlet {
    @EJB
    private GlucoseRecordFacadeLocal gfl;
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long id = Long.parseLong(request.getParameter("id"));
        Double reading = Double.parseDouble(request.getParameter("reading"));
        String date = request.getParameter("dateTaken");
        String category = gfl.determineCategory(reading);
        
        Date d = null;
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            d = sdf.parse(date);
        } catch (Exception e) {
        }
        
        GlucoseRecord record = creatClient(id,reading,d,category);
        gfl.create(record);
        
        RequestDispatcher disp = request.getRequestDispatcher("add_client_outcome.jsp");
        disp.forward(request, response);
    }
    private GlucoseRecord creatClient(Long id,Double reading,Date dateTaken, String category){
        GlucoseRecord p = new GlucoseRecord();
        p.setId(id);
        p.setReading(reading);
        p.setDateTaken(dateTaken);
        p.setCategory(category);
        
        return p;
        
    }
    
}
