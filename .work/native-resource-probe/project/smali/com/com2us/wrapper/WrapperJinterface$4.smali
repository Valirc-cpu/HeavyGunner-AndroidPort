.class Lcom/com2us/wrapper/WrapperJinterface$4;
.super Ljava/lang/Object;
.source "WrapperJinterface.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperJinterface;->DownloadViewStatus(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$cursize:I

.field private final synthetic val$totalsize:I


# direct methods
.method constructor <init>(II)V
    .locals 0

    .prologue
    .line 1
    iput p1, p0, Lcom/com2us/wrapper/WrapperJinterface$4;->val$cursize:I

    iput p2, p0, Lcom/com2us/wrapper/WrapperJinterface$4;->val$totalsize:I

    .line 479
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 481
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v0

    iget v1, p0, Lcom/com2us/wrapper/WrapperJinterface$4;->val$cursize:I

    iget v2, p0, Lcom/com2us/wrapper/WrapperJinterface$4;->val$totalsize:I

    invoke-virtual {v0, v1, v2}, Lcom/com2us/wrapper/WrapperActivity;->ProgressBarStatus(II)V

    .line 482
    return-void
.end method
