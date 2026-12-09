.class Lcom/com2us/wrapper/WrapperJinterface$12;
.super Ljava/lang/Object;
.source "WrapperJinterface.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperJinterface;->SetViewPort(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$flag:I


# direct methods
.method constructor <init>(I)V
    .locals 0

    .prologue
    .line 1
    iput p1, p0, Lcom/com2us/wrapper/WrapperJinterface$12;->val$flag:I

    .line 1077
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 1079
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v0

    iget v1, p0, Lcom/com2us/wrapper/WrapperJinterface$12;->val$flag:I

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->setSkinProperty(I)V

    .line 1080
    invoke-static {}, Lcom/com2us/wrapper/WrapperJinterface;->access$2()Lcom/com2us/wrapper/WrapperActivity;

    move-result-object v0

    iget v1, p0, Lcom/com2us/wrapper/WrapperJinterface$12;->val$flag:I

    invoke-virtual {v0, v1}, Lcom/com2us/wrapper/WrapperActivity;->setBackgroundImageProperty(I)V

    .line 1081
    return-void
.end method
