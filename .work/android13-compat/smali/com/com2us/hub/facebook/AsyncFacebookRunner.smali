.class public Lcom/com2us/hub/facebook/AsyncFacebookRunner;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;
    }
.end annotation


# instance fields
.field a:Lcom/com2us/hub/facebook/Facebook;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/facebook/Facebook;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/facebook/AsyncFacebookRunner;->a:Lcom/com2us/hub/facebook/Facebook;

    return-void
.end method


# virtual methods
.method public logout(Landroid/content/Context;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/com2us/hub/facebook/AsyncFacebookRunner;->logout(Landroid/content/Context;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V

    return-void
.end method

.method public logout(Landroid/content/Context;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V
    .locals 1

    new-instance v0, Lcom/com2us/hub/facebook/a;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/com2us/hub/facebook/a;-><init>(Lcom/com2us/hub/facebook/AsyncFacebookRunner;Landroid/content/Context;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/com2us/hub/facebook/a;->start()V

    return-void
.end method

.method public request(Landroid/os/Bundle;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;)V
    .locals 6

    const/4 v1, 0x0

    const-string v3, "GET"

    move-object v0, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, v1

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/facebook/AsyncFacebookRunner;->request(Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V

    return-void
.end method

.method public request(Landroid/os/Bundle;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V
    .locals 6

    const/4 v1, 0x0

    const-string v3, "GET"

    move-object v0, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/facebook/AsyncFacebookRunner;->request(Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V

    return-void
.end method

.method public request(Ljava/lang/String;Landroid/os/Bundle;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;)V
    .locals 6

    const-string v3, "GET"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/facebook/AsyncFacebookRunner;->request(Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V

    return-void
.end method

.method public request(Ljava/lang/String;Landroid/os/Bundle;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V
    .locals 6

    const-string v3, "GET"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/facebook/AsyncFacebookRunner;->request(Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V

    return-void
.end method

.method public request(Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V
    .locals 7

    new-instance v0, Lcom/com2us/hub/facebook/b;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/com2us/hub/facebook/b;-><init>(Lcom/com2us/hub/facebook/AsyncFacebookRunner;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/com2us/hub/facebook/b;->start()V

    return-void
.end method

.method public request(Ljava/lang/String;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;)V
    .locals 6

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "GET"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/facebook/AsyncFacebookRunner;->request(Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V

    return-void
.end method

.method public request(Ljava/lang/String;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V
    .locals 6

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "GET"

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/com2us/hub/facebook/AsyncFacebookRunner;->request(Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;Ljava/lang/Object;)V

    return-void
.end method
