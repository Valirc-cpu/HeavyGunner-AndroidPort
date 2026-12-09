.class public Lcom/com2us/hub/rosemary/NetDump;
.super Ljava/lang/Object;


# static fields
.field private static a:Lcom/com2us/hub/rosemary/NetDump;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/com2us/hub/rosemary/NetDump;
    .locals 1

    sget-object v0, Lcom/com2us/hub/rosemary/NetDump;->a:Lcom/com2us/hub/rosemary/NetDump;

    if-nez v0, :cond_0

    new-instance v0, Lcom/com2us/hub/rosemary/NetDump;

    invoke-direct {v0}, Lcom/com2us/hub/rosemary/NetDump;-><init>()V

    sput-object v0, Lcom/com2us/hub/rosemary/NetDump;->a:Lcom/com2us/hub/rosemary/NetDump;

    :cond_0
    sget-object v0, Lcom/com2us/hub/rosemary/NetDump;->a:Lcom/com2us/hub/rosemary/NetDump;

    return-object v0
.end method


# virtual methods
.method public ADD_API_COMMUNICATION_INFO()V
    .locals 0

    return-void
.end method
