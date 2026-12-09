.class Lcom/com2us/hub/activity/fX;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fX;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    invoke-static {}, Lcom/com2us/hub/internal/UIAssistance;->dismissProgressDialog()V

    return-void
.end method
