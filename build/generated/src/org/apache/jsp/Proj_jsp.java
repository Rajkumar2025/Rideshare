package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class Proj_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("    <meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\">\n");
      out.write("    <title>Safeo Cars - Home</title>\n");
      out.write("\n");
      out.write("    <!-- Bootstrap 5 CSS -->\n");
      out.write("    <link href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css\" rel=\"stylesheet\"/>\n");
      out.write("\n");
      out.write("    <!-- Bootstrap 5 JS (Popper.js included) -->\n");
      out.write("    <script src=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js\"></script>\n");
      out.write("\n");
      out.write("    <style>\n");
      out.write("        body {\n");
      out.write("            font-family: Arial, sans-serif;\n");
      out.write("            background-color: #f4f4f4;\n");
      out.write("            display: flex;\n");
      out.write("            flex-direction: column;\n");
      out.write("            min-height: 100vh;\n");
      out.write("        }\n");
      out.write("        header {\n");
      out.write("            text-align: center;\n");
      out.write("            background-color: rgb(13, 73, 142);\n");
      out.write("            \n");
      out.write("            padding: 10px;\n");
      out.write("        }\n");
      out.write("        h1,h5{\n");
      out.write("            color: white;\n");
      out.write("            font-family: cursive;\n");
      out.write("         \n");
      out.write("        }\n");
      out.write("        .navbar {\n");
      out.write("            background-color: rgb(74, 170, 211);\n");
      out.write("        }\n");
      out.write("        .navbar .nav-link {\n");
      out.write("            color: white;\n");
      out.write("        }\n");
      out.write("        .navbar .nav-link:hover {\n");
      out.write("            color: black;\n");
      out.write("            background-color: rgba(255, 255, 255, 0.3);\n");
      out.write("        }\n");
      out.write("        .carousel-item img {\n");
      out.write("            width: 100%;\n");
      out.write("            height: 80vh;\n");
      out.write("            object-fit: cover;\n");
      out.write("        }\n");
      out.write("        .content {\n");
      out.write("            flex: 1;\n");
      out.write("            text-align: center;\n");
      out.write("            margin-top: 30px;\n");
      out.write("        }\n");
      out.write("        footer {\n");
      out.write("            background-color: black;\n");
      out.write("            color: white;\n");
      out.write("            text-align: center;\n");
      out.write("            padding: 10px 0;\n");
      out.write("            margin-top: auto;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("\n");
      out.write("<body>\n");
      out.write("    <!-- Header -->\n");
      out.write("    <header>\n");
      out.write("        <h1>Safeo Cars</h1>\n");
      out.write("        <h5><sub>Powered by Loki's Automobiles</sub></h5>\n");
      out.write("    </header>\n");
      out.write("\n");
      out.write("    <!-- Navbar -->\n");
      out.write("    <nav class=\"navbar navbar-expand-lg navbar-dark bg-primary\">\n");
      out.write("        <div class=\"container-fluid\">\n");
      out.write("            <a class=\"navbar-brand\" href=\"Proj.jsp\">Safeo Cars</a>\n");
      out.write("            <button class=\"navbar-toggler\" type=\"button\" data-bs-toggle=\"collapse\" data-bs-target=\"#navbarNav\">\n");
      out.write("                <span class=\"navbar-toggler-icon\"></span>\n");
      out.write("            </button>\n");
      out.write("            <div class=\"collapse navbar-collapse\" id=\"navbarNav\">\n");
      out.write("                <ul class=\"navbar-nav me-auto\">\n");
      out.write("                    <li class=\"nav-item\"><a class=\"nav-link active\" href=\"Proj.jsp\">Home</a></li>\n");
      out.write("                    <li class=\"nav-item\"><a class=\"nav-link\" href=\"About.jsp\">About</a></li>\n");
      out.write("                </ul>\n");
      out.write("                <ul class=\"navbar-nav ms-auto\">\n");
      out.write("                    <li class=\"nav-item dropdown\">\n");
      out.write("                        <a class=\"nav-link dropdown-toggle\" href=\"#\" role=\"button\" data-bs-toggle=\"dropdown\">Sign Up</a>\n");
      out.write("                        <ul class=\"dropdown-menu dropdown-menu-end\">\n");
      out.write("                            <li><a class=\"dropdown-item\" href=\"Ridesharesignup.jsp\">Ride Sharer</a></li>\n");
      out.write("                            <li><a class=\"dropdown-item\" href=\"Rideseekersignup.jsp\">Ride Seeker</a></li>\n");
      out.write("                        </ul>\n");
      out.write("                    </li>\n");
      out.write("                    <li class=\"nav-item dropdown\">\n");
      out.write("                        <a class=\"nav-link dropdown-toggle\" href=\"#\" role=\"button\" data-bs-toggle=\"dropdown\">Login</a>\n");
      out.write("                        <ul class=\"dropdown-menu dropdown-menu-end\">\n");
      out.write("                            <li><a class=\"dropdown-item\" href=\"Adminlog.jsp\">Administrator</a></li>\n");
      out.write("                            <li><a class=\"dropdown-item\" href=\"Ridesharer.jsp\">Ride Sharer</a></li>\n");
      out.write("                            <li><a class=\"dropdown-item\" href=\"Rideseeker.jsp\">Ride Seeker</a></li>\n");
      out.write("                        </ul>\n");
      out.write("                    </li>\n");
      out.write("                </ul>\n");
      out.write("            </div>\n");
      out.write("        </div>\n");
      out.write("    </nav>\n");
      out.write("\n");
      out.write("    <!-- Bootstrap 5 Carousel -->\n");
      out.write("    <div id=\"carouselExample\" class=\"carousel slide\" data-bs-ride=\"carousel\">\n");
      out.write("        <div class=\"carousel-indicators\">\n");
      out.write("            <button type=\"button\" data-bs-target=\"#carouselExample\" data-bs-slide-to=\"0\" class=\"active\"></button>\n");
      out.write("            <button type=\"button\" data-bs-target=\"#carouselExample\" data-bs-slide-to=\"1\"></button>\n");
      out.write("            <button type=\"button\" data-bs-target=\"#carouselExample\" data-bs-slide-to=\"2\"></button>\n");
      out.write("        </div>\n");
      out.write("        <div class=\"carousel-inner\">\n");
      out.write("            <div class=\"carousel-item active\">\n");
      out.write("                <img src=\"img/ride1.jpg\" class=\"d-block w-100\" alt=\"Ride Sharing\">\n");
      out.write("            </div>\n");
      out.write("            <div class=\"carousel-item\">\n");
      out.write("                <img src=\"img/ride2.jpg\" class=\"d-block w-100\" alt=\"Safe Rides\">\n");
      out.write("            </div>\n");
      out.write("            <div class=\"carousel-item\">\n");
      out.write("                <img src=\"img/ride3.jpeg\" class=\"d-block w-100\" alt=\"Affordable Travel\">\n");
      out.write("                \n");
      out.write("            </div>\n");
      out.write("        </div>\n");
      out.write("        <button class=\"carousel-control-prev\" type=\"button\" data-bs-target=\"#carouselExample\" data-bs-slide=\"prev\">\n");
      out.write("            <span class=\"carousel-control-prev-icon\"></span>\n");
      out.write("            <span class=\"visually-hidden\">Previous</span>\n");
      out.write("        </button>\n");
      out.write("        <button class=\"carousel-control-next\" type=\"button\" data-bs-target=\"#carouselExample\" data-bs-slide=\"next\">\n");
      out.write("            <span class=\"carousel-control-next-icon\"></span>\n");
      out.write("            <span class=\"visually-hidden\">Next</span>\n");
      out.write("        </button>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("    <!-- Home Page Content -->\n");
      out.write("    <div class=\"container content\">\n");
      out.write("        <h2>Welcome to Safeo Cars!</h2>\n");
      out.write("        <p>Your convenient ride-sharing solution.</p>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("    <!-- Footer -->\n");
      out.write("    <footer>\n");
      out.write("        <p>&copy; 2025 Ride Sharing System | All Rights Reserved</p>\n");
      out.write("    </footer>\n");
      out.write("</body>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
