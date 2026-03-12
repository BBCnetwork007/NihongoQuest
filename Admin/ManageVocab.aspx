<%@ Page Title="Manage Vocabulary" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="ManageVocab.aspx.cs" 
    Inherits="NihongoQuest.Admin.ManageVocab" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        body { background: #f5f5f5; }
        .admin-wrap {
            width: 90%;
            max-width: 1200px;
            margin: 40px auto;
        }
        .page-header {
            background: linear-gradient(135deg, #c0392b, #922b21);
            color: white;
            padding: 25px 35px;
            border-radius: 14px;
            margin-bottom: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .page-header h2 { font-size: 24px; margin: 0; }
        .btn-back {
            background: rgba(255,255,255,0.25);
            color: white;
            padding: 8px 20px;
            border-radius: 20px;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
        }
        .card {
            background: white;
            border-radius: 14px;
            padding: 28px 30px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.07);
            margin-bottom: 25px;
            width: 100%;
            box-sizing: border-box;
        }
        .card h4 {
            font-size: 16px;
            color: #c0392b;
            margin: 0 0 20px 0;
            padding-bottom: 10px;
            border-bottom: 2px solid #f0f0f0;
        }
        .fl { display: flex; gap: 12px; flex-wrap: wrap; align-items: flex-end; }
        .fg { display: flex; flex-direction: column; gap: 5px; }
        .fg label {
            font-size: 11px;
            font-weight: bold;
            color: #777;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .fg input, .fg select {
            padding: 9px 12px;
            border: 2px solid #eee;
            border-radius: 9px;
            font-size: 14px;
            box-sizing: border-box;
        }
        .fg input:focus, .fg select:focus { outline: none; border-color: #c0392b; }
        .btn-red {
            background: linear-gradient(135deg,#c0392b,#922b21);
            color: white; border: none;
            padding: 10px 22px; border-radius: 9px;
            font-size: 14px; font-weight: bold; cursor: pointer;
        }
        .btn-grey {
            background: #888; color: white; border: none;
            padding: 10px 22px; border-radius: 9px;
            font-size: 14px; font-weight: bold; cursor: pointer;
        }
        .btn-green {
            background: #27ae60; color: white; border: none;
            padding: 8px 16px; border-radius: 8px;
            font-size: 13px; cursor: pointer; margin-right: 4px;
        }
        .btn-orange {
            background: #f39c12; color: white; border: none;
            padding: 6px 13px; border-radius: 7px;
            font-size: 13px; cursor: pointer; margin-right: 4px;
        }
        .btn-danger {
            background: #e74c3c; color: white; border: none;
            padding: 6px 13px; border-radius: 7px;
            font-size: 13px; cursor: pointer;
        }
        .tbl { width: 100%; border-collapse: collapse; font-size: 14px; }
        .tbl th {
            background: #c0392b; color: white;
            padding: 11px 14px; text-align: left; white-space: nowrap;
        }
        .tbl td {
            padding: 10px 14px; border-bottom: 1px solid #f0f0f0;
            vertical-align: middle;
        }
        .tbl tr:hover td { background: #fff5f5; }
        .msg-ok  { background:#d4edda; color:#155724; padding:12px 15px; border-radius:10px; margin-bottom:15px; font-size:14px; }
        .msg-err { background:#f8d7da; color:#721c24; padding:12px 15px; border-radius:10px; margin-bottom:15px; font-size:14px; }
        .count   { font-size:13px; color:#888; margin-bottom:10px; }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
<div class="admin-wrap">

    <!-- Header -->
    <div class="page-header">
        <h2>📚 Manage Vocabulary</h2>
        <a href="AdminDashboard.aspx" class="btn-back">← Admin Panel</a>
    </div>

    <!-- Messages -->
    <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
        <div class="msg-ok"><asp:Label ID="lblSuccess" runat="server" /></div>
    </asp:Panel>
    <asp:Panel ID="pnlError" runat="server" Visible="false">
        <div class="msg-err"><asp:Label ID="lblError" runat="server" /></div>
    </asp:Panel>

    <!-- ADD -->
    <div class="card">
        <h4>➕ Add New Vocabulary</h4>
        <div class="fl">
            <div class="fg" style="flex:2; min-width:160px;">
                <label>Lesson</label>
                <asp:DropDownList ID="ddlLesson" runat="server" />
            </div>
            <div class="fg" style="flex:1; min-width:90px;">
                <label>Japanese</label>
                <asp:TextBox ID="txtJapanese" runat="server" placeholder="e.g. あ" />
            </div>
            <div class="fg" style="flex:1; min-width:90px;">
                <label>Romaji</label>
                <asp:TextBox ID="txtRomaji" runat="server" placeholder="e.g. a" />
            </div>
            <div class="fg" style="flex:1; min-width:90px;">
                <label>English</label>
                <asp:TextBox ID="txtEnglish" runat="server" placeholder="e.g. A" />
            </div>
            <div class="fg" style="flex:1; min-width:100px;">
                <label>Category</label>
                <asp:TextBox ID="txtCategory" runat="server" placeholder="e.g. Hiragana" />
            </div>
            <div>
                <asp:Button ID="btnSave" runat="server" Text="➕ Add"
                    CssClass="btn-red" OnClick="btnSave_Click" />
            </div>
        </div>
    </div>

    <!-- SEARCH -->
    <div class="card">
        <h4>🔍 Search & Filter</h4>
        <div class="fl" style="margin-bottom:18px;">
            <div class="fg" style="flex:2; min-width:200px;">
                <label>Keyword</label>
                <asp:TextBox ID="txtSearch" runat="server" placeholder="Japanese, Romaji or English..." />
            </div>
            <div class="fg" style="flex:1.5; min-width:160px;">
                <label>Filter by Lesson</label>
                <asp:DropDownList ID="ddlFilter" runat="server" />
            </div>
            <div style="display:flex; gap:8px;">
                <asp:Button ID="btnSearch" runat="server" Text="🔍 Search"
                    CssClass="btn-red" OnClick="btnSearch_Click" CausesValidation="false" />
                <asp:Button ID="btnReset" runat="server" Text="↩️ Reset"
                    CssClass="btn-grey" OnClick="btnReset_Click" CausesValidation="false" />
            </div>
        </div>

        <p class="count">Showing <b><asp:Label ID="lblCount" runat="server" /></b> record(s)</p>

        <div style="overflow-x:auto;">
            <table class="tbl">
                <thead>
                    <tr>
                        <th>ID</th><th>Lesson</th><th>Japanese</th>
                        <th>Romaji</th><th>English</th><th>Category</th><th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptVocab" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td><%# Eval("VocabID") %></td>
                                <td><%# Eval("LessonTitle") %></td>
                                <td style="font-size:20px;"><%# Eval("Japanese") %></td>
                                <td><%# Eval("Romaji") %></td>
                                <td><%# Eval("English") %></td>
                                <td><%# Eval("Category") %></td>
                                <td style="white-space:nowrap;">
                                    <asp:Button CommandName="Edit"
                                        CommandArgument='<%# Eval("VocabID") %>'
                                        Text="Edit" CssClass="btn-orange" runat="server"
                                        OnCommand="rptVocab_Command" CausesValidation="false" />
                                    <asp:Button CommandName="Delete"
                                        CommandArgument='<%# Eval("VocabID") %>'
                                        Text="Delete" CssClass="btn-danger" runat="server"
                                        OnCommand="rptVocab_Command" CausesValidation="false"
                                        OnClientClick="return confirm('Delete this vocabulary?');" />
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
    </div>

    <!-- EDIT -->
    <asp:Panel ID="pnlEdit" runat="server" Visible="false">
        <div class="card">
            <h4>✏️ Edit Vocabulary</h4>
            <asp:HiddenField ID="hfEditID" runat="server" />
            <div class="fl">
                <div class="fg" style="flex:2; min-width:160px;">
                    <label>Lesson</label>
                    <asp:DropDownList ID="ddlEditLesson" runat="server" />
                </div>
                <div class="fg" style="flex:1; min-width:90px;">
                    <label>Japanese</label>
                    <asp:TextBox ID="txtEditJapanese" runat="server" />
                </div>
                <div class="fg" style="flex:1; min-width:90px;">
                    <label>Romaji</label>
                    <asp:TextBox ID="txtEditRomaji" runat="server" />
                </div>
                <div class="fg" style="flex:1; min-width:90px;">
                    <label>English</label>
                    <asp:TextBox ID="txtEditEnglish" runat="server" />
                </div>
                <div class="fg" style="flex:1; min-width:100px;">
                    <label>Category</label>
                    <asp:TextBox ID="txtEditCategory" runat="server" />
                </div>
                <div style="display:flex; gap:8px;">
                    <asp:Button ID="btnUpdate" runat="server" Text="💾 Save"
                        CssClass="btn-green" OnClick="btnUpdate_Click" />
                    <asp:Button ID="btnCancelEdit" runat="server" Text="Cancel"
                        CssClass="btn-grey" OnClick="btnCancelEdit_Click" CausesValidation="false" />
                </div>
            </div>
        </div>
    </asp:Panel>

</div>
</asp:Content>