<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" 
    Inherits="NihongoQuest.Admin.ManageUsers" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .manage-container { max-width: 1100px; margin: 40px auto; padding: 0 20px; }
        .page-header {
            background: linear-gradient(135deg, #2c3e50, #34495e);
            color: white;
            padding: 25px 35px;
            border-radius: 12px;
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .page-header h2 { font-size: 24px; }
        .btn-back { background-color:#888; color:white; padding:11px 28px; border-radius:8px; font-size:14px; font-weight:bold; text-decoration:none; }
        .form-card { background:white; border-radius:12px; padding:30px; box-shadow:0 3px 12px rgba(0,0,0,0.08); margin-bottom:30px; }
        .form-card h3 { color:#c0392b; margin-bottom:20px; font-size:18px; }
        .form-row { display:flex; gap:15px; flex-wrap:wrap; margin-bottom:15px; }
        .form-group { flex:1; min-width:180px; }
        .form-group label { display:block; margin-bottom:5px; font-weight:bold; font-size:14px; color:#555; }
        .form-group input, .form-group select { width:100%; padding:10px 12px; border:1px solid #ddd; border-radius:8px; font-size:14px; }
        .btn-save { background-color:#27ae60; color:white; padding:11px 28px; border:none; border-radius:8px; font-size:14px; font-weight:bold; cursor:pointer; }
        .btn-cancel { background-color:#888; color:white; padding:11px 28px; border:none; border-radius:8px; font-size:14px; font-weight:bold; cursor:pointer; margin-left:10px; }
        .grid-card { background:white; border-radius:12px; padding:30px; box-shadow:0 3px 12px rgba(0,0,0,0.08); }
        .grid-card h3 { color:#2c3e50; margin-bottom:20px; font-size:18px; }
        .success-msg { background:#d4edda; color:#155724; padding:12px; border-radius:8px; margin-bottom:15px; }
        .error-msg-box { background:#f8d7da; color:#721c24; padding:12px; border-radius:8px; margin-bottom:15px; }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="manage-container">

        <div class="page-header">
            <h2>👥 Manage Users</h2>
            <a href="AdminDashboard.aspx" class="btn-back">← Back</a>
        </div>

        <!-- Edit Form (hidden until Edit clicked) -->
        <asp:Panel ID="pnlEditForm" runat="server" Visible="false">
            <div class="form-card">
                <h3>✏️ Edit User</h3>

                <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
                    <div class="success-msg"><asp:Label ID="lblSuccess" runat="server" /></div>
                </asp:Panel>
                <asp:Panel ID="pnlError" runat="server" Visible="false">
                    <div class="error-msg-box"><asp:Label ID="lblError" runat="server" /></div>
                </asp:Panel>

                <asp:HiddenField ID="hfUserID" runat="server" Value="0" />

                <div class="form-row">
                    <div class="form-group">
                        <label>Username</label>
                        <asp:TextBox ID="txtUsername" runat="server" />
                        <asp:RequiredFieldValidator runat="server"
                            ControlToValidate="txtUsername"
                            ErrorMessage="Username is required"
                            ForeColor="Red" Display="Dynamic" />
                    </div>
                    <div class="form-group">
                        <label>Email</label>
                        <asp:TextBox ID="txtEmail" runat="server" />
                        <asp:RequiredFieldValidator runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Email is required"
                            ForeColor="Red" Display="Dynamic" />
                    </div>
                    <div class="form-group">
                        <label>Role</label>
                        <asp:DropDownList ID="ddlRole" runat="server">
                            <asp:ListItem Value="Learner">Learner</asp:ListItem>
                            <asp:ListItem Value="Admin">Admin</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label>New Password (leave blank to keep)</label>
                        <asp:TextBox ID="txtNewPassword" runat="server" 
                            TextMode="Password" placeholder="Leave blank to keep current" />
                    </div>
                </div>

                <asp:Button ID="btnSaveUser" runat="server" Text="Save Changes"
                    CssClass="btn-save" OnClick="btnSaveUser_Click" />
                <asp:Button ID="btnCancelEdit" runat="server" Text="Cancel"
                    CssClass="btn-cancel" OnClick="btnCancelEdit_Click"
                    CausesValidation="false" />
            </div>
        </asp:Panel>

        <!-- Success msg outside form -->
        <asp:Panel ID="pnlSuccessMain" runat="server" Visible="false">
            <div class="success-msg"><asp:Label ID="lblSuccessMain" runat="server" /></div>
        </asp:Panel>

        <!-- Users Grid -->
        <div class="grid-card">
            <h3>👥 Registered Users</h3>
            <asp:GridView ID="gvUsers" runat="server"
                AutoGenerateColumns="false"
                CssClass="table"
                GridLines="None"
                OnRowCommand="gvUsers_RowCommand"
                EmptyDataText="No users found.">
                <Columns>
                    <asp:BoundField DataField="UserID" HeaderText="ID" />
                    <asp:BoundField DataField="Username" HeaderText="Username" />
                    <asp:BoundField DataField="Email" HeaderText="Email" />
                    <asp:BoundField DataField="Role" HeaderText="Role" />
                    <asp:BoundField DataField="CreatedAt" HeaderText="Joined" DataFormatString="{0:dd MMM yyyy}" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <%# Convert.ToInt32(Eval("IsActive")) == 1 ? "✅ Active" : "🚫 Banned" %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton CommandName="EditUser"
                                CommandArgument='<%# Eval("UserID") %>'
                                runat="server"
                                style="background:#3498db;color:white;padding:5px 12px;border-radius:5px;text-decoration:none;margin-right:5px;">
                                Edit
                            </asp:LinkButton>
                            <asp:LinkButton CommandName="ToggleUser"
                                CommandArgument='<%# Eval("UserID") + "," + Eval("IsActive") %>'
                                runat="server"
                                style="background:#f39c12;color:white;padding:5px 12px;border-radius:5px;text-decoration:none;margin-right:5px;">
                                <%# Convert.ToInt32(Eval("IsActive")) == 1 ? "Ban" : "Activate" %>
                            </asp:LinkButton>
                            <asp:LinkButton CommandName="DeleteUser"
                                CommandArgument='<%# Eval("UserID") %>'
                                runat="server"
                                OnClientClick="return confirm('Delete this user permanently?');"
                                style="background:#e74c3c;color:white;padding:5px 12px;border-radius:5px;text-decoration:none;">
                                Delete
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>

    </div>
</asp:Content>