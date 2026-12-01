Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5DE38606A686
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 05:37:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUDy+5dr
Received: by kanga.kvack.org (Postfix)
	id C3A306B05B2; Tue,  1 Dec 2026 00:37:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C119F6B05B3; Tue,  1 Dec 2026 00:37:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB2596B05B4; Tue,  1 Dec 2026 00:37:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 252F36B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:37:29 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 69B4AA8C44
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:28 +0000 (UTC)
X-FDA: 85494306576.27.04B1CAC
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	by imf19.hostedemail.com (Postfix) with ESMTP id 9B0541A000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:26 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UUDy+5dr;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796103446;
	b=U7O6s/UfrhCPa7eH2SoAcS+s2NOYNb4/X3kBu17K0HtO2Sqp0wWRhJjm+/wSBFSYGsDG57
	Fmbg6DO1I7eRnd2iobmZVI09NRV3nMN6QrHAlCRcnMcPCXnwB4vTAWuLqoqlRT3pRCO2+K
	ZnyeaUX6zxocKAZr5vq4XePMacE1ktA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796103446;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
	b=703Qooa4v2OF1+tFlFCkQlc7yjT2QYMNHahx5D1FiM8wHGnvJ5ax+A7del4HuOC52Bua87
	DgrjMm1ivFp6qdMm/W0IsjS/j+kHMqePL8OGlzGWkHtd2FXyjqVmVzzZ/1YfkeVzqDHfu5
	sGa+1gAhUdWEGs3kEr+7nvtnLbr3wp8=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UUDy+5dr;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.54 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so17299756c88.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103445; x=1796708245; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=UUDy+5drHtWXdi7jAyvnJDHIHLWw7QygLmDqM1BomN+xrvKBZDBoz+1WrLq5+ZPNMA
         uhsh9Ua9S1MT4ZYyq2F+HsBZV0ihHAEaKcvL5tbIdMviNzJrgu6SL0nKtSJTciik+KeF
         NSSgeqI4zLSMw/t5ix7emceHe6m+l+L+ZSB02Zeu1P3O5nJr9Y61QcqlVVVHzlu+7Zp9
         rMt1YfY0tl7t3c41U0AtO3pE2pl1qPIf7ORw9bGrg/oku4Qn9TR7A5o5lincyz7AkqF/
         BTKOWh8s4qUU5sD1jo0IQIjGaWyH7eqh3MIUCPsQSOljrkxHTmkH+O9S4A6anVkJaZCn
         uXfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103445; x=1796708245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=zacd8zcav7VFtcLXDO95UEaqrWah/HZgf0NR1iCQAVQa2v6IXMeh3QolpI6KFZ9TPc
         Bhl3etQxT19hA2GTNWkUBoNAXAA5iP6zqI/d5C743mbztcrTsUtn/UwFs/DDnMC5WO7v
         sI2a50A98ETJkuMWoyji7TjF+teP8bjPGKwG7jMev92auRz3+LJL0bGsqAQBI3WazEMs
         DmRdtpUgMU5YEUOqBnTuuOY84S3EYLtUtRBZeNr3+TmWZtvVYTRNKle1qWEIWUbxXbuj
         fW6HeXKJhd4ewDD28AJttfvmNnUnfuVPfws3IZb2kREJRrCTPeh2sYeTuxd+if6H2CSS
         /VqA==
X-Forwarded-Encrypted: i=1; AL+hErHw4z1DRnKGKB4Hkg6VrbzEP5B9fZeYkbeW7GBDhXP3nzXPuomn3A08mNOd1Z7Z+OCDFU4piQbbvA==@kvack.org
X-Gm-Message-State: APuU4Z8vlztHKd5RhHXd2PRkM4ajs4zLfB/6pBb96u4eeoCzKfzIp6sf
	Fe3edsW7ERIv5teiOyEeDFPfFXuLQr/AG8ed8PEVMXV3Mr1B/QxlFsIL
X-Gm-Gg: AZFdTZeBjngfolu9Yq0KV0VkTozJklG+XfvNMTbxj8BHzv4sH3OWqyK2aZImu+3zl8g
	YwBNLChb/pluq+jtPBeb8875zSawYrOT3eYm0c4ngaSU8zcLuFQUkjZfU1Wuj1X3ZyWpYQgMwK3
	YPRP3x1AHB3QeKMAvNMBB8oXaLCgOcXM+1jxj7Rrryek/vioU9px5YYvgMBXbHCoNgGeNit+sny
	8gw2W1NdBCzW8COdXmhf5cB9ie8EVXk5la165ymLNOr59Nz2VQg+axzhXlNYPutQEAgER5Bw29J
	ZcMJePSxt2qe7kA5B6bsB3h5EMm6/L+F746kwfUuWpc3dYqJNU++in0LMVatMLRrlrMy60X40T7
	GFQRZcTOTmA+oMMlRvywON6VOg6PwaPriJ7e86WaXGoaIKL3qzQH42L1nXRMDOzy9ql3Om/ZfiK
	c9IPRpnMskiuIfxGczzhAed39bUnkY6cKDunHBPySKX3xhxsfJ5/7MZ+ITp5rubmdAarOqcyXDL
	7zRiET+HrlAb0jibkXBz1tkCPHBGEVBIqBzEbJC/lMUgfaF0CpUF5UfVYPxXCQp/Fs11EwCoKE6
	gfBxgDwjhU3kQF9gt2FjyXa7o3SMyDyWDYSy1dfa5A==
X-Received: by 2002:a05:7022:62b:b0:14d:3c0c:79e9 with SMTP id a92af1059eb24-1b55686d67fmr47456389c88.11.1796103445276;
        Mon, 30 Nov 2026 21:37:25 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm81183292c88.1.2026.11.30.21.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:37:24 -0800 (PST)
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
Subject: [PATCH v5 2/9] crypto: acomp - Add bit to indicate segmentation support.
Date: Mon, 30 Nov 2026 21:37:04 -0800
Message-Id: <20261201053711.8090-3-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: fg3kgfqebzuj84969gry3bt73q757j1h
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 9B0541A000D
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796103446-279108
X-HE-Meta: U2FsdGVkX19vzYPK4DG9QiOMIRmGQedldBbZkcwlA1QNjJT8/2K/V/PLDZwKYbDE9qAf1BIMUhIsQLc0qEgOACRHNq5o+MenfPMJKvP8WPU4UM+hVsFBeHaYNEd8nuwH0DFxsmqocpfO0g9KasiQV0v7eSjW9LqwZckR7i9HnUDz+YqcLHaTB/xFgmOLkPcmbQoQnwj3ctxaFSzuoT2j03z+bsaEU8nRQvOzwK9xq0/ouIktCJOySK7Rh91+fiN8eoTvov3qmRg9UHM/CYsN1J8hSf6yQ2jrmzFPT6YhBrJr2wh4Fa9Y5D0nGhHcQkyH97cr4rSbBI5nJIru5K769uiu6jnia32XgNJr2C/8Ae8wEpevJ7gcAsXqgZU0C2b0wZiq9atladoMPUSxVvXi3vbmaRFYu1EJnC/vMtpM92xEFPxo7hmJfD1SRvGjbyqpCEhppzvVdXD+GpehATvxyMV4n5GmrC0Bz/JXcNZQTiXI2J6w8PqEWVrvDV8/CaeFI3kDNTEJ/N3YMrin8won0KDXMKGBXARTkBpTOmO0HRmQC0elNga7POYbnKY9zi2wEqteTUbiXIVLvHNs9CYScuS84cWskTm4SHxZ2wGWnRbQoREX7CjNV/sod36RW0sv0B/RcT/pYGvfGnit5/6kF3z/1MeKyAXDO2/Ln+IHcj1FDyLPKU5SRLdcMLWSmkjF3HPuuW77A+3ePKj0wznkwT1Ssw4/P0gCImtUR3z+qNyDlJoYmCI2jP1qWXeKIRk7CbghxtIKKHEV64SHix5oqr1z9CPhDY8uW1FCbhg2xqflezOO5/IHBJG9UZPvoE+VHz6G0v3KYOB2yNLce7iKV3WAg2ornvyWprqBQj6GzFMTalUE3UvNzqbxMBi4xHqbx+Ti7TpziajG3pbmrLDjSQYBHKRw/9qZoPOXo7S716uvc01CeIQHfchiL4ENMNzJWChMHbjsKZRVmxVnRmt
 i5DK/CoC
 uezgKxTYw8dCBwFfFk6ksfuP8f0N/3GpQSidSjKujzNI1kBRIi3du0fEDXt2YbsUtYVFcWRshVvPS4/dgQnDabSubogdIiQ2TY9IKC/tfso/dLF9SXAuzxybrsdGp32QtuakINH+i1SZiQQ97SWavLkzUZ1WQyTWoh7JHEPT/7OqgimGUKn8sr1IRN8xmot0tPo3XWh+aQ2Cn7NJB2LRyhayKyv8Bn+R4Z3mj2hhbPRNn80WwxJinp1PQNhcq0d2ycSQ/WKDfafUzmk8mlYrgiFBn+UZg63uxdoOAa0FK6mp4AYJ80sixf68Cv0Z9+pptI2NHcJwZgCy0+FOkpnLBSR7ouYo0jA6aMW/+ExqPylUcU4b0aGZl7mHX14XFZEeGk8VG4cCAgs+qXDielRj7cj5Fn7ornXPDqf6BkNVE/QbKoIbicmqkWRNjn5vQmNlABbiaKvHcGt4d+gnmyrD5JwXrw0AMRDAzOUkSCzCOEU9kp2VCFWp5qDGqbAFQVjhqpt0H5d2b0M0+7kAOY6B53IaholFjB8KTA/6uLTxouXppLpomGwRQIeL3hL7RwRyOHRbqYYYoYgQ7m294nFrpNcY4PuGw/t55hJP8eTAB0I2dMKlXP0WywFAZ9mAbMWKyt5kJmKR9w+F/nUsj4jJm8PBZ9XB+pKrd24xwEVMeH5jdE1m8hzeVtCTFBWrfkSxowhSJl1NL8LiKvLw=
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


