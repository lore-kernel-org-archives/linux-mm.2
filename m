Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F2FB606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 06:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QK/kcl2G
Received: by kanga.kvack.org (Postfix)
	id 447A06B05BF; Mon, 21 Dec 2026 01:43:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 41EC06B05C0; Mon, 21 Dec 2026 01:43:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E7186B05C1; Mon, 21 Dec 2026 01:43:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 08E936B05BF
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:43:08 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 63E4FC1457
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:43:08 +0000 (UTC)
X-FDA: 85567048056.23.BD58540
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	by imf08.hostedemail.com (Postfix) with ESMTP id 80F80160004
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:43:06 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="QK/kcl2G";
	spf=pass (imf08.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797835386;
	b=5fPDYd+Z+kKAzikUM3x8vl0h4bKFWUTtoLtiC7p628HZwHyrLZUWu0/BaKPm+5Z/cAFp7v
	nb8K/2kzeijZlv/WqGMLGLSRsBZ4EMunor4suadeob3dg9rUe7G7vVVI2I0HjWk4QPIzqP
	Ox1BiL3Ri1wsrDe+AGlTeH6RGnks7nM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797835386;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YllvwzsPZ2WfY4KsETvWoTpXyFmrTkKbYfGlwhrdpnw=;
	b=SIWstdYbUH1XINn3i8SBHF9NleE3WzAcYrjz3+K2jtxV+7gaJt2gKyveP+ZlRypIStCX6d
	ZCoqI1BdGslCGCjzPo8LvaC4g6+hikwAETHbRDq2QNb7yCK81zo9uYb0ti2henaFreejFE
	Zn/jJsNE+eqShzVJKphrcB8yW2tPq+E=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="QK/kcl2G";
	spf=pass (imf08.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab5b0184aso2267428eec.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835385; x=1798440185; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YllvwzsPZ2WfY4KsETvWoTpXyFmrTkKbYfGlwhrdpnw=;
        b=QK/kcl2GetCX2sudBckSZoVYCD0Bg+D/fv9i4QS233PSLUXBcqw/H0T7E329zEngZ/
         OrfjGPG73MZlokieDIrauU2etOvF0xDTpOD8eWj0bnDZx0JxSaQ9bOBOM0qkqF2gh8Oo
         v43j01HraKEUinDbEbUxYKUZB8jkjWgTHn1EVQ1BFKM0MRQ0QNWuXhHlE7I3fPuKq5I8
         pzqAVHoZRxojma4u+lzufligDdV5g3aVl1jWM9ksqE3SnfM3qAHn1kuT1JRVy1KlziZT
         OEPBPyAIa+9Ma9bmILSa5YlFDwO/3RjfacQjvmna4Fb2uMbFgMm2aEpm7tEye8AKraGz
         DocA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835385; x=1798440185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YllvwzsPZ2WfY4KsETvWoTpXyFmrTkKbYfGlwhrdpnw=;
        b=J70+S6B3Vjnm03BYClvafyCzp4Aj120kfJTQc2JXFOlhpZAoBr33PfUxpBYtTxHxtm
         GYrwIL1KA0wyb9Ig7XbtxlJyVj421wxwRAN+oji7r+siLpUdaK4o8YjYOGoPkiEFwh3B
         9LEhWL3FFK2O4P5taOFXV5T6qVd40c66R0tXmAwOrjCFHs4y5LyrKuiNkPVVg448mRk1
         MPNUlWjgCg/WyjInfuGtbNQHExEofCwT3XblLSI7XBwjACQ+YWaZcXrxntAjCYdclaNQ
         4kXr21XxydjjNzbR6vqDLLxuUN9FYsIjCCS7UoxUN0o5t1LVUddjs3pykDdMYKteg2Kv
         rInw==
X-Forwarded-Encrypted: i=1; AL+hErEBtyPwoX4Qc4rjc/Xtqko/9JZPt6sPQIU7ON2wA8o9A89LYwwnPGz4FRe1Tiau5CCxCC4TKr0Ikw==@kvack.org
X-Gm-Message-State: AB4q+uGpMJPwk9K2slb+0z2vLg9W0EGJgKFjFXn5jAOv9BTqGT1q3+IO
	Mp95zFR+b5QwHd5a5w/saF3P5V/dfc8ikNjQF6xyr+SND0EERxy1xO1D
X-Gm-Gg: AZFdTZe6mvVfnwOndA2vLCzYpPznMy3AwnUK68Sbq8RJ4MGSrgGHilMSUnxqsHY+l0Q
	vpNrE5Dk+iLHuwKrO1RDZ938ys4OtmREsbrN8RklKkp/LPjLnJMu14QbZfBQ5HI6m7aa+XZ4tyk
	+aehYZttDiA6GiiLxR38YkQLRwltQqI7P13id76qpbuJ3rfCcYCh9wT7dJVP8kCbh93ZFjBOdXc
	z85pj350zF/+gwnKzbsDrRfJ7Pil1K/ZoENmSuTQMtvGnfcI+qXAZc8x4Y11dFIkz7AVPTRCx69
	K6ptXf4zdV8m14D115DYv0RDEtdOfTHkaIB9k2p0WMev+LdCIcPjEdHhUdfci4BbWUABjHx2iqk
	eN3OlnoHZcIs0gKaYWwS//KPrKtwnoLiTYISy6UtxAqhbUPvYXeQBFERX2IoVr783h2wqHP1aez
	+H3OFjtfXLZjfQmPNd1xiiTtTt+5dLeLJGvJvGgfro0+IrwZT4cy9tjkukfta9gjAGglhBDRtyT
	UFylxc+Z2Es0+XfnU0Dfp2shV11M0FdhAkzC6FrTArmtVoUtBG4aRMA+2bjojEEdBVLn4bPbt8Y
	g9orMTi1/dBh+qP2PpEDGuwjCHxbkDImYMqheBoKVJygTqDTDbKccWUafgF5ZGk=
X-Received: by 2002:a05:7300:6da8:b0:38a:cc6b:bba4 with SMTP id 5a478bee46e88-38acc6bbd10mr115621eec.26.1797835385330;
        Sun, 20 Dec 2026 22:43:05 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:04 -0800 (PST)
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
Subject: [PATCH v8 07/10] crypto: acomp - Add bit to indicate segmentation support
Date: Sun, 20 Dec 2026 22:42:35 -0800
Message-Id: <20261221064238.7333-8-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 80F80160004
X-Rspamd-Server: rspam03
X-Stat-Signature: wtc7hsqagymc1zxy1oiuygqs5gqrsi9k
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797835386-763007
X-HE-Meta: U2FsdGVkX1+W/ccBwkdUqM6MFSYYJjh7m4kUs7MsQztbEeorhd+IxVi4hH/PLDlV5frogzUXyHwRp3DjSpvp8c20R9VBACyQEUMH0MKkjIMThDn4UPMD9rg87WNF7tuthv0P+KWTw+rHs+Kze6++Rp/23WGrBZTMi4y2CAQtKNxnXnBge4dBLv6w02pw6KXroI+01EaKFZHN5DiAjQFUOf/og9Q3XZf3lVehfYrsPDjV1dck6yoCJx4hgC0qBWAZR/oikdm3rvNmuGMDsAD86koRA+trTiXk9ozIKE+LRkYpN8I4NGv1StKsfO9sLkVUMuG0Rpj+Mv2ak2p29Bg6wUm0BlkAjidpxBifhLcGACSHKWfZpSc/ju9wodDA+Mfs9qtQnnevNp4u9HCnQPiLe0+G+/9f4NqhaBKnHZ6np+lG1oPRSXe4dQ+3LTlQmhTyxI77SrPxry6U/DPO0oJkPfSUYRA6NfLEZK+hCyAahdNvn4+YuNQX5zULh/pUNmTQ1oyCJUEZuoenbw5PC+qJVguiSBG8B4yzcCAk10mHlE4Wgny7+FQkGJH18MgmeXry87M3R3PS2wX4j9+xcKt+A+3FMtbKJ/theW+WIafkBFJ6nl4WupUu2NXpH21FwIrOxTZ8Q0TDTVLPIPKXCuFXyok+bp72q0qP/kUIZFJodQ1w9RGNPpXO5tv0cqn9Ue0RhHwIRBKIv/+Be8ZdUntfFHWwVCvYmiQ5Oglh14Ouz5TVCoVcA7XaMp9saHt55RMP5UF1K98eohYnp1y04i5e7VJ0MoS4zaA8y5obEMClzd6uSon4daoR28OAdpg4EId8U9HJfM/1+HEpAxzWnRVr+a6THJxdAEkbOuEeudz0fmNqInYwH8/gvK77SnHjzop/GZcql9t7PBlLu0d8nffnzOdl+CWBPCibBj+7jc4TvizR7I+Y1q7/sdDTGE40XFj/UB4Ppvk4JZT8dcUvUjT
 6T+9h1dE
 OnMt7gS9boxlgBTajIrTLbC0eFvFIBe/Ms/WPC0jc2CBzzjoRyI5T4xCdso+wj3YE8/v/0X6NtL2Y1dDizWjIhTILpesXFoDeX0QDUBkl8mUZOJMCv6HM1X687XOUqWZwMiHSART5OQmlaghAVWHnvFcfMn0If7IIPHo0+fIdzRaJ9NxiiiKbn20HsNCq8GqDqmzvDTz0TfjxqxiA/R2ciuHArtdWjl5JS0mpPWtrCj7DRAgu8OlajuRTvty9snJmn42DUHChqRBdbjGy6C1Oo4jblhWFrUUUA6/Wx9Z3hDBJk0+Xi4YFJCmehHsq4wcl2U2E64Bv8UF2G3791AgKDjVswJaZYIQWLIyK1pSdfjulSEERoNgca3jy7HiCHEaxlVrEM8weXJh0mrZ7SCsTL215+n86Ts5gFcExvV6p63msgBm7aFM9N0EKRxfiuwHA7qyQNYuISh/0ZUl0cu+xYMPqL90A7kTM3DFg7Lvb41zKsztK1v1Npy2edpXG+Jgd/g3M1zUOHJUgaybJmGtLyRqrDC46+55GAUlYusKldmjXBAaVZOL/7e+8+2Zfg0jwvc9EkydV/by3/CNE7xNmgE/RmksC8rCPQahFS5eLRpNMe6UrFdX0FFwT32dx+iNNdB7Z+bVYIeJIvFCwWCZ8tD3eu+yea7GZSGxRT3OuZOydoMrZy7Toi2wP5dDzbUgqxLhmccuc1tRUbNdRNKhH4H5fmA==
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
index c50697b7052f..3020b670ce00 100644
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


