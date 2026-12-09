.class Lcom/com2us/hub/activity/bT;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/bS;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/bS;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/bT;->a:Lcom/com2us/hub/activity/bS;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/bT;->a:Lcom/com2us/hub/activity/bS;

    invoke-static {v0}, Lcom/com2us/hub/activity/bS;->a(Lcom/com2us/hub/activity/bS;)Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ActivityFriendsInfoProfile;->finish()V

    return-void
.end method
