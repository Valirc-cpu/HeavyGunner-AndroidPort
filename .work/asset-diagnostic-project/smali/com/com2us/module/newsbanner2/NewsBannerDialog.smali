.class public Lcom/com2us/module/newsbanner2/NewsBannerDialog;
.super Landroid/app/AlertDialog;
.source "NewsBannerDialog.java"


# instance fields
.field private url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "url"    # Ljava/lang/String;

    .prologue
    .line 16
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 18
    iput-object p2, p0, Lcom/com2us/module/newsbanner2/NewsBannerDialog;->url:Ljava/lang/String;

    .line 20
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/com2us/module/newsbanner2/NewsBannerDialog;->setCancelable(Z)V

    .line 21
    new-instance v0, Lcom/com2us/module/newsbanner2/NewsBannerDialog$1;

    invoke-direct {v0, p0}, Lcom/com2us/module/newsbanner2/NewsBannerDialog$1;-><init>(Lcom/com2us/module/newsbanner2/NewsBannerDialog;)V

    invoke-virtual {p0, v0}, Lcom/com2us/module/newsbanner2/NewsBannerDialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 31
    return-void
.end method


# virtual methods
.method public setText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 1
    .param p1, "msg"    # Ljava/lang/String;
    .param p2, "msg_ok"    # Ljava/lang/String;
    .param p3, "msg_cancel"    # Ljava/lang/String;
    .param p4, "listener"    # Landroid/content/DialogInterface$OnClickListener;

    .prologue
    .line 34
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 35
    const/4 v0, -0x1

    invoke-virtual {p0, v0, p2, p4}, Lcom/com2us/module/newsbanner2/NewsBannerDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 36
    const/4 v0, -0x2

    invoke-virtual {p0, v0, p3, p4}, Lcom/com2us/module/newsbanner2/NewsBannerDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 46
    return-void
.end method
