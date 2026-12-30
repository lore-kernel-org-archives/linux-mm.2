Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB9B8606A683
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STtos5CG
Received: by kanga.kvack.org (Postfix)
	id B514A6B05B9; Wed, 30 Dec 2026 14:44:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B08086B05BA; Wed, 30 Dec 2026 14:44:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A2956B05BB; Wed, 30 Dec 2026 14:44:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 1BF506B05B9
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:44:06 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 71E9C120C98
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:44:05 +0000 (UTC)
X-FDA: 85601675250.16.2498BB8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id B24DF20006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:44:03 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=STtos5CG;
	spf=pass (imf31.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659843;
	b=RgNScUNNKb7IoiisieU+ZK50wt2BvKyU4Yxz6eyOoV0V8oEGtsu6FF+48SVx5gG7C0aVby
	DcJ3cJWxfu/Wh60uJmGU6o5bcKt8Q2Lc8tGrZnQK/ZOE7w4ju5Rn2Obg+jtn7cdOTBTavx
	KH0ijvyrTJVrJcMPWN+WSyF2QpgzJ3Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659843;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=N7+uFwZ0tzLLLDCapuPgw2QSG/pyo27gpCbBDE6EG1U=;
	b=5j3OmNv9U/wEyrX8o4kPDfGELyZ10eFRNXVm0xpTgvB6rSpqV0UafxgIAwJUp0YrXePMXB
	NOoxjJQCQv9u9syzG0kzIdr8xh7CC7SahWrCozga3hXx5Cqaf/Y3b8DZXrkUrpSVnvgzDu
	CPUdCBp69AGd0ScjC7StGGUGO6uLkqc=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=STtos5CG;
	spf=pass (imf31.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 002A5411BA;
	Wed, 30 Dec 2026 19:44:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F18C1F000DB;
	Wed, 30 Dec 2026 19:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659842;
	bh=N7+uFwZ0tzLLLDCapuPgw2QSG/pyo27gpCbBDE6EG1U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=STtos5CGCe/A3FR5Olt5Y/gPfcYHVrxuidp5VCpfwc6KGz0IiprqDQJV/91Vf0M5R
	 r6B3BHPjUDb4GddT0l+bS62KbQhNo2HuEuIXWhsg3WtnEntslAtW9ujAcVyQEiJux/
	 VyOwuDnqMqAebj5iEpyGRftoOlYVuco4FwbOoXCiSQUAEhRQ7AUa/2BcZXVzc39gO+
	 7hJ/pkSSIQQAxGpq0t0NQ9ayaPpzPVOTud3NHxST3sG6RUU9YJP08RMrnus9eNDzz3
	 yNKR5s4pkjFuE3c/7RyyZRGYwnqo8+h+mG0gMa5ibWmuNmPTq05fPOHim3uMPz9rkl
	 jYRRISpCG3KBw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:18 +0200
Subject: [PATCH 04/39] mm/page_alloc: make alloc_contig_frozen_range()
 private to mm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-4-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: ngug7634bj9s5d89d9rypdwax3p5pqso
X-Rspam-User:
X-Rspamd-Queue-Id: B24DF20006
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798659843-697958
X-HE-Meta: U2FsdGVkX18z+JQfbgpHJqNdlq+FXmdTeUNaCk77HZPPuq4St0YVALozJ8KqBWzJ36i5i9QfaIZKrmQZ1sUUaapRlNadrYS+F3AHElgnQT5kQOQ7OTvPR18jN/0refHCzQTK5XmMdmKML+zqCwfnKkofwCnfXC7rLaMfzs7yJcKyaKBWn5DayuUEuUMwTnT5TInAGq23a1u2vf+kG2QNjFIX8fJg74HFjfaOTRV5aaofUWGerfU4VlTl3g8jfy84ZRr9WJoAn+XfrGagCLPdXkIzxL5/ljNJ5H8s7VsvlAesBYZmMZaxE7GEPhw1s/d4gDIcXzKCQNw0KYH7q2RFBcltIpE26vYddbw0SG2vxpjI2fB9i4VwMFpoMGpaDG8PSseG98hMQtLVYdyAaFPM/ZIKzM7898uHuc3T9N7aTiwJxjo2uGMYuYd2SMAX8rqI6Se1mEPbxgU6DC3SONbEwbTWJXNiRMw5YdTzMz0Uk4dbZ/R7iZPQtoOaFUEW7SGAfztjxvKU+NlENPrdHKMs2P3oYe6S02i675RSfhRaVo80QihQH5IRgSi5U2Y1Lqz5hI8GU636U7lfni24omVg7Vn50PbDLXh+olDrFs2gZsnbAZIX6pULywgV0Yc24nfd8p3FWR3pqOGhqJAAOxI/c5f9NT52p/NcUtyuf4I1uluNh/AqQ1wskTBkFfFLptgaNLN4yvRvuwxWyvg79o1YVrvEY4Apch/s+dJP/h9zOUdmdw6LIv223lERvlEEZVLAfCmiVu+997opPA8GWOEdf5ursMnJBrBrNkiBr4veOeaTNEDLBpyIO9xsU3e/DpUe0t1+wKdwcr10NsCglMmRJwnlzq+uXvhqYFYX/aMfJEtIEKWTaDEuMOnIbBdLx9NKdO+ug9d662HhaZM1jEhQBZSjfsNfKQUE2MZ0hCwT1uapK/q37BvOjhJUNxlG+oyfg/Es4i69wT7wZwRTw/o
 qjiKoITA
 etAoBnAfTvgizNMS0D6Zo7nY8vfEplJUMryit0MMloS8IhltSu/90yJNBa7y5E2kB3qA/6izB7+GxghP+qxoXVLoJgm3f69H/COXTAE7FE1KWExgQpJphLKL57UsoGsVD4+IDFe2Y0w8mL7hfAlaoqvskagOi2Pi9Xd72ru2D/Nv7hzLRxztAHxUOUQcjNVVv4zQPHokJSy1X7iyOMRmwOlxoZ3tZzTIZIKJHdq2uzgjUtblwU+JI8l2quD+taSNPDK8F8BTSD2yd4KxoP558sIBUtlOHvmSVdCz2557O5YU/jnoTe7ZIQh+k03hdBFysHyE4j4lYrJKWnHU6+KU5bfPojjNxZ5YQyxJJwzelJiyV9JOftQqZD9oW0Yki/56ibbeqkFR/OMlzPWC1kY0/loFxkJJKDhhbZJ+aL66BV9TPYS6XIrfVVWxfLosMAgbsWOO8tegSkV2cJ5egN/BOuM3tdhSrmyN7+VAMj+O5K/6hohgoqKQ8eikeGHnaNKKiJ58pgzZMkYqlTDiINXftVazUTqSpdz1y1ZtgTeH/KG78EVsBPhrljcf5N3KJ2QD+skPcx3kn7xCq/lfUL1DBOBqpVg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Only the page allocator and CMA use alloc_contig_frozen_range().

Move the declaration and its allocation-profiling wrapper to
mm/page_alloc.h under CONFIG_CONTIG_ALLOC.

Add the page_alloc.h include to mm/cma.c.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/gfp.h | 5 -----
 mm/cma.c            | 1 +
 mm/page_alloc.h     | 5 +++++
 3 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/include/linux/gfp.h b/include/linux/gfp.h
index 4d49bb2603224..0863b502a692e 100644
--- a/include/linux/gfp.h
+++ b/include/linux/gfp.h
@@ -388,11 +388,6 @@ typedef unsigned int __bitwise acr_flags_t;
 #define ACR_FLAGS_CMA ((__force acr_flags_t)BIT(0)) // allocate for CMA
 
 /* The below functions must be run on a range from a single zone. */
-int alloc_contig_frozen_range_noprof(unsigned long start, unsigned long end,
-		acr_flags_t alloc_flags, gfp_t gfp_mask);
-#define alloc_contig_frozen_range(...)	\
-	alloc_hooks(alloc_contig_frozen_range_noprof(__VA_ARGS__))
-
 int alloc_contig_range_noprof(unsigned long start, unsigned long end,
 		acr_flags_t alloc_flags, gfp_t gfp_mask);
 #define alloc_contig_range(...)	\
diff --git a/mm/cma.c b/mm/cma.c
index de35cfc023404..239a888eb0c2a 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -36,6 +36,7 @@
 #include "internal.h"
 #include "cma.h"
 #include "mm_init.h"
+#include "page_alloc.h"
 
 struct cma cma_areas[MAX_CMA_AREAS];
 unsigned int cma_area_count;
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 622385eb341f0..9cbec14c1e5b1 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -263,6 +263,11 @@ void free_frozen_pages(struct page *page, unsigned int order);
 void free_unref_folios(struct folio_batch *fbatch);
 
 #ifdef CONFIG_CONTIG_ALLOC
+int alloc_contig_frozen_range_noprof(unsigned long start, unsigned long end,
+				     acr_flags_t alloc_flags, gfp_t gfp_mask);
+#define alloc_contig_frozen_range(...) \
+	alloc_hooks(alloc_contig_frozen_range_noprof(__VA_ARGS__))
+
 struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
 					      gfp_t gfp_mask, int nid,
 					      nodemask_t *nodemask);

-- 
2.53.0


