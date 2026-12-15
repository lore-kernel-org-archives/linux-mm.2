Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26151606A326
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 08:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6kHyv/h
Received: by kanga.kvack.org (Postfix)
	id DB7A46B05BA; Tue, 15 Dec 2026 03:42:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D83966B05BB; Tue, 15 Dec 2026 03:42:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C08746B05BC; Tue, 15 Dec 2026 03:42:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4A5A56B05BA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:42:36 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D0D8DA0DF0
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:35 +0000 (UTC)
X-FDA: 85545576270.08.C1A76A4
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	by imf25.hostedemail.com (Postfix) with ESMTP id 06EF9A000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:33 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="x6kHyv/h";
	spf=pass (imf25.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797324154;
	b=4jc23JklQnoEdf0rx7KvOJtkkUixzqgGyhDWdFWWJduP4O2YGXAv9qj+Fn6c3msXCWYNwM
	FaKkCfjfHFdq8gxo8aYZLjxgVv87o2CwBd8hsoopL9BSDxqjD/4WLA4kt3TMxSdqgdXIPT
	XmRjAGukA06rAzONDsZV2H/c3Z/CvKs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797324154;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
	b=P+WtfR5/zCH+fmfIHxOMrckoUocbl8l/QLygFnsFqhmRa4lrgWyYJPRieYprPJCrb9NGno
	R3Te9trkb0HVGyX1igHNvAZ2co0mbGLID6FuyLlaLi0Reo2IsNAVTePjRq5v8bpr2CcorP
	GJini9LAM/k/ywEJICGRxf6ZrvH/WQU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="x6kHyv/h";
	spf=pass (imf25.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so640399c88.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 00:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324153; x=1797928953; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=x6kHyv/hFzhVydTmd1wWiMpwxMnVO6y3gQ8pk5G9pZDdyCpTogUrhc+oslSP5bGzv9
         lQMhKg9W/m03itPrlCiNHwXrdHbuGn/R7kxghsoa/zT2vUyxn5YD24OtA2C1iPHF5n3r
         yia8elpvWuFbfu64MEVesoj+i9vDA5vBaAo/Iux51A9bPxd/3yypuC6h7UAq+QOIcAk9
         G2to9xnty2Su5c5lChR/VTIg0qKOsEiDn7O5yLwoKzkC2DAhklFJheRjXul++sM86LLZ
         UWEjlzkkX2nFTiOyt/sgcLI0iGvyD0f3aEUU7bxp0tVTkmxv+lutzJSDnZQ8948M/uvP
         kITA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324153; x=1797928953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=mHJ1Pix420EYGw0qxWL+TKBeyrvVqMwtWOCIJUBbppMyxr+NVjTMulRrPlHQA+y2/j
         YQyzg2NlQzE9gUjLkgywxmnFTMoXbkIUKEfsWjy8gVIqICZpNhxB5aqDXSIF7rLjHO1I
         4/J3y8NtWdQUs9reY0lAwVvSjQl4CUGIt3h4osrNq9g48EFkddwIwI2cJniHOZV5fGsi
         v6+FPSB2BfFoMskQ9YrsuvqrqxltSqrysTH/QS1yYmkNowpzy8q8JmbEYwg2cKLTa6Fb
         oQS9MWx+r58MU+Lxw/6eO8L05FLKZdJOC91yz325IiUNvnN2AFvyrNSk562xL5xBSsy/
         ToMw==
X-Forwarded-Encrypted: i=1; AL+hErHBFwphTCHyRexoEdC6PbO4+taFu85kRTbRMJBYAyfeW8yCkjVx1/3W0dNq25leRSob1ifNG+DUVA==@kvack.org
X-Gm-Message-State: APuU4Z9L5579agi/cC2AKWQloxzuL4Is0LLr0DSe/rq7QzWgKiHaX0S2
	/PKMijO8tJLBYAGUbn56Jkej7e+Qk6xxu5hRMa8S7a8fkjSyHacc3DW3
X-Gm-Gg: AZFdTZdNC/n9VAU3rRqyVfB6H2O6N8ZiEWG3dDjTTGEETMKT//svlh5sZxfl+DKwANY
	hfjhdxlGYwDZpgcHC6u8VPt+dLKwbvx6oynzDF/5eyQPRDj4rOaHpsj9/hURyYmpTnwB2Og1KnU
	WfdfGcYi7PTamZ1iy1JnAfvjZI2LQZr3Zu+F45JHT03GI6ltzN6OfErA94ekCruiJGubLynUfLh
	8jYCosf+Xa4tDLtctEXrm3vuoMfKxGY8c02+diXCeYjyCwCHdo4v2W6PjY8ZRLeetO3Jb/uosab
	QN+Ik9v4AKKlmp+YbZBIOXbC/hPZYYelf4ZW3VzmH8m7gc8siYvP36eun7HnLgEpirWF/BKO6Dt
	6bvyiG3ARMHTWeW4qYzKsF+Vg09jVod8RQX/2mZQCIGjvgTxpU0f7cWOvnKH3nT2BNJPRS6BoxR
	qRTc6O9vlQaBI0BsJSbnynhy+H7ToxUzJI4Kqt5qBFXt1zO4e/8gqu/KIjwV4CRdLmp2IPKDyZ3
	HvAgx660Q6jqd0QbmOiZ/2uxD43BTV+c4YNI5UksS3rNjnvj3UUhLaak6FAq2HsUVpPhxBj3KNZ
	h+NMdg2JnUBMuGKAvKmsSQf073G3iAuSnFg6q+MSZQ==
X-Received: by 2002:a05:701a:cbe2:10b0:1b5:dc3:209b with SMTP id a92af1059eb24-1b6252bb8e4mr6773861c88.22.1797324152808;
        Tue, 15 Dec 2026 00:42:32 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:32 -0800 (PST)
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
Subject: [PATCH v7 07/10] crypto: acomp - Add bit to indicate segmentation support
Date: Tue, 15 Dec 2026 00:42:13 -0800
Message-Id: <20261215084216.426-8-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 06EF9A000F
X-Stat-Signature: yhpqoeu376k9j8wqmewnzib3cednks45
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797324153-15356
X-HE-Meta: U2FsdGVkX1+JNa8GZLysxdPabNlrKgRkDyHZl94SiV2Y/xBmOWOprjaUdgejLEZVnt0DkVw3ZFjPGsG14kgtadtvoASn8i2HW1x4HTnYclKSrMc1LIzq2Cmflk55fKUVJZknW1AfiK/yqHv0dfceMVGRiDVce1vy6RD3FUxI4RG/cUW5F591UqtoBTjpUUph9IR1NA4vgZMsvZkySxOyJNS6wW+Yl7H4SO2wXXdm3id31KILS2jpi//cPqi0BZ4ozEH/Ohw8CVIhcA1OccvjXnVpwf720xtHOhr8vJmkgqkwc/RErCdQTiia8IekAVipB1eOASm7mUH+IaAsaTHHIdi+MbL42IzTNBiKfsXc8efRDHXTJdVaOLEjd1CJEWq1PfGt9qiHu9ua5noS90/zeWjG6oV5rfPmHHmi5kwwtdJK5I+qWaofRKemd5J8ib0HKzXctLb9LlpkaOsnWd7eXIi+7CWJOBaFZp61FCmv0/0SYTWsEPfYY+1pOW8S4KoUEnPgNxeKI3Ldj8+OTKB8yuoj2RZ6Ya0+OI4FFrJaFu94aqG3odAkafGuM+dQnVlnkvt0dJMKvPAxWYWI8sl6gB3XvfXRjVy5vtoOzT43TaHq5xFZSopTzJK1P3u8gqZzKmb/qyMEfGaZgHX2t5spFttJG0YmPTklpj63YqPnmJDz5hVHKTUUQEYHTXG7WVRzUH6E8VK202vO8Y/Z1YFB5pi/uoNbED38tc6W1poxglrWplNf79v22NVecm2yFuelIoIpFV9HOPX5E0DH1mjV8XP1Af4eAOzrmr7jQk049VysoZQ0LqvuCm/yPGcfUGKtpKFU6Nxr7+5GIASD/U4ekEr3p1zKwKFOiiENq8kYbqE0euWkaC9+Q07RcplIZQLCoDYIgGGY6aZezvGte6VjQFnW+q0XVazzzpWeBdz8SN/nN3LSQlL0VTc04ktOGJUwJ819ggl8DrFRo6I/PY+
 uNeylq4t
 AL5lPW+aJsrkOvF18DxSGHPST3yvBO3RH/9s+yyoRKg33KW9QfG/ixZnxMbE0dWAdLOwlbI0KdEonOk1Ud4vi82MhhYicII1nCzFpg5GHjGBO54ADK1ZPDu51deH3PPbdN+dopMP28dZkwd2Qd0504GwViaFqXOqMTHbzYsHIfDgvaqgnM9+qj+JgzrhOC3J6mWNs+MScNKgsD3tEram80A0/O//DfrziqCHil5901zOdLOexb8NhHeMGlqniBV1SgGqWV/TpQpMbxFHiwUN6oUggHYf1sW2wVz43NTUJLQSYKZlZlC4LuAnssDsUnEVqHiRCvgLZWInJZ/S+qdsM+f3fy7F9xVyTHnuNjTrqqWVsKnXFH15c7Ntn0kDiBXW386T0ZNdE0P9wLziEDuNaJ2amB1u4fwq8BJkTdeRVGrKjxzVHFARNesS3adGtG/WGAQLtvF1vDYKCCHDj3T/ZFKW7XJ8wKvvRg9CtKgOarHgA1S7YEEWWZO6/wat3XEJh6vcumAs2CCX1KI/MVOi5fiOSYUHX7uOZAgPpYDDs3AfMoSkALdl6As2YPKke+Nv1weID5QCtbyYH4MCtle25mX1LQF3CTmvBJGA9kNCWv9BF5glRxCXtSev+AORyKT7UoLbQaV2GCJ7D4hpjf5qndXF1LWBwTBuAEh+05m2OlYfd5ho718Rw7sIgnXBPj2wK3TlcerlOnFM3nGI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch adds segmentation support for compression.

Add a bit to the crypto_alg flags to indicate support for segmentation.
Also add a helper for acomp to test whether a given tfm supports
segmentation.

Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/crypto/algapi.h             | 5 +++++
 include/crypto/internal/acompress.h | 5 +++++
 include/linux/crypto.h              | 3 +++
 3 files changed, 13 insertions(+)

diff --git a/include/crypto/algapi.h b/include/crypto/algapi.h
index 05deea9dac5e..7d406cfe5751 100644
--- a/include/crypto/algapi.h
+++ b/include/crypto/algapi.h
@@ -280,6 +280,11 @@ static inline bool crypto_tfm_req_virt(struct crypto_tfm *tfm)
 	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_REQ_VIRT;
 }
 
+static inline bool crypto_tfm_req_seg(struct crypto_tfm *tfm)
+{
+	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_REQ_SEG;
+}
+
 static inline u32 crypto_request_flags(struct crypto_async_request *req)
 {
 	return req->flags & ~CRYPTO_TFM_REQ_ON_STACK;
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 9cd37df32dc4..93ae59623f13 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -189,6 +189,11 @@ static inline bool crypto_acomp_req_virt(struct crypto_acomp *tfm)
 	return crypto_tfm_req_virt(&tfm->base);
 }
 
+static inline bool crypto_acomp_req_seg(struct crypto_acomp *tfm)
+{
+	return crypto_tfm_req_seg(&tfm->base);
+}
+
 void crypto_acomp_free_streams(struct crypto_acomp_streams *s);
 int crypto_acomp_alloc_streams(struct crypto_acomp_streams *s);
 
diff --git a/include/linux/crypto.h b/include/linux/crypto.h
index b7c97f1c47c9..78c699ac3f82 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -139,6 +139,9 @@
 /* Set if the algorithm cannot have a fallback (e.g., phmac). */
 #define CRYPTO_ALG_NO_FALLBACK		0x00080000
 
+/* Set if the algorithm supports segmentation. */
+#define CRYPTO_ALG_REQ_SEG		0x00100000
+
 /* The high bits 0xff000000 are reserved for type-specific flags. */
 
 /*
-- 
2.39.5


