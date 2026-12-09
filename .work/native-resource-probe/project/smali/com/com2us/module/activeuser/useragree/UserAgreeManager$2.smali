.class Lcom/com2us/module/activeuser/useragree/UserAgreeManager$2;
.super Ljava/lang/Object;
.source "UserAgreeManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->showUserAgreeTerms(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

.field private final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/com2us/module/activeuser/useragree/UserAgreeManager;Landroid/content/Context;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$2;->this$0:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    iput-object p2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$2;->val$context:Landroid/content/Context;

    .line 339
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 345
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$2;->this$0:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    iget-object v0, v0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$2;->this$0:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    iget-object v0, v0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 351
    :goto_0
    return-void

    .line 347
    :cond_0
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$2;->this$0:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    new-instance v1, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$2;->val$context:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    .line 348
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$2;->this$0:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    iget-object v0, v0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    const-string v1, "http://m.member.com2us.com/mobilepolicy2.c2s"

    invoke-virtual {v0, v1}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->setUrl(Ljava/lang/String;)V

    .line 349
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$2;->this$0:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    iget-object v0, v0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    iget-object v1, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$2;->this$0:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    invoke-static {v1}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->access$3(Lcom/com2us/module/activeuser/useragree/UserAgreeManager;)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$2;->this$0:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    invoke-static {v2}, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->access$4(Lcom/com2us/module/activeuser/useragree/UserAgreeManager;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->setBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    .line 350
    iget-object v0, p0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager$2;->this$0:Lcom/com2us/module/activeuser/useragree/UserAgreeManager;

    iget-object v0, v0, Lcom/com2us/module/activeuser/useragree/UserAgreeManager;->dialog:Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;

    invoke-virtual {v0}, Lcom/com2us/module/activeuser/useragree/UserAgreeDialog;->show()V

    goto :goto_0
.end method
