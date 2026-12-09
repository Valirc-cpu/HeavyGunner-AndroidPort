.class Lcom/com2us/hub/activity/fS;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic a:Landroid/widget/ListView;

.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

.field private final synthetic a:Lcom/com2us/hub/activity/gW;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/gW;ILandroid/widget/ListView;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fS;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    iput-object p2, p0, Lcom/com2us/hub/activity/fS;->a:Lcom/com2us/hub/activity/gW;

    iput p3, p0, Lcom/com2us/hub/activity/fS;->a:I

    iput-object p4, p0, Lcom/com2us/hub/activity/fS;->a:Landroid/widget/ListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/com2us/hub/activity/fS;->a:Lcom/com2us/hub/activity/gW;

    iget v1, p0, Lcom/com2us/hub/activity/fS;->a:I

    sget v2, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_SPINNER:I

    iget-object v3, p0, Lcom/com2us/hub/activity/fS;->a:Landroid/widget/ListView;

    invoke-virtual {v0, v1, v2, v3}, Lcom/com2us/hub/activity/gW;->changeState(IILandroid/widget/ListView;)V

    return-void
.end method
