.class public Lcom/com2us/hub/facebook/FacebookError;
.super Ljava/lang/Throwable;


# static fields
.field private static final a:J = 0x1L


# instance fields
.field private a:I

.field private a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0, p1}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/com2us/hub/facebook/FacebookError;->a:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 1

    invoke-direct {p0, p1}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/com2us/hub/facebook/FacebookError;->a:I

    iput-object p2, p0, Lcom/com2us/hub/facebook/FacebookError;->a:Ljava/lang/String;

    iput p3, p0, Lcom/com2us/hub/facebook/FacebookError;->a:I

    return-void
.end method


# virtual methods
.method public getErrorCode()I
    .locals 1

    iget v0, p0, Lcom/com2us/hub/facebook/FacebookError;->a:I

    return v0
.end method

.method public getErrorType()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/facebook/FacebookError;->a:Ljava/lang/String;

    return-object v0
.end method
