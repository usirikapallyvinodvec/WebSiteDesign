<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ContentApproval.aspx.cs" Inherits="WebSiteDesign.Admin.ContentApproval" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Content Approval | Admin Panel - ITCTRLS DIGISOL LLP</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
        }
        .page-header {
            background: linear-gradient(90deg, #0d6efd, #6f42c1);
            color: white;
            padding: 40px 0;
            text-align: center;
            margin-bottom: 40px;
        }
        .page-header h2 {
            font-weight: bold;
        }
        .table th {
            background-color: #0d6efd;
            color: white;
        }
        .btn-approve {
            background-color: #28a745;
            border: none;
            color: white;
        }
        .btn-approve:hover {
            background-color: #218838;
        }
        .btn-reject {
            background-color: #dc3545;
            border: none;
            color: white;
        }
        .btn-reject:hover {
            background-color: #b02a37;
        }
        .btn-refresh {
            background-color: #ffc107;
            color: white;
            border: none;
        }
        .btn-refresh:hover {
            background-color: #e0a800;
        }
        footer {
            margin-top: 40px;
            background-color: #212529;
            color: #fff;
            text-align: center;
            padding: 15px;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">
    <div class="page-header">
        <h2>📝 Pending Content Approvals</h2>
        <p class="lead">Review and approve/reject security awareness submissions.</p>
    </div>

    <div class="container mb-5">
        <div class="d-flex justify-content-end mb-3">
            <asp:Button ID="btnRefresh" runat="server" Text="🔄 Refresh" CssClass="btn btn-refresh" OnClick="btnRefresh_Click" />
        </div>

        <asp:GridView ID="gvRequests" runat="server" AutoGenerateColumns="False"
            CssClass="table table-bordered table-striped shadow-sm"
            OnRowCommand="gvRequests_RowCommand" DataKeyNames="RequestID">

            <Columns>
                <asp:BoundField DataField="RequestID" HeaderText="ID" ReadOnly="True" />
                <asp:BoundField DataField="PageName" HeaderText="Page" />
                <asp:BoundField DataField="Title" HeaderText="Title" />
                <asp:BoundField DataField="Description" HeaderText="Description" />
                <asp:BoundField DataField="RequestedBy" HeaderText="Requested By" />
                <asp:BoundField DataField="RequestDate" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
                <asp:BoundField DataField="Status" HeaderText="Status" />

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnApprove" runat="server" Text="Approve" CommandName="Approve"
                            CommandArgument='<%# Eval("RequestID") %>' CssClass="btn btn-approve btn-sm me-1" />
                        <asp:Button ID="btnReject" runat="server" Text="Reject" CommandName="Reject"
                            CommandArgument='<%# Eval("RequestID") %>' CssClass="btn btn-reject btn-sm" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <asp:Label ID="lblMessage" runat="server" CssClass="fw-bold text-center d-block mt-3 text-danger"></asp:Label>
    </div>

    <footer>
        <p>© <%= DateTime.Now.Year %> ITCTRLS DIGISOL LLP. All Rights Reserved.</p>
    </footer>
</form>
</body>
</html>
