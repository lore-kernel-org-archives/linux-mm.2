Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0A98606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WAB8z6PC
Received: by kanga.kvack.org (Postfix)
	id 0C91C6B05B2; Sun,  6 Dec 2026 03:13:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A11A6B05B3; Sun,  6 Dec 2026 03:13:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED2506B05B4; Sun,  6 Dec 2026 03:13:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C06176B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:13:54 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A2A12140138
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:13:52 +0000 (UTC)
X-FDA: 85512844704.27.4CB3399
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	by imf30.hostedemail.com (Postfix) with ESMTP id 5DBF68000C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:13:50 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=WAB8z6PC;
	spf=pass (imf30.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.181 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796544830;
	b=TLl4sC/3Xgs4A8jMKxAPckWI4ITPdAkmZJXMG2Icm8dhPDnA1EsNwGa7Z3Aar/8XOqwMJG
	8fOJmeppb2nZ4NnYs0G1em45ovcXjB+88SlLkiQyLAdLYx406YXYdyyDzRofS4xJfjhS5z
	zNdqr8NIvFJqi3ZTBn02wB7Xq4tOwyY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796544830;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1MFB37Oxkvo5MNKBtFFDqQLzKnBboBsOSRyjTPT5gJQ=;
	b=Hcp3IJVeXv4xzawDLHC/jaKpdmyezgrZ8p+LEhvmSFfSQfMni/EzfZkUmL8oWrusW/oKXR
	tCbd4dKMeOQ2g76bVlOvhbi5BFij+C22j9MOhr9zO7aUu8RcGNJuoL0KUoGdTBH2TsOG7Z
	30g0QGDhCp+cl3CNWFEtRtNj4+e3jrI=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=WAB8z6PC;
	spf=pass (imf30.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.181 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0918f9e6cso9234205ad.1
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 00:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796544829; x=1797149629; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1MFB37Oxkvo5MNKBtFFDqQLzKnBboBsOSRyjTPT5gJQ=;
        b=WAB8z6PCetLkw5aZI56PWGggql5TstzwWMNq56TLDGW2vH0lC3ycwys1RUoynPTW1C
         33YSjC8As6zZDoJ594EynRD6+RCgyYmwul5SGfwQ2c41k6Sxk3HUhETWCmsZgOL653PI
         IhwKUbQYVF7FuU7kZaFsVbXrcsPe6Siry/yBWqmJSi0DgvwjJco1yEX9iPmfdXyv+f90
         qLw4RPIpmGrLoA82BfinK5s284X7mektO3BvqW6nlqEiG8JYLUTnzRtWfdkTpjFgK+kC
         lZOp/LPV0pfRA9wUyOAkiAZmEFsFmTD5nAcD8Wb7zJoDwu7LY4ML0pDyjYdhHFw9BDzB
         u3ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796544829; x=1797149629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1MFB37Oxkvo5MNKBtFFDqQLzKnBboBsOSRyjTPT5gJQ=;
        b=ltqvZ+HhTrNZWT2SDcpHnNAsRfoIsuMooI8kld7wYtcKLCIbw2W+uP8Xe9lRJhtWKw
         1TsCCDMONLNnfY3LTVHNgvKOQ7lvgG7kXWzZeNldJECHjAdt37aDdsJDJgzI/4qF+JbC
         fNj8lVaMZsPMxnFJdXYDh7JdPVBjDYPPFTbuRph2OiCu+8XjZB14E+h4aHJa7Ywak3/X
         l+07nH3ITPxSsWPuZeFU8KmPJqxhn/2Fy6VuSfgapoVjgv/P1NHL6wt9CpVv0QbiKCpU
         BfcI2r1t2hR9zcqEPr7dxfB+KiFXxbm0vbmJ51PahwRHzkEI1AJk/iGtf58nLu43ciZx
         oydw==
X-Forwarded-Encrypted: i=1; AL+hErGWiBgClZXa15jq4X9FRUs/I4eKqhses80J5VyQLICvX5y/Oez5YzGARBRIEuB3TRnUFuSD/ij8Fg==@kvack.org
X-Gm-Message-State: AB4q+uEPaL1RaJ36PbXnmsePDWhvzl59XP9R8/Ho9J7zy0oVzA9lIl6M
	DY4S6sZ8zv547jvI+xiIHrxtX2XYydceBWgIqJuY4Sn5U4j755ZKj81RHzYQpqvmy1g=
X-Gm-Gg: AZFdTZcsOhM3txW8VsruTbKAAxMP7k88H206Au94hhPQA2Lqcd1uhTbMzxy9vM+PH6V
	Z00xEUf0OPvewcI56sUSeq2TUG/u93Q+8OebNNxh7QTHiVLOKc3yogG6MATkXqN0JpnK6ArWw62
	aWS+vHh1Ju26H7bdwwNgY4cS0o7teVSa9pJoBvkJvvxiHYVQgv+FFj9aE2BfK9/pBvXkZEhANji
	FuPvfOb6B+UUkjocKCjPSSdPZvZRdwNNGCDDlSJgdCsx814QjfAxvHGMiDCV8QbwfQpWjbmmleJ
	ZUeiwV7HIl1iNi9F0poD6OktfjAlS5d2fzqIaqmqn8MZ3F8OPW//P0IrQXt6ZNF9ccq9FHyonov
	sw93DMccf+ltycwsm9a1EfbiHxrCpWXhXmk5qoAE+ljQuttqGIy3G0nfz3cRnAhcKcOVXlU+iyw
	1QKqd/oar+ED129YiX0gY1r0sRdT991in+gO9hafx4d+68TC4nRnqbsUOQxLs88kXpmvwSHluT8
	cHTcCdi8PlZ1u5aFz/mrdb/c5uTn7i9W/gmdxDAn8LRKnUvDlIe/+2Ho2If5iLDPGHTzCJLF/qv
	BpndQ7/4Y8zp88iv9OOR99rumtfzYDGRBoQZPaWk2GxG4Pzunblb03o=
X-Received: by 2002:a17:903:3887:b0:2f0:8c3f:b59d with SMTP id d9443c01a7336-2f1ba19ef96mr61564575ad.62.1796544829179;
        Sun, 06 Dec 2026 00:13:49 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:6900:b956:4650:9531:d810])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d29dsm33968655ad.37.2026.12.06.00.13.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 00:13:48 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	loongarch@lists.linux.dev,
	Huacai Chen <chenhuacai@kernel.org>,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH v2 1/3] mm: move MAX_FOLIO_VMEMMAP_ALIGN to mmzone.h
Date: Sun,  6 Dec 2026 16:13:22 +0800
Message-ID: <20261206081324.8274-2-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206081324.8274-1-songmuchun@bytedance.com>
References: <20261206081324.8274-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xbi8wpg13nrdzb9skioyyx4mbh49capw
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5DBF68000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796544830-402501
X-HE-Meta: U2FsdGVkX18JZxAN+Z91Vf2KAU4NqPiPIHgl6ibvD8kkxn+t1xK/FVlMqu2BpapRNwwg+Xkih8vP1OrdacZatHq1SGPqmTFqio6nkWOPDCmkOxZEhNc/zoWX1zUpHWURrEUF1QzJmQ8mB58qhRLaDEphwSC4pNXhPlpZtdv/RYyPQmb+ZCAB5Aivj3q8X0DYE2fvR246pQBGMJlSL75FJSeFZQeaRoe76arFw62R/dJ+9ocJ13+oZhRORT6LLiPSBqh2Gx1fWQjsNV7VuXf+YQdUyW8TeeBnulEfgg/rPyw6XMP0PWbgSSb3YAn3ohzwGtlHWNnlJ89OHEaqXrqjV+REXIq06BfJg2cwS7DprLJsjgsXDUlG5+uM/rrmRdWUcfKbzrvmtJIEwb/UI2RopcGMlAjaSBA/l7zAKj/hfoswq+RFPV0Dhb54Cr+FVD8cYc0TXuThv8LiSSLBrgN0Eb5YhiLQiKkJW8mYyFlQrE/nztbxf7ghEe6O0zXcHYkZHC/huHBY5rqH2kEtqB/W75DxTtxkGIeR7Ss8Dvd06P+YcUc2ys3PhTTgxicV0Z/c0X86T0Med2kSdKqzBfJKPq12nSfCdvAZFlz8XTy9HSsbewhxqiEIrJQYUD3saLhXh3H6vnrnVplD/RNdhG7C2RhWWrgiX22mdH1bf8WbuD9Zr8ScGoybhCsOF0Bijyos5zilYpLpM4Q3Hwu+tuhC6Jd2E3WHhZK44ObDaw/fyBl4ThGnqqqIYZrmi6ODM8QzV3lHZJetexNsuLZNsNGH6O7D9UfysjJuS5AuaH7vZG8rujLOQYlkcaUEAeKo/lOOHOi/xBHrVIbdPToN80/iB3K5tOcAGcS3KycgFlUmbIUrwiPlREbi3bHBGxHOgP4/rxLyIzz7XnE/Hyt7YjjRoLMDow43/7oErIGvKV1kVUvaWqHChWQlx/a/joM8TJhfjtXy0sE+31FOgIiiaDt
 raVkjUmX
 zlW/VaHM4LJJOrMnSlnKV8GyUlrgRs9+I4Fuam09tCIRVuJTkks2wYoTMXWQorPGJBcQ1AsP0UPD2evGctGubZZTs8gsfdI3evWxGiBLqCKP7EQQHAtcUQIUE7alWceHoB1QjD2erKa732StjgZvlh6EnnEsBsJgmWNV2moeOmKAuKjxCNK9nDJvknzvXOIiHVwaT0nS/Y2RhiPRESLHvdhxX5O/hhQKsk6O1pifYfl7gHQ634BKDovPctw6BYIFNEw5Bp2R58y9/FC0Btw2ixeLMYDRzn35C5luJ5IXIVlXxK9IZeM6eoQ5D6XLDRXnXM8sKgUDmTlWzogqkYOlyrMug8Y5fHTdDZnEAURUvwXAhE0cH3e5U0ZFP8ryWj8vJQ1RqCjg9U2KMZIiCcTYClqn8ti12He3wLAcrhXFb74y7JzuJVqQsPdlKLjxJLn5QhJcYm1jeZ1LzLtF1qM7hGphmtgrFunGlTzCJ/sXwnyhjQf12xZd0IiySev9Q58VfqfTfTKwcIvZvuEigfowpsHqV5b27oBBFMEgTxkcoNAibQC57aeLpJb6bqNZtW8mA+RKwfqx6xZSABQH9J4Aqvs4GbeolbvIExPf2IV/hu8cZF8nceovcuwRQ2uajrPYVnNhb0H4MCK+M4Hev/ZINX5fmtH8V/P1DoZok
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MAX_FOLIO_VMEMMAP_ALIGN is required by the mask-encoded compound_info,
not by vmemmap optimization.  compound_head() derives the head page
from a tail page address by masking, which only works if the struct
pages of every folio are naturally aligned with the folio size.  The
macro nevertheless lives in vmemmap-optimization.h and is gated on
vmemmap_optimization_supported(), which is equivalent to
compound_info_has_mask() today.

Move it next to MAX_FOLIO_NR_PAGES in mmzone.h, which it is derived
from, and gate it on compound_info_has_mask().

LoongArch's asm/pgtable.h includes vmemmap-optimization.h only for this
macro.  Drop the include as well, so that the next patch can include
linux/mm.h from vmemmap-optimization.h without creating a circular
include: asm/pgtable.h is reached from linux/mm.h through
linux/pgtable.h.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
v2:
- New patch
---
 arch/loongarch/include/asm/pgtable.h | 1 -
 include/linux/mmzone.h               | 2 ++
 include/linux/vmemmap-optimization.h | 9 ---------
 3 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/arch/loongarch/include/asm/pgtable.h b/arch/loongarch/include/asm/pgtable.h
index f87603135131..cf29a4c8ac59 100644
--- a/arch/loongarch/include/asm/pgtable.h
+++ b/arch/loongarch/include/asm/pgtable.h
@@ -72,7 +72,6 @@
 
 #include <linux/mm_types.h>
 #include <linux/mmzone.h>
-#include <linux/vmemmap-optimization.h>
 #include <asm/fixmap.h>
 #include <asm/sparsemem.h>
 
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index d65c75f46562..3ce98bb398da 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -95,6 +95,8 @@
 #endif
 
 #define MAX_FOLIO_NR_PAGES	(1UL << MAX_FOLIO_ORDER)
+#define MAX_FOLIO_VMEMMAP_ALIGN	\
+	(compound_info_has_mask() ? MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
 
 enum migratetype {
 	MIGRATE_UNMOVABLE,
diff --git a/include/linux/vmemmap-optimization.h b/include/linux/vmemmap-optimization.h
index 0ae8a96a0874..b77a3161419e 100644
--- a/include/linux/vmemmap-optimization.h
+++ b/include/linux/vmemmap-optimization.h
@@ -14,15 +14,6 @@
 #include <linux/mmdebug.h>
 #include <linux/mmzone.h>
 
-/*
- * HugeTLB Vmemmap Optimization (HVO) requires struct pages of the head page to
- * be naturally aligned with regard to the folio size.
- *
- * HVO which is only active if the size of struct page is a power of 2.
- */
-#define MAX_FOLIO_VMEMMAP_ALIGN					\
-	(vmemmap_optimization_supported() ? MAX_FOLIO_NR_PAGES * sizeof(struct page) : 0)
-
 /* The number of retained vmemmap pages with HVO enabled. */
 #define VMEMMAP_OPTIMIZATION_PAGES		1
 #define VMEMMAP_OPTIMIZATION_SIZE		(VMEMMAP_OPTIMIZATION_PAGES * PAGE_SIZE)
-- 
2.54.0


