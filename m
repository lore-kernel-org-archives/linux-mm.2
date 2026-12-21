Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 690DE606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wc32ykkZ
Received: by kanga.kvack.org (Postfix)
	id D706A6B05C1; Mon, 21 Dec 2026 01:43:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD1E56B05C2; Mon, 21 Dec 2026 01:43:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE6C06B05C3; Mon, 21 Dec 2026 01:43:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7F9546B05C1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:43:11 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id BCC68405F1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:43:09 +0000 (UTC)
X-FDA: 85567048098.02.ACAC240
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	by imf19.hostedemail.com (Postfix) with ESMTP id E3B281A0012
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:43:07 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wc32ykkZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797835388;
	b=bYq6qvJqdyA5D8fAEx1+0nmpTXGJn+Mq8O6LzLuRmuiz46tg1+gSuKHghaGtJqLNYHJ66q
	KcbA0IV2bM/QW0pzlJ1MxNbgICBSfe3ydzX3i+tktUju++wdsUm5J1Z2iFD0wPaw/cq+Mi
	kFfYHQ9jroQTv8e2H+eLmeQjIbJI2Ew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797835388;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tuTefogznjrnQd2testtSkpn2GBv8upbSoYECFw+zgA=;
	b=pQgMifpSs7+IzQpf3+jctfGDAdTlXSZVqdtd1OLAexxA7YgubQ3tzH+5reo1f19LkOVk+8
	ZHD4tMdXyM8L0h7BgNzCDXOC0I0B2zFHdtWS3MSikYTdTXdGt1mkTUT/MM5G/TDbfXrET+
	b+KVtS5p4HIm4fJbk9nLxM6iB4+pSx4=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=wc32ykkZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.170 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso6967167eec.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835387; x=1798440187; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tuTefogznjrnQd2testtSkpn2GBv8upbSoYECFw+zgA=;
        b=wc32ykkZddBMPWYkwMJjQyWuI4zs1oS1l/4adup5WAI+5UX0Af6zdDcZy5PWe++Oxj
         Sr181WhY9U0Bum48GL2tOAzUiShkOeVbT2T3GYoEMx4ufjWOFGLjyKYHQ8gIF6kHyP5W
         pMfYE76A2C2Rb0u7RY5ebLgc/OwgMZGVG+qqp9WbJhyY/FKbYefYSD57ds7DXeAKd5mh
         VwHIfGIMHc+VWChRE8nvK4XzP0KxAvbhXCCzdHMkONsjg2USJOETN42u5G8ERPJN1CLh
         scLdBBCyXxC3vLI7BDdwyrgPgfsMVvjYBQomh2Owm+VhLbvcAhUHBmctVB4C69GJbI6n
         jU2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835387; x=1798440187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tuTefogznjrnQd2testtSkpn2GBv8upbSoYECFw+zgA=;
        b=BIUGrhI7S3ZsI8j650iOcxfavP7JluTqY63qfVYGTzN26P67Lusm9F1Tx6xlz5y3fX
         0qLGjhH1G3Yjk55hPCDooql5q3peSTIlvrC4kJEso86qVbizUzHEMrVrFbjp0UneiDrv
         RjY40ojasy31xanxywk+FjRigj44Rt3x2O829ONXf6y8JQKVLLeenna7A1DhBfsQP6vu
         suU3sjey2SMttXQ1HGoBDvqaSQapu4azxT4UTG1NzjnEjsHOYH1kid4tFOITZC5YOOKe
         tZEWKoDmkjsci8gDfhswd0SsWvB6bt5aDSCzgtVhax5OCkw4Q+9dfsINrLJ+3dCAJTPG
         7Gpg==
X-Forwarded-Encrypted: i=1; AL+hErHONtmuZ5GDPH+q5EWCCYwGraqJjUyt5lclruzVI65evTaX0QJNIYWTuRE3BD9GUf+8aqSdJ5VNdw==@kvack.org
X-Gm-Message-State: AB4q+uFzNaG0HdWMwFJkZlSNKjyXSf1YKGL1kI33kUG8VKy+EOK+nN4c
	Jm11KEMSQuWsMKtyDqbOZuvQPkgEah+owl4GRfnuxF40FJEqKv3En62x
X-Gm-Gg: AZFdTZcZDIMIPcgDP0134dljHnmgR9BOLOvaTh+uzAo+NG+rgab2uUhfqQAC2AnpSt7
	u0VnO+8FgDHWAJo3195Y3mM/YfzyAN2/OQtN4kOsqu2AO5WrEYy3CODApTOdxCTL9v0mBxvvcFs
	w2liY50Lt/I1Sc8mEpaTHjuNBp0kQQtkueouTuy45WgDCX1JFmEI/YgoDCdFEA/RrNq76H9LMPH
	+GVcn2XZjPHRP/H35mo6s+6ebJcQY4u1Gk9Ec3fIvnXt8NjyDNrHclsNG+kEvfzhms4b3VU7emF
	4h0zZXN9O7O+b+nNelNtiGdG26xNdJ6V29Ye95IZNJXbdO1XF/ApPOdlp3adW3Cy5FUEF+xaUSI
	gO8HT5jYbd14EJ1rynR4/BwZr/DXwTGF//rvsVsOAERXKaPeugzlWk6DcPEDTP3qUBTvjcprOB1
	9CmyTojeIOWZrGZz8gql5+nK9yLlvGZxYgyhwnF04Y1zJG+hr9IgSPBPd7+LXrqFO7N44DtUxtQ
	F2iQ7vRgsNlqMm4wb52P7q/rEV2XdlgXzUc5AEotyIklnSq5zo9NVu6OPsL3lSXGTLUJ/Qsfovr
	1GEhwc32NZ9AcEwW4FbQCl/9tqckSc/z71sxn0pebJ93ovNJc506hVVCcSTInuY=
X-Received: by 2002:a05:7300:6d06:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38ab962e6abmr3413104eec.4.1797835386753;
        Sun, 20 Dec 2026 22:43:06 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:06 -0800 (PST)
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
Subject: [PATCH v8 08/10] crypto: acomp - Add trivial segmentation wrapper
Date: Sun, 20 Dec 2026 22:42:36 -0800
Message-Id: <20261221064238.7333-9-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ji6o18pohi1rqsd4ered9uy965969w9d
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E3B281A0012
X-HE-Tag: 1797835387-96652
X-HE-Meta: U2FsdGVkX19QEtWzjHowt34W+j0P7TGL5t2SWCO30hM5stSUalxzgNCmuhcOR4Kew49ocM8XjAPiOndYkyj4A8KtJVkq1T6p8mGUN2gmh9+gBvejk4aMOhg1T+qDa1ufs3giXt9o8hB0TTkroowkLhMkwioa/Y4CaxCvdxsGeXtONdvJa+VzdGzZNyChWKe3Hp9pGF4UL+oaCp8Bh9C8dAFo7d6k24fgkhxL4lWGOx3+bjBoGbWg6n3aTCp6avOMNnHgE4ihKvk+wp87AF4jJp5jtByhUTZN3/YEgnTVkg+db+kIZ+OLgHntDqywZ5Pbuk0DUIpoWCP284CxZ+OBI765N5r5IhPuGHO06klY/JNrvwVAuAKp/ZCKdIfRUAzcc9vc2Q6Hn4eHVJI3nSl7WZ0P3DHk8iof5wo6rVl8NPbdZQubJPaNDecgtfua7NkiBp/JJdylIpxpuhJjKVKorLXw8YPCRP5WQw5QF0dEsRwWStuWRz69RRGpMeJ1DiTGbpWiNTgB9wMH4ZCROntZGQjoD7nvM0RiIDWT5nNJ1lkdnF0eJtrjykzf8CO2rOuG8jZjRTeAP1PZU+1I52RIO/XQu6etCN32eYTenScY/86d6ZFdUewkj3KQ3dQDeybXJOoS3DKPfhZAQxY2a1nsjeFpcypiRsqCkTyB37HnejQ7bwqhGc1TYeh6n51DzyC/Fddpi48KBnUNSwgnu+68iep7rYcADRs4eZ2fbseIVVgnJF0KX/sP41S4J5Qtm2n2xwRts0LgVDLXffgw5Ap1vXSEHzuEeNU/zU0TXYNewTztLIbkcNCGZbGjCJZzd3Vw8gjabq0bJYO0An6C8UnMD/+5Kxp04KLMsFwPxGsQrofyZhgM4WHHUCNnhG51TgZA7fF7MY6wxK1QSTjlSCX86IvAQDdl5JKvekiSTz3yTGHyGySUDG38yTCF+Pjfw+/Cz9HRoII9wuHfoqzDjWH
 ab57yikF
 +QmX687XHV3GugC3wfLcDdRku6iqeD+nQMjRz/GRJUowjWevCCsZJ9J51NbI1/0LSTnWifzCjh4/WyDuGDXOdd74Za7IJ2msEienNhrYolaKo35QBDqD9i2TmCDoi/fvjqsP2cDo9e0WAg3i6yh1JEYRp2S0u6rxMfqeSNLJKaR/aa0crdCIkMCbIWzIfW8t8dFXLnq9BMY/J/9LF31C4uwKwLNGukDErXph8I84RtO6mJjfAcOVEwNB5JjEBEqV+TY/5v7Kw139+ckse8hnXD9dqzArUiwmgOqJTON7uk/tFzG7GkZTDOqrz3uWF3oU/ANQ2igAIzenZIuaZTotp0anobAyV03rQxHEu0rA82OTIFC599rhud75yJbKx+Uk9PDS/u3jQQgI4Drkjmd0Xdlv+L4jwn8I5UISWrrMO+rVjxbkkuKhNwLATWOo1UBXXwzTII7dicgUaPdhC+1/4FtH8yqAGr/mapyuVLsp5jGg3C7wFSTulhA6uArUA9jmEFLYIJy0EYzd7rDGunhW621r5j6rmAHSx63VsWF9644PxDuPvjgW8PVUHvM+i10L9LwqkTMAAmVd48dNQP/IeWflP7t/+APXgdh20hlWcKeSQ680LAWVUaiaHeCsIK2bqCEp0VvZ6UHb8q0dr0kpfbP/8LsoV0k7pPPJ6tYXgeLAc5BE9Xlm8YYIyRm/VGPeyg6Gpv+2y4NnOVM3y7tap6WnfYw==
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
 include/crypto/acompress.h          |  5 ++-
 include/crypto/internal/acompress.h |  4 +-
 include/linux/crypto.h              |  2 +-
 4 files changed, 70 insertions(+), 8 deletions(-)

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


