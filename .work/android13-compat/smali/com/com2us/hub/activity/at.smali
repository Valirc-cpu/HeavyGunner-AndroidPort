.class Lcom/com2us/hub/activity/at;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityFriends;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityFriends;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/at;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v2, 0x4

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/at;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/at;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/RadioGroup;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/RadioGroup;->setVisibility(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/at;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    iget-object v0, p0, Lcom/com2us/hub/activity/at;->a:Lcom/com2us/hub/activity/ActivityFriends;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityFriends;->a(Lcom/com2us/hub/activity/ActivityFriends;)Lcom/com2us/hub/api/ui/ViewChanger;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/com2us/hub/api/ui/ViewChanger;->setDisplayedChild(I)V

    return-void
.end method
