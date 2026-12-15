Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF3AA606A32E
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKvy9yip
Received: by kanga.kvack.org (Postfix)
	id 9C0A96B05BD; Tue, 15 Dec 2026 03:42:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 998206B05BE; Tue, 15 Dec 2026 03:42:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 85F5D6B05BF; Tue, 15 Dec 2026 03:42:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0EAAD6B05BD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:42:38 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 870FD1C3E6E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:38 +0000 (UTC)
X-FDA: 85545576396.17.4BBAD51
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	by imf16.hostedemail.com (Postfix) with ESMTP id BA5C7180016
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:36 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bKvy9yip;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324156;
	b=fXB1Lyhi+z0cyURbBGL2qMNfQZ4P7HDPlGzlytAfR6EZTFO/oIFuAC2VDp6ZZbjg5f79Kt
	GgWMGLBCIc71nA9jAM297dFrDun/4R7IBISArqHz37CimD6Du+oyOkkK49lFBTuLAHufrZ
	CYKtUS/BiEPsRRtF8I28S0+u5Hh3b3M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324156;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GiYDn3sZYTSDSyZ6fno0T03d18bZeGAdlLOj2WaFdYQ=;
	b=egrZidD/eoE9jKyqpVsXHmsBkJVMf9svt2Ix3zDv2D+WFpoZAvvCOVFwBiYi2IO+zg6DnB
	V+zlSJL9VwMF8QgukFS+PKPQQOx8Zaz5CL8xoIFmsqRffradVgmE43geMtC21IRvXnvAiX
	RdaXs0enxOQGN7Bw04kTNP425h5R6xw=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bKvy9yip;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso702356eec.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324155; x=1797928955; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GiYDn3sZYTSDSyZ6fno0T03d18bZeGAdlLOj2WaFdYQ=;
        b=bKvy9yipC3La/2o/rSaCyPQJvcgsJaQblx7auRRMGDkfTSGRrX3YtDWfn97DSSRRLN
         Y2+Z+j4/ef5a+ykn2L8eAB/MWDI1OlVzvtmf81zFIWpQ80z0VrhaU6v6dbAWasVh4XYv
         hh9HG9yQM8+P4zDJN+7/KIhnMLzXfh/YC7zmLKcwFQGdh0pxqQGTgGPu+N5Fx9DV4a8/
         RXMVyPxk6W5EbDxr5PW2rQFdCt8M2+JXjlLTz6HjyIAVvj4NUaBMANd5yKlVi0eq/kgs
         TgKPFM1NbjwEIZGm2BMVuTR3VvmsWoTu6UF1QxLlUXyolrzgY5PMlpGHsY02scUwZJbS
         ja4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324155; x=1797928955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GiYDn3sZYTSDSyZ6fno0T03d18bZeGAdlLOj2WaFdYQ=;
        b=ew8KPYLAkNyFCSFCWokAJObyKgE/or6KDtNghCjDNn8iIsiwulnx8F2/0IQHDWYDMj
         wjt7/dyry3ixj2jKau4XMQmYPEs1ReVPXEa+Ly9P68K8isqEv/RrEyjxOqmRhg1XxjD3
         LWpOXZt51qo03i+cWMhQQkXGTZ8uJsv8Iz6M5N3nWjRVOzB5/w0abQ04Is3qLRyHxOBn
         GwbWbn/1UhGXwexnC6X6C3Wjrt7nGwN5H3eG46GJc8VUIsyjCWthfzP3N2e/nTIR+dI2
         HOX6NjKypW3Yb/vCfnX+Bp496AzuNIXFGs5TwO2GtrtOikff7G8qfOuOvQR+lJWlluPK
         2GMw==
X-Forwarded-Encrypted: i=1; AL+hErEHhEJXhpjxj9J4eFkMVQ7IbJRkAtx2tYexCNwUxLkTbCdyLvJvvNSdbO/k6HjNucwhR+svH9LrJg==@kvack.org
X-Gm-Message-State: APuU4Z9WHl/C5G36m7nh3zMiZjP1yzO6snqBknUDchC3IY0CVIehgYRY
	+gyL0MslSlsy17/4oRmcOSZaNo6Yb+asy2jfKTtApYUUEIavGImgWmSXR28VLQ==
X-Gm-Gg: AZFdTZf5K/4Bf6zlt7EGOnlPSfn05ng3rtpci0EIDjAsQQEFM4ts0avRgHIINfaEtGJ
	5aWx7fe9olYDrbYdl/8BnENPzrbNsm81Nt9LGThlPAl2Bw1yWwDbfiuo9NMPEvRjWg5n+8ptH4l
	6f8+WL/Kcxvmm381aYNkvGqOhXszzFe2A8TPxwg/E2UFOKWhT3fcxSDrcLpezKBHZ0nHZMVezRS
	fFeZerNmExY62LYY3s+zbWxSsCOgq/4QSBLQDv32+fUqZQu2hl11RDcNPOoBmnCi2iViJCyrHgB
	pwy9T61czDMUu6qga+RWTcGMiZriedGvcuSXerMIc2/JmBFwHGqfEABHEX1D6ZFyGcgK8JO5e20
	+IZvTmv2Rj6LaL2UtO5g7O39qNcsSd/UJG6MqOu38FpdwT2ojDpsxXi9/uKqNCu0ShSB+1hsL69
	mcshHNqNioishiQYv2S7DMHxU0sPoZxOFkE8vInItG+bH0lPuAP7zJSyHdfH0ogXPIWkVTTc5O7
	IupiagpG/jdxmmuvRZFaWNd5lkYIRDccNGiw34JyVm2HHcOYvmDfOMqXpMD8ErIrz1wmtRdFN7o
	pZgkG/+xjujEa9MlLACHKPtUsek0twZv+evN2nlneQ==
X-Received: by 2002:a05:7300:6da8:b0:386:b26b:d67a with SMTP id 5a478bee46e88-389fc90ad5dmr9707516eec.12.1797324155387;
        Tue, 15 Dec 2026 00:42:35 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:34 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: [PATCH v7 09/10] crypto: acomp - Add API to get a compression algorithm's batch-size
Date: Tue, 15 Dec 2026 00:42:15 -0800
Message-Id: <20261215084216.426-10-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BA5C7180016
X-Stat-Signature: bwx455cgqhb8a7ycyq5t3mq5ewiumeu9
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797324156-411645
X-HE-Meta: U2FsdGVkX192d/RZmh4qLvfCZfpq+1y/f3XMX0P3iTWGf8z13/F4Jg9VFIuWQyhkPaErNA4q5IvHyDR5jp5FBqRo7b0AmEJC14//YU4mX/Xdg9ezB2bzC/GxNnEUEBJAHBYLKIvLrtherqWR6b7b9GKC8qQqc64YeS8SHfQMhFFkK+TECe/MrOaFlzoDlZasPwI0zFs5T0YTSpB/5yL1HLZXCLQbhzyXNW8k8eLKoB4rtvWQumnBI2kKphniIFC92S957JZCgQLI8gO2bflJoyEIvtWjP8tjYDwgwLYgKyrCUj5FE8BeQq8BqxnBtSyQlQvkEXLSeGlbTLPizhQ8opuE3iXDEHKTb8MTHmiu1NAhBABggph4RMmZuLT8iAkvDv6TqZqJPEyoUUq4CHuJX4BTRXSopMD7l4gSZAkjXgKK/AFc62Ki6IdUZwu3doj3AdENK/ANLdP+7bffzQUv+0ZcPimvlFlMC1yCCvPNuwbAxGMEhnoLDwU763gLIwcc9oRqEpvQah49K23kP4VpmUHyD4n4zkct9iCQidgkKnxwIxr6vJsD+fTCq4la7to1xa6sRLxYdOMs6CfB0gxoAg8SAyPhIWVhtmupud5Jzyl5eqNfLNgN9Jv0ayisSgXAVNIVcvMlHg3G7+dKMnBJVZbaJwiG5xaIZ2OL651SIIQtspxkBYICDiGLP6DBnMlPfLAaD8TkBfl3svJilbeISQNais4cLltlk1FI3eFHNCBCghRmSpLEYiaTbkOEVJSZuf2WfMyNatC1UmSLtw2DVUgmMxfFqvwleti7ZvrEFfcCPi9cuQyI0TIMS20hhY86nsN2kaoZj2cm7zfql83+bzgKY4uhTimT5Klxz6NPhaLoRGyPjtP0SAsvHKijOmqD+ETBNkHfhEow7Xj8H8sHw5q0v/zILuayv/NZwC0M14sObJnwYvEwO+cB5xgOmV5lYhLSwVzG9hUNl6geTkd
 8Iu6/x/+
 Q8YTif9foV+pL97VK9VikNJvOQEoiRqo+1KKaZ1ToNoeKVFwCR+BW1XKzX7UsRFCx5HR6nUto6WEXRNJBdTNkR0XwQrqjyhUi5Voe2G9qcTxV6z/vZak+j/gQ+0XhngbCxd3rWfbuqPsStY95PtWEI7vHkimEHiWMwy6svZlrwuUVP9bIIWZrgOfXNbc71kYHgUJd8VzW4MQ7I+dWIhbHU0FLUL3Degw73zcpejel36vTtmpXZ5SuqbZqlAxNhEbKqPBKrQgOW9dCRPNgffCBoVnaLzSWXZwBwweLeFXnCtMDqpRFRAAQGv6lybeDQOr9WBVzOkObwtyF9lelRzltErkppPN2xBUR/8BCvKj3sId56spqDPR5bGyavNSq+jcQSuIAPdEbfEXEAQBhYfP5kag90ajssSSHWbY20Pm6p0QxnK/pWrh2eL708tHCFIor8AXxc6rB1bG2GGeSkWTlgbUx1Qu8aOpoWimiOInT3rr2YaqaY8g4hrUzTAI+wqKKqf1V7ot0KDQcGYk3HxCU578VsXIHDRg6vX6887QygqyXoW7ggPDV2PDFCTCQyUandUG8qSk+Nq5RD060i50tjDNM97/0UugdkDqjx9P6Z9+1lE/b7hHhhNZnzBNxiQXyYzr0cqzZeLa8dnwPnPVaSSe5gw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This commit adds a @batch_size data member to struct acomp_alg.

An acomp_alg compression algorithm that supports batching of
compressions must register segmentation support and provide a
@batch_size greater than 1, representing the maximum batch-size that the
compressor supports, so that kernel users of crypto_acomp, such as
zswap, can allocate resources for submitting multiple compress jobs that
can be batched, and invoke batching of compressions.

The new crypto_acomp_batch_size() API queries the crypto_acomp's
acomp_alg for the batch-size. If the acomp_alg has registered a
@batch_size greater than 1, this is returned. If not, a default of "1"
is returned.

zswap can invoke crypto_acomp_batch_size() to query the maximum number
of requests that can be batch compressed. Based on this, zswap
can use the minimum of any zswap-specific upper limits for batch-size
and the compressor's max @batch_size, to allocate batching resources.

This enables zswap to compress multiple pages as a batch to improve
swapout performance and memory savings.

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 crypto/acompress.c                  | 14 ++++++++++++++
 include/crypto/acompress.h          | 12 ++++++++++++
 include/crypto/internal/acompress.h |  3 +++
 3 files changed, 29 insertions(+)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index 48826c4f7e18..4dba59098f40 100644
--- a/crypto/acompress.c
+++ b/crypto/acompress.c
@@ -339,6 +339,20 @@ int crypto_acomp_decompress(struct acomp_req *req)
 }
 EXPORT_SYMBOL_GPL(crypto_acomp_decompress);
 
+unsigned int crypto_acomp_batch_size(struct crypto_acomp *tfm)
+{
+	if (crypto_acomp_req_seg(tfm) &&
+	    crypto_comp_alg_common(tfm)->base.cra_type == &crypto_acomp_type) {
+		struct acomp_alg *alg = crypto_acomp_alg(tfm);
+
+		if (alg->batch_size > 1)
+			return alg->batch_size;
+	}
+
+	return 1;
+}
+EXPORT_SYMBOL_GPL(crypto_acomp_batch_size);
+
 void comp_prepare_alg(struct comp_alg_common *alg)
 {
 	struct crypto_alg *base = &alg->base;
diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
index 93fa02ce818b..3ce4704dc879 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -593,6 +593,18 @@ int crypto_acomp_compress(struct acomp_req *req);
  */
 int crypto_acomp_decompress(struct acomp_req *req);
 
+/**
+ * crypto_acomp_batch_size() -- Get the algorithm's batch size
+ *
+ * Function returns the algorithm's batch size for batching operations
+ *
+ * @tfm:	ACOMPRESS tfm handle allocated with crypto_alloc_acomp()
+ *
+ * Return:	@tfm's acomp_alg's @batch_size, if it has defined a
+ *		@batch_size greater than 1; else return 1.
+ */
+unsigned int crypto_acomp_batch_size(struct crypto_acomp *tfm);
+
 static inline struct acomp_req *acomp_request_on_stack_init(
 	char *buf, struct crypto_acomp *tfm)
 {
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 0c0d3fc8a9fc..2d4d302d1b3f 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -28,6 +28,8 @@
  *
  * @compress:	Function performs a compress operation
  * @decompress:	Function performs a de-compress operation
+ * @batch_size:	Maximum batch-size for batching compress/decompress
+ *		operations.
  * @init:	Initialize the cryptographic transformation object.
  *		This function is used to initialize the cryptographic
  *		transformation object. This function is called only once at
@@ -47,6 +49,7 @@
 struct acomp_alg {
 	int (*compress)(struct acomp_req *req);
 	int (*decompress)(struct acomp_req *req);
+	unsigned int batch_size;
 	int (*init)(struct crypto_acomp *tfm);
 	void (*exit)(struct crypto_acomp *tfm);
 
-- 
2.39.5


