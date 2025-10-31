<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditCard.aspx.cs" Inherits="WebSiteDesign.EditCard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Edit Security Awareness Card</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
        }

        .container {
            max-width: 700px;
            margin-top: 60px;
        }

        .card {
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
            border: none;
        }

        .btn-primary {
            background-color: #007bff;
            border: none;
        }

        .btn-secondary {
            background-color: #6c757d;
            border: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="card p-4">
                <h3 class="text-center fw-bold mb-4">Edit Security Awareness Card</h3>

                <div class="mb-3">
                    <label class="form-label">Page Name</label>
                    <asp:TextBox ID="txtPageName" runat="server" CssClass="form-control" />
                </div>

                <div class="mb-3">
                    <label class="form-label">Title</label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" />
                </div>

                <div class="mb-3">
                    <label class="form-label">Description</label>
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="5" CssClass="form-control" />
                </div>

                <div class="mb-3">
                    <label class="form-label">Image Path</label>
                    <asp:FileUpload ID="fileImage" runat="server" CssClass="form-control" />
                    <br />
                    <asp:Image ID="imgPreview" runat="server" Width="150px" Height="100px" CssClass="border rounded" />
                </div>

                <div class="d-flex justify-content-between">
                    <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn btn-primary" OnClick="btnUpdate_Click" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancel_Click" />
                </div>
            </div>
        </div>
    </form>
</body>
</html>
