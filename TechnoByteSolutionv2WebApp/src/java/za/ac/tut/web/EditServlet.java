
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.tut.ejb.bl.GlucoseRecordFacadeLocal;
import za.ac.tut.entities.GlucoseRecord;


public class EditServlet extends HttpServlet {

    @EJB
    private GlucoseRecordFacadeLocal gfl;
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long id = Long.parseLong(request.getParameter("id"));
        Double reading = Double.parseDouble(request.getParameter("reading"));
        
        GlucoseRecord record = createClient(id,reading);
        gfl.edit(record);
        
        RequestDispatcher disp = request.getRequestDispatcher("edit_outcome.jsp");
        disp.forward(request, response);
    }
    private GlucoseRecord createClient(Long id,Double reading){
        GlucoseRecord p = gfl.find(id);
        
        p.setReading(reading);
        
        return p;
    }
    

}
