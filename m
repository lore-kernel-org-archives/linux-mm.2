Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A574A606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PIDi6D43
Received: by kanga.kvack.org (Postfix)
	id E2C596B05BC; Tue, 15 Dec 2026 03:42:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB5A06B05BD; Tue, 15 Dec 2026 03:42:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2FDE6B05BE; Tue, 15 Dec 2026 03:42:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9094A6B05BD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:42:37 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 267F6A0DF0
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:37 +0000 (UTC)
X-FDA: 85545576354.08.09241CE
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	by imf22.hostedemail.com (Postfix) with ESMTP id 4DD11C0008
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:35 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PIDi6D43;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.45 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324155;
	b=UQy06kuXoCHYDhjRtp5pnt4nv1nGvfuOdDu1JZDbl2dFLs6NHg2slz/fhRYWvqRExwSeof
	/Vvmq/vHufIMLMrt6SzKdMZbpycEAt36t+LA9g+CjygSawPW8NpHwBtclqwFhSxa1g5nLW
	RAWRfJLd3Gny1KRbSZNTP7DQxu9lV4g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324155;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NlVbkXptPxnaMqy3tUHhX/GFY2A9Wxw0bRW6i21ghg8=;
	b=M3AoWbzy/eOJTI3PETWFEKhUj8eQqN8T0hwaERbPGMyPrtBah4GR8uRCnoLQeb0C/NH31E
	DbpoQYd3mlCewNfV868KV1io5NLij8BXSkCRuBqGx8O9QBjcfMLLjiDow0oETu46JXo3yd
	WOxJ4yTFBaggH5VvrC9jyBrj//wMcEQ=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PIDi6D43;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.45 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2af4c8d00so931243c88.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324154; x=1797928954; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NlVbkXptPxnaMqy3tUHhX/GFY2A9Wxw0bRW6i21ghg8=;
        b=PIDi6D43v+3Ee8e3zH3wQ476I5MPOq+G0Y/BDAGjzOWeWpj6opjrazxNrTOgUmg1/m
         tA2Rq8BEXBPgelRiZ3FGo5Auhn1qSrZx6dcABPoegU2ZCOe7qA688vfJIokiQi95hv0e
         N18/eHQCMDNNG4gr+ezMzWAesBfCJK8Z1t+5qjUwDv9X7FhtHAu2Dr8UKfVDk4D7e2UY
         9ityPm2Pvv8F8nTgWUQ6rj4LpjpyXCLsxf9N5mpE2ufhcBoEZ8ew4fK1yUrY1MuXnspP
         9830rNzLG7bg9p16loYmarcyikCDgcqwibt0LBWhLItv3Laibt3xMtdXLxBQcSdnQ2fU
         byVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324154; x=1797928954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NlVbkXptPxnaMqy3tUHhX/GFY2A9Wxw0bRW6i21ghg8=;
        b=YDliJlC5pWImvielddccBWl0YGLFD/kDAR6iZygN4qfnB8jKe+HneFO6DkOSw7nKmY
         b0kMuPGQeZ+TJ+FnwpB0H5lVDRl0LIRwxsHtitNVN/nXV4Xu80+r1ZenTvbgqChlACfe
         4MP2b8H/tykEIVI0Dh33K+CdrxwJcbyu5JWQOy2AW0kqf2A+ObCKbSwYP3kEVHejSjRA
         sPtv88MMc8l1wvPKQdp1/iunbJH8BesFtlzlyKKTuaUgRTUXlD4T31Nn5Icf5S6wjlxa
         VRu74NYV6dkAFfB9ozzz3zhYXKG9LMSAOimpcKi+12oe1Q2WWgPd0XhFIZEDx7MyAbat
         w/YA==
X-Forwarded-Encrypted: i=1; AL+hErGZi5tdG9aotc/Aad4mOiCcCDlPh9U3mjNX7MP9ijm5aelVxr5tH9y3ESls8dxEd7F7gwzaZCzVtw==@kvack.org
X-Gm-Message-State: APuU4Z+aA4RRaO/5hcFW9RoM1gMIt0ApPSqpxWlzkAyBejAx12P7iU9d
	JMsv9W6iFdf8dU+chJm4ppovfdvqVe/01+Yr5tlVTnjsw8o24juznXdV
X-Gm-Gg: AZFdTZcoGk8paiYFntliFK+ulDblEWLKeNCYn4lwNYMWPq1IAiyzNzTPyTK+Jw94YuZ
	5rlZDUn/RWdUVbHKzhF6F6mPU+qnUXROC89T5ILk4papM0OdaiQLXxDvR9rsPVDemu1c+WXRBZC
	b0buwviB1p3v3ZBPV7O9suulVCEFpApevLshPFbdRS08SODKsZDLDzWasecGVPq/k7li/hWa9n5
	3p0+rfORyQ/X2wxBbJwS1rAqNCfBCrUdweiThjxx7DXxsRbxzUS4sXQ/Yrh5xNPuFpXTu+vcxh+
	S7PJOfxwj3g9Iq9FPXjc5sqF5HrkO+e0Y+zx8mIppwPsyFBbXKdC2toP2VsPrTx7/oRfDrfm87W
	yl7GGeUaRuwvCk7EfJJUJRpZjC1dIkNaIXFQlO4o/+aE+IH9XqHPquUBXQVHiFavyDK1YDhM8KL
	RqPq7A/TJgXj4DYTcDDw+x5ZaUPDpFaFXtSF9u0t44KiU1e1zcmQ9lsBO+U/GubrAZdXwVKpR/m
	+hvVRGI7rQa5fRKhO2q9cWKC9U9D9CJYghtyP+PsaBZLhmsJ2vgJWHkDWCDVB/rcgJet5TB79eq
	1dtx4dcvHVw1ZD88Usqtl0Dd2LZvLwxfrmtR3SHBSQ==
X-Received: by 2002:a05:7022:28b:10b0:1b3:a927:f17a with SMTP id a92af1059eb24-1b6250e32dcmr6795628c88.5.1797324154060;
        Tue, 15 Dec 2026 00:42:34 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:33 -0800 (PST)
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
Subject: [PATCH v7 08/10] crypto: acomp - Add trivial segmentation wrapper
Date: Tue, 15 Dec 2026 00:42:14 -0800
Message-Id: <20261215084216.426-9-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ijdqsik7nhn4t9wrujkxp468egcuyior
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 4DD11C0008
X-Rspamd-Server: rspam07
X-HE-Tag: 1797324155-190641
X-HE-Meta: U2FsdGVkX1+zRNolwnUaP/ka8+hw11PEVb1lo3sxa8zyiwPtdH/tGsEkfDsy4n5flK79Bv3wVl1motSs7aF2EcUmesd1JxrMFRiUQ/N34s2m1iHR/VF7moQynEk2ag+hDjBwHSD6C+quac5jU9HG/vi8xl71H3aP9PSaxmAryb5/+rafvKlMo/0l1shNkP+r7NgJVXNOts/4Z4J61XKIFe/5aqB/oOpoRD3WqdnFySsZe3mafJrR8xiwprrRV1L82m2i5ELu6oMtHLQBiHwRPsKEZx8PDdU4xuuBxSf++r85EBPZ1CPVY+rO+qxK5mDjWCJvZ2Y2q3xWYjz1RjVpe9GBHtR5olKRPytWzxNKAUMrDgHaLr36isifGnYebJ7UdGO7oRgsrxjUV9xLqpp/OqF/pPVuUD0Bcz8GpiH0VNUqd8IcVhDA3TCOO81jG1tetuSsVN6Hl5ol5Qp+x6uR1ACZ2K9SbXVlRzw+uubFXAhSjgY5OHSJAS2ippelTcGOlBBitTMs3VRHcvsmyUlqat8VVf+L9tF28AVak/GBhcMookWct3TGAT6sQavvyjTvLmgSW1lY/uAjfu+zqiMqRwMfsQkl5n8ppljv/5Rl3jLx9T5xF1d/x/954Zjf7FW7xfxGOg6PhGVs2NnetPkAdMn5nRekKdUtsFtVVg4L02pz6yMYk+xx0hqp0JJvXmZ7XiltshYZbNZbkuGH50z6NHR8L6x+DD207mJt+h4LQBWd0nzmuevrHUYQv3XG6xjAOYoWDa5Rcsq/dVLNnoMbeLSjdH4w49rcP2K2rFBTeXJ97LA6LpxBI6j/3zqOgrgLPCdut1o3DpDj6g/qHM1d1wiSCjUPlQX9Q4EBNWP0HXeMZg30k5bX9pYSVwISIDupsdId4eO4XkRdJFuld2wlDNZf92KdMhNaFhGvVSonNQPTtfuLhnxKVOaqpdY3u79a6RCZG0SAgRk8QrpDSLz
 YyHRP43z
 VWc/qPSheFqylIal4McCjavaA+ieRcJGd3OIsPb5kPkcvgdmzPMvbOC37SRSr4WuNCrg1U22U8sBG6Kj5UrgTT0s+5dBwlnu+AMsBI/1SJgtD8W005aF3LlIm0uE/NXkVvwZP9+Le8HpN5LFCQhvbeIaU9WQXjy+mrYy0cVDlMKrLAWR589Fi5PW6p2ycAjM//vSa5Ldy4YzqshPPtZjRq30wxu9XNslnceNAtlTzgZ6u8swGzW3UJal0EkXOitHShrx3cb1di92aTBAQWJgAi+2nxjVIcLJJ7PJF2QYRHKZdj9jgf2YmeEXwxuIvExB8T97Lo4SsmhKYOmDliUEUqKtwNpVKy1B9dn6SRsI7fPxfvyZl0rC+EUIRv5toxfMbJzdUBiCMDh+tvVNTDYsBe83Se7Pv7QJ/awm/EMcuTQ3bJIw+KkaNDgigiU3ZcOy4cMN5tIwRupD+RAPJ6ZkFK5G6a+xNDDdYXA4XG1krCRM+7KzrBGDQq8yz3IJtPmIvL9FSY0JGBN+1HUorTpf/PvOudkT+p4KTkhQSDdRRT1nOKDH2gG0Tfuu7hVZQCXavGEcxvCpturcYrtZmTy/ic5uGsKMUD5xrGgT6lhrNx+TdoYY3PjAI2nDUFUmbAgyIK8I+ZhOzuG8/zeWTwGVT31//Huu6eUR3hw4ul/OfJ4rsOQM2TN4b2SPyQmck69a/eNIyP7Np3VhNACI=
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
index c8b4b8589769..48826c4f7e18 100644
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
+	if (unlikely(req->unit_size && acomp_request_isvirt(req)))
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


