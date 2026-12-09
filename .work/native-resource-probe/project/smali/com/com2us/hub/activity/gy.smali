.class Lcom/com2us/hub/activity/gy;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/gv;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/gv;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gy;->a:Lcom/com2us/hub/activity/gv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/gy;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v0}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/com2us/hub/activity/gy;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v1}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v1

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:Landroid/widget/EditText;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    iget-object v0, p0, Lcom/com2us/hub/activity/gy;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v0}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/gy;->a:Lcom/com2us/hub/activity/gv;

    invoke-static {v1}, Lcom/com2us/hub/activity/gv;->a(Lcom/com2us/hub/activity/gv;)Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    move-result-object v1

    const-string v2, "R.string.HUB_SEARCH_FRIENDS_INVITE_NO_MATCH"

    invoke-static {v2}, Lcom/com2us/hub/api/resource/Resource;->R(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/internal/UIAssistance;->showToast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
