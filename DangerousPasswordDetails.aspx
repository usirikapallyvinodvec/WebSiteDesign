<%@ Page Title="Dangerous Password Attack – Malware Infection Patterns | ITCTRLS"
    Language="C#"
    MasterPageFile="~/Site.master"
    AutoEventWireup="true"
    CodeBehind="DangerousPasswordDetails.aspx.cs"
    Inherits="WebSiteDesign.DangerousPasswordDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8f9fa;
        }
        .hero-banner {
            background: url('<%= ResolveUrl("~/Images/dangerouspassword-banner.jpg") %>') center/cover no-repeat;
            height: 350px;
            color: white;
            display: flex;
            justify-content: center;
            align-items: center;
            text-shadow: 0 2px 5px rgba(0,0,0,0.7);
        }
        .hero-banner h1 {
            font-size: 40px;
            font-weight: 700;
            text-align: center;
            padding: 0 15px;
        }
        .content-section {
            padding: 40px 0;
        }
        h2 {
            color: #222;
            font-weight: 600;
            margin-top: 25px;
        }
        p {
            text-align: justify;
            line-height: 1.8;
        }
        .img-fluid {
            border-radius: 12px;
            margin: 20px 0;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .btn-back {
            background-color: #f0ad00;
            border: none;
        }
        .btn-back:hover {
            background-color: #d89e00;
        }
        ul li {
            margin-bottom: 10px;
        }
    </style>

    <!-- ===== Hero Banner ===== -->
    <section id="bannerSection" runat="server" class="hero-banner">
        <h1>DangerousPassword – Hackers Use New Attack Patterns to Infect Devices</h1>
    </section>

    <!-- ===== Content Section ===== -->
    <section class="container content-section">
        <div class="row">
            <div class="col-md-12">

               <asp:Image ID="imgArticle" runat="server" ImageUrl="~/Images/malware.jpg" AlternateText="Malware Infection" CssClass="img-fluid" />

                <p>
                    Recently, JPCERT/CC observed that threat actors are actively targeting cryptocurrency exchanges 
                    linked to the <b>DangerousPassword</b> attack campaign...
                </p>

                <h2>🔍 Four Attack Patterns Observed</h2>
                <ul>
                    <li>Attacks by sending malicious <b>CHM files</b> via LinkedIn</li>
                    <li>Attacks using <b>OneNote files</b></li>
                    <li>Attacks using <b>Virtual Hard Disk (VHD)</b> files</li>
                    <li>Attacks targeting <b>macOS</b></li>
                </ul>

                <img src="~/Images/phishing-linkedin.jpg" alt="LinkedIn Malware Attack" class="img-fluid w-100" />

                <h2>🧠 Analysis of Attack Patterns</h2>
                <p>Attackers use <b>LinkedIn</b> to distribute malware...</p>

                <h2>🧰 Antivirus Programs Targeted</h2>
                <ul>
                    <li>Avast</li>
                    <li>Avira</li>
                    <li>Bitdefender</li>
                    <li>Kaspersky</li>
                    <li>Sophos</li>
                    <li>Trend Micro</li>
                    <li>Windows Defender</li>
                </ul>

                <img src="~/Images/onenote-malware.jpg" alt="OneNote Malware Attack" class="img-fluid w-100" />

                <h2>💽 Attacks Using Virtual Hard Disk (VHD) Files</h2>
                <p>Attackers also deliver malware using <b>VHD</b> files...</p>

                <img src="~/Images/vhd-attack.jpg" alt="VHD File Malware" class="img-fluid w-100" />

                <h2>🛡️ Defense Recommendations</h2>
                <ul>
                    <li>Do not open attachments from unknown senders.</li>
                    <li>Use updated antivirus tools.</li>
                    <li>Verify recruiter profiles before engaging.</li>
                    <li>Block risky file types (.CHM, .ISO, .VHD).</li>
                    <li>Enable behavior-based antivirus detection.</li>
                </ul>

                <div class="alert alert-warning mt-4">
                    <b>Note:</b> Always analyze suspicious files in a sandbox before execution.
                </div>

                <a href="SecurityAwareness.aspx" class="btn btn-back text-white mt-3">← Back to Articles</a>

            </div>
        </div>
    </section>

</asp:Content>
