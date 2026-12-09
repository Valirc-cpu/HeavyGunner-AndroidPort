.class Lcom/com2us/arm/CArmBase$1;
.super Ljava/lang/Object;
.source "CArmBase.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/arm/CArmBase;-><init>(Landroid/app/Activity;Lcom/com2us/arm/CArmCreator$IArmCallback;)V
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
    iput-object p1, p0, Lcom/com2us/arm/CArmBase$1;->this$0:Lcom/com2us/arm/CArmBase;

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "keyCode"    # I
    .param p3, "event"    # Landroid/view/KeyEvent;

    .prologue
    .line 68
    const/4 v0, 0x1

    return v0
.end method
