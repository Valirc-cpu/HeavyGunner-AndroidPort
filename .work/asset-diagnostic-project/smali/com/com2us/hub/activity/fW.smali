.class Lcom/com2us/hub/activity/fW;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fW;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/com2us/hub/activity/fW;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/fW;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->b(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method
