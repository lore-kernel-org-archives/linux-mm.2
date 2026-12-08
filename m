Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B35AF606A680
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jN7ADPQV
Received: by kanga.kvack.org (Postfix)
	id A68B26B05B9; Tue,  8 Dec 2026 01:37:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A19916B05BB; Tue,  8 Dec 2026 01:37:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 92E6B6B05BC; Tue,  8 Dec 2026 01:37:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 4DCDE6B05B9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:37:24 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CB9A4C0BAA
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:23 +0000 (UTC)
X-FDA: 85519859166.29.916F7DC
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0CE4080011
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:21 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jN7ADPQV;
	spf=pass (imf02.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796711842;
	b=S1D70wA151dcEF0V9yUfa2ZMWOmQYLHguScIbYipgOBMYAH9L9nbDO4BdG1wCIk881zW14
	+AsBBmKWP9Ct0HgjEEIf90ou0S7DgHGnf1bijyZtPZPTWA7YyGHLmS6WGRrgwfnVK7LRah
	7ZDd3vJwJd4cvDMvopk1NygGVo0hSi4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711842;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v+ywejj4cj87PiFiBNf8Qv6H+WvPB653T4HWDJa+qjw=;
	b=7TWaLUf7noTUtfmSq/eCXPA1wVGNbE/UtRz3igaxpoEFqeu0CYMfRKkB1ftHj5cc5g56Nc
	K0f6eC8n9Osu3Ozv55boSV9JSg+Ov/NwCpVuPBEJXI0spOEQc57iDoPyQW4fmBPbuuaYvn
	d15MZ3wmu2DCnpoelQq33zyprKmWN5A=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jN7ADPQV;
	spf=pass (imf02.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386d1859e1cso571031eec.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711841; x=1797316641; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+ywejj4cj87PiFiBNf8Qv6H+WvPB653T4HWDJa+qjw=;
        b=jN7ADPQVHlC8JOSz8paN5h8tugJugHWniw0XgpoFLj2qj2MrY5unNKAhTfyJK0kRvC
         QamGYhAfoK8AzB+HGYKKkN6XPIVFpN9/W8FA/lrV9xiSMZzrxkV87zIl7ribkRo8RYku
         G0esA8NcSWjZgvbsGsKgaJmMScAljxJo0r7YELSi67oRmI8do6+wj1x3KhO1M3k67+QP
         JLVzuKXp2leVo6kV6dDxcAILQ9eBGgSt9Ew3h3kvBD+k4c1BL9pl+ynjuxbKYEqfti5x
         W+cT6aeu1YC2n/YSYrl6gg7amaZ/Q892Vk+0K2ZMWy/n4424bphckiNyUrsdKFgrBRkS
         ioZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711841; x=1797316641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+ywejj4cj87PiFiBNf8Qv6H+WvPB653T4HWDJa+qjw=;
        b=lpE2SpkZjhzdsGo7T9/kPaUySHd3OdVyoE65UVUzJp0zqnZsmNW6LjOvR9iqL0enQ2
         2PmBUEPqi/KykWqQkaf7sJzBAbDye1Pn5/+yIGLozyaM7gt7a8fu+LRtvR23pzb2AmBQ
         vQb2zPjIYqK1iLjtRdd821t0/q/NE7J9rxsJBMkBBAO0kir9H8YNX1pSgf0zbWNQ93pu
         FS/ciyO48bWxCEL/Wc8b1hdZblpmRGk5npFULiK5Tivagri5tdXjEoZqTOR8xAcUfN/u
         CpOa6gxOS08nXc93Kwq1v12sZCPNFaN0ApvhDic3DshVuK4o749b6yfeyHHfjkvNmrOJ
         M37A==
X-Forwarded-Encrypted: i=1; AL+hErHX41luilRr0xNgfT1pNpQdaJgVXGR1x2zgC5L57iktaOJJaqxjWKAT2o/xgKdu3GiUiDyrUxMH2g==@kvack.org
X-Gm-Message-State: APuU4Z8fVCQGYeiXvc/j3Fdh8egu/YCmP+aySRk/HGxRH5qKkICVWH10
	qblgupVPfBT4B2nOIBBQrx8IdaXdfFUK9vkBJ5QT4ak4MM54Lg4TJ1S5
X-Gm-Gg: AZFdTZdLYZeBPcRjGT471QuvjCAtURj/CdOQ6seNzu7X4/NYpYMRLdYxALztY4LIZjx
	JFLfmX5jsNqmTTmKT4gDGA4LnM3GBbfVoudA9/vzyTXV00Mcf4TOKhpo++VuU8V38Zg88sQqF5K
	diCJqi62GGDU5RfwIwM582h4JYb3WtbZohUn0qA243AQrMvnYHBGeQhZci8IhY2oVwI3mW9/XdY
	SQQRyST3WTgJdcm26/kUQqEOSw8sll1cQDkafyl2DNQqDTFaOBoJDFFJUq1eQLxBQmRnwa+PrJT
	GwUtrhIEoTW18gsGa4cYCcBNl0AP57j7nn5o5G+ASYH80MsMUATWhlbPY1dYip3q2IdugBD747K
	kMDyO0gDtsZ0IpiaXAnNDb8vGhk2N/71XqoUqF6y+vSzkvCLS33zU6gZeKwmOBknJXD+dS2f8xL
	RtNostnV9jKbo+5da1j1lxfqY3nYZDZxeDbHsGfXysu8cBpyDJ6ed4+tNzXImd7hJeTWaWEcEKV
	Rz+Hf4EHG6oApVYxp6SymeEULGh6WIwSS4KBpfqkVFBnp2JkkZiA31uedBCNLl2ivSwI47P24PP
	SvBLNNwKIUmtYjHVeKHbXRczjQDGwZmcO0GGqEjbVg==
X-Received: by 2002:a05:693c:830d:b0:387:174a:3905 with SMTP id 5a478bee46e88-389abec49a8mr1723998eec.9.1796711840843;
        Mon, 07 Dec 2026 22:37:20 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:20 -0800 (PST)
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
Subject: [PATCH v6 1/8] crypto: acomp - Define a unit_size in struct acomp_req to enable batching mm: zswap: Set the unit size for zswap to PAGE_SIZE
Date: Mon,  7 Dec 2026 22:37:07 -0800
Message-Id: <20261208063714.20814-2-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0CE4080011
X-Rspam-User:
X-Stat-Signature: 48dqaaiycxnmk4fju5axbcew5ygmak4a
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796711841-294248
X-HE-Meta: U2FsdGVkX1/DIW5VyGPm5IHh2520S3Kn3kzT5XL8+huwgoA5dKA01M+iPf1thRnere8QtK/Ej82QRhNa9KxuCNcXTb0k+q/kQz05VPuIk43Q1azWqIv7fIAckBWwuVV02iBrbVK5BUv3z9ueZEDdKe+rYIhAzxVG72ncjruoqfGELI7KxqBysh2TVWl/J+GA0fJBa6Vk7BNULiV7sPpbuUWfwgz+zQf1ESHCAYBG1L0dXRGF0zH6A7jyx1lDIkbNCmBlfyJiwlW4B+fdTeIQhkc9J0mEiktMGtjFSNgTlYvGyXj1STvSz/gYOMz13zsachuQWcYAwd4sGs2yyfy0ZqnvP313lMxk8rw2TbWTkEK/97Pn6mMREV03THd9qnxReL7QFX4z2VzNlXe/UFH8amgso4aPx7bZ4dfX++vs12lZGCUscZs72NNCaK3l+OZzsMxGK8IqJlN9ywnK5tBwg0KpEZlCz6Fc5NywVHebBZDIoPkvB6yW6zdVtFdNAWwhyKSKYhZYGXpmaDmk7ClBcth5YWVJDIjF4MjJrjPx5egwVnWEKEoSusUHEiyLkD+OGd/LzoDshfXwnMeZkklcInfAGWMs4NvM9lkgG984QGS+0R3EhgH7H+7kI6Y2QWJoevD1LCBvFMsrsoHeTDirKeDWzymcy6Q2CbHiZaKzUYZYI4defzoN1A9jpPCDSy2jNxFJDi2XPI2RqF4tRzc3hzMefnBaXjpU4RvDapemXTEZ9ireQrkp36E3oEFhr8S7n//qZhkJ9d69z2947HYefJBsCpJ5+el/KUJqBmlVYkP7GGX8cyU9WKT7yVDR0YanUuiG4kKlGYIM2NbsFrnRaXB+7mqNc19xNrEkyeF8TceBhxwMR79G991QsTbz1tXQ4Z174J/z+5tLIg9rBD6y0rBAuTLiOD7wXtINyAXzy2J47VIHHkPW0L12O6b+dN59bVyGZrS8Li55rcCNUWi
 wmU2pY/t
 eEYMWwY9XbxmMTyGzTxhtMN1IfPXX4+L61L9b4fxE8IfOYc5Mn90X1+6cbWTwmz2r4AqqsXG8/fW6PRXdQVRMW/1CX1yzlrkiz8DcpHLwpM9xM49/tRAav0DdlyBR+C+iz8mdJovzATcpZEfMC1X6HZ7lZlSBPIsFrDZIOLNVT+D+M7IJ4A3MUtBi7lCzL67jngoi/st6AO46jSO7C6ofUhUM32yiz7JOny+Ebi0brTVdjn+ZNUoa181ITIZw7bGJmSz3q04ElvoOROOCTwKK9BjFYTFD6ghl6nQ0E/WgkpwB7sD8ps7ltVjLU3EuksJ17/TdGXVToVJo9kp4xBLHdqor9vfFs1cO/knujGkWNT6NV/P+aXOAObf00crrClCeqqQj+KPJ0bpzlQ8CKfJfUIADa285nI40qPKUja31kYLjUuiGSeANX7JkoYtqyaK68ulmSwGt3KrESMNKb6olU+dByuucGHAUgAo0SXjWN124NnuUHcQ85UODSguTfDZqQzX+jK1dvqAjXtFbMWDgsEs1JyT8wayptqYaVSiJa12gzFLN8cLeuFfiRg4yPXEE960Ukd92Gyen2OhP0P7dPGXkNN6t8u7zRpvecKsYkopeKfpBgdF0Ci/QAIR/n90n41OUv8dsIhxNcHgi2KGgNKqZGws2ZAx2UYFKBS/YCy3uLLoo9xFlEgizNmdywRUYCrwI4usfgLJp+qbA8+vnum3w2bSVwzJICRdOJh0XNMgy1EhWV5ifyBhev5NDd2t8JLNS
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

An acomp_alg can implement batching by using the @req->unit_size to
break down the SG lists passed in via @req->dst and/or @req->src, to
submit individual @req->slen/@req->unit_size compress jobs or
@req->dlen/@req->unit_size decompress jobs, for batch compression and
batch decompression respectively.

In case of batch compression, the folio's pages for the batch can be
retrieved from the @req->src scatterlist by using a struct sg_page_iter
after determining the number of pages as @req->slen/@req->unit_size.

Please note that acomp_request_set_callback() sets the @req->unit_size
to 0.

In zswap_acomp_req_init(), after the call to
zswap_set_acomp_req_callback(), we set the unit size for zswap to
PAGE_SIZE.

      acomp_request_set_unit_size(areq->req, PAGE_SIZE);

Suggested-by: Herbert Xu <herbert@gondor.apana.org.au>
Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/crypto/acompress.h | 49 ++++++++++++++++++++++++++++++++++++++
 mm/zswap.c                 |  6 +++++
 2 files changed, 55 insertions(+)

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
diff --git a/mm/zswap.c b/mm/zswap.c
index 811e240d71c8..1def7fdcd800 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -829,6 +829,12 @@ static int zswap_acomp_req_init(struct zswap_acomp_req *areq,
 	crypto_init_wait(&areq->wait);
 	zswap_set_acomp_req_callback(areq->req, &areq->wait);
 
+	/*
+	 * This should be called after acomp_request_set_callback(),
+	 * which initializes req->unit_size to 0.
+	 */
+	acomp_request_set_unit_size(areq->req, PAGE_SIZE);
+
 	mutex_init(&areq->mutex);
 	return 0;
 }
-- 
2.39.5


