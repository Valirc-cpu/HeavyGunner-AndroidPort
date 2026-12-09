.class Lcom/com2us/wrapper/WrapperJinterface$14;
.super Ljava/lang/Object;
.source "WrapperJinterface.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperJinterface;->ShowDialogBeforeExit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 1713
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .prologue
    .line 1716
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/com2us/wrapper/WrapperActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    .line 1717
    const-string v5, "alert_dialog_icon"

    const-string v6, "drawable"

    .line 1718
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v7

    invoke-virtual {v7}, Lcom/com2us/wrapper/WrapperActivity;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 1716
    invoke-virtual {v4, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1719
    .local v1, "iconIdentifier":I
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v4

    invoke-virtual {v4}, Lcom/com2us/wrapper/WrapperActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    .line 1720
    const-string v5, "superuser_context"

    const-string v6, "string"

    .line 1721
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v7

    invoke-virtual {v7}, Lcom/com2us/wrapper/WrapperActivity;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 1720
    invoke-virtual {v4, v5, v6, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 1723
    .local v2, "messageIdentifier":I
    new-instance v3, Landroid/app/AlertDialog$Builder;

    .line 1724
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v4

    .line 1723
    invoke-direct {v3, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1725
    .local v3, "resultDialogBuilder":Landroid/app/AlertDialog$Builder;
    const-string v4, "The device is rooted"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 1726
    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 1727
    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 1728
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 1730
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    invoke-static {v4}, Lcom/com2us/wrapper/WrapperJinterface;->access$7(Landroid/app/AlertDialog;)V

    .line 1731
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$8()Landroid/app/AlertDialog;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V

    .line 1733
    new-instance v0, Ljava/lang/Thread;

    new-instance v4, Lcom/com2us/wrapper/WrapperJinterface$14$1;

    invoke-direct {v4, p0}, Lcom/com2us/wrapper/WrapperJinterface$14$1;-><init>(Lcom/com2us/wrapper/WrapperJinterface$14;)V

    invoke-direct {v0, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1746
    .local v0, "exitThread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1747
    return-void
.end method
