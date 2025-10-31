<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PhishingDetails.aspx.cs" Inherits="WebSiteDesign.PhishingDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>How to Spot Phishing Emails | ITCTRLS</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        .hero-section {
            position: relative;
            height: 350px;
            color: #fff;
            text-shadow: 0 2px 5px rgba(0, 0, 0, 0.7);
            background: url('<%= ResolveUrl("~/Images/security-banner.png") %>') center/cover no-repeat;
        }

        .card {
            border: none;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
        }

        .card-img-top {
            height: 350px;
            object-fit: cover;
            border-bottom: 1px solid #ddd;
        }

        footer {
            background-color: #222;
            color: #fff;
            padding: 15px 0;
        }

        .article-content h5 {
            font-weight: bold;
            margin-top: 25px;
        }

        .article-content ul {
            margin-left: 20px;
        }

        .article-content li {
            margin-bottom: 8px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <!-- ✅ NAVBAR -->
        <header class="navbar navbar-expand-lg navbar-dark bg-dark p-3">
            <div class="container">
                <a class="navbar-brand fw-bold text-white" href="SecurityAwareness.aspx">ITCTRLS DIGISOL LLP</a>
            </div>
        </header>

        <!-- ✅ HERO -->
        <section class="hero-section d-flex align-items-center justify-content-center text-center">
            <div>
                <h1 class="fw-bold">How to Spot Phishing Emails</h1>
                <p>Recognize and avoid fake emails designed to steal your credentials.</p>
            </div>
        </section>

        <!-- ✅ MAIN CONTENT -->
        <section class="container py-5">
            <div class="card mx-auto" style="max-width: 900px;">
                <asp:Image ID="imgPhishing" runat="server" CssClass="card-img-top" AlternateText="Phishing Awareness" />
                <div class="card-body article-content">
                    <h3 class="card-title text-center mb-3">DangerousPassword Hackers Use New Attack Pattern to Infect Devices With Malware</h3>
                    <p class="text-muted text-center">Source: <a href="https://gbhackers.com/" target="_blank">GBHackers</a> | Published on: May 14, 2023</p>

                    <p>
                        Recently, it has been observed by JPCERT/CC that threat actors are actively targeting cryptocurrency exchanges
                        linked to the DangerousPassword attack campaign (aka CryptoMimic or SnatchCrypto), involving the distribution
                        of malware through email shortcuts since June 2019.
                    </p>

                    <p>
                        Apart from malware distribution through email, various attack patterns are utilized by attackers to infect
                        targets, with four specific patterns being observed:
                    </p>

                    <h5>Observed Attack Patterns:</h5>
                    <ul>
                        <li>Attacks by sending malicious CHM files from LinkedIn</li>
                        <li>Attacks using OneNote files</li>
                        <li>Attacks using virtual hard disk (VHD) files</li>
                        <li>Attacks targeting macOS systems</li>
                    </ul>

                    <h5>Analysis of Attack Patterns</h5>
                    <p>
                        Attackers employ alternative methods to reach targets by utilizing LinkedIn to send malware. The compressed
                        RAR file received contains a CHM file that downloads and runs an external MSI file upon execution.
                    </p>

                    <p>
                        The MSI file deploys a PowerShell script to download and execute another MSI file which collects and transmits
                        host information via HTTP POST in Base64 encoded format. Compromised LinkedIn accounts posing as job providers
                        are used to deliver the malware.
                    </p>

                    <h5>Attacks Using OneNote Files</h5>
                    <p>
                        OneNote file exploitation for malware infection, seen in Emotet and similar campaigns, is increasingly prevalent.
                        DangerousPassword employs a OneNote file containing embedded malware. When opened, it triggers infection by
                        installing a malicious DLL capable of identifying antivirus tools.
                    </p>

                    <p>The malware terminates or alters actions if it detects certain AV tools:</p>
                    <ul>
                        <li>Avast</li>
                        <li>Avira</li>
                        <li>Bitdefender</li>
                        <li>Kaspersky</li>
                        <li>Sophos</li>
                        <li>Trend Micro</li>
                        <li>Windows Defender</li>
                    </ul>

                    <h5>Attacks Using Virtual Hard Disk (VHD) Files</h5>
                    <p>
                        Attackers conceal malware in ZIP or RAR files, embed them in ISO or VHD formats (used by Hyper-V virtualization),
                        and distribute them via email. The VHD file includes a decoy PDF, DLL malware, and an EXE to execute it.
                    </p>

                    <h5>Attacks Targeting macOS</h5>
                    <p>
                        Attackers also target macOS using AppleScript that downloads and executes unauthorized applications through the
                        `main.scpt` file using the curl command. These apps decode malicious instructions, download payloads from C2
                        servers, and execute them.
                    </p>

                    <h5>Conclusion & User Awareness</h5>
                    <p>
                        The persistent APT group “DangerousPassword” targets cryptocurrency exchanges in Japan and other regions using
                        platforms like LinkedIn. Both Windows and macOS users should remain cautious when opening unexpected files or
                        engaging on social media.
                    </p>

                    <h5>Disclaimer:</h5>
                    <p class="text-secondary">
                        The information is provided solely for general informational and educational purposes and is not intended to be a
                        substitute for professional advice. Please consult security experts before taking any actions based on this data.
                    </p>

                    <div class="text-center mt-4">
                        <a href="SecurityAwareness.aspx" class="btn btn-primary">← Back to Topics</a>
                    </div>
                </div>
            </div>
        </section>

        <!-- ✅ FOOTER -->
        <footer class="text-center">
            <p>© 2025 ITCTRLS DIGISOL LLP. All rights reserved.</p>
        </footer>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
