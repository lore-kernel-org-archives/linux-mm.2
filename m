Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 026B3606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RQ/KMaX
Received: by kanga.kvack.org (Postfix)
	id ADEEE6B05BF; Tue,  8 Dec 2026 01:37:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ABC416B05C0; Tue,  8 Dec 2026 01:37:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97D886B05C1; Tue,  8 Dec 2026 01:37:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6A66D6B05BF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:37:31 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2C85380BB3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:27 +0000 (UTC)
X-FDA: 85519859334.05.8319C60
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	by imf06.hostedemail.com (Postfix) with ESMTP id 571E818000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:25 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="0RQ/KMaX";
	spf=pass (imf06.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796711845;
	b=oFADLB2+FEQZbI8lxpswokZdc9mOHA1nJU9MbRuegmd1SEwNEa59JHZ+ahA7TKHZepkHTT
	tTq4aww5jpS/czUZ1qSVJ3JIegraSG1ioCQ/hPH6i35JZFrmD+uSaSvVgiPkO3/J+MJZHQ
	e9yha5T3+4VR5tGr+y4g+gwNLjz/tFU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711845;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M9OJiTW+TcLmkpHuyJe/IsEUEPLW/RgXmwEOWO+VOqc=;
	b=Ecy6Dk+bRRSwuKNG6oerWhtinaXC5s3eg+k2S8x0E3OkyesA6xowaA84MZBwARVOsDWWhq
	SGzdho2oFkVW1ZxqhYUDOtwlaNLx9zpR4QV6Nxxw6UoDLsldXxrzKIMsBpyNA49HPEDc7C
	UCL7Lx+gAPTYCihGYeQ2AjQHJYgiyW8=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="0RQ/KMaX";
	spf=pass (imf06.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3874cf7625cso5323260eec.0
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711844; x=1797316644; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M9OJiTW+TcLmkpHuyJe/IsEUEPLW/RgXmwEOWO+VOqc=;
        b=0RQ/KMaXRJKA4IJjuKa+0KPpRqnuL76C6eb69+QHIeIurI96kb5PgqKlcfNXxP2RaF
         iP14F6GmDSOct4Az14SY0rI/YXoJz1TpJU3guvsxOxvuRvUBrpr462AaPnhfuRYVJj7U
         ykMcy03Rq6NahMKnF5O7yXuKkTJGndjZ/6grpcNdcwd3NCAYFLepha08jkXIE1sYQIml
         dBWa/c/F1fslenxBsqcK8WYyXVmQzjdiXjA6EoXq/sgwIEATS1JTveNOgzFdpTWwWl3o
         f+FVlBQfScSjF9bFQwlgBtaDQ/eMqec4ice6EOLNpYfVW2JhAgKBzueNeeMoCaGhlVUe
         7kJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711844; x=1797316644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M9OJiTW+TcLmkpHuyJe/IsEUEPLW/RgXmwEOWO+VOqc=;
        b=fGvhDmKII7QIaQCsN0pWCuobAzXBTDH+6uppc9cQK2Y3SB5yQLOVJDURwF63Wg4TVQ
         QTMZHEFamBQSlB5ClaE3q1bCsk2JMtwot4uAIvXJWPiQw8v4xxt+JbVET2Dr2WJmUs/W
         VvxvRfDm4wuKMpg78aRJnd+NIhhbBguqzRt31Q++Cf7M/P+iq3lzwRHmBMEeQ7aQ3uxA
         NVmjh+ngOLLdMT6r0XrgXaP6h/8o8ToJsoFASQQN/xms6Qg6uG+i9eBfYtQZM3q+l+kl
         8EctbM5QLENTqnuu06CWIEhVeHrVLPxrGZX2MCq2+OTchhb1WCPN6xGaLFpEd/eLJHd3
         g9IQ==
X-Forwarded-Encrypted: i=1; AL+hErGWiXcb+DnKlmA40oSvZZkwBIfZfd4y4pOq7fz4lPMrQMuK7Qe1B034bL5JtsDRVePn9lQJn+YqJQ==@kvack.org
X-Gm-Message-State: APuU4Z9wIS9rkAa72Zvsu5wayrZGIqqKAENTwpNMKYBIfphIWo70BOJN
	Ee/aqtbe27/aYKOJY3koyu6P5AyTbePsB4HGjUO0fsgTVPGNB9Mcefo3
X-Gm-Gg: AZFdTZcqvLuKV4y8yBNNe7NyKaoN9VjMpe3FobfPgO+F1a1GYLSwmzmTQvWEt/Amp8Q
	IRgACeia7aHGps+bN27YPEZCxjz+9aHoX3hI20gMo50B+rkBBYLjkuF1Y33nt05Z2Qu9skIQ6WK
	JpK9e0QWZ6s41vBJH2qCCYjw8sXztHzKI7fadKJPcXHd0HMEGmFTdBZCv3PHmL1WvukSvd+ACtG
	ASJ6fimgyjYptNBAm986MDumgRq4JhwTvtMtoPywPzqsTdkWL5Y6gkzOIMs94H5+om85yzAB5kD
	uxok7kIN3a6KIYckGzmOmun0H3urrUjrCBDVCHYJOv29lnbUwWMpQr4tclNiNe3DVFzXdXw6XHe
	1QBxsqrYmFJVrYQ5ghMkew/qlfob/fbdcUoAszgtTtitt13J5V7VXR7B1HGTLArW1re0nAhSYZ2
	ZsSzIHirGwmKB14t3jsFARCsnWLSe0ZNciFec00dCHFgKAWunHBsEEVbV/1T9pz2XyvqiyZJtfT
	H++7U18db0v0tyrOJaMpilbTFxlHNyFFIooz9XI9+Dl2ZtZSIHEXmrjkAT+iwdn6qb7tOuGwU6+
	u0J2PwlFHvdf7BwoZbyJjCavh6yfgOdEgovWuqRyhw==
X-Received: by 2002:a05:7301:d811:b0:386:9d31:2d18 with SMTP id 5a478bee46e88-38751e4df27mr11791102eec.0.1796711843881;
        Mon, 07 Dec 2026 22:37:23 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:23 -0800 (PST)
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
Subject: [PATCH v6 3/8] crypto: acomp - Add trivial segmentation wrapper
Date: Mon,  7 Dec 2026 22:37:09 -0800
Message-Id: <20261208063714.20814-4-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 571E818000F
X-Rspamd-Server: rspam03
X-Stat-Signature: qiu95s4finqhkwp7yu7n6nnez7oziix6
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796711845-429242
X-HE-Meta: U2FsdGVkX1+a47z0aZsYB0a04CSdHRdJICP5jeIX9+0x6KzHkHEB5fTH3KSoT1MQk1fWXKDcrB7Osr81aNoahOTbaSIy7fmHRQ46Dl0RStsVSWel1/9Dr3p6jseocX58ocIDwui6HrRdsmY2ImJQ2guldp4JJCr/m6PNibOMn0cIrUw0RYYnqJvJ8PEfZeVeBcmyBGv8zIYJcwM1LE3IX7e6PoMkD9jtGuheJTdusOki48VlfJ/HYR4l+3rK2tTHMeWTLK658P2i0ACBy4+S5SZZYiCqvmtHcnbtlR6rxnMiDCBMFhTJRwjtd7JOO1asD4ZW6D+5FuTkXFzYKDr6oIF7U6sitc3NRq1KBIZPQJ6pxvQZVmUSsdf4ziYeond9UHoi/Ih0SO0Fy2fpIr4s3R0ulUUwKYlq0jl/nJNcuNwUV3RUUx9dvRsm4h4SJN9SRs1MW4ujOSMitVIV4K2VCLrp/UPftlJDj8QXJ1t3Hy5X9gJS3B+soW6lfojZcipDuwNVgx7h8nbdUCCOffG0zp/1uO4n7aXgI4GDP4BsK6udxnxhuloLaJN4//ylr9B5Yul46HkqnvGvPmkPJ/XAqVO5rYya8/9k5X8pTFh1vS1JeW9o0+08hA+bRwObHS+7egB2rR0EIWy/z0gBxeXREKuKF/17zgzy0i0hI7vr3VRymcCIjUi1GRgOSH74fUHekcqu92I/QAO3KDLgqSIEw4dgW1eAYrWicQhNyrcGsHH8e0FEtqcUj6PvH1mYrgANZ6fQsDoBj7IUnQcFhU8e5TbZjxamz9bCXnul/gDSj5QbNvMbYw2DEAKrCpfeEflm7n239YMfzszTGVZRI9M0QkhPCzkcKccrSjOfNVVoscl/0Xh6fs98NElKoheAVtOgaTu9Vo3Nhq4HBbRGP/zC5EBfOvSDk2VgUrKa55KnKUvIpqgJ/6XFMgxfa1U49HAsTeop5QHE5nFDnlQCBX+
 5kL5Lcfu
 lBZYYNt+qS6J6LmC5tuL9fk55SNugKqoY4bM0qxWT5m+HKgzH1sbywPhE56TR3OWqsneypOQt3YflbtiykMdInAXcYh7TEpfnutCxF3kux6guwJ86OGu5voAD0hGbpkAWNkfg1mcPxletoJ2O/6Cm6Q7ww5j330SM5CBEDnApLXCPnLAvdL4gjTAwA+DJVR7NRMeLJgfT7fGiDA7nFgzQdQQMQM+UsvwW94wGSm05YFid0HY5CyFe7gLzsETuCQgmW2Gm05bKymoXUBVA9wEtUOfyuXPB5ioflPE2zPIk/YF6JX2xGptOSIRCEkkYjye6CGxzG62cR5QWqqFo25aWpDXXhWnv17pDQyZoe92KCSD6hBPoBaARUtixuAOPBf/TexfeAftw+MubEtq2e/SNR37VoOiP2p5gNBaB4FIbo5bPhBRZmF3kfdeplMhwWIiMEXDB666OaIeeAnazgfzB5Dvh7rPK/+KmDV5WxLk5pR0VrXEJ6S8c7VdRUO/bIhFIuOBvlTGgI4ot+5ozdJtZ9fqYDF8ulDDd576MWZgyWZssVHAomRIFwNi08cjBO6nMpZLcloHsAnA1zB7QUPUYGnbXZoWgGoaplFNri7rHDCTvxn0hbn1Gk7ftXOrO59uZC4lB0zAZuGIyeadYolpq/W9HCSIEampUDobuHdlt6b5FWgef5nnLxFP4F7hX+0d3HvgNqDI+M672SfjGV/+9SyjhgQ==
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

Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 crypto/acompress.c                  | 46 +++++++++++++++++++++++++++--
 include/crypto/acompress.h          |  5 ++--
 include/crypto/internal/acompress.h |  4 +--
 include/linux/crypto.h              |  2 +-
 4 files changed, 49 insertions(+), 8 deletions(-)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index c8b4b8589769..3a2bc42b4284 100644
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
+	if (req->unit_size)
+		req->dst->length = unlikely(err) ? err : req->dlen;
+
 	return err;
 }
 
@@ -269,7 +277,7 @@ static int acomp_do_req_chain(struct acomp_req *req, bool comp)
 	acomp_save_req(req, acomp_reqchain_done);
 
 	err = acomp_do_one_req(req, comp);
-	if (err == -EBUSY || err == -EINPROGRESS)
+	if (unlikely(err == -EBUSY || err == -EINPROGRESS))
 		return err;
 
 	return acomp_reqchain_finish(req, err);
@@ -279,10 +287,37 @@ int crypto_acomp_compress(struct acomp_req *req)
 {
 	struct crypto_acomp *tfm = crypto_acomp_reqtfm(req);
 
+	if (likely(req->unit_size && (req->unit_size == req->slen) &&
+		   acomp_request_issg(req) &&
+		   !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
+		int err = tfm->compress(req);
+
+		req->dst->length = unlikely(err) ? err : req->dlen;
+		return err;
+	}
+
+	if (unlikely(req->unit_size && acomp_request_dst_isvirt(req)))
+		return -EINVAL;
+
 	if (acomp_req_on_stack(req) && acomp_is_async(tfm))
 		return -EAGAIN;
+
+	if (req->unit_size && acomp_request_issg(req)) {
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
@@ -293,8 +328,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
 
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
index 6462fc46f4ec..93fa02ce818b 100644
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
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 93ae59623f13..0c0d3fc8a9fc 100644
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
index 78c699ac3f82..0628b62e4946 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -492,7 +492,7 @@ static inline bool crypto_tfm_is_async(struct crypto_tfm *tfm)
 	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_ASYNC;
 }
 
-static inline bool crypto_req_on_stack(struct crypto_async_request *req)
+static __always_inline bool crypto_req_on_stack(struct crypto_async_request *req)
 {
 	return req->flags & CRYPTO_TFM_REQ_ON_STACK;
 }
-- 
2.39.5


