.class Lcom/com2us/hub/facebook/LoginButton$d;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/com2us/hub/facebook/SessionEvents$AuthListener;
.implements Lcom/com2us/hub/facebook/SessionEvents$LogoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/facebook/LoginButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "d"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/facebook/LoginButton;


# direct methods
.method private constructor <init>(Lcom/com2us/hub/facebook/LoginButton;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/facebook/LoginButton$d;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/hub/facebook/LoginButton;Lcom/com2us/hub/facebook/LoginButton$d;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/facebook/LoginButton$d;-><init>(Lcom/com2us/hub/facebook/LoginButton;)V

    return-void
.end method


# virtual methods
.method public onAuthFail(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onAuthSucceed()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/facebook/LoginButton$d;->a:Lcom/com2us/hub/facebook/LoginButton;

    const-string v1, "logout"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/facebook/LoginButton;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/facebook/LoginButton$d;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-static {v0}, Lcom/com2us/hub/facebook/LoginButton;->a(Lcom/com2us/hub/facebook/LoginButton;)Lcom/com2us/hub/facebook/Facebook;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/facebook/LoginButton$d;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-virtual {v1}, Lcom/com2us/hub/facebook/LoginButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/com2us/hub/facebook/SessionStore;->save(Lcom/com2us/hub/facebook/Facebook;Landroid/content/Context;)Z

    return-void
.end method

.method public onLogoutBegin()V
    .locals 0

    return-void
.end method

.method public onLogoutFinish()V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/facebook/LoginButton$d;->a:Lcom/com2us/hub/facebook/LoginButton;

    invoke-virtual {v0}, Lcom/com2us/hub/facebook/LoginButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/facebook/SessionStore;->clear(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/com2us/hub/facebook/LoginButton$d;->a:Lcom/com2us/hub/facebook/LoginButton;

    const-string v1, "login"

    invoke-virtual {v0, v1}, Lcom/com2us/hub/facebook/LoginButton;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
