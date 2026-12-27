Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5767606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq8ZJq8k
Received: by kanga.kvack.org (Postfix)
	id A03526B05CE; Sun, 27 Dec 2026 06:22:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B3346B05D0; Sun, 27 Dec 2026 06:22:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87B9D6B05D1; Sun, 27 Dec 2026 06:22:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6989C6B05CE
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:22:56 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CCF9040447
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:55 +0000 (UTC)
X-FDA: 85589525910.06.15A9537
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	by imf25.hostedemail.com (Postfix) with ESMTP id 0FA61A0004
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:53 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eq8ZJq8k;
	spf=pass (imf25.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.171 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798370574;
	b=MVYpaUQYNsmz11cmAknzRLapECBJIxiPI/HWcQpMPuEphv58AlmyGGGLVDEcxocLU6l+f0
	pcfFO3iUdrOF2D34N1kYFrXQ5Q1mb6E7g4POqh5L8QdMZ6+09XTzeZHm0aun0mdVbHfMqP
	g9yEWTuYCDEAGmXYtM92GBfsr1jpRsE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370574;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hXZL9q87JBeEBWzxpYsR0EQsG1s5Y6YU4HNjLRPE+fE=;
	b=gL/7A1f+IoYvmxWQrGHhKjjjw/K8g6QQyMu94RQoNhlhIjQucw5Fb8wIMqgJ9e04JI0e5F
	kzyaCJ7oH8N8ZHt2XWFcjrV0PcvxQNP9Sh5xhFw2V8hxoBMXaWRBAFNYa9SJJOUs1fGDQh
	Ofvji/hPjytghHdJMDRjTbCzswEWBmY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eq8ZJq8k;
	spf=pass (imf25.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.171 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so189525eec.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370573; x=1798975373; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hXZL9q87JBeEBWzxpYsR0EQsG1s5Y6YU4HNjLRPE+fE=;
        b=eq8ZJq8kriHj6fDp6hMW2WjHLSrA6pQJKdUp+QlpYJ+ktZvw+Fo/h0QRhzBpFFhXFU
         NzwNu2VEf7V5jsZf2n77b69WyPw111h0YpnurQZ9uudmgrCvX1aDhTdsPTWomEqigAH+
         7DchiMPvGCF904dJosGUuNDGyyPQIqcB4Mb2dMcA682Qscj6Shm2QvPTZX9SJGBXrQfw
         9qzvDaN5XSz7Qe75Zz1IMc8pM/SMp9A5V6QjrY150gW7fhuonvqDJA0RZ6DCuJLZjjEI
         924fkwc1GrhojePKoGz/ZEs2s2yc37QMpXjDz4Zg4sd8CVltOAYMQ0Qf484bK4zJkQb5
         s9gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370573; x=1798975373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hXZL9q87JBeEBWzxpYsR0EQsG1s5Y6YU4HNjLRPE+fE=;
        b=J8z7MmaGCQCHq4HWinJDHkLEs9b1I/9z9w4vHg9vZSrmbj7qCPWfYvlboELwMZzYpg
         92yG/9o3GUxwAgrL/7Gg7gv4Y3zJ6XAiNM46MOp3QLTK0tK6QQrwhCLy14V+lGSH2TRX
         yA2GYlbL8yhqDeTzPxy3r25Y9bkTHuzJ0L5ovzToRuo4aNGSjz1ZNbxIqa4H4YNWB+1w
         8Z2TsQ7MQY08ibHzrPUJ/uz5bypdirTD8oM0PmgwfkmzYW8K/AsCt3vBhiVAOMIvsqRf
         eZwrCqp4FmmCf2Rxjwr+aW+GIYcQEC+dvuiASMxtF1OYqX2eqv0viMnBqfjq4EBrWCAA
         RNqQ==
X-Forwarded-Encrypted: i=1; AL+hErH9htzYWEnENe5+56gmfgJabgWGgHIxPKZUKgiDXkauBK+XRF9tcNpwCLmjf5G3U0jh8z0u3bAJCQ==@kvack.org
X-Gm-Message-State: AB4q+uHuhbPtXx7z7BqD/nXEPfwzKRTm+KRLboLgRf5QIQSdqpedbgPO
	WPO+w4eweZ5DaH5cgbolaLPz96jaaJ4NBhImbE5DSAo17gCTpB6SXLZ/
X-Gm-Gg: AZFdTZf9xF2kQBOWZx84wPTcSWrTt1f9PbiDf93EbX1AtuBVb4TWnkHj32YtZwr0Aiu
	wLRXmTC4ESNEBH4eQzSY8v6r8kVcHDqtRm80boAkcU9IuTA4JakQ3ypmrxdaxArCkU5pZ1wsaWf
	vIZhwax9D0PHmiYgTJtWBi6xwX4H2pSRYvg1y55AFFBjy6lJMNZKUf64BbIxqdigTuEpJhpsT0X
	TxbMBpg+2b0dKku59kld1Mff0pMDKOJ6ciyDCSI4FWgFJUsxwykjsyW0Uo2qYqZHwTyDPrt466D
	KsdpBWkPI7h40QiHBZdx8RTzeEQxQGpam0PyxZO/HtVAjZMC3NSJxbnO9jy4sgRx8nTDbIo42Ve
	/A5bPrG8uZykbbO1kS94vjDTRY5ahSzkviQqukt4jdTGgEhmqHj8lyPRexbyYoyE8bCpjR4BwyM
	iv1yPyTgNTi8SXu4/0uz+CrDg9436EAnmbqnPBIrvOBcvDm6kjNtC7twIdd0gYDDv2jnRU1KhGD
	6AjlTq4OGWZ51dPGItVWLdyOJngrY3uP0vBfORXaDs4+GevpssH1Ff0znjLm+MnknnuADDYfW2C
	ihzSzQgtuCcVCgEqRgb92ta+epqfb7CKq0fn8G29u9Y9T53wQOsxoI5l8L6s8bU=
X-Received: by 2002:a05:7300:dc05:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38b18206227mr25358988eec.8.1798370572822;
        Sun, 27 Dec 2026 03:22:52 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:52 -0800 (PST)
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
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: [PATCH v9 09/10] crypto: acomp - Add API to get a compression algorithm's batch-size
Date: Sun, 27 Dec 2026 03:22:24 -0800
Message-Id: <20261227112225.32140-10-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 0FA61A0004
X-Rspamd-Server: rspam03
X-Stat-Signature: rjzcw6wi46jjiuk7hjyfg4fpb9qfjn9x
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798370573-677224
X-HE-Meta: U2FsdGVkX18p3LNuu3kp4NagJ5nu+6TJOA49f4ERdTma7OpaXpUH5m2/lK8+oQs6heGPQ+ZgoN0kvPtk+yZ3xtE7IYsal/C/nn5xNW6rGsu2lHkrpWM5Dl0M1B+XHlz4vDXHN+bPKnOMg+MaG4uzoPAF5OSPWG4E3bkw5rWP7Jaq6tjZdI4umIT+f2xpRcgZ67ovRVRecoeS33GkrlVVt74SmBrkZaOtHSvqMoG+r3Cmo4pjHhl9bzZm3MJg14yoUaHRqPCW4mM9/6mf0R9b8cVu/CGnJae9yGaZfyjizdVtzrViU4I5J6Ovgz+58qK7rARMk6zg2z7wD8/KJ0BWDZOS5U8bh5ZtD0WDwbOl2EpJFqLOV4l//tapG6kA6yiVn5l9e09pq7VkKx+8wW0q7FoF3XDvBH7NqD2OyutakSUDjTIkOjj1uDF9a7DWSQJlUYrz/iFhNkSyplHVD+NmrBGikyreaV5AIvu8mYqqqPi+OVFQrAZrQhAxhU0YXYhOaLfsGsMeh1fj2R7uAx3H+Smg/dKqK5OeV+jhe6vnwQF0Vl/2nLGIP5n4b9rFpkmMftXtYPOrJd+AZnkLdKInqEWsMYfS0oHOq+VsbL7NG6dW6qHShF9c95nxFmMe80Uco0KTyFhujNXKjcAZ/lwd+sfzHuGxM6O9ceMP1O3DJtjqoYuUAtH97YyPEzi8D5HgG/3L2no52eh1cs39wH1sbDhqH9nvhk8FvGPmTn1C/Ry6eK7EeDwz8Wjr3eV0lmweLyzyQ7Yr/XF20lrrg7Ilq60RZk6Tv7hkrkaW6NycRdwgQn8uAtuHpHMz+XFJSPCF53WLtfG7QOMVmoANPDRx0KvWD8IcCq6td8dl4OI3lptBwcImsergfjcrC5Bi3kau/mYZTI9/R3RrtGiXw1bKNgglkKqTJJORShT5cHLnwEusRw1BhgoMQnEek/8d45TvOXe/niqjzLccVIb631o
 0zrNNtbs
 B11iTiR0SehGcW7YSM8FjLF5G3dj4BlsgDRasYh3lTtbehlcuGmfgZ62DJndQk6pJmJ0d8SmbsfzaMJ4E6+zyeuFyItidGOB3D7gpe2C+gOdBQr+6wCjexfpF+RxhKKoMMadqXMRH8g58wvoDZIg1LeWwfE+6tSVk3HnEfSlstYMMU0PmJUAFEQvPjc9fsv0aHOIpIVNyh/wsoeKBmlXuvJ2InezfpKeE/tz6m3eQ/S1EzV7SP7bm5IhkfWlQ3clo+d9moxn1LM0/bra58fQIY+k7Yv5414wirXommeASLkVYSqlMibVeyeBZLPeIIXi8PXSzWPz+u8EvmuITWyNOUoIapjNXwHdUXkcGcLs9+nsZMo0VkiQ7RCeiY8zs1gZnUBrjk5feyCL0OYfdXgA9K9/4EXrMeJAvzzTaTDS/PGPyaAL3elEWroNLw5VUB57xRnV0ITDvlIQzqepI0qaXV6dWIrgsevGebTFRKPcZNLVyo18yoCcNWumTamiKXzKWU7YK8QY9AI9SF26T/fRwA6C9VWejrqRf2DM8GajEz0cMjc5hBILZVJqVxJtcJhQXfLEsDXr0t6cBAcgx6ZCjV1jERWQnwyIuB0t9zyk7SQiIsvms/6yvj+MrPTW+rEmbRLxPXKjLQdlXVlcDvaQadE8Wdw==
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
index 738e7fcdc955..a471ef782507 100644
--- a/crypto/acompress.c
+++ b/crypto/acompress.c
@@ -360,6 +360,20 @@ int crypto_acomp_decompress(struct acomp_req *req)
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
index 0eaffe6dd066..bfbc38de0ce5 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -606,6 +606,18 @@ int crypto_acomp_compress(struct acomp_req *req);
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
index cb1da5e8dc6a..b75060ab09df 100644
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


