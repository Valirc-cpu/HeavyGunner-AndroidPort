.class Lcom/com2us/hub/activity/gt;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gt;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/gt;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/com2us/hub/activity/gt;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    iget-object v1, v1, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->a:Landroid/widget/EditText;

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method
