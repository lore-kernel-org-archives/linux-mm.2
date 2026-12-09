Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79F9C606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZwuWPz6E
Received: by kanga.kvack.org (Postfix)
	id 224496B05BC; Wed,  9 Dec 2026 06:30:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D5CC6B05BB; Wed,  9 Dec 2026 06:30:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0001A6B05BC; Wed,  9 Dec 2026 06:30:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CAA1E6B05BA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:30:54 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B12EDA0386
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:53 +0000 (UTC)
X-FDA: 85524227586.25.8FF70F5
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	by imf30.hostedemail.com (Postfix) with ESMTP id 3DC0980005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:51 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=ZwuWPz6E;
	spf=pass (imf30.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796815851;
	b=kYZtjN4XZ9vKKeKH28e/5GiY4ytznEftqZYHsfy5qqHb3ie8j5iR6/Kwu1ORExYqm5A0RZ
	hAfUmnCXqjNvtmv9Z1wJA5s0CZk0CXUh8LnnIgY1UoRN5kM8uhkUGgde6RKqvPJ9zyHh50
	Z9IIzB0zRRlaGcM+hVX8ekCGZaSaZ3g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796815851;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z3FEihjnStkjnFYi51/lNUBEjQUY34Xg3QMVFpQMVvk=;
	b=74wbwxAT87HfBnZtR58r1gB+sPBfFrqkxWXRQLnmJHmm5vcVfoEV4rSO16Vw+zlaNX6kqL
	Iq09yLrzM8o/oqEr8OUWKuM4TkVjb2KA7Lo5j1JuTx3AqNtDJvMLRr+jQJ2CCdiwOk9O6V
	A4Pn41Z0WWk5RaoqtU/Jqe7yrRnXtL4=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=ZwuWPz6E;
	spf=pass (imf30.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.172 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38692f62b22so1656941eec.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 03:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796815850; x=1797420650; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z3FEihjnStkjnFYi51/lNUBEjQUY34Xg3QMVFpQMVvk=;
        b=ZwuWPz6E1A35PwIxsZvcc3CIUAkmN3RVMbIu45+CjWsK4CMyAdr1KvNlV7QkmweF3y
         yZndgXC2ATkPyYEFRLK6HSWSzCABr3xWT1Z8TqCTOwTybQxfhBo6YNvssFCtTLTF/dL7
         wgnMld/Fe5RexKALWj3VeZwx09mR6MqfcAknvTfXmFwN87Vx+s3tbfzaqBhsGhd537Nj
         EwL0iADd2vS4TxxOMXkUVR6YTrpNJ3w2AVp9uHm+ps/3qpeF3qdCC+XMOH1nqG5/KsH2
         KB6N6WGAcZyLLbY5O8GbnqME2f4+k30X474WGRipLlQ6/Bxaz2e0c87ODHtdhRIAqjVZ
         tgEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815850; x=1797420650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z3FEihjnStkjnFYi51/lNUBEjQUY34Xg3QMVFpQMVvk=;
        b=pe8NNwyDu+ZQj1g9MYd+RwIG+KUxLRBrHxG/fTGZcl8x7dVvOBS09TGUoma0jZ7GnU
         E1ZzUn+n4LbVrpG8J9yP5Tjwu0zF/T/9fSN9IBFqu5fVwaNXi4h4/wfJ/Ln8SvpLhlnF
         MoIlBPFptU1W6ouAoT5HDc6VBcObnoDZL+eD6fWmMXXn4acHVeRhBQZpdfVCyLG5zZ8r
         EVdmpVoCf4LQB8OBfoFhiZT93Fp1/wwxo7ne/u4pvnz4LykPfTjjtB5C777wxsCHF6+O
         EBzH9jjOn9MjH480Hxs4M+bEza2mbaZW4LFHBQUVozx5M+rG6rTgYV/LRSs+2dcsGYWJ
         db5Q==
X-Forwarded-Encrypted: i=1; AL+hErGD330vmUgUDvOZB9JceBBSibwap4ZbmBlYvEqaqhhENwMfu1YboGpDxHR+E2jmkphhtNC7Bo82vQ==@kvack.org
X-Gm-Message-State: AB4q+uGpOkXZrenF6GDVajzAOo4s33QTfrMEegDJE3Yzag+OA5kYl1xX
	GevvFogbwnzlADP6ekoyMVsBKif2kSLvzl9dOf+axjXTc9AzIThrjeaktu/gbr473ko=
X-Gm-Gg: AZFdTZfpmBjOEykRoSurUPSJmItdBOVmD8TpMvhJu7cFZXSWAnHIa1SGsk/PVObSkRm
	eBmQVC6w1WzeksdRPzVwNFtmUaJF+9MSDFg9khqPLVv4smOIFKak8DI7ilsX8LQDsBBMBGUftwb
	s3UqimpeR6GwKtNEyGsGFMPE9S9ojxOi1TWdZvnCV5H+EHBH/gF1gWyzKg6LmbihDYSt5n5wScC
	bOWvi76hO+2LVJR7sfjguDM1y/pirUroqFAzXbB69fo20Ud38nkiDpo+jcqRpaNPwSrMv08PORq
	2C178FMyxnkUPPLUtGJQj+9ke711QSWWNFcVf8yann5gTHK/yHUTTAcNSKIA8/CrH8jFotq8kti
	/LkYVPIATTOxAmGdwyMtlALnv2DVCqZX3LKnFjem8RbvCcVeJxkuRg4LE5SaxKZV+kNbF3osnsc
	gfw2AsFUiFTKYoEO0Qbo/4gqWfImcoIEdLQgOl+cUTywYz5tlmHOcf1aWRnZz1lcI52UBNyvwou
	qtH03WZIu26OaBiGVNZQe3Ss4aZheWwZsez6iMiHnXh2jMay2GIHiZ3mjSPhIx4uNHudaqa5dFZ
	QPN78JluCRnnGDMJ5AjK1CUj/f1mSMp12em0twiyk4bVTHi5cA3XM41bEKCvfes=
X-Received: by 2002:a05:7301:da86:b0:386:b089:3520 with SMTP id 5a478bee46e88-389bc52126cmr2240539eec.19.1796815849917;
        Wed, 09 Dec 2026 03:30:49 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.12])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm8545380eec.17.2026.12.09.03.30.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 03:30:49 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 6/7] mm/vmemmap-optimization: make vmemmap_shared_tail_page() static
Date: Wed,  9 Dec 2026 19:30:08 +0800
Message-ID: <20261209113010.86993-7-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209113010.86993-1-songmuchun@bytedance.com>
References: <20261209113010.86993-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: c9mhbugqetykjd99mkijnmygn88ej6aw
X-Rspam-User:
X-Rspamd-Queue-Id: 3DC0980005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796815851-508706
X-HE-Meta: U2FsdGVkX1+QkTMAGGLsqtLSlfr/lSUJ2xGRo3L4a88fSsGeb2f2Wy053ql3dzI/hk8G06vcWMfb1impUEJSMB9ASC/zKJTprr5cVBKgPfT5LHs5X4mJWxb3gb7H/W1rfhMjOypr53mtTzpyp6MEvhUvQcsHwAfM4Bxsghp034GteUSR3rMfnpPcGxLJ0aZquBRowUxj5L2u9SYjqj3Z083fLlZOh2d379269n25Qlotg8BPr6inoR5u85xdHNGJlhdVsfkKLRTB4omB2e/CgQUFuoaots/mxZjxypxWK6RpBM9LPrX6GGfBc3SCmg8nuhA2Nl3sdNFX12y0HEpz1ssZD4zJ5pp/rdqUyKLZmgoTBuRbV2nory7BPVbk0JQH7+IrHnSu8S3OHFGIqb62s1W7OUHDZlWoWspDMB2COnuXbyPrFD48b4Tg4zAPj8dLgQAq0Xynd2cHmuvmNlZCR505d2EyHK4B8Z/2lSNakKNtfWWDFT3d/LzpmXDMzyShblqZ9jUkYyuVZ/t04uB4zy9O2M+d6Gc1Frnb5Jj782JtVW6q4mJt4C+Ivd9UzMCYN1b+1JsDvgthuK/FIH5uMSZo63PRq5IwnYs9WNqJSls3FlYbOsMN4UXFNckye3JhvnhTXgYkWdgOt0nwu08tFzheWQmnaP0yb1nNNm1vOM+p5J1ElFukisoB3C7bVSXij8gN8MxisvfXpkQpAvao8YtEd/qh6dnghbG3bLu4q0wqo5AdVizeCKWB/TomVG6AaP/aiMbRUOPXkZBu/+6Seayv9ntKj5z6HCl3AF2jqYRvfJBqSip5nU3V+YlUhqSEWZfMOlbJPWDKjYFc9j44eP+i1HWSZhf1ePMyuEbgNHRp3E7Rm5JUmoP8QNCE/6hHqN96zWTMaAD/Hm2mfa3QRyy9dWceEXzUqHBnjHLYTlu0y3RXqOe0+ykm8Tr9EZIpGtphWCZEdye18DKsXi5
 A5beDXSV
 RSC94W60OQZ8JrPyCECsFXtWgm8fKKJmZeLTb+UOvzzvuEqaniGYKWIqBG5ABG7FP5E1FaH1w/JtaOAiVYJ6XNa1iXX7tiU3g9j7NICmPqdRZkjvZkiRxnRxd1iEVUOdO9LbXSU+q5Bu+BiccQLJAnEEDGFxKWlBkwvgURx1VXQroG1fOFd3ayAdASun8dvzNdbnmtzEuglpBXIgB+HG10IYqIv76pdGYp7RIu/W1lT1fYzia6a9u7Pf40jncR5auIFCH/c9l9VGhMazFQwznJm3/0caTKEoWjhksvb8Z5bA/Gc7CzUMV11FnLRX3XeA9THX6LGF8b9uB8UvSY5Fa6Xu3NesfBDr0G93B16ZDB6dNpclsMilQ//GDH1vyxBdbt9Gwd2SMWQQljy8XXJ7xq4ufbJb/A/wrtG10t8WgQmHPOtBdCws+SBD74p9xYEHPzOflusg1UbGHUNBaE/HT6cYDrOU+OZLMU/xDbUSWhs99xakTsNpZgZRtB3dUv0G2VgrXzPpzxmAyzigW2oXFyh80/tMwePANoVzldF/WTVgnbSD864/XmMIh8fVGjj/XnVxKewCdZ0b+ntw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vmemmap_shared_tail_page() is only used within vmemmap-optimization.c.
Make the helper local and remove the unused header declaration.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 include/linux/vmemmap-optimization.h | 6 ------
 mm/vmemmap-optimization.c            | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index 08575fa40cf8..4cbf8eba8a0c 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -83,7 +83,6 @@ int vmemmap_optimize_folio(const struct folio *folio,
 			   struct list_head *vmemmap_pages, unsigned long flags);
 int vmemmap_restore_folio(const struct folio *folio, unsigned long flags);
 void vmemmap_free_page_list(struct list_head *list);
-struct page *vmemmap_shared_tail_page(unsigned int order, struct zone *zone);
 int vmemmap_optimizable_pte_populate(pte_t *pte, unsigned long addr, int node);
 void section_vmemmap_optimization_disable(unsigned long start, unsigned long end);
 #else
@@ -126,11 +125,6 @@ static inline void vmemmap_remap_write_unlock(void)
 {
 }
 
-static inline struct page *vmemmap_shared_tail_page(unsigned int order,
-						    struct zone *zone)
-{
-	return NULL;
-}
 #endif /* CONFIG_VMEMMAP_OPTIMIZATION */
 
 DEFINE_LOCK_GUARD_0(vmemmap_remap,
diff --git a/mm/vmemmap-optimization.c b/mm/vmemmap-optimization.c
index f5eb0b513a90..bf285bece2a4 100644
--- a/mm/vmemmap-optimization.c
+++ b/mm/vmemmap-optimization.c
@@ -74,7 +74,7 @@ static inline void SetPageVmemmapOptimized(struct page *page)
 	set_bit(PG_vmemmap_optimized, &page->flags.f);
 }
 
-struct page __ref *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
+static __ref struct page *vmemmap_shared_tail_page(unsigned int order, struct zone *zone)
 {
 	const unsigned int idx = order - VMEMMAP_OPTIMIZATION_MIN_ORDER;
 	struct page *page, **pages;
-- 
2.54.0


