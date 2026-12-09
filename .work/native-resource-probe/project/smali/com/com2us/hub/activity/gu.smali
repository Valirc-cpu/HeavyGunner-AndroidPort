.class Lcom/com2us/hub/activity/gu;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsHub;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/gu;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x3

    if-ne p2, v0, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/gu;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsHub;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsHub;->clickSearch(Landroid/view/View;)V

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
