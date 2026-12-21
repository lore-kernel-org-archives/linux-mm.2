Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1D3F606A686
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nE50HKp3
Received: by kanga.kvack.org (Postfix)
	id E0B206B05BD; Mon, 21 Dec 2026 01:43:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DBC336B05BE; Mon, 21 Dec 2026 01:43:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD19D6B05BF; Mon, 21 Dec 2026 01:43:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 973D66B05BD
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:43:07 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E9A5C405F1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:43:06 +0000 (UTC)
X-FDA: 85567047972.18.F63ACCA
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	by imf14.hostedemail.com (Postfix) with ESMTP id 20438100004
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:43:04 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nE50HKp3;
	spf=pass (imf14.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.171 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797835385;
	b=3cq8eqFfS/e+f83d0MaQmel3cwb6UgSdd9rWLK/77hbTgv2wYNftOkbqBSzOSoHXD38dk3
	mk+9U2P+Xs9RqD5ki9ChG0DfW7Ffz9tlCJzJgwyk2aCAuqRp5gJJ65Ww2TPeQ72HWqI2uW
	Ki7Ehwi2xi/6ePulOj+2MTZpa0Xpaxw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797835385;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WhpyRWeRFgLJ43L8n0HJc4UyTSiWHY8lWV6B+Vmf6Sc=;
	b=LMFBLh4ZCXjU0/SaXiU5gtVSpFXA8Llzb4pXTDoF7rwn3oHyGpb253YGx85xPiE2s6K9zt
	o+Cfeg3j+3F84MYInTcuZ/bybfk9LTLHoBgmy+IIZxNv85DG3tVCXesNHrBUv78olW0e6s
	zohC89YgbDrXcPViIIlJ86CGKFOO2CY=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nE50HKp3;
	spf=pass (imf14.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.171 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so8257158eec.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835384; x=1798440184; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WhpyRWeRFgLJ43L8n0HJc4UyTSiWHY8lWV6B+Vmf6Sc=;
        b=nE50HKp3R/FdikjMBJrY6KNnBXAaxxfWrd2K2HM61aK98FjBILpXrLKFG1EFor6XaA
         kCePUGcbwb6VvDwrG+l7yXjcClQZHfxTvN/euCxH2hMQ+o2Tuy9+0N8N/yoV5ICAVgEB
         Pva6Y5v8xtw1vEAd/6V7UENc7Z2o3V+in04LBwovAymj0X4DcDOkArqRdGneLIspDztj
         UEpko/Xd1pVHoM7YTIOBYqrwTarYyGiiW7r3ibK6oOzwnljVOS68JGLTgpC7gZwrrXDK
         OJOuzF72U0GQ/S7pN/v+9OrRi6O4UgemAvXTr/bDB0aePQFAOXH1tQvjPGEn3NHsbsRU
         eBlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835384; x=1798440184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WhpyRWeRFgLJ43L8n0HJc4UyTSiWHY8lWV6B+Vmf6Sc=;
        b=AR5E5IzkKBCXQ1F0xg1VrHy2ZQDHB3RAMlb3wOG/A9ZZqb17umvEMqIeyFy0Rf2Raw
         yLIhda7F+TLw3ul8Lvq9YvezFIitkCp33CmKFtz9v2o37O2w5w1iqEqL4VLZ/5kf6pHj
         H18GKH8o6WHm2yY5CLkEBQlkUkXcLXQzYaRNCfnZFHiHfKRZP6Q8KSpkk5icvvXavI96
         VB+Xk57Gr9/vJt1leHmOSk4608lS4yRpsJH9r+bu9UydxmYRUXlHo5WgtEOSWThzIICQ
         pGFpMF4qKoq1JPgpsM7lTIaGf/abwG40q+s41rTECUT+qA5mUNgsIPVklbxnjqEVYDkO
         xZ2w==
X-Forwarded-Encrypted: i=1; AL+hErHCHIZF5AoYAA7bE+vveLqeErNgC6cfdyowZUOmSFKblenBUTgtufnUFd9AvlX997ZB6xuuQs9uoA==@kvack.org
X-Gm-Message-State: AB4q+uGSiDESRV3wVsrRIY3iEgRHkVtbZh4dVw1BctbuXXi47fzwXy8o
	XtaJc2Cx8/Gp3Bm4TnGsQ0aeIwfn/5Py4Dfm0tpCUVRG6NBNJfbHvp3R
X-Gm-Gg: AZFdTZdJimDP5fBD7ASug2PKwbyXaEFmDX9onrbbyTgNFVnznJm/iCdflUaaajxTYJx
	dQbaNjxyPXZT2cn10AZ20L8W5W+WaqV13oBd6LlpKf/t+jxQoObIJvTYCQ0KAlGLHCEM5zEU1Tf
	pbvSqqnQZVJlCzJayACXjiaV1pPHL3Q1x/wd/1scwIyJP/cKEmsQR1xxGIwH5QtBsL47PTRl2lE
	I7GcWP5NqcSzow/Ibi7LhjBUL/HBmxsWOQE67Cu6Lp1/iDnUfR7KIFl2FriRTFhtlk3hVPbo5R6
	61g7ZfuFEHIJbhkRiPRN0z6E7wAzYgIMixtXBtB8aaGDMM3BFcKHT0IROh/f2CiC1ah7Pr+d9IF
	vpvqgOHeVTydqzxCJdiiwFLnolLkbVEYUEgQHCD3u9r0nkAexqtW5h1eTELoJJ1sF7jWsWtwxsI
	ivZnlMOWy+zk2rdZCRbqXAdhEBFuxpqHQTQwJLZMhu8rzwkG9kClUWngAhi7OeRFyAnxegTX0fk
	l3bKoxo6y6mmeJH/FiaQp2DK62v++A7qkekcFPUzCxyKAGvKftmgFLbtTlCGaKJUhISr7la0wY0
	bkHvLtr2/hk4f+egP73FvYr0n1deWUOGX1VDDBNWQrt3tT2yexoTJRX+weJc8sQ=
X-Received: by 2002:a05:7300:a14b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a9a371586mr8665169eec.12.1797835383842;
        Sun, 20 Dec 2026 22:43:03 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:03 -0800 (PST)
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
Subject: [PATCH v8 06/10] crypto: acomp - Define a unit_size in struct acomp_req to enable batching mm: zswap: Set the unit size for zswap to PAGE_SIZE
Date: Sun, 20 Dec 2026 22:42:34 -0800
Message-Id: <20261221064238.7333-7-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 20438100004
X-Rspamd-Server: rspam03
X-Stat-Signature: n5icn7n4cfembwkgrbit8s9m5ewqzzxc
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797835384-588526
X-HE-Meta: U2FsdGVkX184r2Lg7iFIxd5QnI5t7SnndCX3I6Z3zQVtTVe6FNoRH+qXsPCTYL7uGfXPlC5MPqY/Zmj4LcS/WuHQqd19IAiPpVMFL1b3Vd0uwsvPfJnod7IhjMA6/OZzFLGoLa/8XTdfwRLCsteVsKYYHbTwVfSiOR8+G5I0m4JFvm30G1VVCKvYt66ERM9JSeQuiR82AdBPe+idfE4DusFBj3rufNVK4+TTEiYeJ+1gTB6VxC3a6wj0MXfMDm4XX9sFM/cHVV6Nz369JNq8htoyrHyg39noNTArmZRwWFJmbug99NCkpGJbTdn8fOsK5c7ZIOXiXX87DMVlCO90TqmCuUldoG1b4TmdNt9ernaigwoc+hxgS3FRfe+0a7e3LwHN6x/Ps5jGkiLhtq0Ov8YDHMn0Dv5FGZ+ctRn6m3gYfYHs2vkcQGipWd4itgalQu2tdUmc/f8Ol5nGeqoPw6SUYah91y4s3zHOdELelHvr7YPJxheUZX4Y0EB/5oPUutCps02uPbhyb2np++HDG7dPLotK5LEAh/C9iRrz55KOrEnP+JencT+v5L55iPhaYq/un0eDqyrOzKVciwI67wmSXGKokk3GdyiXfZkn0D2kVB+0l4+w4qnLSruOi5VhdreaQbMMnHBN2WN4cryY8dh4Ku5Sf3PzpVccTwSaiOb/6b87KE+xq5QnxFbywNaNZSGi627Msnwncl5MBT/lRSBKM11qu5wtpWX1jcdkFmRVijYVvtwA2Jf+S2wCc/9yXFAONA/JawsWzJnAVlKYSEGVdM5uCbG79HExp+bmRbKxQrsuWJ6sw82HpD0H+eEHaI2bOjZeozq3MUNmL93EUPARC6hjEsQeCXBCw+agmfqrAlthGTn431Ojo3mqpmFrQS5w8VdKmxsQ1D8g6Efop23KsMqnAote0yNZa4DlQR+28F56WdJlSAW3r1sMODhhzyhPkrbCxwsVTJ4H807
 //iwTgD2
 X1MZIDieAgxUuE9d+L0H1530B6A6J3bjF0dhYqsG3INB1YZgBJL5dD6TsrSCNErsv6y0jZeMkRVLqzGl7MgKaIyH9rxr9iot9ypEgQIB2RN9pWXAL9G291LNXZw2vvFJpPb+LgZ8HEffngl80oQo6itCQMik4qe81pik9VmZS8gNn/lxnFZO5qFozO1uml7fvwoRhZyzcz17tglbulonF1RFgUQsvnKDI/Q7OE4zxit6fNarE2ED8WLtl8M6S9iOVBjWEqGPGSsRitKPhMQYjKXqa+DHMbE1LhEFPw8vP7RNm4GFbmw8O6Y/9pwi6LFJxTuAsGYGC1NnYRrZJT6Wgp+Q/9/wdWiq3kWOAQTe3FEOh7d0kjD6ih7QjGOY9Rt+yBsFK/fRtqi191Xw+F3ke6oLKY/yV7FeIOkNw4BVpojd2kvdqtFYMyMhLG6ebbDtp7THHktgcP8bp1VEPGHwGeVy7vDO9LTbNVPjK7kl54FOTHOmSpViDDvdxvWyInt7XB/+tI2Ln0Lk4BQmiJ1V1k4qgHKf+j5Y0XrnIDPI1tWVDO16i12xjgawDYofAd+PVNcUDefF1g9dXHfNDlydlh+9coffxLjn4tLw/5TsDAvy/bqcBIWsXCEHawSdNWS10/RxBwez6PuSGOUOPPxxm6TO3Y1omT3kPJgLd4oO7W/OqZ+cApega+gHhqjMMi5yhHfGIdki8mJt+pL33Xcz8qLmoYyC5Z1SaKFfIggC3qkemPKemat0KmkAPRv7Mqti3ALbi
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
 include/crypto/acompress.h          | 49 +++++++++++++++++++++++++++++
 include/crypto/internal/acompress.h |  1 +
 mm/zswap.c                          |  6 ++++
 3 files changed, 56 insertions(+)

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
index 69faa4dfa81d..e84ef2739502 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -857,6 +857,12 @@ static int zswap_acomp_req_init(struct zswap_acomp_req *areq,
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


