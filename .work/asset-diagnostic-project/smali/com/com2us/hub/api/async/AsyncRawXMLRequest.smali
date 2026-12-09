.class public Lcom/com2us/hub/api/async/AsyncRawXMLRequest;
.super Ljava/lang/Object;


# instance fields
.field a:Landroid/content/Context;

.field a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateRawXMLRequest;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateRawXMLRequest;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/com2us/hub/api/async/AsyncRawXMLRequest;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/com2us/hub/api/async/AsyncRawXMLRequest;->a:Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateRawXMLRequest;

    return-void
.end method


# virtual methods
.method public request(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/com2us/hub/api/async/t;

    invoke-direct {v1, p0, p1, p2}, Lcom/com2us/hub/api/async/t;-><init>(Lcom/com2us/hub/api/async/AsyncRawXMLRequest;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
