.class final Lcom/com2us/hub/facebook/LoginButton$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/facebook/LoginButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/facebook/LoginButton;


# direct methods
.method private constructor <init>(Lcom/com2us/hub/facebook/LoginButton;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/facebook/LoginButton$a;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/hub/facebook/LoginButton;Lcom/com2us/hub/facebook/LoginButton$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/facebook/LoginButton$a;-><init>(Lcom/com2us/hub/facebook/LoginButton;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    const/4 v6, 0x0

    iget-object v0, p0, Lcom/com2us/hub/facebook/LoginButton$a;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-static {v0}, Lcom/com2us/hub/facebook/LoginButton;->a(Lcom/com2us/hub/facebook/LoginButton;)Lcom/com2us/hub/facebook/Facebook;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/facebook/Facebook;->isSessionValid()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/com2us/hub/facebook/SessionEvents;->onLogoutBegin()V

    new-instance v0, Lcom/com2us/hub/facebook/AsyncFacebookRunner;

    iget-object v1, p0, Lcom/com2us/hub/facebook/LoginButton$a;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-static {v1}, Lcom/com2us/hub/facebook/LoginButton;->a(Lcom/com2us/hub/facebook/LoginButton;)Lcom/com2us/hub/facebook/Facebook;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/com2us/hub/facebook/AsyncFacebookRunner;-><init>(Lcom/com2us/hub/facebook/Facebook;)V

    iget-object v1, p0, Lcom/com2us/hub/facebook/LoginButton$a;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-virtual {v1}, Lcom/com2us/hub/facebook/LoginButton;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/com2us/hub/facebook/LoginButton$c;

    iget-object v3, p0, Lcom/com2us/hub/facebook/LoginButton$a;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-direct {v2, v3, v6}, Lcom/com2us/hub/facebook/LoginButton$c;-><init>(Lcom/com2us/hub/facebook/LoginButton;Lcom/com2us/hub/facebook/LoginButton$c;)V

    invoke-virtual {v0, v1, v2}, Lcom/com2us/hub/facebook/AsyncFacebookRunner;->logout(Landroid/content/Context;Lcom/com2us/hub/facebook/AsyncFacebookRunner$RequestListener;)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/facebook/LoginButton$a;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-static {v0}, Lcom/com2us/hub/facebook/LoginButton;->a(Lcom/com2us/hub/facebook/LoginButton;)Lcom/com2us/hub/facebook/Facebook;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/facebook/LoginButton$a;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-static {v1}, Lcom/com2us/hub/facebook/LoginButton;->a(Lcom/com2us/hub/facebook/LoginButton;)Landroid/app/Activity;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/facebook/LoginButton$a;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-static {v2}, Lcom/com2us/hub/facebook/LoginButton;->a(Lcom/com2us/hub/facebook/LoginButton;)[Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/facebook/LoginButton$a;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-static {v3}, Lcom/com2us/hub/facebook/LoginButton;->a(Lcom/com2us/hub/facebook/LoginButton;)I

    move-result v3

    new-instance v4, Lcom/com2us/hub/facebook/LoginButton$b;

    iget-object v5, p0, Lcom/com2us/hub/facebook/LoginButton$a;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-direct {v4, v5, v6}, Lcom/com2us/hub/facebook/LoginButton$b;-><init>(Lcom/com2us/hub/facebook/LoginButton;Lcom/com2us/hub/facebook/LoginButton$b;)V

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/com2us/hub/facebook/Facebook;->authorize(Landroid/app/Activity;[Ljava/lang/String;ILcom/com2us/hub/facebook/Facebook$DialogListener;)V

    goto :goto_0
.end method
