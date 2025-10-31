<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminActivityLogs.aspx.cs" Inherits="WebSiteDesign.Admin.AdminActivityLogs" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>🧾 Admin Activity Logs | ITCTRLS Admin Panel</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <!-- ✅ Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
        }
        .card {
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
        }
        h2 {
            font-weight: 700;
            color: #333;
        }
        .search-box {
            max-width: 400px;
            margin: 20px auto;
        }
        .table {
            background: #fff;
            border-radius: 10px;
            overflow: hidden;
        }
        th {
            background-color: #343a40 !important;
            color: #fff;
        }
        .btn-back {
            border-radius: 25px;
            padding: 8px 20px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="container mt-5">
            <div class="card p-4">
                <h2 class="text-center mb-4">🧾 Admin Activity Logs</h2>

                <!-- 🔍 Search -->
                <div class="input-group search-box mb-3">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" 
                        placeholder="Search by admin, action, or description..." />
                    <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary" 
                        Text="Search" OnClick="btnSearch_Click" />
                </div>

                <!-- ✅ Data Table -->
                <asp:GridView ID="gvLogs" runat="server" 
                    CssClass="table table-bordered table-hover text-center"
                    AutoGenerateColumns="False" 
                    AllowPaging="True" PageSize="10"
                    OnPageIndexChanging="gvLogs_PageIndexChanging"
                    EmptyDataText="No activity logs found.">

                    <Columns>
                        <asp:BoundField DataField="LogID" HeaderText="Log ID" />
                        <asp:BoundField DataField="AdminUsername" HeaderText="Admin" />
                        <asp:BoundField DataField="ActionType" HeaderText="Action Type" />
                        <asp:BoundField DataField="ActionDescription" HeaderText="Description" />
                        <asp:BoundField DataField="ActionDate" HeaderText="Date & Time" 
                            DataFormatString="{0:dd-MMM-yyyy hh:mm tt}" />
                    </Columns>
                </asp:GridView>
            </div>

            <!-- 🔙 Back Button -->
            <div class="text-center mt-4">
                <a href="Dashboard.aspx" class="btn btn-outline-secondary btn-back">← Back to Dashboard</a>
            </div>
        </div>

        <!-- ✅ Bootstrap JS -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </form>
</body>
</html>
