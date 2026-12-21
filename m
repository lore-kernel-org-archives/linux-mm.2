Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67106606A333
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ksxgfThj
Received: by kanga.kvack.org (Postfix)
	id 24C486B05C2; Mon, 21 Dec 2026 01:43:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 223846B05C3; Mon, 21 Dec 2026 01:43:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1132B6B05C4; Mon, 21 Dec 2026 01:43:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B13006B05C2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:43:12 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1C858A9582
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:43:11 +0000 (UTC)
X-FDA: 85567048182.21.1ECF8F4
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	by imf27.hostedemail.com (Postfix) with ESMTP id 5113840005
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:43:09 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ksxgfThj;
	spf=pass (imf27.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797835389;
	b=8S09dg5swxawAOeCXfJCcFvopPNqPpXKl4l8lQlaOGTiYEidDnpw9QcARnUeQwrUdGiurl
	nVZRUCLbEg3+McV9jKQXpV9yRHS2a6tXVKUmASRD6iI0M+rxuJ01KaLsyJ8zsVcfc5ghuG
	nKZjN6Lxpcj1sCKqOoaXod6vPDWxOJo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797835389;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SDEoWiTJavwjzhLyZQjp2DXGx3slf1R47Bgq4MfachY=;
	b=BoSq+HR9+k1LIiZajM3MtkDqwZ+pWHsEMOJBeXI5S7BW/uvjSQNyFVhpx35u1PERyVdnhx
	iapoyHC43xo9cTYuCRHo2aUkP3lNfeEBeam2Ijl7yuOcNIMKvJRld/o5oYdS8fQoEOBw9X
	blQbY7hKV45NT5b7j+QlJvo7EosAAIc=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ksxgfThj;
	spf=pass (imf27.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.177 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso1932119eec.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835388; x=1798440188; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDEoWiTJavwjzhLyZQjp2DXGx3slf1R47Bgq4MfachY=;
        b=ksxgfThjbSzVUhWztZMdE4JKAk3n0oUS3UbIB5j0RLWUjx1oSmnq7359gVut3qffPA
         zWwbeVGPCT6HF7eIIs8MY7u2VqEOdm75dwLy0VRng+nOhYxVAawN4xkKxAd7bj7Kr+Vu
         ctdfqnXVTrfeK0rSOI4IJZ50mH2RG6vSxoC6hJ+QBWj9PLw7/ANqqTK0qQnVKBSCP2Dy
         l+Rs2nxRl4O4qwGcKOUqXC4VRbMCg0DctiOGtvuDJYmz+/gf6fR++1ma1UEm+y9Ifc6u
         bSZwYoh0guo2qjx/AwlPma0lrQHqabcCz+yN0qL4Zoz8M3w6vYQybsQ0WdGGYftporo0
         zlvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835388; x=1798440188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDEoWiTJavwjzhLyZQjp2DXGx3slf1R47Bgq4MfachY=;
        b=ImvEf7E9gPKivahtPxrUMvQkoGLlXKWCeGGd9qLIhxpgulGqQcOfJg4uqDT5oHoZIU
         OEqdhz0nEr14oJDx42PhvFJ5yPlmNR7yn/onPjIdKHQF++9IeDjms17sm0lx5lqey/iq
         2YEuvrqHb1a4pMhW0SmZx68DNSgPVWiLWHe2J0ZbWNy/LDTyzavspuuxOIpmk3hUTmnu
         k9vKP9w6IU47I4qt322imfhVralmD7hg+iW0y49hcey94x7OM/QMtG3XjG4idj8xqGcK
         ouufyyHUxwt8VbaNo9e94Vp6V+oJqKe6oDz9C9JH9pCLRoXq1HdoqPq1REA9GFMlbS5h
         v71w==
X-Forwarded-Encrypted: i=1; AL+hErG6SSXsZaa8s+M0h9BqWwvzSxBHw/QTklxxO+XZnmbEPozwk1bWWLhca4gOgkSSkaJVyXGXx1XlvQ==@kvack.org
X-Gm-Message-State: AB4q+uGQwaVDo093FNg93tfrrJNo9+FAOw81Fj+b85Xk3km/h+Lt3/AE
	bz+qXmDPoTSL3hk0JOXs3UyGaoA/uiptZ6KXt1hjmdnMCzZCaBWHP9gK
X-Gm-Gg: AZFdTZfepc35f7ujbVbD6/vp2VGPX9DDOGt90ymELokmBSDGn7+gMlmIeuoTyKIB+Dt
	lX0CKulkqFavQ1Ip2n++J+hF8zkSDJlD3ovprcLm90Jlti/VB2ZvU7JUplqvzbym4g2Ejcavu42
	YY/lWlJLamt7MZZTUy4nVvxV85YBETM8X9BKX3TOTW5ZhrqFS7Sm5jlTKTKoi8ZhHgPAZ7+0qJX
	wsnVJPcDSioKN2oIWluvmDq1e99MLIVUVAW/IhQlQhbiu4u6tAPdzj1fT8TIAzwd5SoztVzZdH9
	yJLOxD3/IA5oSh74O9ekFJYruYiUn8L7IHeRrDhvXyWwaPjMg8meuyG1KB7Y4rQmt9tbqdgIz3g
	O5d4sPQ7zqpFZr6fdR5ZdE3fKIHUd8V5NXOwOr92jJb1sKegT6v9tDDJEf083POz+LUuMowpifH
	aRDr/ECf08vzmR7SBI47UsTK8Eu39yfxkwcNZ7c36D9zuSZBwIVLmh3J85OSmjYov9EzFEvfVpC
	iUPJyBFLXALZGvgn7YLIm973PraFX2Eb9jUnUGXpvNeZ0Jtt3GQ0MJrt0H3eXQVpmoihs3uSlMd
	qwZ/4bRaddyQ1Tht41aOTq89XpISbMMl1LccazcMiU+9UnhcU9S6G27+xKY6c2M=
X-Received: by 2002:a05:7300:4307:b0:38a:c0ac:7432 with SMTP id 5a478bee46e88-38ac0ac7606mr2668163eec.19.1797835388095;
        Sun, 20 Dec 2026 22:43:08 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:07 -0800 (PST)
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
Subject: [PATCH v8 09/10] crypto: acomp - Add API to get a compression algorithm's batch-size
Date: Sun, 20 Dec 2026 22:42:37 -0800
Message-Id: <20261221064238.7333-10-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5113840005
X-Rspam-User:
X-Stat-Signature: 9966jqjkq8yn7neaa4kpumsspssphuiz
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797835389-866733
X-HE-Meta: U2FsdGVkX1829QEmbnQoYFk5uxwyxpXOY3I+t+750BBx4e9KyOGzafRaSQvnJkM+AJDRJMhlGeQsBqFNpnXSIK/zTl9VZz9w2dqWJ3DTt+LqDMBHfYqM+Z210sBPDwB7El7x8xFXkSvw51s9Zw44mh+EQl0uMRadraqshs85vks7PAAqETKmEMPrwWaQ+0rGc9rZRHsTDBW9nC96V0XOm3i6DAfietfNu7dnWFUADAX9HsYJf+bct4NVscFY16u/eZ49RCmiqp/DufMCeAk8KGeZGT+XDO3bRoktCMGNV9OXOTF4+JE/Ve0O+iWxoE9pOEiOedmibCEweQW2zCLpvWQZrAUgBkVDkpew6m1PEYDusSN3IEiKr+eWnZtSuNyBUT9WPKSGMKIm6rnEWZfkrNvT41uSm39BbbhMzw90ZzY9IXuW0nNoGDiooAWz4b9+2prWNxKGeZUzR1gkEpjAc+EhNDlaDEYCH6Xzoo7BITO8G/8JhXM6SDKgaYReyLhq979G0cEEMt/Zs7QMi7RPnc9vobYebgwyoMQNnExowbKF2LPMrHkHnmbpS4BfdjoCG0vtut5JZfLQp70Roz8Ome8RJ0ZHr+nuMAc5vfyET+DGwa9Z+3ddII3IX+KfB8/g+e7ByaTf+wO5mmQy11Nv/z/e8LxyAMoAibJhwOciXny76Jcf/UZECU+tH1WwaJfjDDDHGLyuI9uRW32BQlutNtLp4hDbD+GXf+AygaD9nK3Dc+SEBiiEtTgSsbpFgbZlqJ/CyN9T4Cucw0vFfUEQ5ddf5N1JiovXVq76MCRkvmnmWzjL1hbMJgStsIinSIid90kUrZiwydaftnApX5LSff9TlblhX0sFERYJ78RqV+4beXSrwvuM1jA+pLvYVBkOonnRmEeMvbS6sSs8MRkN8gIpaQw5ihpObByHFwrwTQBkID0PFoCRL5PX7BFSCxUqp/HB/7gfalhlx+CeQvR
 V345z9lV
 8wR0eIqIsAbKbOMVTY1ZWTEMG5p69udyaHFk8WsBkIMyaasJ5Hr/W8Y3Y0l1NUiXBwWHKhhG0uagKPUSms09sBxqzLfLChtF7GLMV2JegZFlLXJVrEO3pZvRvi6dg/dwhgkwzUWTXGfuO65QXV5aWtkMaLFpEBpcLR/5y5sU18SrL7W0OkzLMm8lLZ5E3PVDcYWfLg9qRA799VgZiUq+TreBm7Zp+dFzh6l9tgm9J7SvPrmDW5aPfnpPJrGkaYXnRrj78T9VFkGQ9ksLJ7u1d9RqU07d9j8dOKJvOgbkjxmdqj73qtYfnM2y1u0jM6b/yXx7i9oYqHSd9VOF6YpYVVnbdpIXwsFPOcvXQ801SNYqaXpao+DNfoPfV1SpAyxBGBeRfv9z7QfR6XMA5k+wXDhz7mJeZEyiQQ4S7AGYgeH/bRa9+WnrUJPm2nvHTP+Etq26hBayN+ZHOy7fC13Jbtww9dQGDpxQoBEWDPUT9X6gx9Un25mVMuoiKu8EMqM0RvLttLL7Ui5rkQQcd0pI1iT7P6Wfs51aAxLhEBXdi95bpm59u31FDanHaAO5yzlPvXe0kg35UDi+siYiHQRFCA2f81QmQOnVp4zdNj96A9CbJFsnIr/VzTUrD8aMdd3OB6U8BrjPlWeuEvty1j30WSvjaaA==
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


