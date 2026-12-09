.class Lcom/com2us/wrapper/WrapperHttp$1;
.super Ljava/lang/Thread;
.source "WrapperHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/com2us/wrapper/WrapperHttp;->netHttpConnectEx(I)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# static fields
.field private static synthetic $SWITCH_TABLE$com$com2us$wrapper$WrapperHttp$RequestMethod:[I


# instance fields
.field final synthetic this$0:Lcom/com2us/wrapper/WrapperHttp;

.field private final synthetic val$_fd:I


# direct methods
.method static synthetic $SWITCH_TABLE$com$com2us$wrapper$WrapperHttp$RequestMethod()[I
    .locals 3

    .prologue
    .line 64
    sget-object v0, Lcom/com2us/wrapper/WrapperHttp$1;->$SWITCH_TABLE$com$com2us$wrapper$WrapperHttp$RequestMethod:[I

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->values()[Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_0
    sget-object v1, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->GET:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_2

    :goto_1
    :try_start_1
    sget-object v1, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->HEAD:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :goto_2
    :try_start_2
    sget-object v1, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->POST:Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    invoke-virtual {v1}, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_0

    :goto_3
    sput-object v0, Lcom/com2us/wrapper/WrapperHttp$1;->$SWITCH_TABLE$com$com2us$wrapper$WrapperHttp$RequestMethod:[I

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_3

    :catch_1
    move-exception v1

    goto :goto_2

    :catch_2
    move-exception v1

    goto :goto_1
.end method

.method constructor <init>(Lcom/com2us/wrapper/WrapperHttp;I)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    iput p2, p0, Lcom/com2us/wrapper/WrapperHttp$1;->val$_fd:I

    .line 64
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .prologue
    const/4 v10, -0x1

    .line 71
    :try_start_0
    iget-object v9, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$0(Lcom/com2us/wrapper/WrapperHttp;)Ljava/net/URL;

    move-result-object v8

    invoke-virtual {v8}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v8

    check-cast v8, Ljava/net/HttpURLConnection;

    invoke-static {v9, v8}, Lcom/com2us/wrapper/WrapperHttp;->access$1(Lcom/com2us/wrapper/WrapperHttp;Ljava/net/HttpURLConnection;)V

    .line 72
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$2(Lcom/com2us/wrapper/WrapperHttp;)Ljava/net/HttpURLConnection;

    move-result-object v8

    iget-object v9, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v9}, Lcom/com2us/wrapper/WrapperHttp;->access$3(Lcom/com2us/wrapper/WrapperHttp;)Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    move-result-object v9

    invoke-virtual {v9}, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->name()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 73
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$4(Lcom/com2us/wrapper/WrapperHttp;)Ljava/util/HashMap;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 74
    .local v2, "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_1

    .line 81
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$2(Lcom/com2us/wrapper/WrapperHttp;)Ljava/net/HttpURLConnection;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 82
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$2(Lcom/com2us/wrapper/WrapperHttp;)Ljava/net/HttpURLConnection;

    move-result-object v8

    iget-object v9, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v9}, Lcom/com2us/wrapper/WrapperHttp;->access$5(Lcom/com2us/wrapper/WrapperHttp;)I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 83
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$2(Lcom/com2us/wrapper/WrapperHttp;)Ljava/net/HttpURLConnection;

    move-result-object v8

    iget-object v9, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v9}, Lcom/com2us/wrapper/WrapperHttp;->access$5(Lcom/com2us/wrapper/WrapperHttp;)I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 85
    invoke-static {}, Lcom/com2us/wrapper/WrapperHttp$1;->$SWITCH_TABLE$com$com2us$wrapper$WrapperHttp$RequestMethod()[I

    move-result-object v8

    iget-object v9, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v9}, Lcom/com2us/wrapper/WrapperHttp;->access$3(Lcom/com2us/wrapper/WrapperHttp;)Lcom/com2us/wrapper/WrapperHttp$RequestMethod;

    move-result-object v9

    invoke-virtual {v9}, Lcom/com2us/wrapper/WrapperHttp$RequestMethod;->ordinal()I

    move-result v9

    aget v8, v8, v9

    packed-switch v8, :pswitch_data_0

    .line 107
    :cond_0
    :goto_1
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$2(Lcom/com2us/wrapper/WrapperHttp;)Ljava/net/HttpURLConnection;

    move-result-object v8

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    sparse-switch v8, :sswitch_data_0

    .line 124
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    const/4 v9, -0x1

    invoke-static {v8, v9}, Lcom/com2us/wrapper/WrapperHttp;->access$9(Lcom/com2us/wrapper/WrapperHttp;I)V

    .line 129
    :goto_2
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    const/4 v9, 0x2

    invoke-static {v8, v9}, Lcom/com2us/wrapper/WrapperHttp;->access$10(Lcom/com2us/wrapper/WrapperHttp;I)V

    .line 130
    iget v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->val$_fd:I

    iget-object v9, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v9}, Lcom/com2us/wrapper/WrapperHttp;->access$11(Lcom/com2us/wrapper/WrapperHttp;)I

    move-result v9

    invoke-static {v8, v9}, Lcom/com2us/wrapper/WrapperHttp;->nativeConnectCB(II)V

    .line 140
    .end local v2    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :goto_3
    return-void

    .line 76
    .restart local v2    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 77
    .local v3, "key":Ljava/lang/String;
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$4(Lcom/com2us/wrapper/WrapperHttp;)Ljava/util/HashMap;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 78
    .local v7, "value":Ljava/lang/String;
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$2(Lcom/com2us/wrapper/WrapperHttp;)Ljava/net/HttpURLConnection;

    move-result-object v8

    invoke-virtual {v8, v3, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 133
    .end local v2    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    .end local v3    # "key":Ljava/lang/String;
    .end local v7    # "value":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 134
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 135
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8, v10}, Lcom/com2us/wrapper/WrapperHttp;->access$10(Lcom/com2us/wrapper/WrapperHttp;I)V

    .line 136
    iget v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->val$_fd:I

    invoke-static {v8, v10}, Lcom/com2us/wrapper/WrapperHttp;->nativeConnectCB(II)V

    goto :goto_3

    .line 89
    .end local v0    # "e":Ljava/io/IOException;
    .restart local v2    # "iterator":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :pswitch_0
    :try_start_1
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$2(Lcom/com2us/wrapper/WrapperHttp;)Ljava/net/HttpURLConnection;

    move-result-object v8

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    goto :goto_1

    .line 92
    :pswitch_1
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$2(Lcom/com2us/wrapper/WrapperHttp;)Ljava/net/HttpURLConnection;

    move-result-object v8

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 93
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$2(Lcom/com2us/wrapper/WrapperHttp;)Ljava/net/HttpURLConnection;

    move-result-object v8

    const/4 v9, 0x1

    invoke-virtual {v8, v9}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 95
    const/4 v4, 0x0

    .line 97
    .local v4, "out":Ljava/io/DataOutputStream;
    :try_start_2
    new-instance v5, Ljava/io/DataOutputStream;

    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$2(Lcom/com2us/wrapper/WrapperHttp;)Ljava/net/HttpURLConnection;

    move-result-object v8

    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v8

    invoke-direct {v5, v8}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 98
    .end local v4    # "out":Ljava/io/DataOutputStream;
    .local v5, "out":Ljava/io/DataOutputStream;
    :try_start_3
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$6(Lcom/com2us/wrapper/WrapperHttp;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/io/DataOutputStream;->writeBytes(Ljava/lang/String;)V

    .line 99
    invoke-virtual {v5}, Ljava/io/DataOutputStream;->flush()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 101
    if-eqz v5, :cond_0

    .line 102
    :try_start_4
    invoke-virtual {v5}, Ljava/io/DataOutputStream;->close()V

    goto/16 :goto_1

    .line 100
    .end local v5    # "out":Ljava/io/DataOutputStream;
    .restart local v4    # "out":Ljava/io/DataOutputStream;
    :catchall_0
    move-exception v8

    .line 101
    :goto_4
    if-eqz v4, :cond_2

    .line 102
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->close()V

    .line 103
    :cond_2
    throw v8

    .line 111
    .end local v4    # "out":Ljava/io/DataOutputStream;
    :sswitch_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v8, Ljava/io/InputStreamReader;

    iget-object v9, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v9}, Lcom/com2us/wrapper/WrapperHttp;->access$2(Lcom/com2us/wrapper/WrapperHttp;)Ljava/net/HttpURLConnection;

    move-result-object v9

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 112
    .local v1, "in":Ljava/io/BufferedReader;
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v8, v9}, Lcom/com2us/wrapper/WrapperHttp;->access$7(Lcom/com2us/wrapper/WrapperHttp;Ljava/lang/StringBuilder;)V

    .line 114
    :goto_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    .local v6, "strTemp":Ljava/lang/String;
    if-nez v6, :cond_3

    .line 119
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 121
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    const/4 v9, 0x0

    invoke-static {v8, v9}, Lcom/com2us/wrapper/WrapperHttp;->access$9(Lcom/com2us/wrapper/WrapperHttp;I)V

    goto/16 :goto_2

    .line 116
    :cond_3
    iget-object v8, p0, Lcom/com2us/wrapper/WrapperHttp$1;->this$0:Lcom/com2us/wrapper/WrapperHttp;

    invoke-static {v8}, Lcom/com2us/wrapper/WrapperHttp;->access$8(Lcom/com2us/wrapper/WrapperHttp;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_5

    .line 100
    .end local v1    # "in":Ljava/io/BufferedReader;
    .end local v6    # "strTemp":Ljava/lang/String;
    .restart local v5    # "out":Ljava/io/DataOutputStream;
    :catchall_1
    move-exception v8

    move-object v4, v5

    .end local v5    # "out":Ljava/io/DataOutputStream;
    .restart local v4    # "out":Ljava/io/DataOutputStream;
    goto :goto_4

    .line 85
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch

    .line 107
    :sswitch_data_0
    .sparse-switch
        0xc8 -> :sswitch_0
        0x12d -> :sswitch_0
    .end sparse-switch
.end method
