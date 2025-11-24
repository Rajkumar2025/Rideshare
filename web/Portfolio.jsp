<%-- 
    Document   : Portfolio.jsp
    Created on : 27 May, 2025, 8:31:01 PM
    Author     : DELL
--%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rajkumar J - Portfolio</title>
    <link rel="stylesheet" href="style.css">
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #3b82f6, #10b981);
            color: #fff;
        }
        header {
            text-align: center;
            padding: 3rem 1rem;
            background: rgba(0, 0, 0, 0.2);
        }
        header h1 {
            font-size: 2.5rem;
            margin: 0.5rem 0;
        }
        header p {
            font-size: 1.2rem;
        }
        .container {
            max-width: 1100px;
            margin: auto;
            padding: 2rem;
            background: #fff;
            color: #333;
            border-radius: 20px;
            margin-top: -2rem;
        }
        section {
            margin-bottom: 3rem;
        }
        .section-title {
            font-size: 1.8rem;
            color: #111;
            border-bottom: 3px solid #10b981;
            padding-bottom: 0.5rem;
            margin-bottom: 1.5rem;
        }
        .skills-grid, .education-grid, .experience-grid, .project-grid, .cert-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 1rem;
        }
        .skill-box, .edu-box, .exp-box, .proj-box, .cert-box {
            flex: 1 1 300px;
            background: #f3f4f6;
            padding: 1rem;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .skill-box h3, .edu-box h3, .exp-box h3, .proj-box h3, .cert-box h3 {
            color: #3b82f6;
            margin-bottom: 0.5rem;
        }
        .contact-info {
            text-align: center;
            font-size: 1rem;
            margin-top: 1rem;
            color: #eee;
        }
    </style>
</head>
<body>
    <header>
        <div class="profile-icon">RJ</div>
        <h1>Rajkumar J</h1>
        <p>Recent MCA graduate with a strong interest in Java full stack development. Eager to learn and contribute to creating effective software solutions.</p>
        <p class="contact-info">Tirunelveli, Tamil Nadu, India | 8072172052 | j.rajkumar2881@gmail.com</p>
    </header>

    <div class="container">
        <!-- Technical Skills Section -->
        <section>
            <div class="section-title">Technical Skills</div>
            <div class="skills-grid">
                <div class="skill-box">
                    <h3>Java</h3>
                    <ul>
                        <li>OOP Concepts: Inheritance, Polymorphism, Encapsulation, Abstraction</li>
                        <li>Exception Handling (try-catch, throws)</li>
                        <li>Constructors, Overloading/Overriding</li>
                        <li>Abstract Classes & Interfaces</li>
                    </ul>
                </div>
                <div class="skill-box">
                    <h3>Spring & Spring Boot</h3>
                    <ul>
                        <li>REST APIs with Spring Boot</li>
                        <li>@RestController, @Autowired, @RequestMapping</li>
                    </ul>
                </div>
                <div class="skill-box">
                    <h3>SQL</h3>
                    <ul>
                        <li>CRUD operations, Joins, Aggregates</li>
                        <li>Relational DB concepts, Normalization</li>
                    </ul>
                </div>
                <div class="skill-box">
                    <h3>Frontend</h3>
                    <ul>
                        <li>HTML5, CSS3</li>
                        <li>JavaScript, DOM Manipulation</li>
                        <li>Responsive Design</li>
                    </ul>
                </div>
                <div class="skill-box">
                    <h3>Python</h3>
                    <ul>
                        <li>Basic scripting & algorithm implementation</li>
                        <li>Used CNN for academic project</li>
                    </ul>
                </div>
            </div>
        </section>

        <!-- Projects Section -->
        <section>
            <div class="section-title">Projects</div>
            <div class="project-grid">
                <div class="proj-box">
                    <h3>Liver Tumor Prediction Using Deep Learning</h3>
                    <p><strong>Technologies:</strong> Python, CNN Algorithm</p>
                    <p>Detected liver tumors from MRI scans using CNN techniques, focusing on accuracy in medical image classification.</p>
                </div>
                <div class="proj-box">
                    <h3>Ride Sharing</h3>
                    <p><strong>Technologies:</strong> HTML, CSS, JavaScript, Core Java</p>
                    <p>Developed a basic ride-sharing platform where clients could book rides confidentially and securely.</p>
                </div>
            </div>
        </section>

        <!-- Work Experience Section -->
        <section>
            <div class="section-title">Work Experience</div>
            <div class="experience-grid">
                <div class="exp-box">
                    <h3>Junior Java Full Stack Developer</h3>
                    <p><strong>Inmakes Info Tech</strong> - 4 Months</p>
                    <p>Collaborated with senior developers to debug and troubleshoot issues in code-based projects.</p>
                </div>
                <div class="exp-box">
                    <h3>Java Full Stack Developer</h3>
                    <p><strong>Techvolt Softwares</strong> - 3 Months</p>
                    <p>Final year college project internship.</p>
                </div>
            </div>
        </section>

        <!-- Education Section -->
        <section>
            <div class="section-title">Education</div>
            <div class="education-grid">
                <div class="edu-box">
                    <h3>Master of Computer Applications (MCA)</h3>
                    <p>2023-2025 | Kalasalingam Academy of Research and Education, Srivilliputhur</p>
                </div>
                <div class="edu-box">
                    <h3>Bachelor of Computer Applications (BCA)</h3>
                    <p>2020-2023 | Kalasalingam Academy of Research and Education, Srivilliputhur</p>
                </div>
            </div>
        </section>

        <!-- Certifications Section -->
        <section>
            <div class="section-title">Certifications</div>
            <div class="cert-grid">
                <div class="cert-box">
                    <h3>Java</h3>
                    <p>Guru Tech</p>
                </div>
                <div class="cert-box">
                    <h3>React.js</h3>
                    <p>NOVI TECH R&D Pvt Ltd</p>
                </div>
                <div class="cert-box">
                    <h3>Python</h3>
                    <p>Besant Technologies</p>
                </div>
                <div class="cert-box">
                    <h3>Career Edge</h3>
                    <p>TCS iON</p>
                </div>
            </div>
        </section>
    </div>
</body>
</html>
