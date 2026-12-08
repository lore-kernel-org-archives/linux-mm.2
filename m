Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1805606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBRqOgU3
Received: by kanga.kvack.org (Postfix)
	id 2EF276B05BB; Tue,  8 Dec 2026 01:37:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2C7066B05BC; Tue,  8 Dec 2026 01:37:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1B4E76B05BD; Tue,  8 Dec 2026 01:37:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E2DCF6B05BB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:37:25 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 5DFFBA89BC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:25 +0000 (UTC)
X-FDA: 85519859250.20.D331517
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9363C8000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:37:23 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hBRqOgU3;
	spf=pass (imf02.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796711843;
	b=a3saAHPO735vwX8ziY/Fdg6kOyWV0qnAYnnx/41BcnWtxDEStf70Tl0xQch0HYoC6JNJum
	K/63yPGa4VoOGvp9/R+4kSdYOAYb+RIM7lFHkT/CVE54/H72SA2X9D2sWwbwwmNrNEymhl
	bv6MNGY8ps6NjNpFmtus1icsgtAGuVU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711843;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
	b=S8PV3DQwcmJSAmTqtCYdwzP+IrtVETrZ8PTE8c1tsi4JAgORwx1T0OO3Rr40KzIuPtrYh4
	BZ+7BYJdFa4BeMuBVbYQvjV2q/TluKeeD5B0dzcErM4JhCW2mOh1hmkghAvt6UZqqBceEW
	a0+ERX/7dZmeurTD/VR5XMqlds7MziQ=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hBRqOgU3;
	spf=pass (imf02.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f9938cso4945380c88.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 22:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711842; x=1797316642; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=hBRqOgU35b8qtvHDno4iGycjehQ0Uqdb+jByL0RIhrzjPk9QIZafVd4e8LteOYKcMS
         qeeZ//eVVU6H5utfNSBPvrPr6p0q1saxV2EKSy3N+vHvgEGFjAVpbvRTQI0lvavcvMWb
         qc9OLRfWd2XRI3rMonjszd6Zx/w59j6cSgQT0DHX8KAxg68FhCyTrStpc6uoW0yeHkax
         S85FpI+E8AJW4Ev7Ayofd5HuQ34Hzt3Kc5nMKRWIOXLr1iPhqOSsKLjtL370zyZbqT2y
         PFuVGPKe5gR9j/yn6RwTwJb5kyhcIVCLZXUlEXl9Y1GpglTL1jLzd9Q9WPSlKr0xVp8T
         pFlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711842; x=1797316642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=VJTbq38O0Cy1WJIVRyMgyQvh9Y9Uz9NnakKRD8aNjDkrA98RnfVyBVBEJ0dObInC0A
         /ko/RB7BZdrrqUvYd4Bjjle/otWDXAI9zWEpN1SKNIgYDyTTBqubyhtnttfGsPryqHjy
         JwoZmR4335dbDWtKR+Ht5FrszCNcpPfKdJxK7iJjwUOKR8W+w6r9claK9j+O0oOBc+lN
         9Un+dD9+lCXZ0oz5vMqJQXlboDRHL/oo16o0yRS/WpkLsNV8JmsQiTpU3YXua0KolL5N
         OG7mBms/Ho0tVxAQ5dg8O2amHfZXkVJ3klyHJZ3/kMmFbOo1SayTvZ/tfOx4kjcu+1jz
         8cjg==
X-Forwarded-Encrypted: i=1; AL+hErH54NtwTDQ6TPVOIVUSzz0NkjX8ax7K+9jsTByzZ3wdW4oQe/Ges9KUUvziIIpMhW0/cQd/RQs/Zw==@kvack.org
X-Gm-Message-State: AB4q+uFTx5ClC2dsRp34kO02E3Vou8jmAwdRg2qWsgNlWT/wGoohqEVb
	XnEkU9gP/8Eag0uy/EnA9CHD4i2grpAhp2eHyFG4iig9F8yhPDpIOyA1
X-Gm-Gg: AZFdTZeBA5ebv4vmc88eg6k+Hfo49KX9uhv/VOOSCnJeKlTx9/lOPd/mxqNY2olFueP
	9V0ddlnI0PCfwWZd0Jz7BkYwOUKeoBZukW1WmklXSOulydUeeYkeW3d7kYPOdR4o5EjQ7kUO5py
	Q/kei2aWFo+6882w/Sc6tIM9JBa+BZPl+UMk7ZNkAfWvsWU8uCzevMNUk7e+OLg2sEZzvmejo/o
	xSPuNbGb43QKQNxPu9LwABQW7diVxr3cEoUGi36NWDm3szCrZeIX3sBOLuZb3++skNNCNW3Qkce
	ZbzSuIzwvYMFEzlkNsINo3Qzb+FNJ6wPkDnQ4Td8htG0v17EojHBauOBMv3ft4R31zsllPg0k52
	lS9luqIVay1KyhzqMexJJ4vxw3vmtsjaN+eWszMgyCFlX1ZZfIOx3mpsw1kHunadCLYCjzxwpWM
	AHozyq8xNxYc2KnluUNe1Y0ROlLIwTPOVsl8NJsjuJVKiymhgnmPz88TN61HNcKkNT0RoJoV09W
	Mi57KhvRUz/cQT809MVG5ez+y8eR6D/rQG7gDTRT7gYMvXm3D53EWjDumRva30s5ui9OAFljJnx
	NEtZ0TVoNLzzvSyswdL1E2e4unFrhRFNv10m90gWeg==
X-Received: by 2002:a05:7300:599f:b0:368:7c2d:a612 with SMTP id 5a478bee46e88-387521552e5mr12183482eec.10.1796711842319;
        Mon, 07 Dec 2026 22:37:22 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:21 -0800 (PST)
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
Subject: [PATCH v6 2/8] crypto: acomp - Add bit to indicate segmentation support
Date: Mon,  7 Dec 2026 22:37:08 -0800
Message-Id: <20261208063714.20814-3-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 9363C8000F
X-Rspamd-Server: rspam03
X-Stat-Signature: 6bcyzx3roufonu1wk39cirze4ncngsbn
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796711843-183371
X-HE-Meta: U2FsdGVkX18UDZDUEDB3Nk3xZ4770Gm+sKnGL7wTAu5Ub/bLqahmOPr9Tb17VcAgS2mhXdOcQWeSkmVHymbUzKhNnJgR1c1nHfs686/PM+TMSHTcP5lvMOqE5yvxzwiTEaF135hItEzPZy9mz4iwQvHX/HmiuBFHJIkBJetNm2x2PmdS8c020tPydiLJL27BVd4SClycGDWLz3k2kwtQWzbRO5SGKVt515pc5vTetGExJBPwko5nERjCkbH72N3VqbBCALe/u5ocS9F1a1R5W7V661FNuPWH/DOWhDX+QavuS/fk4V7iFXYDMHRSbxFnAyaQyeQp/UzSgcOO7N242lRMXkSzT8/o+diXHKL6E/hOgjIeg3XltuHZmQj7DUPWYfaEGzqNvg5/cZe6QJShILnRWE/k97eG5iub6C5SAR9rvz7inIrRkb2BwakHP6T+AjmT9ggQePZDHZ+wq47UvmSY7XBPI6NFJutzhms3sRqJ2ZFRwQs2bn/X9I85lDH9uZKCEu+UUQs97pv1kJjfoWktUjD6Zlx+ZE/jpbw3J4FN8/YMR8ijRkPTrjnJL3iLSLCZJ1gDsu+swMt/ANB3wXyWyKTfKhzAYYdjRPjgurOWlAbjLEnlJq9Oza+8B8ZnX2g7z0dRlOIx540r4ltv4v439QuhlzYpAOJy69lLDlFB426GoUUm45mZU25f5U7scBJAuMsRJVSk0s7oG/6JPrvHstkpvBJwbsJQOw+RtHcoBAjGpcsmlEdbq2Mc2dhqB6elzD2d9PiG9B5vyfOK31zPQlrufx6DLLPWTmARwlrzq9PP/NPlhBhQBJmTfoNBouCNr7lV7YZIYyrFaLuNP0RbGhVQxCOj8x3kpFs9WYoY36+UUC0RkbiUzbeNxq/o8du/IanJSDpFXCmaqQa+djZKLgESe0pK/0IGXzJPAwL8GV7LjEfIPQslSer6QXCQtwMXHyESlc1TGlboHtX
 ZOBZe57c
 r2G0PFoGX8efxwfgUD1KNdTKNKm6TX/3BfJmrhbP2qEjl0pbibikHktm4veMDx0WAYwMQ9Bc4ksj2i9SeQjpejV8ZQsTlnEU4Hi7+zo45qShLAR94oCMGdChRBeNfzW7L83h7yyMq4h6I8ehph121PDXYvVnEzlfK3+G9H+9GZ2rL4Q2xaBwyJbykSfvXGfx5VP4VQ4rJdMiLCK6xpaGGcDPybkCMQXRHiFhjcb8j4YmVKOt/zkxcwDkFChczfwYZX978uOofKetbP6OaLGBKWVXpVKPNJW0P2wAHpuZpLqsCpom6TTJFF55r/fq4E4eYsa1y2nCTjAVmSr9egS97TDNmd6byKtv1P9aO1XQY3873RR5/Y+nQkVJ8ohb1bpufHYjStK3r3QPRi10YYT9+DsTanQbpzVrT1VK1FHJz7r+0noQallp75M1IZQPJQNvMeuLxNLvti1+zSq6sGQrEKrVY3XkgFtLaQgBftLTAmNmAf2YIiVDaKGxeNLVQst2MoS0FTZUl6EFvS9FqUKv+mcKAB0c5aIUl0bJ/hyzsyElavhE01KKV1qmsb8814loCBAnskOJB0Ey9QlCOH+YgAygoCYTvmUYZtacU46lUOvqMn2GfXFsqNLXNTdxfphWjEQOQi79TlTDlPB2VASTbDWFBhzX7Bqjyerd/68D9C4H1BKItOwDQEV2k9bt5nb7wcpwDCv7PdCmmAs4=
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


