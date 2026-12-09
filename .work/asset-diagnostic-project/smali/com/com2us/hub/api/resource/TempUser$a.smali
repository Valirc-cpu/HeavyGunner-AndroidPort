.class Lcom/com2us/hub/api/resource/TempUser$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/api/resource/TempUser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/resource/TempUser;

.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/com2us/hub/api/resource/TempUser;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/resource/TempUser$a;->a:Lcom/com2us/hub/api/resource/TempUser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/com2us/hub/api/resource/TempUser$a;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/api/resource/TempUser$a;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/com2us/hub/api/resource/TempUser$a;->c:Ljava/lang/String;

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/api/resource/TempUser$a;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/TempUser$a;->a:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic b(Lcom/com2us/hub/api/resource/TempUser$a;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/TempUser$a;->b:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic c(Lcom/com2us/hub/api/resource/TempUser$a;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/api/resource/TempUser$a;->c:Ljava/lang/String;

    return-object v0
.end method
