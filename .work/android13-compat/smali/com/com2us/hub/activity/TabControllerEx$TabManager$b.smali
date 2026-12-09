.class final Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/activity/TabControllerEx$TabManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "b"
.end annotation


# instance fields
.field private final a:Landroid/os/Bundle;

.field private a:Landroid/support/v4/app/Fragment;

.field private final a:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation
.end field

.field private final a:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/Class;Landroid/os/Bundle;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class",
            "<*>;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a:Ljava/lang/Class;

    iput-object p3, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a:Landroid/os/Bundle;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Landroid/os/Bundle;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a:Landroid/os/Bundle;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Landroid/support/v4/app/Fragment;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a:Landroid/support/v4/app/Fragment;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Ljava/lang/Class;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a:Ljava/lang/Class;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;Landroid/support/v4/app/Fragment;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/TabControllerEx$TabManager$b;->a:Landroid/support/v4/app/Fragment;

    return-void
.end method
