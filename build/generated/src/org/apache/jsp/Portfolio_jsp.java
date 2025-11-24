package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class Portfolio_jsp extends org.apache.jasper.runtime.HttpJspBase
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
      response.setContentType("text/html");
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
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n");
      out.write("    <title>Rajkumar J - Portfolio</title>\n");
      out.write("    <link rel=\"stylesheet\" href=\"style.css\">\n");
      out.write("    <style>\n");
      out.write("        body {\n");
      out.write("            margin: 0;\n");
      out.write("            font-family: 'Segoe UI', sans-serif;\n");
      out.write("            background: linear-gradient(135deg, #3b82f6, #10b981);\n");
      out.write("            color: #fff;\n");
      out.write("        }\n");
      out.write("        header {\n");
      out.write("            text-align: center;\n");
      out.write("            padding: 3rem 1rem;\n");
      out.write("            background: rgba(0, 0, 0, 0.2);\n");
      out.write("        }\n");
      out.write("        header h1 {\n");
      out.write("            font-size: 2.5rem;\n");
      out.write("            margin: 0.5rem 0;\n");
      out.write("        }\n");
      out.write("        header p {\n");
      out.write("            font-size: 1.2rem;\n");
      out.write("        }\n");
      out.write("        .container {\n");
      out.write("            max-width: 1100px;\n");
      out.write("            margin: auto;\n");
      out.write("            padding: 2rem;\n");
      out.write("            background: #fff;\n");
      out.write("            color: #333;\n");
      out.write("            border-radius: 20px;\n");
      out.write("            margin-top: -2rem;\n");
      out.write("        }\n");
      out.write("        section {\n");
      out.write("            margin-bottom: 3rem;\n");
      out.write("        }\n");
      out.write("        .section-title {\n");
      out.write("            font-size: 1.8rem;\n");
      out.write("            color: #111;\n");
      out.write("            border-bottom: 3px solid #10b981;\n");
      out.write("            padding-bottom: 0.5rem;\n");
      out.write("            margin-bottom: 1.5rem;\n");
      out.write("        }\n");
      out.write("        .skills-grid, .education-grid, .experience-grid, .project-grid, .cert-grid {\n");
      out.write("            display: flex;\n");
      out.write("            flex-wrap: wrap;\n");
      out.write("            gap: 1rem;\n");
      out.write("        }\n");
      out.write("        .skill-box, .edu-box, .exp-box, .proj-box, .cert-box {\n");
      out.write("            flex: 1 1 300px;\n");
      out.write("            background: #f3f4f6;\n");
      out.write("            padding: 1rem;\n");
      out.write("            border-radius: 12px;\n");
      out.write("            box-shadow: 0 2px 10px rgba(0,0,0,0.1);\n");
      out.write("        }\n");
      out.write("        .skill-box h3, .edu-box h3, .exp-box h3, .proj-box h3, .cert-box h3 {\n");
      out.write("            color: #3b82f6;\n");
      out.write("            margin-bottom: 0.5rem;\n");
      out.write("        }\n");
      out.write("        .contact-info {\n");
      out.write("            text-align: center;\n");
      out.write("            font-size: 1rem;\n");
      out.write("            margin-top: 1rem;\n");
      out.write("            color: #eee;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <header>\n");
      out.write("        <div class=\"profile-icon\">RJ</div>\n");
      out.write("        <h1>Rajkumar J</h1>\n");
      out.write("        <p>Recent MCA graduate with a strong interest in Java full stack development. Eager to learn and contribute to creating effective software solutions.</p>\n");
      out.write("        <p class=\"contact-info\">Tirunelveli, Tamil Nadu, India | 8072172052 | j.rajkumar2881@gmail.com</p>\n");
      out.write("    </header>\n");
      out.write("\n");
      out.write("    <div class=\"container\">\n");
      out.write("        <!-- Technical Skills Section -->\n");
      out.write("        <section>\n");
      out.write("            <div class=\"section-title\">Technical Skills</div>\n");
      out.write("            <div class=\"skills-grid\">\n");
      out.write("                <div class=\"skill-box\">\n");
      out.write("                    <h3>Java</h3>\n");
      out.write("                    <ul>\n");
      out.write("                        <li>OOP Concepts: Inheritance, Polymorphism, Encapsulation, Abstraction</li>\n");
      out.write("                        <li>Exception Handling (try-catch, throws)</li>\n");
      out.write("                        <li>Constructors, Overloading/Overriding</li>\n");
      out.write("                        <li>Abstract Classes & Interfaces</li>\n");
      out.write("                    </ul>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"skill-box\">\n");
      out.write("                    <h3>Spring & Spring Boot</h3>\n");
      out.write("                    <ul>\n");
      out.write("                        <li>REST APIs with Spring Boot</li>\n");
      out.write("                        <li>@RestController, @Autowired, @RequestMapping</li>\n");
      out.write("                    </ul>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"skill-box\">\n");
      out.write("                    <h3>SQL</h3>\n");
      out.write("                    <ul>\n");
      out.write("                        <li>CRUD operations, Joins, Aggregates</li>\n");
      out.write("                        <li>Relational DB concepts, Normalization</li>\n");
      out.write("                    </ul>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"skill-box\">\n");
      out.write("                    <h3>Frontend</h3>\n");
      out.write("                    <ul>\n");
      out.write("                        <li>HTML5, CSS3</li>\n");
      out.write("                        <li>JavaScript, DOM Manipulation</li>\n");
      out.write("                        <li>Responsive Design</li>\n");
      out.write("                    </ul>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"skill-box\">\n");
      out.write("                    <h3>Python</h3>\n");
      out.write("                    <ul>\n");
      out.write("                        <li>Basic scripting & algorithm implementation</li>\n");
      out.write("                        <li>Used CNN for academic project</li>\n");
      out.write("                    </ul>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("        </section>\n");
      out.write("\n");
      out.write("        <!-- Projects Section -->\n");
      out.write("        <section>\n");
      out.write("            <div class=\"section-title\">Projects</div>\n");
      out.write("            <div class=\"project-grid\">\n");
      out.write("                <div class=\"proj-box\">\n");
      out.write("                    <h3>Liver Tumor Prediction Using Deep Learning</h3>\n");
      out.write("                    <p><strong>Technologies:</strong> Python, CNN Algorithm</p>\n");
      out.write("                    <p>Detected liver tumors from MRI scans using CNN techniques, focusing on accuracy in medical image classification.</p>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"proj-box\">\n");
      out.write("                    <h3>Ride Sharing</h3>\n");
      out.write("                    <p><strong>Technologies:</strong> HTML, CSS, JavaScript, Core Java</p>\n");
      out.write("                    <p>Developed a basic ride-sharing platform where clients could book rides confidentially and securely.</p>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("        </section>\n");
      out.write("\n");
      out.write("        <!-- Work Experience Section -->\n");
      out.write("        <section>\n");
      out.write("            <div class=\"section-title\">Work Experience</div>\n");
      out.write("            <div class=\"experience-grid\">\n");
      out.write("                <div class=\"exp-box\">\n");
      out.write("                    <h3>Junior Java Full Stack Developer</h3>\n");
      out.write("                    <p><strong>Inmakes Info Tech</strong> - 4 Months</p>\n");
      out.write("                    <p>Collaborated with senior developers to debug and troubleshoot issues in code-based projects.</p>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"exp-box\">\n");
      out.write("                    <h3>Java Full Stack Developer</h3>\n");
      out.write("                    <p><strong>Techvolt Softwares</strong> - 3 Months</p>\n");
      out.write("                    <p>Final year college project internship.</p>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("        </section>\n");
      out.write("\n");
      out.write("        <!-- Education Section -->\n");
      out.write("        <section>\n");
      out.write("            <div class=\"section-title\">Education</div>\n");
      out.write("            <div class=\"education-grid\">\n");
      out.write("                <div class=\"edu-box\">\n");
      out.write("                    <h3>Master of Computer Applications (MCA)</h3>\n");
      out.write("                    <p>2023-2025 | Kalasalingam Academy of Research and Education, Srivilliputhur</p>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"edu-box\">\n");
      out.write("                    <h3>Bachelor of Computer Applications (BCA)</h3>\n");
      out.write("                    <p>2020-2023 | Kalasalingam Academy of Research and Education, Srivilliputhur</p>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("        </section>\n");
      out.write("\n");
      out.write("        <!-- Certifications Section -->\n");
      out.write("        <section>\n");
      out.write("            <div class=\"section-title\">Certifications</div>\n");
      out.write("            <div class=\"cert-grid\">\n");
      out.write("                <div class=\"cert-box\">\n");
      out.write("                    <h3>Java</h3>\n");
      out.write("                    <p>Guru Tech</p>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"cert-box\">\n");
      out.write("                    <h3>React.js</h3>\n");
      out.write("                    <p>NOVI TECH R&D Pvt Ltd</p>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"cert-box\">\n");
      out.write("                    <h3>Python</h3>\n");
      out.write("                    <p>Besant Technologies</p>\n");
      out.write("                </div>\n");
      out.write("                <div class=\"cert-box\">\n");
      out.write("                    <h3>Career Edge</h3>\n");
      out.write("                    <p>TCS iON</p>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("        </section>\n");
      out.write("    </div>\n");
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
