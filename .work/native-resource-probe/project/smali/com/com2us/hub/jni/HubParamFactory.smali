.class public Lcom/com2us/hub/jni/HubParamFactory;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/com2us/hub/jni/HubParamFactory$ParamType;
    }
.end annotation


# instance fields
.field private a:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v1, 0x20

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1, v1}, Ljava/util/Vector;-><init>(II)V

    iput-object v0, p0, Lcom/com2us/hub/jni/HubParamFactory;->a:Ljava/util/Vector;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, p1, p2}, Ljava/util/Vector;-><init>(II)V

    iput-object v0, p0, Lcom/com2us/hub/jni/HubParamFactory;->a:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public AddParam(Lcom/com2us/hub/jni/HubParamFactory;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/jni/HubParamFactory;->a:Ljava/util/Vector;

    iget-object v1, p1, Lcom/com2us/hub/jni/HubParamFactory;->a:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public AddParam(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/jni/HubParamFactory;->a:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public AddParamType(Lcom/com2us/hub/jni/HubParamFactory$ParamType;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/jni/HubParamFactory;->a:Ljava/util/Vector;

    invoke-virtual {p1}, Lcom/com2us/hub/jni/HubParamFactory$ParamType;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public GetData()[Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/jni/HubParamFactory;->a:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    iget-object v1, p0, Lcom/com2us/hub/jni/HubParamFactory;->a:Ljava/util/Vector;

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public GetDataCount()I
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/jni/HubParamFactory;->a:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public GetFactorySize()I
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/jni/HubParamFactory;->a:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->capacity()I

    move-result v0

    return v0
.end method
