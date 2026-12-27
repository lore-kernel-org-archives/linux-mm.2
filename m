Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CAE4F606A31F
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awr7zVna
Received: by kanga.kvack.org (Postfix)
	id 596776B05CC; Sun, 27 Dec 2026 06:22:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 56E726B05CE; Sun, 27 Dec 2026 06:22:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40E526B05CF; Sun, 27 Dec 2026 06:22:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1C3AB6B05CC
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:22:55 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 72D56160400
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:54 +0000 (UTC)
X-FDA: 85589525868.22.8945546
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	by imf23.hostedemail.com (Postfix) with ESMTP id 8E507140013
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:22:52 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=awr7zVna;
	spf=pass (imf23.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798370572;
	b=jedc2Zzv/ADGOz3MQbxtC17lBf0T1YW/UZyxHGOmP9BCpbW0470I9hDBPR1XrfI0ylbrn/
	SAcjl95TcB0ydyYZnxauBgzXKVK7gCu28G5+RQBZuSO4Rvz9H3lpW/mgNDGi78wd8zESNU
	peELY/nQZ8kGgRcNSjvF3k/fS5xzvc4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370572;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ToGY+TgmRzuEIyAtrK0g9hkZh1SCnMhYd3MGqF0uVLk=;
	b=2juapduJf31EMpZCwVmdWKC7ePjgwzbA8TjbSl3Tz78EmRTPLIUXjBL73JWvYMZ2qJwiLe
	d4yOyDI1p3VusrYiPsbN0y6qv3eR6fPOwCS2MdDn9nKYnYq1CzDuiazef8KPGWMtBQ5rk9
	2xoN9OGIL1L6f2mmIl4SLDsIZCLa18Y=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=awr7zVna;
	spf=pass (imf23.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.41 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf1681so5922140c88.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370571; x=1798975371; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ToGY+TgmRzuEIyAtrK0g9hkZh1SCnMhYd3MGqF0uVLk=;
        b=awr7zVnahtjpwKz55CpdOj/4m0zPb1wcUpe/flakqx1lgNeccLnTWBf0+Gw2awRGtX
         H1P1PUO1SNDhH3PgtAdClfgL8DF6O7nXNPjko8OGGWNKUO0tkgeHwwuWpIGiU6ziYHZ+
         LJVeBo/KjwAJ+pHY5kOt4AdL4dTaFLRQ6RWroTL0mp6TYAxhlLvnd9/6jlKZoK36Kof9
         /Nbdc4HF5rqoei4TXdy5Qd2Tk87XEKOTAdxUcBeH+dwqxJCibAeZknldDv0YpInZiluu
         ZoVSlnIfeXXlYNoRa7WU6p1O0yLIkE61SJ0/oz/GlvhxxnEUBusgkSBQ0YtGlMFBEJH2
         +ijQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370571; x=1798975371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ToGY+TgmRzuEIyAtrK0g9hkZh1SCnMhYd3MGqF0uVLk=;
        b=NlAXCSR1+hmI9ZHo5NQQ901YNai+STnMtCaDyPQmKIoIiD52CJGXqTsRW/vSrQOtTI
         pe385RzK+sX06JN2YQq+I/yfKfL0AvWK5HrdFJLR0gCIPiObQ3Z0Tp5SdXEyoJP7Xnlp
         SFnqokEHZ7czPo4rfKn4tVFflAzFppCPOHkcOs1eB+DEQzPXwKCjJa64OBqkChQJpNsN
         r5YTEekDcS2HffSPuvf4aqB8xNRipHoTx7DtRz7Jx8iodShbB5bIZaS4n0ifasveOHIZ
         08YgwqlrIre9QO9q7Db2MUhNwz7fHvVfWNwYId5voigCvcktzXVZpkQkEHm8VaEn6LKt
         hi0g==
X-Forwarded-Encrypted: i=1; AL+hErFA9Y4aFS3ApkDZ5xiogbkkw52aVoWTixsEjxAivvWEdA5R8OMWW/wTZnNUbsM6i4bkhEef/kxBpA==@kvack.org
X-Gm-Message-State: AB4q+uG6B1tvcKJVQ1DtVOBhdX3GTdxpJFF5mqdWjHaWStUheYn/uYFs
	jMBa+oZX3NxkpjchJKf6yrZ/E/rgoLZ3vNjQpfLtEpbrOD0s2t6wGfYz
X-Gm-Gg: AZFdTZfyUUWw9ByMS/F11S/zQ44ih3lzaA9SmhSu9LRSCFkh3TkspCtr0ZiWG2va5Qt
	OBNVc9YIrkA6E4UhxlxyrXWaB+VSn6NRq2iY5LnO+IAFug+KbVaB9kFBr4hhKz8m0aHOvlGjxl7
	jiqtA4iIBMK3o53tIVKTEh27l0jdg5k+S28H0kLf8SpAx63N2HHY56F+ZYnqnkkGhiBJMpukGAI
	DVFY/HxxfYlbgCPBSe/wmlssmzdvinSJzN8TqPdTO4Q/M1tsonASHjr8OPsmtTojO6AZePB7kI2
	T5rMsffzMrQ0Yz7S44L6m5DbLLLjl3+LFNR6aGiIMxJkqpkNuDj2capuPUEhyJvbPGx4TpynPXY
	YLB2waHVY2vTJ5R6WN6m9lwDRjZJ/km7hwIeF+380P/yhCgjV+XbqvpiR3/xDDS6kVao0+le8GW
	Q9zHj/8FD9snButLDId3o9m39pYuavzIkPlTJ+alLzd5urCBZ91YVkPWTaNQ2pV7VYF8ZHWRnrc
	HkvkNlmP7a4aPUKIxTNvnWC3XudvgHrbFIsM65SfRjI+OKK+ovsC4fR36Ke50XNSZdnf84n++F4
	bAp660ziy3DTT+tRkO4xkcs4mDni/5VeKL6bLAKEcVw2la+D7omYk4NCK2aklRA=
X-Received: by 2002:a05:7022:29c:10b0:1b7:721e:ebd0 with SMTP id a92af1059eb24-1c9b8f0d56dmr15607153c88.16.1798370571270;
        Sun, 27 Dec 2026 03:22:51 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:50 -0800 (PST)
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
Subject: [PATCH v9 08/10] crypto: acomp - Add trivial segmentation wrapper
Date: Sun, 27 Dec 2026 03:22:23 -0800
Message-Id: <20261227112225.32140-9-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: w6wrasw63obop35e3i4yzumbp7esd6h1
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8E507140013
X-Rspamd-Server: rspam01
X-HE-Tag: 1798370572-554586
X-HE-Meta: U2FsdGVkX1+uGThA7WwLbTuS/wPJz0HJ2CPTk1OCUIMrOY4/VUtjRf1QgckdG02VTzIaIKGnpIOpPlXw9d5eh8qwal3PXzkBzI7QX1+zyy5omY2Gc6hqr3gPMYj4CoZjLROLeLHOjzWcAX2er9zXOGyq44rCNERvvnBhGNU+GR4bXGbx5Jx7ghwFji631e7AYzUtNExNdlg4ClnsWgpoQ8M5wuOBCI7VB9gUynXNKq1qhBX4U2WM523u9AxQIMqnirT3+QZ+khKoCrt6W/WAmiROtF/j62mLdCiHelqLCHDoBA6ATjG4xr4cdK0pRMntaB5zPqZCQOW6CLX8Ua7SCWK6BBrRNp5lMtr4vodbdWRw8U+upkutPMcmDaOI+kwoS5Tn2TxLZ4Vj+G4kvPAhwqPQ4vuezrvw1+opYTOoL9UwLX9RAWhmCw5vvcLvcgcjWk0Nv2/X0eCLQBeHNywM5ZU5pXqBLPkxy3dszsTjL5sYTO5fWdoCxcvdegIU5PgQ/HuHC4KuYT9Xrjp/EQ46TwY5MZSSxI9t4q++34j8M9yqUTCXcRVG7hgfIveH036K1/NRvtdc57evqX2UntLNx6DDo1l5BPQQgbkDVYHgjhcRBQuiDJKifWGYA2ztAUr40FQobA2sAuXC7dHipBFT+VGc86DCHQMhVGOOym6qWq15DckDYH8PBf5INK0Agdp26EthmFxfe//YtXvebovuiBbaJdh1kQQ0TvbIPrytwK3x51U5BvH35RNIqqiVt+tbW6iO1yKz1e1mZSogSSX6GCz1EtUYrJu5rb0f22utP6DUrsiBKDzf3OHa+jtHBBVjtMaEmDcX/0j5QOunuEwnW7qASgPDnK8qNbtzT3TmF9QiqEf/MpFDxIKCeclmqg3xuF5zHeFIsBPztG6lLGMfKXYWK5gCI4L4P2hme/0dJAIbz94xyZ+X8x612A14AMs3pnK52ZR8NTk+5G8E38d
 UEGLqbpl
 ik4JlfqMV3YuJHMS0JsGYF9Ilvv+WNbx5r+gmrCoKCmz0KUF6k4cpm/r98h9KJ/wtPc0S+iJHciRD8+qikFSIm47q1eggqCzL69H47FO7Web2awidV0AWVyTTetbrR4bvaI9l56n8xGBtD0jc+mjkbCyQd+NJyFQJjqKCF7rX5Yl8BoSIWwLmdTYE1g3e5Jd7o6g0Dl5Xw0ArWCFq9qc3yZUvi+uCuuIKy5Mx+zOYVlns1Ut6kj/RRx35mrgO+sYVerEnHXUjNgrK5ASLWyXN5AgMyC3dKicQYlcrC7EfRlnwJkvwunRQpOdFDHnUz6XbSHlHD6imRmgz90mhJ/iLPIpFWpjfj3BZ4FZ5wIzBDP6ZUXEl+2FuCcWr5fRUyrVVx8xmmrPgL2k013aeA1hDFJv3PMbTn+y8YT0Phf7p1mWa4Y2w1skhLTq2OTJXmaVRI6aVV+m2yfyHSTlmh3Sc2hU0E5eozwVqe4I6kSOvzxZLPL3pjkRakh4pmxYGO/yJO7G0Bd6ECoUaRYrJgHUmn6D15rTkJ61x7SwW819m41lxmoimUt8IiWxTcd9cfODh17ij7vBlrok9lkkyYO6FOcOW/4sR78BHPYnHONO9EgqxFiS0dacXn3qt9SwvzTWBQ1L9UwoRJcMcNQEUxw7sTunWyb1FnFO0Y0eg+3O/aRHct0j5zf1eA1O5Ucas82KgBCeDio1EeL2R93E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch provides a wrapper for existing algorithms so that they can
accept a single segment while returning the compressed length or error
through the dst SG list length.

This trivial segmentation wrapper only supports compression with a
segment count of exactly one. The first user zswap will invoke
compression with only one segment at a time.

Having this wrapper means that the same calling convention can
be used for all algorithms, regardless of segmentation support.

To gain latency in the zswap_store() hot path impacted by this patch:

1) The most common code path is invoked first in
   crypto_acomp_compress().

2) The helper functions used in (1) are made __always_inline.

Important notes about req->unit_size / crypto_acomp_compress():

1) When req->unit_size != 0, every destination SG entry covering
   req->slen must back a buffer of at least req->unit_size bytes.

2) crypto_acomp_compress() owns sg->length (initializing it to
   req->unit_size on entry and writing per-unit output lengths or
   negative errnos on completion).

Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 crypto/acompress.c                  | 67 +++++++++++++++++++++++++++--
 include/crypto/acompress.h          | 18 +++++++-
 include/crypto/internal/acompress.h |  4 +-
 include/linux/crypto.h              |  2 +-
 4 files changed, 83 insertions(+), 8 deletions(-)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index c8b4b8589769..738e7fcdc955 100644
--- a/crypto/acompress.c
+++ b/crypto/acompress.c
@@ -166,14 +166,18 @@ static void acomp_save_req(struct acomp_req *req, crypto_completion_t cplt)
 
 	state->compl = req->base.complete;
 	state->data = req->base.data;
+	state->unit_size = req->unit_size;
+
 	req->base.complete = cplt;
 	req->base.data = req;
+	req->unit_size = 0;
 }
 
 static void acomp_restore_req(struct acomp_req *req)
 {
 	req->base.complete = req->chain.compl;
 	req->base.data = req->chain.data;
+	req->unit_size = req->chain.unit_size;
 }
 
 static void acomp_reqchain_virt(struct acomp_req *req)
@@ -242,6 +246,10 @@ static int acomp_reqchain_finish(struct acomp_req *req, int err)
 {
 	acomp_reqchain_virt(req);
 	acomp_restore_req(req);
+
+	if (req->unit_size && acomp_request_issg(req) && req->dst)
+		req->dst->length = unlikely(err) ? err : req->dlen;
+
 	return err;
 }
 
@@ -269,20 +277,68 @@ static int acomp_do_req_chain(struct acomp_req *req, bool comp)
 	acomp_save_req(req, acomp_reqchain_done);
 
 	err = acomp_do_one_req(req, comp);
-	if (err == -EBUSY || err == -EINPROGRESS)
+	if (unlikely(err == -EBUSY || err == -EINPROGRESS))
 		return err;
 
 	return acomp_reqchain_finish(req, err);
 }
 
+static inline int crypto_acomp_init_dst_lengths(struct acomp_req *req)
+{
+	struct scatterlist *sg = req->dst;
+	unsigned int rem = req->slen;
+
+	while (sg && rem) {
+		sg->length = req->unit_size;
+		rem -= min(rem, req->unit_size);
+		sg = sg_next(sg);
+	}
+
+	return unlikely(rem) ? -EINVAL : 0;
+}
+
 int crypto_acomp_compress(struct acomp_req *req)
 {
 	struct crypto_acomp *tfm = crypto_acomp_reqtfm(req);
 
+	if (likely(req->unit_size && (req->unit_size == req->slen) &&
+		   acomp_request_issg(req) && req->dst &&
+		   !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
+		int err;
+
+		req->dst->length = req->unit_size;
+		err = tfm->compress(req);
+		req->dst->length = unlikely(err) ? err : req->dlen;
+		return err;
+	}
+
+	if (unlikely(req->unit_size && (acomp_request_isvirt(req) || !req->dst)))
+		return -EINVAL;
+
 	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
 		return -EAGAIN;
+
+	if (req->unit_size && acomp_request_issg(req)) {
+		int err = crypto_acomp_init_dst_lengths(req);
+
+		if (unlikely(err))
+			return err;
+
+		if (crypto_acomp_req_seg(tfm))
+			return tfm->compress(req);
+
+		if (unlikely(req->slen > req->unit_size))
+			return -ENOSYS;
+
+		return acomp_do_req_chain(req, true);
+	}
+
+	if (unlikely(req->unit_size && (req->slen > req->unit_size)))
+		return -ENOSYS;
+
 	if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
-		return crypto_acomp_reqtfm(req)->compress(req);
+		return tfm->compress(req);
+
 	return acomp_do_req_chain(req, true);
 }
 EXPORT_SYMBOL_GPL(crypto_acomp_compress);
@@ -293,8 +349,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
 
 	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
 		return -EAGAIN;
+
 	if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
-		return crypto_acomp_reqtfm(req)->decompress(req);
+		return tfm->decompress(req);
+
+	if (unlikely(req->unit_size))
+		return -ENOSYS;
+
 	return acomp_do_req_chain(req, false);
 }
 EXPORT_SYMBOL_GPL(crypto_acomp_decompress);
diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
index 6462fc46f4ec..0eaffe6dd066 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -67,6 +67,7 @@ struct acomp_req_chain {
 		struct folio *dfolio;
 	};
 	u32 flags;
+	u32 unit_size;
 };
 
 /**
@@ -199,7 +200,7 @@ static inline void acomp_request_set_tfm(struct acomp_req *req,
 	crypto_request_set_tfm(&req->base, crypto_acomp_tfm(tfm));
 }
 
-static inline bool acomp_is_async(struct crypto_acomp *tfm)
+static __always_inline bool acomp_is_async(struct crypto_acomp *tfm)
 {
 	return crypto_comp_alg_common(tfm)->base.cra_flags &
 	       CRYPTO_ALG_ASYNC;
@@ -294,7 +295,7 @@ static inline void *acomp_request_extra(struct acomp_req *req)
 	return (void *)((char *)req + len);
 }
 
-static inline bool acomp_req_on_stack(struct acomp_req *req)
+static __always_inline bool acomp_req_on_stack(struct acomp_req *req)
 {
 	return crypto_req_on_stack(&req->base);
 }
@@ -575,6 +576,19 @@ static inline void acomp_request_set_dst_folio(struct acomp_req *req,
  *
  * Function invokes the asynchronous compress operation
  *
+ * Important notes about @req->unit_size and @req->dst contract:
+ *
+ * 1) When @req->unit_size != 0, every destination SG entry covering
+ *    @req->slen must back a buffer of at least @req->unit_size bytes.
+ *
+ * 2) crypto_acomp_compress() owns the sg->length for each SG list "sg" in
+ *    @req->dst:
+ *    - Initializing sg->length to @req->unit_size on entry, and
+ *    - Writing per-unit output lengths or negative errnos to sg->length on
+ *      completion of compression.
+ *    - If crypto_acomp_compress() errors out before calling compression, it
+ *      can leave the sg->length-s unchanged and return a negative errno.
+ *
  * @req:	asynchronous compress request
  *
  * Return:	zero on success; error code in case of error
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 3020b670ce00..cb1da5e8dc6a 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -146,7 +146,7 @@ void crypto_unregister_acomp(struct acomp_alg *alg);
 int crypto_register_acomps(struct acomp_alg *algs, int count);
 void crypto_unregister_acomps(struct acomp_alg *algs, int count);
 
-static inline bool acomp_request_issg(struct acomp_req *req)
+static __always_inline bool acomp_request_issg(struct acomp_req *req)
 {
 	return !(req->base.flags & (CRYPTO_ACOMP_REQ_SRC_VIRT |
 				    CRYPTO_ACOMP_REQ_DST_VIRT));
@@ -189,7 +189,7 @@ static inline bool crypto_acomp_req_virt(struct crypto_acomp *tfm)
 	return crypto_tfm_req_virt(&tfm->base);
 }
 
-static inline bool crypto_acomp_req_seg(struct crypto_acomp *tfm)
+static __always_inline bool crypto_acomp_req_seg(struct crypto_acomp *tfm)
 {
 	return crypto_tfm_req_seg(&tfm->base);
 }
diff --git a/include/linux/crypto.h b/include/linux/crypto.h
index f06441c8310d..9150c39416f4 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -491,7 +491,7 @@ static inline bool crypto_tfm_is_async(struct crypto_tfm *tfm)
 	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_ASYNC;
 }
 
-static inline bool crypto_req_on_stack(struct crypto_async_request *req)
+static __always_inline bool crypto_req_on_stack(struct crypto_async_request *req)
 {
 	return req->flags & CRYPTO_TFM_REQ_ON_STACK;
 }
-- 
2.39.5


