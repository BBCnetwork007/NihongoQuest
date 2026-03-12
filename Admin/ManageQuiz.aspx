<%@ Page Title="Manage Quiz" Language="C#" MasterPageFile="~/Site.Master" 
    AutoEventWireup="true" CodeBehind="ManageQuiz.aspx.cs" 
    Inherits="NihongoQuest.Admin.ManageQuiz" %>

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
        .form-group { margin-bottom:15px; }
        .form-group label { display:block; margin-bottom:5px; font-weight:bold; font-size:14px; color:#555; }
        .form-group input, .form-group select { width:100%; padding:10px 12px; border:1px solid #ddd; border-radius:8px; font-size:14px; }
        .form-row { display:flex; gap:15px; flex-wrap:wrap; }
        .form-row .form-group { flex:1; min-width:180px; }
        .btn-add { background-color:#27ae60; color:white; padding:11px 28px; border:none; border-radius:8px; font-size:14px; font-weight:bold; cursor:pointer; }
        .grid-card { background:white; border-radius:12px; padding:30px; box-shadow:0 3px 12px rgba(0,0,0,0.08); }
        .success-msg { background:#d4edda; color:#155724; padding:12px; border-radius:8px; margin-bottom:15px; }
        .error-msg-box { background:#f8d7da; color:#721c24; padding:12px; border-radius:8px; margin-bottom:15px; }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="manage-container">

        <div class="page-header">
            <h2>📝 Manage Quiz Questions</h2>
            <a href="AdminDashboard.aspx" class="btn-back">← Back</a>
        </div>

        <div class="form-card">
            <h3 id="formTitle" runat="server">➕ Add New Question</h3>

            <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
                <div class="success-msg"><asp:Label ID="lblSuccess" runat="server" /></div>
            </asp:Panel>
            <asp:Panel ID="pnlError" runat="server" Visible="false">
                <div class="error-msg-box"><asp:Label ID="lblError" runat="server" /></div>
            </asp:Panel>

            <asp:HiddenField ID="hfQuestionID" runat="server" Value="0" />

            <div class="form-group">
                <label>Lesson</label>
                <asp:DropDownList ID="ddlLesson" runat="server" />
            </div>
            <div class="form-group">
                <label>Question Text</label>
                <asp:TextBox ID="txtQuestion" runat="server" placeholder="e.g. What is the romaji for あ?" />
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Option 1</label>
                    <asp:TextBox ID="txtOpt1" runat="server" placeholder="Option 1" />
                </div>
                <div class="form-group">
                    <label>Option 2</label>
                    <asp:TextBox ID="txtOpt2" runat="server" placeholder="Option 2" />
                </div>
                <div class="form-group">
                    <label>Option 3</label>
                    <asp:TextBox ID="txtOpt3" runat="server" placeholder="Option 3" />
                </div>
                <div class="form-group">
                    <label>Option 4</label>
                    <asp:TextBox ID="txtOpt4" runat="server" placeholder="Option 4" />
                </div>
            </div>
            <div class="form-group">
                <label>Correct Answer (must match one of the options exactly)</label>
                <asp:TextBox ID="txtCorrect" runat="server" placeholder="e.g. a" />
            </div>

            <asp:Button ID="btnSave" runat="server" Text="Add Question"
                CssClass="btn-add" OnClick="btnSave_Click" />
            <asp:Button ID="btnCancel" runat="server" Text="Cancel"
                CssClass="btn-back" OnClick="btnCancel_Click"
                Visible="false" style="margin-left:10px;" />
        </div>

        <div class="grid-card">
            <h3>📋 Quiz Questions</h3>
            <asp:GridView ID="gvQuiz" runat="server"
                AutoGenerateColumns="false"
                CssClass="table"
                GridLines="None"
                OnRowCommand="gvQuiz_RowCommand"
                EmptyDataText="No questions found.">
                <Columns>
                    <asp:BoundField DataField="QuestionID" HeaderText="ID" />
                    <asp:BoundField DataField="LessonTitle" HeaderText="Lesson" />
                    <asp:BoundField DataField="QuestionText" HeaderText="Question" />
                    <asp:BoundField DataField="CorrectAnswer" HeaderText="Answer" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton CommandName="EditQ"
                                CommandArgument='<%# Eval("QuestionID") %>'
                                runat="server"
                                style="background:#f39c12;color:white;padding:5px 12px;border-radius:5px;text-decoration:none;margin-right:5px;">
                                Edit
                            </asp:LinkButton>
                            <asp:LinkButton CommandName="DeleteQ"
                                CommandArgument='<%# Eval("QuestionID") %>'
                                runat="server"
                                OnClientClick="return confirm('Delete this question?');"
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