Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53DE8606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaFcAvYs
Received: by kanga.kvack.org (Postfix)
	id D427B6B05B9; Tue, 15 Dec 2026 03:42:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D19F86B05BA; Tue, 15 Dec 2026 03:42:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C08BC6B05BB; Tue, 15 Dec 2026 03:42:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 91B186B05B9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:42:35 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 7984EC0E72
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:34 +0000 (UTC)
X-FDA: 85545576228.19.A9F9175
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	by imf22.hostedemail.com (Postfix) with ESMTP id 9284EC0008
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:32 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KaFcAvYs;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.174 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324152;
	b=DH3+9mPHhSiGACoJBO2lYJO2SY1T0c1mCUA4rLA5PewcLGwc96UgdBniuWgA7HLROgtFjo
	vjVjs23IESQfEP3j5tmYk5RwZqtiwJnAJ5mPv3EcJoCo4sU7wJqAQL726RGabsEgqozLII
	WVCm4hFlKrglYZnGK2rQZDMVfI2JFcc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324152;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zJuVm6PrmMWAhvDYAMvmmviTGO8Ts5SHfNZHQez861E=;
	b=EqzetzZ1imo/1Ec7q7k4yaJ3sXAeYQbIC02/KiE8eY01IzjEF0DYvnEVVZu5lJ9i4iiUWX
	e9aKtPCaff0f1qXhsEwQtjtAf4VzHQrh28lKVmJk90KlLeX1QkQGHcv9gQLJ7UQqFE+DNk
	nG8XxPhL3YuQLnp74o7dMlhkLAehQhg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KaFcAvYs;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.174 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso893198eec.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324151; x=1797928951; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJuVm6PrmMWAhvDYAMvmmviTGO8Ts5SHfNZHQez861E=;
        b=KaFcAvYsrjThDAF/Y3nvROyqFuezXC/QeEKotzQOlk6DCvgi+X/7WDgHuXgnPYVgtj
         ys29g8egjamxT22e4T0zrt9QhhG1Petc35qd+m2YLHeOhKos+xjeefkVoNfjsaJdsC9l
         aucckIbJ1GsKQfuk3icdzNtgMfKEGCzudp0ik5MY3MeuFw5dp7XMd9Mg4okmszAwrwe+
         kIUgx/8dGsDQMS4WhZN+w7xPLbxWPB7piPsWgx4TbqjURm59Ixn/3bJutT+OpcaDIW7o
         Ig/TCE5tujY5sG69HWi+6BeQEAdZjWADlnPTagtGl1STmdRbLnw2u3cpo8tWog5IKpYV
         hXsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324151; x=1797928951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJuVm6PrmMWAhvDYAMvmmviTGO8Ts5SHfNZHQez861E=;
        b=Urh+ffyJwdqNbrBCkWYyf3EPKQRNZRasV/Fqe9eri4qeASAo6cu18ZlhmXW4tbzxOZ
         VWGqwLtGUC98qOroooxpfyq/HGU/Md9HwcK18eFY95C086BgsBfJ3mrp2sVm+4AV+vUc
         yovyOd30f+Z03HFLwJnpvlI6PKPaz3vc7raZ+dxfUPz+GeTsApeoWb5g+L9mPUkK1TVV
         ppjSLs9iCQUQgdIwUmD/Yw9rGPEuIkQsZzdnrZmQmx0OsaLCgVI/9BQDX97ujz1+Bc/X
         NX4rHNfEU4vF2x1wjsIgKO7PowqhJmXJLQzIwDNU5EPznpl8MIuSvfxhE9lDaaMMZAkV
         uLLg==
X-Forwarded-Encrypted: i=1; AL+hErF36Mtf0kZVLdG9kC6hQw6Gi5hDDbK1HYyPBz75vibXitfxjFE61nSnX2GYkyZKK2YWF1FvgXhGjw==@kvack.org
X-Gm-Message-State: AB4q+uGLn9KeMM5RoMal+ThXzLf7YLaCRXWx0pPRC6r54kgTyhxAAsti
	0OXpIzS38bahrhUtpstrkkPNLqC9+usrZ1H5wcIHEhqskBZ/Jy1G0Nxh
X-Gm-Gg: AZFdTZeyojykvXUunbdJAuOVGL/l7ZkJGw6Jr1kIEOBXosJmS3wpLn3RMaVUFOhz9u6
	FW8azfuofOCFodGg7AZCYBAveg+RSxT7CPLazvsFexZA7F3DZAcECCdoE4WM4SYnfyITjE/Gc7D
	IhrlWPa/S88TNMnHwzLS0O7JQfvIVUFk8EWZt3ih/1V+yofAyOCg2+/aYXzi68R+vetTJ3LrFkd
	SxXMznJCyYs7nO0DMtsRrwBdMGFtL8tJsd2DzNYobtmyF0E8LpbaObaPnYBiBS5SOmNswg7hPBF
	gZogSb57UKzBF30NZnZFKfQVtIj3+5ecYnPbbGZhfsusMucstQJVop+FngYVe1H3ZHB+TzthPU6
	yTF60oyMONiGXcaW8xeKTH5wh2tOhYnkS7jssBW3gDGY4YJn0f6qbhKwAkJctPzZf+j/8zrNct/
	uVkEeT+NlwBNe5IpT5hnigc4M+jFafD5JNyQKbJSY2erS40f7TZackkGGq/i1C1fdcSse1gIZx3
	1p1CQI2o79ISbBUEmpFUw6Qys0SSbmZupjcCh3uufPe0vlChuEgOaOAFAXJRPSr+UhgbcyqdqBz
	xHOlXkORs9qdbVKE6J1vC2Y3erQYq5HAqFRcftb8EQ==
X-Received: by 2002:a05:7300:6417:b0:389:a95f:28ed with SMTP id 5a478bee46e88-38a40adea7amr2003671eec.11.1797324151238;
        Tue, 15 Dec 2026 00:42:31 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:30 -0800 (PST)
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
Subject: [PATCH v7 06/10] crypto: acomp - Define a unit_size in struct acomp_req to enable batching mm: zswap: Set the unit size for zswap to PAGE_SIZE
Date: Tue, 15 Dec 2026 00:42:12 -0800
Message-Id: <20261215084216.426-7-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: i6ayps5qc77pgdd1iceggcdhcps7codp
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 9284EC0008
X-HE-Tag: 1797324152-43922
X-HE-Meta: U2FsdGVkX1/eX3ZL50u+RfW2sUD9u7Fb3L4wlwsW1yA6idpOXPoOj0MiyBlID5ycQHDgSlvTwa6M8gNl4zOQh/4pvwiJ1NSsCznTTkqsfc+aBB+3CxYA0C+zIQs5G2bWXp4R9cJLlojwzQdq8mXJaTDGdEkG4/rB+6py1KzDIa+IFozv7m7FBMh/Bi4Nf5eTWkDg4xwvJMOBw/7qSLqxEreAs4YxSdhMIaIAFQaMzoopl8pO6iZydAXsYv+BeReKOFOgc4O7zVfEOi0BvVmilBd1XiwCoFYUTJXgmvyIysTIJQvdRcFHWxp2oujS7bcmeP75/jZm+PLZ05RBinaiT/6MjaoZ7/VxMNCR8cWsRM1bKB+Iphde+OJmyWWs6lHVkUctYKYZGjDOHGm30AcbB8/hbBxOlx5yLhBeVaOzaer4MWExn+vuoErpki1CflUn3EcyHzyKPXwQpIKd/OF8uD+OZw534QX3tThfSDTGA7m1pYYPG4n5h47IYr9ZHL9o7fdzVeqTsYqw00kqhH0MpXn2M5awcdQ4Kw3y4nneZYKDPfZQmJ35wAWPSNbMxAVAxnCTIeDFhCWslp8kJ7e+/nrEeMcQ1f0bGVlLe6XCmeB0cLBrKOzrRkJYOYg3dKDEKcrbR7mvAtzh7egYxm9IlGFSBLSoQifIbXTRAGo9nPPaMgXG7J3WF/R14fvLGusxhTrqh2KT8i7neVt/4MMmYpDR/O/aX/QVK1J2l3pfXxKrEIG6JUwxdmheWUq1+LniI0XSDen3PscV8lpd4+J6acpvnTY3K/QQkGPdoL+6z1OxtDz9NtoB4NM2TPZUeaEVgMug0hLLzXs5pL2teJBt0bHGwa0k/F/a/t8Bn8+sLAzGh6mV72/HkKIkYYdOp98GlKXaU1qKMCDSc/y1gfc5ixUbEeP+QT7aIdBce0ooU6ulGYH6yoWim1GxpZ0FDumtK9nsSApkqomPdaocWbh
 vuO+J+bP
 5CRRwKWFU4sm6f2xo6sTbViSQkPplvhPxJmx9xWz48Kh+UVnqscNhhlD314yWvdTeQ5GijGa6HJFVT6I0VW9O79z+YnfcbUYiod9tGwcGfi14qKPnRgeaYgthYJEGe2hT/TjsjYSr39WVtcOJ/5wZE+VR5+bGqEhmBrEl0ZFQV7ZAc3s3M25AIyynQGoOxAmcjQchQBkVcr6Y9AwVSeqrJk+xL+XTF6SsQIeCdIGychh0amxv+EIcV+B3Nx/YFBzh8Y5jnn++wdNiugtZhCYqY/OH3xIZ47t6A0mmjUjh5n9YrFdRt2BPBPE0GFlY/fMHJxL7xGn3Gw+Pt0vO7bvW24mH6bzE4Iy/6JbM0qPpkPDFS1z5tmoj7lna2WpOjTCFwe88JaY9XyXYuTAXPK3xA07W1gFwIAQ4oYzus00u8A2YANukEoiYLDg/RNMCqBrymkMPvUd6WdAJZdVeySbuI4xFLpP1EOobnzJqCuU4lUpaylmv9qoWmOHd2XhyeoeyFKXFERFuy6bih+FJqpA80lN3EGAmHydcgWpuP1e94qbQ1E8idwipbgz9cR+RndmyDFH4EK0usuew2FGjiyqtbBH0lIy9GOn4fJaHZd38nO3k11cCL5DVumrz5+zcA4Nfx4rEPDULcVA8chxRlHxXWR1HS0XhE81Ko2tCPM7X/c7HhSYX2kDA5AiMAqblLRQU9PjEjc+eCxAzAQFrbpxKoZrmvMuJSeBxq9Bt3C8RRNqANlz6fxenjXSXxpVLvjnOCyJg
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
index e74e7d72c8b6..26f08f143b6a 100644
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


