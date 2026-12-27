Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4EA48606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNM1Wdmj
Received: by kanga.kvack.org (Postfix)
	id F0AE66B05CA; Sun, 27 Dec 2026 06:22:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EBCA56B05CC; Sun, 27 Dec 2026 06:22:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D83466B05CD; Sun, 27 Dec 2026 06:22:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B57206B05CA
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:22:51 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 29C63A7F9A
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:51 +0000 (UTC)
X-FDA: 85589525742.18.E173AA4
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	by imf13.hostedemail.com (Postfix) with ESMTP id 42AFA20008
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:49 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rNM1Wdmj;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798370569;
	b=qRWXH7aMaGOWt+7SykeBOp8ulYO6g+JgUxN1i6OmrwH2gRZjKR4Lorhk/9uiHYGqjTinTP
	qW7Jf87GPTJa54EX3VMyrmIY7/7ol8YowFV9XfCOxDgcC9vnc/UO0YL5ilJFRan7jix7mY
	kp3bGyqBnXp0+Wd/2vlBhTh7S1Uy2eQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370569;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DjHmhgXgOjflucHdvFAzlKcyxlNXG1VNAEy1RG8HHCQ=;
	b=JVScQSpt43f9X1F4F9hJZJYwmJz+NAiwYQ6p3Spi316BA23COqyUKtnsiKDuoGN8pA2RrR
	STixuJuO4q7ttE4pRQGUKmLnaixgFCtPI8pyQgmJkzI9eV6gZHVYUSmsXZUZsN8w4xfM9M
	5+FPt+WjGbPtHYErbf5CIeYBj90Z3ds=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rNM1Wdmj;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a456f1491so189450eec.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370568; x=1798975368; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DjHmhgXgOjflucHdvFAzlKcyxlNXG1VNAEy1RG8HHCQ=;
        b=rNM1WdmjRHr8qQ87bNLzeeYPpu7Gor9bO2lqDI6W+kXeQ6BqqFdvAErqznAamZ5SCL
         166LikVWtMyoO1UJCmrG2wWPi45TfqaMgiwQah5HJs2e876vXUIgkgSudyrbJEKtJqzu
         VzVF598JbHdLaJ6H++O4Tlp649qBVsgw4HFtF4YQ9T7A1VIQ/nGdhZP1S2v2ZC+KHN8D
         w9Ok4GWwtJDw3a46YWV+WAoLvKWG3Qrr/bCwYlnI8+JUMeenpkpySX15N/W5ZkC5vdYp
         1R77Z9eqY0fHsEHMzF2BQsoofjkvDvHaBhVj6OeiuJYXgWCCzu679S9HKOJUjwCcBLfE
         TsGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370568; x=1798975368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DjHmhgXgOjflucHdvFAzlKcyxlNXG1VNAEy1RG8HHCQ=;
        b=fH4nTw7gqjToPRIiUo3aDNxMZdPbUr0qKWyoDufLq3a+++gWMYxKZgHj7BCOIycD36
         7YEqN3SafgIo2ym/upZfQz+p2ALIwjPwY1VDK8YZ8csEzU6eiPRtjMznDRdKP5gPdMco
         YlQoc3Mgt8dzl9HjwYizigci8+KZoETssE5eIYsttauVuIuVw7Tv5B+9YeQjdrxD+SU+
         MR8qgbhNNDw2dxNLo3BVioZsY/T1vycRNg7UEC6WBK7dBGU+h5JrvOcngXnlB4traT4n
         5n+Ky/2X8SSHpBysQdiRMBTo2Gb7rC3+WbJ/WD2PsADtnNfbM033YwwDM/xCDEqV0bqN
         UPag==
X-Forwarded-Encrypted: i=1; AL+hErGMDAXGSUdRHxG4rpsgGiYoqFllZCm8oaSLs3jP7GGM3jXrcsd+IGDDc9nWYeFcDnJEUAaYLMd4yQ==@kvack.org
X-Gm-Message-State: AB4q+uE0UqLaleUge7gt9/LtA0ZHOikoUxNHfd3wLSDE6prd0CwOHccS
	R5eyrLYbelsrmQe6QFRHhQH8rR9URhUxSY9UsabU3Iz1g6Vf+gyarzTA
X-Gm-Gg: AZFdTZc+GhIORNv/1FeqfPrOpXPLNW8BZSBfmcWJZbgTTU+DR4pxTIEPcUG3dyeWN/5
	KPBZV+2zXBZYOPk3jFP44VYDsbkxH3/cXwru+8W11Y7Q/beGa4ciJEp+H0ZyiiI1XBcYDcIZ4Zn
	Ys7SkCGAxkFucw6zAV63EnOqPs4JinVldJWfNNDKXO8snRjJWZF7+p/QOsQSsJxmvSgjGjAZcHg
	Ap3zFcDP9LEdINKC4R+3GPVxXG11zqkJROmUsP1UKM++19sepgCwlsQIFZUQ8Plx6ywGvzhy5hR
	VM1YKd2E3kTUM19cJQx0s4/0qM/GPS8oElgZv1/JnNAL3EW5U19/LTcGulYjIj1X90AvbH4Y53W
	BtiSNvdxsGFfO8dJ+crcHJ+11/H1hNvMGNsuhPFHEhik2tVgnL0LJ/cdw42Dp2m4Ekw5Ubz/SHD
	ZahuKaPYPWSziL/G2JCO2DxIzlPzIaYA0rLfgI5VhZRgy3+J99tyqODL34JdYOfE/IrCfWUxyGP
	1NWf+BLvEAWq14rMDgL4NDw19GMebtARmXBD782+z7L/2o/p+8onQmD7WVNnOHt9J4psJP3AWXQ
	ftQ2qMZAKj9QEv27Tx+MlieuaE5hzTJtZubSbawfS4RgXphWMPC+bfea58YGOxI=
X-Received: by 2002:a05:7300:546:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38b27827efemr25537136eec.28.1798370567807;
        Sun, 27 Dec 2026 03:22:47 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:46 -0800 (PST)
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
Subject: [PATCH v9 06/10] crypto: acomp - Define a unit_size in struct acomp_req to enable batching mm: zswap: Set the unit size for zswap's compression request to PAGE_SIZE
Date: Sun, 27 Dec 2026 03:22:21 -0800
Message-Id: <20261227112225.32140-7-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: epbyuot15izegxo68fwjrx6oemh7py9t
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 42AFA20008
X-HE-Tag: 1798370569-443230
X-HE-Meta: U2FsdGVkX19IIn+YOcg1oce1haEWvzipEvzchPq8Z8ybgan9xsx0zX7/ZgU9A/8IP4+cwm9KKeBi8/t4Sn9JajFY0Dmg7jBCZxw2b/8QSPXcDof5pt7NDyPCm5LKUlO3gYlEm0bzGR1kMD7tCQNU48/XrTEwhnUUsFkqPJWuWeLm1wVo+rPGOjc2RgBsoDxU9O9C2gjt9XlPKuN5Za2ZrtTGLBjr27Eg+y/t5tG8Plf065FMpcdbD48m2pJ9e22/vnBFXTrbBCxd1ABwSu+9w59iHm1jNowPiACJWrqZZqMM7bXcDthQOTPUdfzGHx+gD1FlSBW9Q/d2TCSOClcM1osuyPBI89nnqP4wB8z78sj/MP0Y5d65PgaBCUB4dlZftct19psOgaH6JLb37tbsMOSHmeBcxTsOHz6qHHdBIUiv2Dh0fjunLYFH8U37Z97RriVefd7SHfAace3VQAttXouL4Y2DaXlRxhsElsSKnOaqAlZR2nhY8KjU9dtkzwfyPJrWJVaeySzcPT/UsYTla2E2PB1fGAPhzz/3Wv36uoMTyP8RcJj5WATro8B8AmMo5UP/Q+sOZK1397aW/XuoLs0SSFYlFY9zdsq/C2HtvNZBLcMlmQaiR+zLg8gMNERLcj8zB2EQLXyvZfJCSKkigwK1BJkKGfpBgAMZdNyqAjVGOpVNgF6AaD1nKsJkykdhEfWOcxnFhiJkCe/sps3i5wgE8NOv6rWn/a1AMmxAxR72zc8877HRXTeXcIdupdpntAhoIvymY+Fz8RcSfe2GfbjN7S4GlyYS+l2J85gyJv115xYT73fTNplVavHgUqO3MBHyiCVt6QqJ7A58e/Mj3UPhnveJw/72nnunFU2Td44FyhlXdN2W7Q16sNkBsdDtntabadVzdApLWuWd6E15cIASFaKYmkh/8ThAOWvoAzm4R2iwadMYQhXr0+fyGS4WsPwhUty9GYe6A+xjoC9
 2wayt+H+
 qIiDLiPK6lUnAXZpFJFsLUsGqkTimwC1yizw1Me4eHHmckdebuszhgbC7g5zhMq1JMqvIzLR8E8nJNn1lttYrW+A9lnWhJEDX+uSjH/QyzDtCy+vf8s+ZeoioPSGRKBhwowz/dhQ5tMASImvHoOJDUtRdZKCxkICmi7PtPJU3noiGLEzAkakKl2m7NSW5nM4g1nN9+wljr/5uKJC1cdQJdjUm5Eqg64X8GhoqzXaClcPt9og+DESBDZ9aN0Wh5tRroVP/66IpFG4WV5EZFPhbTDPEXlyyCDtQpumRjz6CV/B4u/h+v3d/ximBEP0EKuSVCeQ35WnrGlffyL0h2h1WpZzyko3P7HruWY/FEYqDkU2ySwibwYPgOq34PzsHtxBG9nZ0uc0XDhC2USzGjBEK9Vb4Ibkjh1LWFje4GGY1zz7wcGGummb2TfV8svF1dJx7q6u5805AkKXIndUiI5Xp3J6tYuSwqOJAQP1fmm84BFOfigkt4s5T/rJmp2q2ZVtSqGmnz4HgMKWpl2ziM3Jd0dcjewwaF/6aR8don4VKgss9OOE7Z1aun42QfWpLyjxT+cN8HNip3aWXoN49AlCbk1PKRr8sL6193pv31xA2AtOUPVqg1Gb4XqVRx3rZzDzacUwqFleu/D1vH8tQK/YdrdDD6ihm0gDNSo51J6ybdmJBMEHPYrsBkCeyucVTpOPVUAzpPxwRyiHq5/M4CnXF0HJVSB6yUiljBoB1R4jS5gF72QBcd8wQqvZ+kGELD5BRj2r2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We add a new @unit_size data member to struct acomp_req along with a
helper function acomp_request_set_unit_size() for kernel modules to set
the unit size to use while breaking down the request's src/dst
scatterlists.

An acomp_alg can implement compress batching by using the
@req->unit_size to break down the SG lists passed in via @req->dst to
submit individual @req->slen/@req->unit_size compress jobs for batch
compression.

The folio's pages for the compress batch can be retrieved from the
@req->src scatterlist by using a struct sg_page_iter after determining
the number of pages as @req->slen/@req->unit_size.

Please note that acomp_request_set_callback() sets the @req->unit_size
to 0.

As per Sashiko's suggestion, acomp_fbreq_on_stack_init() copies over the
unit_size from @old to @req, so as to match the behavior of
acomp_request_clone().

In zswap_acomp_req_init(), the unit size for zswap's compression request
is set to PAGE_SIZE after the call to zswap_set_acomp_req_callback(),
which initializes the unit size to 0. The req's unit size is left
unchanged at 0 for the zswap async decompression request since
crypto_acomp does not support decompression batching yet.

Suggested-by: Herbert Xu <herbert@gondor.apana.org.au>
Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/crypto/acompress.h          | 49 +++++++++++++++++++++++++++++
 include/crypto/internal/acompress.h |  1 +
 mm/zswap.c                          | 16 ++++++++--
 3 files changed, 63 insertions(+), 3 deletions(-)

diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
index 5d5358dfab73..6462fc46f4ec 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -79,6 +79,7 @@ struct acomp_req_chain {
  * @dvirt:	Destination virtual address
  * @slen:	Size of the input buffer
  * @dlen:	Size of the output buffer and number of bytes produced
+ * @unit_size:	Unit size for the request for use in batching
  * @chain:	Private API code data, do not use
  * @__ctx:	Start of private context data
  */
@@ -94,6 +95,7 @@ struct acomp_req {
 	};
 	unsigned int slen;
 	unsigned int dlen;
+	unsigned int unit_size;
 
 	struct acomp_req_chain chain;
 
@@ -329,9 +331,56 @@ static inline void acomp_request_set_callback(struct acomp_req *req,
 {
 	flgs &= ~CRYPTO_ACOMP_REQ_PRIVATE;
 	flgs |= req->base.flags & CRYPTO_ACOMP_REQ_PRIVATE;
+	req->unit_size = 0;
 	crypto_request_set_callback(&req->base, flgs, cmpl, data);
 }
 
+/**
+ * acomp_request_set_unit_size() -- Sets the unit size for the request.
+ *
+ * This is a helper function that enables batching for zswap, IPComp, etc.
+ * It allows multiple independent compression (or decompression) operations to
+ * be submitted in a single request's SG lists, where each SG list ("segment")
+ * is processed independently. The unit size helps derive segments from a
+ * single request. crypto_acomp does not expect the segments to be related in
+ * any way.
+ *
+ * Example usage model:
+ *
+ * A module such as zswap that's configured to use a batching compressor, can
+ * accomplish batch compression of "nr_pages" with crypto_acomp by creating an
+ * output SG table for the batch, initialized to contain "nr_pages" SG
+ * lists. Each scatterlist is mapped to the nth destination buffer for the
+ * batch. Depending on whether the @req is used for batch compress/decompress,
+ * zswap must set the @req's source/destination length to be
+ * "nr_pages * @req->unit_size" respectively.
+ *
+ * An acomp_alg can implement batch compression by using the @req->unit_size
+ * to break down the SG lists passed in via @req->dst to submit individual
+ * "@req->slen/@req->unit_size" compress jobs to be processed as a batch.
+ *
+ * Similarly, zswap can implement batch decompression by passing an
+ * SG table with "nr_pages" SG lists via @req->src to process
+ * "@req->dlen/@req->unit_size" decompress jobs as a batch.
+ *
+ * This API must be called after acomp_request_set_callback(),
+ * which sets @req->unit_size to 0. This makes it easy for users of
+ * crypto_acomp to rely on a default of not opting in to batching.
+ * Users such as zswap opt in to batching by defining @req->unit_size
+ * to a non-zero value for use by acomp_algs supporting batching.
+ *
+ * @du would be PAGE_SIZE for zswap, it could be the MTU for IPsec.
+ *
+ * @req:	asynchronous compress/decompress request
+ * @du:		data unit size of the input/output buffer scatterlist.
+ */
+static inline void acomp_request_set_unit_size(struct acomp_req *req,
+					       unsigned int du)
+{
+	req->unit_size = du;
+}
+
+
 /**
  * acomp_request_set_params() -- Sets request parameters
  *
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 9cd37df32dc4..c50697b7052f 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -233,6 +233,7 @@ static inline struct acomp_req *acomp_fbreq_on_stack_init(
 	crypto_stack_request_init(&req->base,
 				  crypto_acomp_tfm(crypto_acomp_fb(tfm)));
 	acomp_request_set_callback(req, acomp_request_flags(old), NULL, NULL);
+	req->unit_size = old->unit_size;
 	req->base.flags &= ~CRYPTO_ACOMP_REQ_PRIVATE;
 	req->base.flags |= old->base.flags & CRYPTO_ACOMP_REQ_PRIVATE;
 	req->src = old->src;
diff --git a/mm/zswap.c b/mm/zswap.c
index 98a2a6a52d11..430fb201c46b 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -839,7 +839,8 @@ static void zswap_set_acomp_req_callback(struct acomp_req *req,
 }
 
 static int zswap_acomp_req_init(struct zswap_acomp_req *areq,
-				struct crypto_acomp *acomp)
+				struct crypto_acomp *acomp,
+				bool comp_req)
 {
 	/* acomp_request_alloc() returns NULL in case of an error. */
 	areq->req = acomp_request_alloc(acomp);
@@ -849,6 +850,15 @@ static int zswap_acomp_req_init(struct zswap_acomp_req *areq,
 	crypto_init_wait(&areq->wait);
 	zswap_set_acomp_req_callback(areq->req, &areq->wait);
 
+	/*
+	 * For compression requests, this should be called after
+	 * acomp_request_set_callback(), which initializes req->unit_size to 0.
+	 * Since crypto_acomp doesn't support batch decompression yet, leave the
+	 * req->unit_size as 0 for the async decompression request.
+	 */
+	if (comp_req)
+		acomp_request_set_unit_size(areq->req, PAGE_SIZE);
+
 	mutex_init(&areq->mutex);
 	return 0;
 }
@@ -884,13 +894,13 @@ static int zswap_cpu_comp_prepare(unsigned int cpu, struct hlist_node *node)
 		goto fail;
 	}
 
-	ret = zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->acomp);
+	ret = zswap_acomp_req_init(&acomp_ctx->comp.areq, acomp_ctx->acomp, true);
 	if (ret)
 		goto req_fail;
 
 	/* Skip the per-CPU request when decompression can use the stack. */
 	if (acomp_is_async(acomp_ctx->acomp)) {
-		ret = zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp);
+		ret = zswap_acomp_req_init(&acomp_ctx->decomp, acomp_ctx->acomp, false);
 		if (ret)
 			goto req_fail;
 	}
-- 
2.39.5


