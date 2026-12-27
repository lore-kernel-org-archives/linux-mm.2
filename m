Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE0BD606A31F
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4GD1qSA
Received: by kanga.kvack.org (Postfix)
	id D0F8A6B05D0; Sun, 27 Dec 2026 06:22:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CC19D6B05D2; Sun, 27 Dec 2026 06:22:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B61AF6B05D3; Sun, 27 Dec 2026 06:22:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4617C6B05D0
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:22:58 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B7CBAA7F9A
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:52 +0000 (UTC)
X-FDA: 85589525784.25.F027546
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	by imf05.hostedemail.com (Postfix) with ESMTP id DD5FB100005
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:50 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=a4GD1qSA;
	spf=pass (imf05.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.181 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798370571;
	b=cr0qC8aB/Om8+x/Drxgb3Mf6ZE0sT6KwX//SZwYtxVmaMtLZgl0qDD/n4jYr6h9BvkE3xG
	gNcrB9ruEUhnrabrSAQksGQxmyKWEtj1G/fRnfzehxzOBN1e3GM13uv/2aLU+T5dpjehGp
	Lv6p9v2wdEnUfPQEijifEv2cn/u0RQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370571;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4lJUqrwd7pNpV/q+ZMr2+rIN+oapA4TcgyBEEIVMAb4=;
	b=Nmmv29qegokuV6Mhh5UkUUeaUluKq6VfqjwaB/VXB3lNx6Ng87Y6VtlcG4xkhhESsOFtyy
	q3ouYBBuYLm8x9SfvRRfuWvhI598WjBbd8IHM4les/CAprJIynucd0mUt7NPOhIfH9dzjI
	c/0ODa0JwWJIH6To/g6bwUTIGhJ1nHc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=a4GD1qSA;
	spf=pass (imf05.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.181 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38adaf3b69aso4744931eec.0
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370570; x=1798975370; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lJUqrwd7pNpV/q+ZMr2+rIN+oapA4TcgyBEEIVMAb4=;
        b=a4GD1qSAqHWtzmkN7iJXpxdcNsTwxGSrtsWYC3WYvfkaIVvlVWZ329gPieIgsst504
         Mgcd4QCszJJ8FBCChR6WxGE/F2L4olYh9TtS4nVjQCqp7nnx83qzikGkkvnTEmVijih3
         1RLhfH6g+3LCh9frkcx2rQu/Kw3gPpPPciARvZQvVKhlC7oyK9tSVi8ot6VGQEiufie5
         sc76noT9E5fnlKvIEUpqSz9n4DuU2uSYzY8RmMJ7cubDOrBUNy4vPStIWuQ8WoDHoc9V
         yziYKMQrH+Tfhq9FtPLA1AUZfnhQKiDwMZ4TtDPs2uoQDBuGv3Qk64NEEn29oVLLm8Ap
         zKQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370570; x=1798975370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lJUqrwd7pNpV/q+ZMr2+rIN+oapA4TcgyBEEIVMAb4=;
        b=Mx9kSRzCXDi7iqkvR7T1dn4qvx0mffkelo4VJsbbKn6TMKtxv2Cla1DT2CYuWX4iIc
         V/2mtkVOnR6x8QyLxV3zOTwtmWZ38PF/pn6fxBKoGDq5OhzJdotIblb0p0K4RurOrouP
         CXbOkeFMQBIc4c+HoJw5xk//T0u+e7Pi7rZgP8C6wo96vGzsnddnueHzUq/u1qNS1WHM
         QouXCbOCR6QR5/XIYrnCU6GRwqeOaLfhOHE1Jtg/Jp883lHfi1GetbjcHP6LTd2w9ot3
         ptHUSzJcxva+Tn2E3NhOw67jT6pMY1MCUp6TKZL924h/RZtCIN96VYVfQUaV+oovt/ly
         +D3Q==
X-Forwarded-Encrypted: i=1; AL+hErGhUrwn1L5tQS3qjGjv+ZNen51hRuGFrLD+3WBB8+d++tjQIlz56XUG69zS4YXmmKhglgkkA0t33A==@kvack.org
X-Gm-Message-State: AB4q+uEluIWCmM49G/a1R89HRYfav/IlSP/Du9Oz8fPQ/6L8ENRP2Kuy
	fm5WtbwFdNAHV/D+7nWYZhYYgF1VFgIgWdKkBcruilpJMDeJagljQW5O
X-Gm-Gg: AZFdTZdqhf0S5Lu1A0Jwm41qSxJ+MH236bxD4aWBuEEQZSMQneXChk66o85USq7KWAq
	fNa8BunXxU+W+kXAwTlm7v7HMv6fh1h1BYxuuSA+cDJ1ZCzG6uF7NDKIG/kdtd3ufsB5lMijcML
	dpkorTHQO/rEdrQRRGZNOwYCtfjcGspDG/ZN6iLcBymLep5yqb6sv7EeBEYAaU+q2SoemRykm88
	1JKmDFrBLZm2odbKgsUJ+vCMk4x8A6GyseEia03ow1tYHK2NLGqTLCLO33EUFpAQhckv4JkjkEL
	I+G9GZWQ7aQoTcGIQ4yyKKoecmHo9+PsoUa0O4YQP0l3ST/q4QrI6D2K8NigggiqrDUviBL5uul
	zPA5vnHjDqN3iwXTCcgu9vbPbXm7k3yEfE6LYQ32iEDUe2LFB/lh2oJn+WasnWycatGhqp23LzQ
	7FsjXGRx6OlRxhmOSMgQ9CLmbeActRsKBux0JeA8r+QcL0r5v1RXGflKjbOmFXE2coTSc/Lzad4
	ZQ3SYSCDncTBQpwP2aRO02cdJeC+z6XU/MHxDB7RoBrZmF5+dF5Z59beonkg7w6sSq3olMcfofA
	N6UOwR3p5TIhJuIWNsCso73MllMPMxoKTRnoe2dbL6qkUGFAvb+Pts7MC7EQxfZ1KAn2E1cAIR4
	podUUfVn1
X-Received: by 2002:a05:7300:5b88:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38b182a9d4amr23274094eec.14.1798370569590;
        Sun, 27 Dec 2026 03:22:49 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:48 -0800 (PST)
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
Subject: [PATCH v9 07/10] crypto: acomp - Add bit to indicate segmentation support
Date: Sun, 27 Dec 2026 03:22:22 -0800
Message-Id: <20261227112225.32140-8-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: DD5FB100005
X-Rspamd-Server: rspam03
X-Stat-Signature: me4qz8wbpmsnfcyr9iky93guib7sttwd
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798370570-606239
X-HE-Meta: U2FsdGVkX1+Uq8yN4xKNxD3fmlL4qazMpF/jqd+FX7ewL8AIJ1xOhWtoSvgUoW+5TSM8EgLLCd42DJZDNQmM67BjFI6JGp5M9obRZM9lr0OONQOhr92Maep6eLEpkrRpjM96K0bpho6oLbwVAKugc3HIh/0YrAh2heyZaH99oB6QP6rdxhz57f9EIXb8B0tsVYdnMPM3LmbfKChvO+4KmkfU6dU4VREW504eVbKHTTCaxNW3dLhM0YUPyrtcZIrGEVC8BLJ6XR0YZC24WOulWsoUmQLUtKTv5dkIV93/bqYA4DFMe+BIOp6PeWOq1yvyZ2ujyAnMEeax7bjnAA1qcnc4ZTEL2XgDQpAROfwn0rg0JY3kSzUOsAkPRNILqSHK7tyzz/sCKU6IIkUS4aO6c6LtqMv3pZLVdrb1sT4ZhmhBvsdwQbdnqA/2LTVQCbM/csfdKnn/npxvrY353zDMznrvsCRubCXlhnZSl92khlvBRZG08wQ568v15nkra6GzzHJpDO2JZYnypNXH+FWE7AxOpkqj+lDOfamRQ3TX20E5zunsS8YECdU7svdMXop8pWnoQX60yxGzUvN1nXBjMu8S/7b1gHSSh27eqmmWKWOIXf42oS+pWcFcUIz4xWpOdJYIPJff3iqJm9XOMGZyO7dKapgAHup98UAIeaatVyc1pxwh9WXmBW5O4qY1x5lqr91HgGHEhUjyM5TDdBPhie7j3hI9f/VGt2IWgnRO/QVb93+lpwKLkgAiTK8ZzCMX3Fb1DZDF6WDgitKpvh6rFvMG8c98MnBa1zMAZI8+KdNKNkLkHTzolAiBevyjxJwNVo8wRwlvH9cOJWjnZxX/njtu8sFI32cm0h47tOJSKxOFnIvlaMxZSWbYf3eqVAJfzAevGttMvE4995CUDWAJ6RG5/sAIXo08g3aMzRZJTdeFOiD2nv8fE15KVnxTB+WBuO0wHjFr9YkxAJxFz+H
 oyfAgMAQ
 BaL+82T5Rfcr4eroguO8NtlO7Rs6+5422IcQkWMP5ak7e74sZ+W36LArCErue8XoK/cUy6F+R1hVPdzYqN0VE39g7NLb34aIuATEgP9JSFjLoLzEuHGtnNwdECQv4ACs9e8atO4nVGKCXoBU+J8g1GqlEneRObk/4aK7jdFWX+4o8zPKIFAZiCbEshW0+E8NY6OOREx0PBCNKwEwzGiga9unKJHC+BJm3KrqfB6Fmu7pwb4UE5qvPgkrnF5jMODTvPP3gf5wlUbmlCcvJQrJBKpd4qFR8rcZxhQyswfJFvAAfL3DvAQ1/Eyl4ZUq3qy4yxhhSbHMXQmKVm2GPJqQlEyqiss1kNxAQqPOqbqcGDAsFGyMys+6uh3+9fv05VCOjEETK3UbByNzAtrmIJ/yWnornXJh/+OwrbIo4f62XQP0S/qS4U9+x0lM1Qkeua6a3BbMv02KOuKicNwQZ+2cBPaw0D/r/mNB0YP4sXoV4wKqIWRektYl2Xtq76zVFaKbCETr+Zj9GRMoIxGxm1HfIxfggVpx4xcvf9jINyCZy5yrXS1VczJv8FYN5U26nsrx8lcCvdKLLIJKDZYXVRwmGsk34pzMKFP4Qe4zH2GQXGSIDnSO+lk2IdRXhbHfFAgpOy0/OZrwLnphMi0x/YbSCwlZsOGvHXdNrO3AmdnzyAFaXSQ7m47kXnZWWnV8bjmy19fUPG3k1MurjFNAdQaTmTWYFuA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch adds segmentation support for compression.

Add a bit to the crypto_alg flags to indicate support for segmentation.
Also add a helper for acomp to test whether a given tfm supports
segmentation.

Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/crypto/algapi.h             | 5 +++++
 include/crypto/internal/acompress.h | 5 +++++
 include/linux/crypto.h              | 3 +++
 3 files changed, 13 insertions(+)

diff --git a/include/crypto/algapi.h b/include/crypto/algapi.h
index 05deea9dac5e..7d406cfe5751 100644
--- a/include/crypto/algapi.h
+++ b/include/crypto/algapi.h
@@ -280,6 +280,11 @@ static inline bool crypto_tfm_req_virt(struct crypto_tfm *tfm)
 	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_REQ_VIRT;
 }
 
+static inline bool crypto_tfm_req_seg(struct crypto_tfm *tfm)
+{
+	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_REQ_SEG;
+}
+
 static inline u32 crypto_request_flags(struct crypto_async_request *req)
 {
 	return req->flags & ~CRYPTO_TFM_REQ_ON_STACK;
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index c50697b7052f..3020b670ce00 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -189,6 +189,11 @@ static inline bool crypto_acomp_req_virt(struct crypto_acomp *tfm)
 	return crypto_tfm_req_virt(&tfm->base);
 }
 
+static inline bool crypto_acomp_req_seg(struct crypto_acomp *tfm)
+{
+	return crypto_tfm_req_seg(&tfm->base);
+}
+
 void crypto_acomp_free_streams(struct crypto_acomp_streams *s);
 int crypto_acomp_alloc_streams(struct crypto_acomp_streams *s);
 
diff --git a/include/linux/crypto.h b/include/linux/crypto.h
index bfad00a1339c..f06441c8310d 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -138,6 +138,9 @@
 /* Set if the algorithm cannot have a fallback (e.g., phmac). */
 #define CRYPTO_ALG_NO_FALLBACK		0x00080000
 
+/* Set if the algorithm supports segmentation. */
+#define CRYPTO_ALG_REQ_SEG		0x00100000
+
 /* The high bits 0xff000000 are reserved for type-specific flags. */
 
 /*
-- 
2.39.5


