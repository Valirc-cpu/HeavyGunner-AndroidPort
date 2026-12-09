.class Lcom/com2us/wrapper/module/Notice$19;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice;->imgChange()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/module/Notice;


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$19;->this$0:Lcom/com2us/wrapper/module/Notice;

    .line 1808
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 1811
    iget-object v0, p0, Lcom/com2us/wrapper/module/Notice$19;->this$0:Lcom/com2us/wrapper/module/Notice;

    invoke-static {v0}, Lcom/com2us/wrapper/module/Notice;->access$19(Lcom/com2us/wrapper/module/Notice;)Lcom/com2us/wrapper/module/Notice$NoticeView;

    move-result-object v0

    invoke-static {}, Lcom/com2us/wrapper/module/Notice;->access$55()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/module/Notice$NoticeView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1812
    return-void
.end method
