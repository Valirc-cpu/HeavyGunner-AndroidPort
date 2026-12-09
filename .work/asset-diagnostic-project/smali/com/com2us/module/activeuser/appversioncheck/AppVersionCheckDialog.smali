.class public Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;
.super Landroid/app/AlertDialog;
.source "AppVersionCheckDialog.java"


# instance fields
.field private listener:Landroid/content/DialogInterface$OnClickListener;

.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 17
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 19
    new-instance v0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog$1;

    invoke-direct {v0, p0, p1}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog$1;-><init>(Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;->listener:Landroid/content/DialogInterface$OnClickListener;

    .line 37
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;->setCancelable(Z)V

    .line 38
    new-instance v0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog$2;

    invoke-direct {v0, p0}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog$2;-><init>(Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;)V

    invoke-virtual {p0, v0}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 48
    return-void
.end method

.method static synthetic access$0(Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 12
    iget-object v0, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;->url:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public setMessage(Ljava/lang/String;)V
    .locals 0
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 54
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 55
    return-void
.end method

.method public setNegativeButton(Ljava/lang/String;)V
    .locals 2
    .param p1, "msg"    # Ljava/lang/String;

    .prologue
    .line 61
    const/4 v0, -0x2

    new-instance v1, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog$3;

    invoke-direct {v1, p0}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog$3;-><init>(Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;)V

    invoke-virtual {p0, v0, p1, v1}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 69
    return-void
.end method

.method public setPositiveButton(Ljava/lang/String;)V
    .locals 2
    .param p1, "msg"    # Ljava/lang/String;

    .prologue
    .line 57
    const/4 v0, -0x1

    iget-object v1, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;->listener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p0, v0, p1, v1}, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 58
    return-void
.end method

.method public setUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "url"    # Ljava/lang/String;

    .prologue
    .line 51
    iput-object p1, p0, Lcom/com2us/module/activeuser/appversioncheck/AppVersionCheckDialog;->url:Ljava/lang/String;

    .line 52
    return-void
.end method
