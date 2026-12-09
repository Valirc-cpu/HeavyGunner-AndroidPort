.class public Lcom/com2us/hub/facebook/DialogError;
.super Ljava/lang/Throwable;


# static fields
.field private static final a:J = 0x1L


# instance fields
.field private a:I

.field private a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    iput p2, p0, Lcom/com2us/hub/facebook/DialogError;->a:I

    iput-object p3, p0, Lcom/com2us/hub/facebook/DialogError;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method a()I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/facebook/DialogError;->a:I

    return v0
.end method

.method a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/facebook/DialogError;->a:Ljava/lang/String;

    return-object v0
.end method
