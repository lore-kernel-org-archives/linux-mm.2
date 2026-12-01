Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49DA1606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 05:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lmap1SDh
Received: by kanga.kvack.org (Postfix)
	id 3D5BE6B05B3; Tue,  1 Dec 2026 00:37:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3861A6B05B4; Tue,  1 Dec 2026 00:37:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D8A66B05B5; Tue,  1 Dec 2026 00:37:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 979766B05B3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:37:30 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 069E240D5E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:30 +0000 (UTC)
X-FDA: 85494306660.05.A4CB2F2
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	by imf08.hostedemail.com (Postfix) with ESMTP id 1FA3416000A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:27 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Lmap1SDh;
	spf=pass (imf08.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.44 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796103448;
	b=Bt2cgwutLg8saSbkM69R+yw7oCSRpLqQItx3n4PVtaLOi7eopnBGjij53K3H+B8e9z3Fyf
	yQCzBtz/3ztPV6Wkb5T4JfIBH1aqxnREqVacYxxJfUZ1t2ycZFyNZ12PQ92QHAtrmW1V/8
	P1VFwl1ZwzHGkiHk7xvy2AJfptYfBxE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796103448;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d4l25LmNgC3lpu1cQnaMK/ynTA3YBW7WCXZCeaGFz5Q=;
	b=zJRhZ4JWBqyM8IXtHNakQwZgMl7AqafOGoFPPGgKfmDvrXU21DEg9ynJbhetsAk1n9oFtm
	gqEq4uWCeL7bb/A+uwfHKAiXjwXuJs5YBipzvOwx9429Z3heye2tfe2HCC2EdRWGDOi+Xw
	HpGiQXq+DH9ppQh7xERy+qhn+gpVynM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Lmap1SDh;
	spf=pass (imf08.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.44 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so18614435c88.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103447; x=1796708247; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d4l25LmNgC3lpu1cQnaMK/ynTA3YBW7WCXZCeaGFz5Q=;
        b=Lmap1SDh7BEACaDaWbBaXHxcRVNK+YxD9a7gBjrEiF3cEHwsitc2D9cwOcM8zKWrlT
         xO8m4+rYTKLKDKeRHX65BbXqBCdaqRvZR46wlgsHEd+BpSsphofPTszj3RqSSR0cSPvV
         tp5LePkFah2VR38umYz+32qPPxq6D+Km7mUNvkQnZq2K9wWBRExkUgI2vzWpaIc1V1in
         nS2MT89uJh3pBapeKLk2ESUx34bEWFvIwwgTUcOdCMBatA/tSgcvPCLryPbUEuvNKEg4
         zqyeroQOSRTh0uIRkTbVtHmDxLFiJ5MkKwCuzedAcI8KO427SAJKspNOxGYfnMrogc3y
         73fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103447; x=1796708247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d4l25LmNgC3lpu1cQnaMK/ynTA3YBW7WCXZCeaGFz5Q=;
        b=eOoTyAuz+4U1CzxN7T5wlqMr+iAz69MWQGjbksHucI9k9whUePdisUn38NGFInBImD
         Uv0QBjjjleFVi9KHzfeeDjkNLn420DXVczldlFNCuOAsS0T0EXIoAdXJugOmpWi9tGLC
         7bpPgYyY1RoXgQzMTNV0/bUJdeS8E/I4QLHOWrkkp8FKQiY7efRiZiEwScIG6ysceupI
         tuo3nev/GnB5tjAdsmzMZKarC5A7BoyFXYkSVWqdCAQGPrZ73y7AjarW7E3nrvVkeXX6
         om/iW9ytbAhLnmbTsBHBs8taZ+is3VWhoRko9SHt0QUBbXe/vitMKlKT9r4ut5o4Wv55
         p1Sg==
X-Forwarded-Encrypted: i=1; AL+hErGVMOsQtv2f93FANf6iTrNzwA4hCc0+duXpCNBdtcUZwbTfoP4CzK0HLpsAhrLpZII4ZSiJ965vHA==@kvack.org
X-Gm-Message-State: APuU4Z/Z/WOC+IUo+GzJawk+gtE2+MSOvY98FsHLSIpvlTxbbjZn0ktu
	CenuhUn3/HrAfxkJHtKRh4/0ymkx90UpnFptBUt7n6Qz9R/C48zUERxRkGNredA7
X-Gm-Gg: AZFdTZeu7D9AadPZuRvmpatrfE5/aqZBrZ8Hvo3hKCdE2H3qmD1ZyNHYJNGSjwH+6US
	PZAyfO+dyL47szXIcskrAlx3ag188iNgW9fAIq/BudEUi31QiLExAIKybsRbxxKXIGovjtjI8V9
	DR3i9SEFUnB8gA1rRokV5n7lIHiQ1M1c8V9fzxFfPmsS0iqMNth0RNUt+FAMeOsjV4LvoZC638l
	VnqNNqUOZp5FDajmkravdSHTeF7XW1SqcWNOXJS+XiGAivWK0yNwcnU7uRbRR28r7LYj37bdX0E
	cPH/FyhX41NLXteAlY8TNkSigPiswzZU4ws5ZAJ4MkEigAElZIJTb7LBm6Tna2vE6UmW2ZKUmoH
	3pP25g2BX8KNjk6WC7lVnERc7rfxvofFXN5bReqUFwxgdoSHZiQ8ZJ5YeATb3REvMVmU7a2m6tK
	CidFj/LtV4eZWoI63nulHgqn4glyVnVpimYLjDGm/M+RW+qEPR9tbgfj/cDOn6n1+IkSZKT4m8T
	ON/ie5thC07MMn8qT3dDMZvOvSRC8YlIQ29FrHpC8dbiCFIxVzp0zXlHPebuMAnoSZ9QEof8exZ
	+Y2ViFP8j3SqLY9u076UyzQ/vQrlpKma0fP/gIDMZw==
X-Received: by 2002:a05:7022:b90a:b0:199:4f68:7710 with SMTP id a92af1059eb24-1b5567b347cmr38173570c88.2.1796103446862;
        Mon, 30 Nov 2026 21:37:26 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm81183292c88.1.2026.11.30.21.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:37:26 -0800 (PST)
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
Subject: [PATCH v5 3/9] crypto: acomp - Add trivial segmentation wrapper.
Date: Mon, 30 Nov 2026 21:37:05 -0800
Message-Id: <20261201053711.8090-4-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 1FA3416000A
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: zbnqtra1wyana7facmeki1x1z86c7zra
X-HE-Tag: 1796103447-221215
X-HE-Meta: U2FsdGVkX1/d3eHq1XkU2j7E1KMHKJLxEw/AxeBg3gQ7szled9Pa5IDzshKwFmUQugdH0z2ivVUU1V3ax/cC3Lht1YJBcQqS4pNgUkQjcmIcndC1/5mmZviNmQOVI1RC0UfBbgo1LIMEliIFCxEc3fkEKlcushjigT/yPzz5a7nTLVoHYW9OHt3dHSa37D031pSdI/lhvukRDS+XwjKDmpaynz8w7Y5tR86j9sPtRG27+9sNfTfFgXxwzlJFg8Qbf4QNLC7zIyM989b3eZjZ4mJ8phOllmywNAwLB259V8sDL8n9bjXN6/PRjX9dWD4AcyZMqVTmtpwfuV4muoVzknEQ1/eBMNTcPsnwE3RYOoBnQdklOAw+YN/jdHh/482oTOyKx9Nxj0VgLOusF/WQRP3I9G064NRWyD4tBn9ZCMyW9ymS1Brr9HqWAvKTRAMmTrFfO79rqjscOlqR2Y3+HCTg5lHJ9AFTDiXWreuJe8jbzxhS21Sd0gOOSmUWAmMBnkNrUE7/+VvhuwSUbm8HDszH9aaC7x7/GRNmjW1reGv9WUpbQmzqOIS5oe8xreUTerDcqWllTNQ3v/6qtLY/ep3zsFsr40ENv/YzJ42H5uO1HJYeUlSykPUsRUp+TEGLrM7qL7pp6bq4+IxU74YHF0PBdzufNgmez27I4zn14S9Tu5w1BST/r5nmfHFSu6prRYCCDQXb+5RpFv7bLfA/WF+IIlyQXlAkNVHPO22m/OKukVoyj9Syy6FTuQsEyCscGcyvyFwHcTgVCj9Wl2mG326roZK4HnnMaYIwS7u59dERvh40EpYIAaR3T8bDtV//HU8BFHe1W0dkkte0u6E94rBJK5c+u2na9eJ0Fcc3UE90SOrtbOualYVtdPc5CFVXxzn+GNvXoEo6yroQhUU5Rp2YCRuY3gkySIZfi7IHr//YxyIA//69LtnfKqOoe5As5gD6yfA0B5hIcKJcIjm
 4AHYieLM
 xDmupcWaMLvQ1+zs2RsUFj5oSNjYK65RwFcQlYqOPp990fGObMD65wBUnUsOhi1heRIKoZDXcewIITXnE3Ibb/sBC6wL/7I4P80M5Rk+9z/5Tk+hj01u00ca0jnmoh3sVfigu8/vWnxgpGtEsoDZb3J/paXPqC+O919+YSmNlHVMN/o/ngFp0GTJPSe2Rz9xmOkLvsKRJuwrbNNE8jU1RYcA3PUoj/hqND2rTGrI9f2i/ksOSVLHF5oc6Y33OtLsTHQUfymEJBBOlNDyQNRkrOVkVOgD+aO0dTklkS7iDFjo/UjlwRW8v3aB+ys7FxX/lQut1KWXBGIdpPD6B5h3gCfV9HOqWzlyqPC3XrNKN8OGuc/5iimw7NEx9/xP5ojgjdoL/RNZlbIp8k0jrqzST+mxyonmKUQZhiI76wyShnnxAfyl8GTNgkHXzBtM4y04lrLNDVU+onl1vdV9b2Exq80ItsYt0l4dkWAJGAqPYcxOfbuE3EZTIPApuQ6ZHyl6e5XDuQ2Vq+LN67GACqKt+T34LVULVF+kqV6J3ZT+wumlBag8lYyEwAJR8k6PDrAgX9MkL8yZpvJkAa7gwzV0ItN1Ka1N8B6laxhT1gz+IBFGjEwpmnuoGr0ZV5gOA1+Q5jUnkvYHB9x6Lc1akzVghjp6UqdRci6gPvnaWVY5Fjt7sU2hvEHWWG0Ltg+KwtoJAqyxbiABFOro8uYk=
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
segment count of exactly one.

The reason is that the first user zswap will only allocate the
extra memory if the underlying algorithm supports segmentation,
and otherwise only one segment will be given at a time.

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
 crypto/acompress.c                  | 45 +++++++++++++++++++++++++++--
 include/crypto/acompress.h          |  5 ++--
 include/crypto/internal/acompress.h |  4 +--
 include/linux/crypto.h              |  2 +-
 4 files changed, 48 insertions(+), 8 deletions(-)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index c8b4b8589769..fb9672ebbe69 100644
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
@@ -279,10 +287,36 @@ int crypto_acomp_compress(struct acomp_req *req)
 {
 	struct crypto_acomp *tfm = crypto_acomp_reqtfm(req);
 
+	if (likely((req->unit_size == req->slen) && acomp_request_issg(req) &&
+		    !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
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
@@ -293,8 +327,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
 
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


