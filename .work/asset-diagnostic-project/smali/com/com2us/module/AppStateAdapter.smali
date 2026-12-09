.class public Lcom/com2us/module/AppStateAdapter;
.super Ljava/lang/Object;
.source "AppStateAdapter.java"

# interfaces
.implements Lcom/com2us/module/CletStateListener;
.implements Lcom/com2us/module/ActivityStateListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated()V
    .locals 0

    .prologue
    .line 53
    return-void
.end method

.method public onActivityDestroyed()V
    .locals 0

    .prologue
    .line 47
    return-void
.end method

.method public onActivityPaused()V
    .locals 0

    .prologue
    .line 35
    return-void
.end method

.method public onActivityRestarted()V
    .locals 0

    .prologue
    .line 17
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "intent"    # Landroid/content/Intent;

    .prologue
    .line 89
    return-void
.end method

.method public onActivityResumed()V
    .locals 0

    .prologue
    .line 23
    return-void
.end method

.method public onActivityStarted()V
    .locals 0

    .prologue
    .line 11
    return-void
.end method

.method public onActivityStopped()V
    .locals 0

    .prologue
    .line 41
    return-void
.end method

.method public onCletDestroyed()V
    .locals 0

    .prologue
    .line 83
    return-void
.end method

.method public onCletPaused()V
    .locals 0

    .prologue
    .line 77
    return-void
.end method

.method public onCletResumed()V
    .locals 0

    .prologue
    .line 71
    return-void
.end method

.method public onCletStarted()V
    .locals 0

    .prologue
    .line 65
    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 0
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    .line 29
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0
    .param p1, "hasFocus"    # Z

    .prologue
    .line 59
    return-void
.end method
