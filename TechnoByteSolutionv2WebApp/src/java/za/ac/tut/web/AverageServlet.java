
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


public class AverageServlet extends HttpServlet {

    @EJB
    private GlucoseRecordFacadeLocal gfl;
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Long id = Long.parseLong(request.getParameter("id"));
        Double avg = gfl.averageReading(id);
        request.setAttribute("avg", avg);
        
        RequestDispatcher disp = request.getRequestDispatcher("average_outcome.jsp");
        disp.forward(request, response);
    }


}
