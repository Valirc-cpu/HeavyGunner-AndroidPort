.class public abstract Lcom/com2us/arm/CArmBase;
.super Ljava/lang/Object;
.source "CArmBase.java"


# instance fields
.field protected mActivity:Landroid/app/Activity;

.field private mAlertDialog:Landroid/app/AlertDialog;

.field private mArmCallback:Lcom/com2us/arm/CArmCreator$IArmCallback;

.field private mDialogBuilder:Landroid/app/AlertDialog$Builder;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;)V
    .locals 5
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "armCallback"    # Lcom/com2us/arm/CArmCreator$IArmCallback;

    .prologue
    const/4 v1, 0x0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object v1, p0, Lcom/com2us/arm/CArmBase;->mArmCallback:Lcom/com2us/arm/CArmCreator$IArmCallback;

    .line 25
    iput-object v1, p0, Lcom/com2us/arm/CArmBase;->mDialogBuilder:Landroid/app/AlertDialog$Builder;

    .line 26
    iput-object v1, p0, Lcom/com2us/arm/CArmBase;->mAlertDialog:Landroid/app/AlertDialog;

    .line 28
    iput-object v1, p0, Lcom/com2us/arm/CArmBase;->mActivity:Landroid/app/Activity;

    .line 32
    iput-object p1, p0, Lcom/com2us/arm/CArmBase;->mActivity:Landroid/app/Activity;

    .line 33
    iput-object p2, p0, Lcom/com2us/arm/CArmBase;->mArmCallback:Lcom/com2us/arm/CArmCreator$IArmCallback;

    .line 35
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "alert_dialog_icon"

    const-string v3, "drawable"

    iget-object v4, p0, Lcom/com2us/arm/CArmBase;->mActivity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 59
    .local v0, "iconIdentifier":I
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/com2us/arm/CArmBase;->mActivity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 61
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 62
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 63
    new-instance v2, Lcom/com2us/arm/CArmBase$1;

    invoke-direct {v2, p0}, Lcom/com2us/arm/CArmBase$1;-><init>(Lcom/com2us/arm/CArmBase;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 59
    iput-object v1, p0, Lcom/com2us/arm/CArmBase;->mDialogBuilder:Landroid/app/AlertDialog$Builder;

    .line 71
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/arm/CArmBase;)Landroid/app/AlertDialog;
    .locals 1

    .prologue
    .line 26
    iget-object v0, p0, Lcom/com2us/arm/CArmBase;->mAlertDialog:Landroid/app/AlertDialog;

    return-object v0
.end method

.method static synthetic access$1(Lcom/com2us/arm/CArmBase;)Landroid/app/AlertDialog$Builder;
    .locals 1

    .prologue
    .line 25
    iget-object v0, p0, Lcom/com2us/arm/CArmBase;->mDialogBuilder:Landroid/app/AlertDialog$Builder;

    return-object v0
.end method

.method static synthetic access$2(Lcom/com2us/arm/CArmBase;Landroid/app/AlertDialog;)V
    .locals 0

    .prologue
    .line 26
    iput-object p1, p0, Lcom/com2us/arm/CArmBase;->mAlertDialog:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public abstract excute()V
.end method

.method protected abstract getDialogMessage(I)Ljava/lang/String;
.end method

.method protected abstract getDialogTitle(I)Ljava/lang/String;
.end method

.method public abstract getVersion()I
.end method

.method protected abstract onRelease()V
.end method

.method protected onResult(ZI)V
    .locals 2
    .param p1, "isVerified"    # Z
    .param p2, "errorCode"    # I

    .prologue
    .line 101
    iget-object v0, p0, Lcom/com2us/arm/CArmBase;->mArmCallback:Lcom/com2us/arm/CArmCreator$IArmCallback;

    invoke-interface {v0, p1, p2}, Lcom/com2us/arm/CArmCreator$IArmCallback;->onResult(ZI)V

    .line 102
    if-nez p1, :cond_0

    .line 104
    iget-object v0, p0, Lcom/com2us/arm/CArmBase;->mActivity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/arm/CArmBase$3;

    invoke-direct {v1, p0, p2}, Lcom/com2us/arm/CArmBase$3;-><init>(Lcom/com2us/arm/CArmBase;I)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 119
    :cond_0
    return-void
.end method

.method public release()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 75
    iget-object v0, p0, Lcom/com2us/arm/CArmBase;->mAlertDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    .line 77
    iget-object v0, p0, Lcom/com2us/arm/CArmBase;->mActivity:Landroid/app/Activity;

    new-instance v1, Lcom/com2us/arm/CArmBase$2;

    invoke-direct {v1, p0}, Lcom/com2us/arm/CArmBase$2;-><init>(Lcom/com2us/arm/CArmBase;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 88
    :cond_0
    invoke-virtual {p0}, Lcom/com2us/arm/CArmBase;->onRelease()V

    .line 89
    iput-object v2, p0, Lcom/com2us/arm/CArmBase;->mActivity:Landroid/app/Activity;

    .line 90
    iput-object v2, p0, Lcom/com2us/arm/CArmBase;->mArmCallback:Lcom/com2us/arm/CArmCreator$IArmCallback;

    .line 97
    return-void
.end method

.method protected abstract setDialog(Landroid/app/AlertDialog$Builder;)V
.end method
