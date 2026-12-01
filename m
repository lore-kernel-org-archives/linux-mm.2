Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C06AC606A6B9
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 05:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUBzJHT5
Received: by kanga.kvack.org (Postfix)
	id A18466B00EF; Tue,  1 Dec 2026 00:37:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9F0486B05B1; Tue,  1 Dec 2026 00:37:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DEAC6B05B2; Tue,  1 Dec 2026 00:37:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 58C1C6B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:37:27 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BD56FA0D7F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:26 +0000 (UTC)
X-FDA: 85494306492.14.20550EA
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	by imf30.hostedemail.com (Postfix) with ESMTP id EF4A780002
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:24 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lUBzJHT5;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796103445;
	b=ajKzkS9/qxwo/vNdPmN+1nx+NbYYMheUwtr9PfkkLuoxvSl3+ytPXZ4cuAEdSqqm5c2LA3
	M34BgFM1eVSdvAYpmaiD8kQEnvr16IYohZZewFnM3TJ/8m8EX82BSBsrb2FFsuohqRvV/x
	wX34r6l78zKeDeSH3do99FKU5J00tvA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796103445;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EegI3cdZx1bFhbbZNqPr4wp9LvzQ63sG0Fl3CUuMJsg=;
	b=hlV7xgrjFAi1Dar2RmWg2PxFm43tnIcy87u8a79c2ZCtPusJVrzhpQdNCofSC/BjS7hmYX
	zctBE42UjkiggQKVj422eE51GshQHzzkBthLh1wKp9I68avFubfZ4UlOTLnT4+geqDXYqf
	pawW2N8LdzvXOphCxemMRidW4O5pndg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=lUBzJHT5;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b546061d58so1650317c88.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103444; x=1796708244; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EegI3cdZx1bFhbbZNqPr4wp9LvzQ63sG0Fl3CUuMJsg=;
        b=lUBzJHT5VFNGH60GtH0sp8+cLS/uG5Tw+43KU7TLI4RUBfGZ/lYUqxPP59SMxyysp9
         3z3O/na4DjOgXFyoHZVAzlNJZRA06q8he6WhyapGufxRGj2s9wmLeuTt3ZnzidTSDlLw
         3qO81f+JmvyLm4MnAacgMJydyK3ZQMvMLMXlCBeoT76QVq10iMvHU2dAOnjr7MLkOfBC
         In6E7IO0Yl/U5dvZgceQ/EYNHxVWG/jfIUpxRNPFtRthCsxFbGriOUi4F3OHDhJO0xce
         jiJZ9xuvqRqM8XAVO6XVWPQPendWPkHQK3ZRKUgRoXlCVkNwHHGNbIRSUa6PVTjyCvOk
         vLHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103444; x=1796708244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EegI3cdZx1bFhbbZNqPr4wp9LvzQ63sG0Fl3CUuMJsg=;
        b=QJER3YEPEdnEESxUk+P59qyEIWvVsxcBXJaz1iWyKaXJrHqhDOgU68hXcOX88xBuQ2
         8CXi3vgMM3zAzxuZY7fHuAt+sop2EIzNxngi1inwyXLBoiT+PZHrF3JOz4USKLLIgqCp
         W/VQwm2U6Feoe47yb80q+iC/LBJRryyfQuopw235m/PMEWlVZ8GAZrFZX477zf8fJDFT
         5hpjlVL5xweO8SwVzM30142FDoe790nkre6KnijD6IS83krCXSfCcrbCath2pwOuDdh8
         G3t+sZ8UcV/OB8K2xK9tcpufyKoYkbMs9UFs+JDv0FvvsIqftuGl5eIWhR5JtafFhE4s
         2qyg==
X-Forwarded-Encrypted: i=1; AL+hErFOMUTCcEU7ePhXFPxSxQqg/tVtBgQCPDvtz2JcMJoTSgAWjmHulwKQHlktYpUJN7c5qxNohSROXQ==@kvack.org
X-Gm-Message-State: APuU4Z9cXtrZIeKj1oezdQj35JmfpZuHw514flDipd1dpB36RhK6noQK
	53a9+U2Ad6MurcsgWF8udlsrJXnF3DEqstwGB+Ku4NsPSNMQX3mtr3JPuoogrHEM
X-Gm-Gg: AZFdTZfTMJ6KU2ozSqdJUgqHkmnjQO9zMWwK3mCQIgmhzp739bqWxkc2iYXroc4ym0a
	5OZjHoHw1/5kbDFWkhvfMj0Z+E7Es1usNPa20svWiO10E3GIu8TSJm3T1na1Ym3GjflW0Bs7vUd
	uTM+PcYbR7eB8jklf8D7aPu7PpIeHaxH/3akD5cjj8Vja8VqnJNixkjXhgISYjJthD9sIl97N0y
	znv2aKCNyKtmwHdz/vQNqK4BPfultwWvqKFsX2ofRK3BTT0Tcb1wIK1Xl1+zDfTMFioWII3i8LN
	fAG3qcNLJmfv2t5T50r8x5/FbuWoPF2jinY41nYD6NAoCE3eTJsckDlhVN6jkYw0qF6qY7DkBTQ
	UjY6tJ6yFR8ZSQmUJLdzkMkbRuOMQIQKzj+L7tIET9LzMTle99oLqnC7mTzUIo8VjTENoE6WiAX
	chSXXrkDvYzNPQ4F3JrAIxMkHlIKTiCOJeGTpczSaDCHzXUA67KAsut9Zjpj54yf1uFcTRg8uhx
	ueiNWuQB6ymBQbWDUnI724EgooxoqNe3C8P3LrNvfSxeWavDu7By6uCPpmISRzqH6m/lW2zH6u6
	e5MM7v1T7Oo8GjmHgwdhkTE8kn0xm/Kd759XsTW9Pw==
X-Received: by 2002:a05:701b:2902:b0:1b5:8a69:cc65 with SMTP id a92af1059eb24-1b58a69efddmr16829785c88.4.1796103443746;
        Mon, 30 Nov 2026 21:37:23 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm81183292c88.1.2026.11.30.21.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:37:23 -0800 (PST)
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
Subject: [PATCH v5 1/9] crypto: acomp - Define a unit_size in struct acomp_req to enable batching. mm: zswap: Set the unit size for zswap to PAGE_SIZE.
Date: Mon, 30 Nov 2026 21:37:03 -0800
Message-Id: <20261201053711.8090-2-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xw47ifhwnfrcgpjmkm34e7imf7uakxok
X-Rspamd-Queue-Id: EF4A780002
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796103444-374907
X-HE-Meta: U2FsdGVkX19/FfJqlVl5bFR/8QZIPDCrR54Nx0dVQ0lgt89NbnLlNDehu3QpkdYuaxz5e0/Ut25YfWf2LaeN622TKc7Fzh5sMMOInIuosxOP0cp+qE4fCeGyGHdWrjk9bD5OAg8+5JJ7y1vn1H6oPSbsExjSNquddDQgHJDlgqhgDhxl9GQpaZOfft3KjpxddN14+RqX2tvhYr5WuFRbunFMKT5ZkQsIf0aSvcGK6Qe6bXXtarr93g0IkuFdYVeORi8ImJYnI8sHi0QuAfEEHmd+8vcqLnWQdEPvfyR3pmQK+dUYG7PUJijnEQb4Otk3jUnkQDiBkYnVpsKr4tKLCE3Wdf4U3OdnvhCg1hs2cJDQ52tFmw96tQG2jmrnIagGuH8a+mfZWihzWRLez1OPJku4ADX3g/g+XJcOjxz9HF5/cbSa+limvQ8zP5jA+3dg6KjXQIN2ldAfSCdyUXdDnUxcH+pRIg2wCHe0WEiH4Y7sU8taeuNQE1vCQFhIgV/zyI560nbeNLaYrMdKxIRCYAvmsjVnItWdu8gq0t7hORO05XWPnFyrmH+lGaYzmiL/d2XjRbHHWLMMWxBtBOBpxxEvQiKgwn0QAE57PWoCh3MfQ+ewRSx+jIDcfz78hCigVU/tvp3CmvduM6JhB5xVDep2aT/GwR7fynLSS8AKa3AcVZ59i4vSvS7dOTimslaO2HuE0z4s1YwXwWVl6QrXmMU2tcV88esfykoMYOs/3bSiHYgHtqDowIRx7AQbdYZBAmBkZSCZYTyz8fmxHzTfhf+ucWJwoEGsqpwp0y2H8WpdkClUkiaLmAXTjLrfN8YBJqDpqUXyvCnzi5vfwyRgwTgcFRd3yAV1/mnG3OtIregnEg7hP7uTGCNJtn80u0/v3hsVV0LFgXYi8Sunx7F6kkb2HYdj3daS/HZXCQCULuTcPlVxQwXHfBKLmEIwCiuy8+H8p+2xPUhOTAFBGui
 MgTi0Na/
 2UWp1vBsbVMi7E3AgjMpNd09wzlUSzbW3KSjolQhlLKMaZf59bDLYO76V20mlYgK5PPgGklL3u2EtuGy+GULcB3ua4EeuT3GADoNJAat9e/bBEYoZz1mUVIjeYL4b4ZunStXaICnIsYRZJpvL5lV/4rApEuY79tx5PEVP9lC4f2jUs3fLB1OIChB88nSPpH0F99aZxwHdatHqxVIRlSIpW1mUrpFjowYoqCRIRget3RJDmyr4Tq5nokNV9mPmJyGlTsDTvdu87aVV+9QvF0BqYRSfb71pqOnYh2agmLBj9maMRJCoLTPTQWJa0NaxzaBWOiFnr/0DjMLBnjEhK3hy75UuiEQFkJhV2PhU6W71nUjG2QbKcZOGmqvZ5TqmHlCp0hKVdSzDOez6olUZGaOzTIKXUq59bqTwcAEVRYa/KUUJmXEzz4oFkBJCX6VAiKqxFsosLRyvEqYLsucMh4MBrSLD2nYOYBg7eiK2yWClFEbwO3ouy19ZFQtHo/rL4PKZ/LtpQPDtolvg3zSI8IolH2l7QA6P/tbOE/CcII1TkOmXVcm8e1uSBu63/LsiLszNIa9GM1Tq7m8Abk6eRv6x42mcdrYlB94hLBsakXqBWGgtrSAWL+ulkBejPU0F3Y0ZeZOb+WHYaACVFrTrngdVvLWkKUVtxVeruEtzRV2VUK1yqNZhEvzFND+tuWXG60I+OsnWaL4p3Nz5nF/VApxxqLCoWk8hD2K2CDTqLGbevDyqdFHDjjdpPzcy0rzVeECgykbJ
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
index 6a66b898ab47..9ee20b576eff 100644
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


