
package za.ac.tut.web;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.ejb.EJB;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import za.ac.tut.ejb.bl.GlucoseRecordFacadeLocal;
import za.ac.tut.entities.GlucoseRecord;


public class ViewByMinMax extends HttpServlet {

    @EJB
    private GlucoseRecordFacadeLocal gfl;
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Double min = Double.parseDouble(request.getParameter("min"));
        Double max = Double.parseDouble(request.getParameter("max"));
        List<GlucoseRecord> record = gfl.findRange(min, max);
        request.setAttribute("record", record);
        
        RequestDispatcher disp = request.getRequestDispatcher("min_max_outcome.jsp");
        disp.forward(request, response);
    }

    

}
