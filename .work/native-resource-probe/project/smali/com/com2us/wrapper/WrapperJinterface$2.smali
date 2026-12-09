.class Lcom/com2us/wrapper/WrapperJinterface$2;
.super Ljava/lang/Object;
.source "WrapperJinterface.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperJinterface;->ShowLicense()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    .line 454
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .prologue
    .line 456
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/wrapper/WrapperActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 457
    const-string v3, "progress_text"

    const-string v4, "string"

    .line 458
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v5

    invoke-virtual {v5}, Lcom/com2us/wrapper/WrapperActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 457
    invoke-virtual {v2, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 459
    .local v0, "progressTextIdentifier":I
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/wrapper/WrapperActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 462
    .local v1, "progresstext":Ljava/lang/String;
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/wrapper/WrapperActivity;->initializeBackgroundImage()V

    .line 463
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v2

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Lcom/com2us/wrapper/WrapperActivity;->showDialog(I)V

    .line 464
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/com2us/wrapper/WrapperActivity;->InitializeProgressStatus(Ljava/lang/String;)V

    .line 465
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/com2us/wrapper/WrapperActivity;->initializeDownloadView()V

    .line 466
    return-void
.end method
