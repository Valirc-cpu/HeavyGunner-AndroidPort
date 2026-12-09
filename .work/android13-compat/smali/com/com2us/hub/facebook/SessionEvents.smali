.class public Lcom/com2us/hub/facebook/SessionEvents;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/facebook/SessionEvents$AuthListener;,
        Lcom/com2us/hub/facebook/SessionEvents$LogoutListener;
    }
.end annotation


# static fields
.field private static a:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList",
            "<",
            "Lcom/com2us/hub/facebook/SessionEvents$AuthListener;",
            ">;"
        }
    .end annotation
.end field

.field private static b:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList",
            "<",
            "Lcom/com2us/hub/facebook/SessionEvents$LogoutListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lcom/com2us/hub/facebook/SessionEvents;->a:Ljava/util/LinkedList;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lcom/com2us/hub/facebook/SessionEvents;->b:Ljava/util/LinkedList;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addAuthListener(Lcom/com2us/hub/facebook/SessionEvents$AuthListener;)V
    .locals 1

    sget-object v0, Lcom/com2us/hub/facebook/SessionEvents;->a:Ljava/util/LinkedList;

    invoke-virtual {v0, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static addLogoutListener(Lcom/com2us/hub/facebook/SessionEvents$LogoutListener;)V
    .locals 1

    sget-object v0, Lcom/com2us/hub/facebook/SessionEvents;->b:Ljava/util/LinkedList;

    invoke-virtual {v0, p0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static onLoginError(Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/com2us/hub/facebook/SessionEvents;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/facebook/SessionEvents$AuthListener;

    invoke-interface {v0, p0}, Lcom/com2us/hub/facebook/SessionEvents$AuthListener;->onAuthFail(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public static onLoginSuccess()V
    .locals 2

    sget-object v0, Lcom/com2us/hub/facebook/SessionEvents;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/facebook/SessionEvents$AuthListener;

    invoke-interface {v0}, Lcom/com2us/hub/facebook/SessionEvents$AuthListener;->onAuthSucceed()V

    goto :goto_0
.end method

.method public static onLogoutBegin()V
    .locals 2

    sget-object v0, Lcom/com2us/hub/facebook/SessionEvents;->b:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/facebook/SessionEvents$LogoutListener;

    invoke-interface {v0}, Lcom/com2us/hub/facebook/SessionEvents$LogoutListener;->onLogoutBegin()V

    goto :goto_0
.end method

.method public static onLogoutFinish()V
    .locals 2

    sget-object v0, Lcom/com2us/hub/facebook/SessionEvents;->b:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/com2us/hub/facebook/SessionEvents$LogoutListener;

    invoke-interface {v0}, Lcom/com2us/hub/facebook/SessionEvents$LogoutListener;->onLogoutFinish()V

    goto :goto_0
.end method

.method public static removeAuthListener(Lcom/com2us/hub/facebook/SessionEvents$AuthListener;)V
    .locals 1

    sget-object v0, Lcom/com2us/hub/facebook/SessionEvents;->a:Ljava/util/LinkedList;

    invoke-virtual {v0, p0}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public static removeLogoutListener(Lcom/com2us/hub/facebook/SessionEvents$LogoutListener;)V
    .locals 1

    sget-object v0, Lcom/com2us/hub/facebook/SessionEvents;->b:Ljava/util/LinkedList;

    invoke-virtual {v0, p0}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    return-void
.end method
