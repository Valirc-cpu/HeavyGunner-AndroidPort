.class Lcom/com2us/hub/activity/ei;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivityMyInfo;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivityMyInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ei;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    sget-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isShowChangeAvatarActionSheet:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    sput-boolean v0, Lcom/com2us/hub/activity/HubConstant;->isShowChangeAvatarActionSheet:Z

    iget-object v0, p0, Lcom/com2us/hub/activity/ei;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    iget-object v1, p0, Lcom/com2us/hub/activity/ei;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-virtual {v1}, Lcom/com2us/hub/activity/ActivityMyInfo;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/hub/activity/ActivityMyInfo;->clickEditPublicAvatar(Landroid/view/View;)V

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/ei;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->a(Lcom/com2us/hub/activity/ActivityMyInfo;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->notifyDataSetChanged()V

    iget-object v0, p0, Lcom/com2us/hub/activity/ei;->a:Lcom/com2us/hub/activity/ActivityMyInfo;

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfo;->a(Lcom/com2us/hub/activity/ActivityMyInfo;)Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileFriendsListViewAdapter;->notifyDataSetChanged()V

    return-void
.end method
