Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E57C606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MR9w+tyf
Received: by kanga.kvack.org (Postfix)
	id 007DF6B05BF; Tue,  1 Dec 2026 04:59:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED3B06B05C0; Tue,  1 Dec 2026 04:59:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC40B6B05C1; Tue,  1 Dec 2026 04:59:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 68DDE6B05BF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:59:16 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 1FA7A8024A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:59:12 +0000 (UTC)
X-FDA: 85494966144.18.020419B
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	by imf04.hostedemail.com (Postfix) with ESMTP id 344E140006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:59:10 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=MR9w+tyf;
	spf=pass (imf04.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119150;
	b=QJTNCVf26eWVhCMPaln1jO5U7zdHh3i2yFt96BX+QOOaMcpaNL0oc16LnEqdz/kkdYzqy7
	1cfIONOGZS00fpjH6RUSjuJieqW87bj+vBv/nAkBisLi7DGKNpSiR26owC3Tg03pGAe682
	tfAu4Yet3kABoEmORAuje+2DLEt6UpU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119150;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RFRiXZWXcXdCWQDnKvo2OL5VPRD3yBnuMVgn/+RMhio=;
	b=xZ6tXfJ+DKYgqsLOBSutO5ogPbaAQFZIpJyoro0LX55p6pGIjEtITctucH9wYHBMSYwqVr
	yoOUdehQCUNqHnNumnpQ0A/8hgF7E11hQLhQ3O6D57qERZDdhULEZaf4mcG/RkQ48MmPMT
	DxgC2Gw53hvn+wAxbG1bUalapGkzQOc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=MR9w+tyf;
	spf=pass (imf04.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.182 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0458cc9easo89683995ad.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796119149; x=1796723949; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFRiXZWXcXdCWQDnKvo2OL5VPRD3yBnuMVgn/+RMhio=;
        b=MR9w+tyfx2wegMQXrYQkd3gBEXKMN2+ON0rKVZ2nhBMHTmQ1/4bYFIvYNkFQ1J2vbF
         MPlfJYS+FP94odS6eVVK5vRLurdYCyLgJInRNkeBwJYA8TUoE1szIaAAEifotTD2niN7
         /ynREpaI8Sglw7uTIcZLWRMeGdBgUVwpV5f/mI9YS1VorFi9ruNGqlaPsbrqhEakGOGk
         RYJZjRRhvhy7XzbWanf70kezVP90LZSKAFxJveT5WWuxehC+gb+dzXeeo6QVs4hZBEdA
         +axFucxkG1NmEz148wKgkudfNKzvcX+Olz7LQ1W4LG4DWJg9CWUa51F60uelOA5qugxK
         3vTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119149; x=1796723949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RFRiXZWXcXdCWQDnKvo2OL5VPRD3yBnuMVgn/+RMhio=;
        b=0g4jDmri+DZME1IUOQ1kwOlgR/lk6W2ynrxNXBeyLx955KlwNYyMTySEg6O4wAo1oM
         LHH/XJwGxs+kOnG/+G4no4IWJTvJpQJHUFDkLVz3OqCWB8NcDvbID/Q0/FXtFJ9JzosZ
         HVAz0G+WPMzx/72OjfCYZO9qGJyDP7qsq/hedDd3+1jNv/drFPz+YEBWa5Sf6hOQrTSU
         kKx0YHUSG/OT+/nW8yrUbOZVQH46/TeYq4oXMTBGL0cMqr/i5pi7HTZQCDwcgiLAnzGz
         lVPnmZokEyYcFTZk8WgfgFeh4cAfWMTkJ7ykzuz6/OYEJHJZV5s4KyD/akM2r6UhqxxO
         wIqg==
X-Forwarded-Encrypted: i=1; AL+hErH9NNSzHRVT8U6crzLRnAbzSbykxdHFjDATWdx5ETl3LTRKXpH1yF2sL/cPJ5x96fatOHbdx99bLQ==@kvack.org
X-Gm-Message-State: APuU4Z9Mvb2S8/ZNV2TwZx7GcgJ9tCnEk3ALgjwBq5hQrJ09EfZqLAQJ
	BJw/bsrt19olpN0/VP3iFjljdlKFVeA32C598eAr+Pk2bXNuEWGatuyE0HQDLzgPGNcyY8liXUC
	OEIes
X-Gm-Gg: AZFdTZcILTYj4AXz8ucNwZ2HL+qyiIFjV084aRVHmD2l1Y2AKojXuUturN8wmlE8LQf
	nTVHu4t7bwNAMwWnOJu5fN6/bIvaDWgxgAwAGAj0/zjc1sv8WNIk9OqTZ9urOriyUoGAxYiE28u
	7x7ucbo/1E9MfK0EolS/FkAIsehivHsrG2iNYirNheb13znirJ/p5s1svhNMKVCG1PJTy+lqF5l
	6/WotdZzaDZcUNRvUiNP5CaEQIO1ICYLtpGpkEtLbMRXKpFSF6GpS1BcoDLmGMBLZx8BXLHbIiZ
	0YHm+2yedxxwLe9rwiY7cm5ywgY6Wbco/JLm/W4n9BC46KFlZwl2o1MS6XNzU8VJQkT+pZ9y7P7
	KiLvIcedNJFrJy/jhAkTr4OnJreC8kUyy7g3jQRWybmdva5v02PPRfMubEE73rUJbGZqRabvu01
	TKUpsIxeXTpO8/FPKwchmjuq7dqMs2LRleTa53Uu0aqrUxwlHRbi1VQxBzWxfclK/fdS1c+d8af
	afETvmTQ+b9MWoeBnpIcWLNNIHd3YKc8TaU4qfV68vH1KGYof1GvF0UOEsgYPVTRZxDpx3sPoKR
	UXB4LtsmhaRR0XbIaXuY0SkjBzVhVXYf520Xm8srlxJ7Yfpf8w==
X-Received: by 2002:a17:903:2c50:b0:2e9:460e:ca57 with SMTP id d9443c01a7336-2f03f17d214mr381543705ad.15.1796119148868;
        Tue, 01 Dec 2026 01:59:08 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120016sm181481135ad.58.2026.12.01.01.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:59:08 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 6/6] mm/vmemmap-optimization: centralize the vmemmap optimization support check
Date: Tue,  1 Dec 2026 17:58:40 +0800
Message-ID: <20261201095840.3034368-7-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201095840.3034368-1-songmuchun@bytedance.com>
References: <20261201095840.3034368-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 344E140006
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: zf59zqx4zmram3ki6tsmzzxzrbnt6z6k
X-HE-Tag: 1796119150-8582
X-HE-Meta: U2FsdGVkX1/lfby6J8D7s+UkklaYBd0qU7vRUB+PhiVk2ku9delGjO9BWKQcc+H4a9TE3sEJ+PA/Wv7TnxHc2TakAqxMf7qhPpZIGJ6EigDKoZr4dx0JlV78cWZkzymgDBvbCyXvLb8c03pSy109J/pIiDCswhF4bklirYxS/1H9XFEolQaYmOaJU4fzLFJyAYAka75UF6z0lYwGpceWfkjJBo8OkGgXYhAPm0sktNFkTj+kwGY0NPQapx94rZtuK/14/vmBXbsIOzUCd5BFmF2EGt3ouFjYxaAmjIyPaRClFUZgp6y9qYd/BNSizXmCGkoS9NbcEEYLVhudok/wIuyQUTkF6yqcZmqb6k8l9P/QlsD3/3xmClD7INRX/u6lIqMD6aYWYZsWkPO+ajWY6iGYY8QtsAYU9Rj/+t6o0Xl8Sz48/bJBfBjR8pI8ijhljiJCp31B8g+y7cjZPef82yY+T9jdXqaOWbbd2PWIXGvW0Q6vlh3/OTHBS+2j4GW9nHg9OPxw1fME61FKzrbpDnxIFsDDqUy5Mmszj6EgBEQxX8JY5Sp6z9DQHo9Ys5DljnnxpkOxks9gAce+zEuwpcEpSOXT+yLjs1p1GA7BxgZr/nAagWpuetI0ojQP7xzXU9qLTQQUhj4nEhnIcmaNuhFJn7vKyNCPxKZNE1OjZowqeezyh9Zxfd40W9vPDXuv2nUu6+ZdjqowFyGRJ+3TqcvXPUSpraRJSYcTlldBwkBvh8jAkVAs1NPnOh7cRPrL3l90/swRPXmeCUL7dYUwSS7AnbL2+JrYpu9ED3ct3AfHDWH1vQ62Rwdq8lMKiNASuslUu5fKh9S8voFRzM1+ExQeh2ErtYaAqaQYQMRxG82JACggrWI/+eF/Uu1IsJZGeYtG0NazUivKLMhFDWLMfxdhYxCMbop0dGLk+Bc5LTa6XYpOHHjN6P8at89sZ7DHgGfJjdUHV7yjQ9czvnu
 cWEZ7jje
 RLJljQV3Rx7WzNy3HMHFjZVltZn6QR2moPQ0Y1dnlYsVhA6U2T/wt1BsEBoWu8MblXKa0wTulc9U3EhmDXwWIcKSk9MXxN9lJuxOJaM/D2TQpIxS5pZ7jBIV5d+7W3SN3n6NUKqbP8eWtoyslp2VbCJz8rn5c1Dho4l16Tpo37bPIckDsbelx2UMlyN7aIqX7QH3//b9FW39VLqUdt1H9Wm9I+qus5lX3sDXTGToFGJQyqOWTF9g/HAakMRwZzQzjybHnS5tyHYueCl4Vih1o6ZHFBXzA/mxlhEaONaruSuHm0dWYX1FxbmeZJFaTTaGscbgek6TX7PTNXZrilIFmQiLtzgEARPco9Ea7ezIZZCQeu61dv57mFpb+mMNGdy04PAvJiB1qp3p3eohR+Ita+ec95enJdDTVEHQOesVffdYOeEZtlYX0Jao9qTelqHmL8MCwDp5sy7I5OBsN/0zsYOIhNXKJkfixHAAVWPhsqKsaYRBkg5MXjS0McJPLpCQwrpAsBCOmcuvRI7CcRUqO4wmM0+i55EWhamS/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Whether vmemmap optimization is supported depends on both the configuration
and struct page having a power-of-two size. Open-coding this condition
in several places makes the support contract easy to duplicate.

Express this contract once in vmemmap_optimization_supported(). Make the
existing checks use it.

No functional change intended.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
---
v2:
- Collect Reviewed-by from Lance Yang
---
 include/linux/page-flags.h           | 10 ++++++----
 include/linux/vmemmap-optimization.h | 14 +++-----------
 2 files changed, 9 insertions(+), 15 deletions(-)

diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
index b0ddc652e76c..6133966ba292 100644
--- a/include/linux/page-flags.h
+++ b/include/linux/page-flags.h
@@ -193,6 +193,11 @@ enum pageflags {
 #define PAGEFLAGS_MASK		((1UL << NR_PAGEFLAGS) - 1)
 
 #ifndef __GENERATING_BOUNDS_H
+static __always_inline bool vmemmap_optimization_supported(void)
+{
+	return IS_ENABLED(CONFIG_VMEMMAP_OPTIMIZATION) &&
+	       is_power_of_2(sizeof(struct page));
+}
 
 /*
  * For tail pages, if the size of struct page is power-of-2 ->compound_info
@@ -210,10 +215,7 @@ static __always_inline bool compound_info_has_mask(void)
 	 * but it requires validating that struct pages are naturally aligned
 	 * for all orders up to the MAX_FOLIO_ORDER, which can be tricky.
 	 */
-	if (!IS_ENABLED(CONFIG_VMEMMAP_OPTIMIZATION))
-		return false;
-
-	return is_power_of_2(sizeof(struct page));
+	return vmemmap_optimization_supported();
 }
 
 static __always_inline unsigned long _compound_head(const struct page *page)
diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index 985a37dfcab7..0ae8a96a0874 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -21,9 +21,7 @@
  * HVO which is only active if the size of struct page is a power of 2.
  */
 #define MAX_FOLIO_VMEMMAP_ALIGN					\
-	(IS_ENABLED(CONFIG_VMEMMAP_OPTIMIZATION) &&		\
-	 is_power_of_2(sizeof(struct page)) ?			\
-	 MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
+	(vmemmap_optimization_supported() ? MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
 
 /* The number of retained vmemmap pages with HVO enabled. */
 #define VMEMMAP_OPTIMIZATION_PAGES		1
@@ -33,10 +31,7 @@
 
 static inline bool vmemmap_optimizable_order(unsigned int order)
 {
-	if (!IS_ENABLED(CONFIG_VMEMMAP_OPTIMIZATION))
-		return false;
-
-	if (!is_power_of_2(sizeof(struct page)))
+	if (!vmemmap_optimization_supported())
 		return false;
 
 	return order >= VMEMMAP_OPTIMIZATION_MIN_ORDER;
@@ -115,10 +110,7 @@ static inline bool vmemmap_optimizable_pfn(unsigned long pfn, unsigned int order
 {
 	const unsigned long nr_pages = 1UL << order;
 
-	if (!IS_ENABLED(CONFIG_VMEMMAP_OPTIMIZATION))
-		return false;
-
-	if (!is_power_of_2(sizeof(struct page)))
+	if (!vmemmap_optimization_supported())
 		return false;
 
 	return (pfn & (nr_pages - 1)) >= VMEMMAP_OPTIMIZATION_NR_STRUCT_PAGES;
-- 
2.54.0


