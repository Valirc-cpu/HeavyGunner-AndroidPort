.class Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->licenseCheckedAsInvalid()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;


# direct methods
.method constructor <init>(Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity$1;->this$0:Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 82
    iget-object v0, p0, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity$1;->this$0:Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/com2us/heavygunner/free/full/samsungapps/kr/android/samsungdevice/MainActivity;->showDialog(I)V

    .line 83
    return-void
.end method
