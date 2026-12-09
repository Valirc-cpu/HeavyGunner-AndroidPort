.class public Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FbAPIsAuthListener;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/facebook/SessionEvents$AuthListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "FbAPIsAuthListener"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FbAPIsAuthListener;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAuthFail(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onAuthSucceed()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$FbAPIsAuthListener;->a:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;

    sget-object v1, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;->b:Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;

    invoke-static {v0, v1}, Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;->a(Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook;Lcom/com2us/hub/activity/ActivitySearchFriendsFacebook$b;)V

    return-void
.end method
