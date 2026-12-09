.class public Lcom/com2us/hub/facebook/LoginButton;
.super Landroid/widget/Button;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/facebook/LoginButton$a;,
        Lcom/com2us/hub/facebook/LoginButton$b;,
        Lcom/com2us/hub/facebook/LoginButton$c;,
        Lcom/com2us/hub/facebook/LoginButton$d;
    }
.end annotation


# instance fields
.field private a:I

.field private a:Landroid/app/Activity;

.field private a:Landroid/os/Handler;

.field private a:Lcom/com2us/hub/facebook/Facebook;

.field private a:Lcom/com2us/hub/facebook/LoginButton$d;

.field private a:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/com2us/hub/facebook/LoginButton$d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/com2us/hub/facebook/LoginButton$d;-><init>(Lcom/com2us/hub/facebook/LoginButton;Lcom/com2us/hub/facebook/LoginButton$d;)V

    iput-object v0, p0, Lcom/com2us/hub/facebook/LoginButton;->a:Lcom/com2us/hub/facebook/LoginButton$d;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    invoke-direct {p0, p1, p2}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance v0, Lcom/com2us/hub/facebook/LoginButton$d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/com2us/hub/facebook/LoginButton$d;-><init>(Lcom/com2us/hub/facebook/LoginButton;Lcom/com2us/hub/facebook/LoginButton$d;)V

    iput-object v0, p0, Lcom/com2us/hub/facebook/LoginButton;->a:Lcom/com2us/hub/facebook/LoginButton$d;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance v0, Lcom/com2us/hub/facebook/LoginButton$d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/com2us/hub/facebook/LoginButton$d;-><init>(Lcom/com2us/hub/facebook/LoginButton;Lcom/com2us/hub/facebook/LoginButton$d;)V

    iput-object v0, p0, Lcom/com2us/hub/facebook/LoginButton;->a:Lcom/com2us/hub/facebook/LoginButton$d;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/facebook/LoginButton;)I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/facebook/LoginButton;->a:I

    return v0
.end method

.method static synthetic a(Lcom/com2us/hub/facebook/LoginButton;)Landroid/app/Activity;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/facebook/LoginButton;->a:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/facebook/LoginButton;)Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/facebook/LoginButton;->a:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/facebook/LoginButton;)Lcom/com2us/hub/facebook/Facebook;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/facebook/LoginButton;->a:Lcom/com2us/hub/facebook/Facebook;

    return-object v0
.end method

.method static synthetic a(Lcom/com2us/hub/facebook/LoginButton;)[Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/facebook/LoginButton;->a:[Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public init(Landroid/app/Activity;ILcom/com2us/hub/facebook/Facebook;)V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/com2us/hub/facebook/LoginButton;->init(Landroid/app/Activity;ILcom/com2us/hub/facebook/Facebook;[Ljava/lang/String;)V

    return-void
.end method

.method public init(Landroid/app/Activity;ILcom/com2us/hub/facebook/Facebook;[Ljava/lang/String;)V
    .locals 2

    iput-object p1, p0, Lcom/com2us/hub/facebook/LoginButton;->a:Landroid/app/Activity;

    iput p2, p0, Lcom/com2us/hub/facebook/LoginButton;->a:I

    iput-object p3, p0, Lcom/com2us/hub/facebook/LoginButton;->a:Lcom/com2us/hub/facebook/Facebook;

    iput-object p4, p0, Lcom/com2us/hub/facebook/LoginButton;->a:[Ljava/lang/String;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/com2us/hub/facebook/LoginButton;->a:Landroid/os/Handler;

    invoke-virtual {p3}, Lcom/com2us/hub/facebook/Facebook;->isSessionValid()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "logout"

    :goto_0
    invoke-virtual {p0, v0}, Lcom/com2us/hub/facebook/LoginButton;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/facebook/LoginButton;->a:Lcom/com2us/hub/facebook/LoginButton$d;

    invoke-static {v0}, Lcom/com2us/hub/facebook/SessionEvents;->addAuthListener(Lcom/com2us/hub/facebook/SessionEvents$AuthListener;)V

    iget-object v0, p0, Lcom/com2us/hub/facebook/LoginButton;->a:Lcom/com2us/hub/facebook/LoginButton$d;

    invoke-static {v0}, Lcom/com2us/hub/facebook/SessionEvents;->addLogoutListener(Lcom/com2us/hub/facebook/SessionEvents$LogoutListener;)V

    new-instance v0, Lcom/com2us/hub/facebook/LoginButton$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/com2us/hub/facebook/LoginButton$a;-><init>(Lcom/com2us/hub/facebook/LoginButton;Lcom/com2us/hub/facebook/LoginButton$a;)V

    invoke-virtual {p0, v0}, Lcom/com2us/hub/facebook/LoginButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_0
    const-string v0, "login"

    goto :goto_0
.end method
