Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4661606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAya/ha3
Received: by kanga.kvack.org (Postfix)
	id 5D55F6B05BD; Tue,  8 Dec 2026 01:37:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 585E66B05BE; Tue,  8 Dec 2026 01:37:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C2466B05BF; Tue,  8 Dec 2026 01:37:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B73FF6B05BD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:37:29 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3976A1A0AB5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:29 +0000 (UTC)
X-FDA: 85519859418.21.18C7805
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	by imf04.hostedemail.com (Postfix) with ESMTP id 582DC40006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:27 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="KAya/ha3";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796711847;
	b=X9z7qmGIzKVVKNGHHu3+TzsTAWklV8D7LrwscmjuDAbDQu/5+pyxgZXzD2ewycjSWyQvYG
	r/MqPiJCcWF7Dwhc8iMebhPyQk1hG7lhH6P20eHog5KuTdRdZW++u+AMGZqmta5PEhHG2x
	lnmRJW/ce4jjpI60fTJTqII1ZAVF4QE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711847;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JS7D5yyA8GbRcRm0h3kxxLBlY1AZJV4WZuiKVe6/ZXA=;
	b=iBkTrazRZEG0CJJaKRRKwpt479PUNBgVbaOxpzJp4v28iEqAkKIYkxJLgvFfPwpbX9obSY
	iNBnIZctJbazONdvYYlH/lE5bUt4JOEV4hEwW/rMQqBUh+8TFSMMzzEdOGrgLQDWVsY1Hg
	VQwklMVtB0yPcxZdvSEXhqR0hY69Yjg=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="KAya/ha3";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.180 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386c336eab8so693589eec.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711846; x=1797316646; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JS7D5yyA8GbRcRm0h3kxxLBlY1AZJV4WZuiKVe6/ZXA=;
        b=KAya/ha3UOk2QQaPXUs/tL8XrME3JmWdzOi4QQENrlUNSf5Q1gTLuwMapwqKM2oU4V
         Tl3F4lbrCF6/AppnKbdHIXT+RoPo1Pvc2ITwZV4Jngw+pzDOyzUFE+L157kBejZZg7fz
         SGyjmkfL07Po9AJMYOPQrM/3vH3YrfX2NESoX5ib54SDuoQ7EFZj1X7tEqQX8aqYaxyL
         uJm71RaRq83ytQ1JdP3tadFyHCqdRp0b5EaJ0ndCImmaDB1lB37+lN9sCzQitxVdJ4k3
         tcBbIU7Igvk+8TVXDDxklMj3da/Sw7mLz7jID1hP022a2/dy5Z8tA4z6XHd2dUAayr0g
         LSZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711846; x=1797316646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JS7D5yyA8GbRcRm0h3kxxLBlY1AZJV4WZuiKVe6/ZXA=;
        b=bVLEXgG22CkpQ0szOJ0v+ABz6gb0aXfcKBdc0qFdR/dfCDDX1C/T4Ze2ipa1kEKzyL
         bsQ0754A/1oKTZzIbcaOtLiVapAXD6vurneoSGGb/dnGHdTYBMVdUbwvFEQzhnFQ9ltm
         BOGJgnGOuHRZCvz+KFvRq+pg5QqSLZDwb3vARG6kNvNdQEZF6/0ol/7U1VyF10S1CozE
         6THfJOfWhS/z4C0LU4FvIErB+lVj1F7yZMlEzUujfb/Yu7AS0pmXz0rJpv2ilF1bi3nx
         fe5fMwW0RnZrwd7O/ZEuIGjc6zCYZOSi+xjNNxyLOyj0frnB3OYzEb8CsuMZi8qPWaQS
         BpHg==
X-Forwarded-Encrypted: i=1; AL+hErHYpfkYNd5cE6uHpGynnFEarR+0ktab61eaqtOwViYPPqsNk3vyzTb/MrBh62Ydoa0pE+bFAArwIg==@kvack.org
X-Gm-Message-State: AB4q+uHZJTN/AEFoNEC5/PwyQOrM2ahr35GGCVEgug5OouHnZwZOmdS7
	b+wCp4UlKWKv3nc5UIYuYRIowTJMaD+NsiZRyEiWfOTZVlSf8E4cVc19
X-Gm-Gg: AZFdTZegz7FG4x+WOe/uLQ6jUlHsj0VC2t+8wmt2gBQJGz6DTYtCydkrrlvSoJ+VyvZ
	vNWIKXpBBsZzTeL6nygZgbtTIuFz93vraNzTQbFjIHQb6uHJoEKw9oDV9mLSGqTlPOCPwTEygjJ
	LRY718RmdCvb6G9DnBTzoHxZca6TXIAZV3vzPOQvD3hiF9K59CQJ+9cbkk134dIHpo+/X0iBFX+
	+5Q9d5z96eDjEpgkP2WUeBkzgoE+g/vIhubUd9u1SalKHTU2wR0sI+k6n4FoeNR7FEZ3CFTKMg2
	UOtVvCRxY/YSp/71VYM3yMg6XS9P9gd8s6WYLYdM8IzMY9mtRJ2RiZEJp4SC0o0qGcWiMcxTsn9
	4DN/pju5o611zc0AbGkuabsYV0tc+qPJt2rFPPK9GhOjynjV8Z1U2sZsn1J0628+stovVt7YfMN
	Jlo8jMtPsuNI5FxpDFS1PHsAaJAj8M8CZfdhj1HagYpLR3/H4Ogj3jNJqGv3rtrMmfBU2zE4wls
	X3xLwdSMVFhy640hgYdmk0LlymjKW1kkj6pOpbdC4/I/oUWHaSeYbkY6ScewV33Dy6gZ2Qz90JC
	g3+9iXuNE7vRQ7WvkQAwYUtrIR899FTwjfPtN9y9nm3SOo+/r5AXPm7ITra4CYk=
X-Received: by 2002:a05:693c:42d1:b0:382:75b5:e77 with SMTP id 5a478bee46e88-389ac08c5c9mr1678949eec.25.1796711845228;
        Mon, 07 Dec 2026 22:37:25 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:24 -0800 (PST)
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
Subject: [PATCH v6 4/8] crypto: acomp - Add API to get a compression algorithm's batch-size
Date: Mon,  7 Dec 2026 22:37:10 -0800
Message-Id: <20261208063714.20814-5-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 582DC40006
X-Stat-Signature: zr3dzkt5hohx3gytnnsref9yy76bmh3d
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796711847-769719
X-HE-Meta: U2FsdGVkX19HyPD6asHR3pECBWIqdNTs3omLvb9XZkJ3PXb5k8Bi4FTyzxdBXeKelWbE37KCH6F43GuFtDbEmxX1Z9R4j2OCMCqO5Ulsm/IPI/QAaKSeg/F69p/IrGA4yfM4WOkbIuoGz65gFKoYTYljwQeEe2BJrS6xX+J8XYU7t0cMId5qFc68Y/jm5WzEx181Ig6mk/2X4C7kLnUoyzoXamW5e3ReFDMC/ARuebQ0xIZ+ebbIfRbdS0TBuJgFSnyC2d80rIc9KUjIdb08P1YuzaZmf7lWC7zWR7li64Op4TmhLO+HyFah4fEtqZM+O9UTiIBWyK7XfUKl3M5GuEwISYpxcvC51iLt/jCULE3tugW0Hs+SJl+ue1hTjDW17AAkTrPiPF8z9a0wdXYjPd79P7I8/MsjpSnkZfXmdwwDyRfiEW4wggGPEzSYsy2+4MGRoFUdflm6sPMUxsoSujZ/Sn99JmGf9gQPr3EOv8j9kBpiGEghCdjiVz23mILs6+YB2U92scyV5cWzneh2fG/h7R+31NjXnMFBTMn92dnCkuq7n4DGVyykjHv42yrbrVYuUUtANIGIlWa0nOcb3/IbdnCI9Z7TMUS/vrFzbfrYpmazzcaeF+FMmMm3Q/2b4u0YxpMOLGN8evCJQM9lEZYXhwKbpMb0Ot8QoF6H9HrgHGG3Pj0u5imjeByZahTLZXk5OjkwzMXR7UktVATWLklpATMufA2cWKYLoYN0FrBXQb8hK5Xk3cR1Kq+8ghJlF4zRknTHPUP+rcyj9s43SWj8ntJtDEZaykdR6eAvUxwEMu4Wk3ggxO3/TQgCg4TKF9yXfvGmUnoP5N+x6eP3HTns1Ae3vgS4KqTECzgBRAnqhKJND3fKBfhJzl1aZsZtHLS+qPmSUhMcLKlMD+yjS7MexvvOqbmAGPQGZpQHTSzNtxp6+cxHm2+Dx8lqa1XBpjwkhdG+LYOKpNRqVKC
 dJsUqUtp
 6oCe/7nQmwSBJc4waDBRibQknHfqkQbmmJKPcEe48enxMGZRlxKJmCaHp9L+KBzh8DkRgJ9v2rA4s4xDhPw/pCAF23I65XmF4bPY82+dh3Rgmqn8JkEacX8sgSboK+5QemhCiIBfRE/l4Y1mGjtLM8GYNgEwKFd/kM8hMxwPH+57gm93rx6YG2NRQXQB+0a7JbGFOkIqdSTYjKggKJlI3CfJjtquM4+Y4eDz2KhAaCo4AeQVKfo3QlTfISzPLGR25q702F4BHlt4L/S48JZ4fl0TcjwHfieC5nvHHBxqr7ZtKbfGgPuhb8ah7hIHOGVMBGky44baD/W48+/dS32oJoHvNcCPWJeBvwWeUcV+OLITH6C45+Xrx0INg0Urzinx1Man1Rs81DHa9Y0q3C6IdCLLjUaBJqn3TPYrr3MUjFSzcG1GcyUmn0gpvfFOB5j95OmIOEsDxYLDgAs0ZoVhOMxW5LpEhYYMzWHFnQJuBUdqtmijU6lF88gmYJCoXiBJNyeb/Qu/MjeVwEueH5Vr7dZKim5HAzymLMxI1rsLqZ1uJGT2/GjeOB2uYWxztZqK+LUXsPRNvyZedI4QjP7U8KGTnfIFM2Aob4uz8XK+I8ypeFDmJjpI1WBBx/+eAZ3jqF0Y/aE/0eNpIdWawWyndeSZ4lw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This commit adds a @batch_size data member to struct acomp_alg.

An acomp_alg compression algorithm that supports batching of
compressions and decompressions must register segmentation support and
provide a @batch_size greater than 1, representing the maximum
batch-size that the compressor supports, so that kernel users of
crypto_acomp, such as zswap, can allocate resources for submitting
multiple compress/decompress jobs that can be batched, and invoke
batching of [de]compressions.

The new crypto_acomp_batch_size() API queries the crypto_acomp's
acomp_alg for the batch-size. If the acomp_alg has registered a
@batch_size greater than 1, this is returned. If not, a default of "1"
is returned.

zswap can invoke crypto_acomp_batch_size() to query the maximum number
of requests that can be batch [de]compressed. Based on this, zswap
can use the minimum of any zswap-specific upper limits for batch-size
and the compressor's max @batch_size, to allocate batching resources.

This enables zswap to compress/decompress multiple pages as a batch
to improve swapout/swapin performance and memory savings.

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 crypto/acompress.c                  | 14 ++++++++++++++
 include/crypto/acompress.h          | 12 ++++++++++++
 include/crypto/internal/acompress.h |  3 +++
 3 files changed, 29 insertions(+)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index 3a2bc42b4284..08b7f5361c5a 100644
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


