.class Lcom/com2us/wrapper/module/Notice$15;
.super Ljava/lang/Object;
.source "Notice.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/module/Notice;->postNoticeCallBack(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/module/Notice;

.field private final synthetic val$callBackType:I


# direct methods
.method constructor <init>(Lcom/com2us/wrapper/module/Notice;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/module/Notice$15;->this$0:Lcom/com2us/wrapper/module/Notice;

    iput p2, p0, Lcom/com2us/wrapper/module/Notice$15;->val$callBackType:I

    .line 1312
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 1316
    iget v0, p0, Lcom/com2us/wrapper/module/Notice$15;->val$callBackType:I

    invoke-static {v0}, Lcom/com2us/wrapper/WrapperJinterface;->resultPostNotice(I)V

    .line 1317
    return-void
.end method
