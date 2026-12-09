.class Lcom/com2us/arm/CArmBase$2;
.super Ljava/lang/Object;
.source "CArmBase.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/arm/CArmBase;->release()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/arm/CArmBase;


# direct methods
.method constructor <init>(Lcom/com2us/arm/CArmBase;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/arm/CArmBase$2;->this$0:Lcom/com2us/arm/CArmBase;

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 82
    iget-object v0, p0, Lcom/com2us/arm/CArmBase$2;->this$0:Lcom/com2us/arm/CArmBase;

    invoke-static {v0}, Lcom/com2us/arm/CArmBase;->access$0(Lcom/com2us/arm/CArmBase;)Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 83
    return-void
.end method
