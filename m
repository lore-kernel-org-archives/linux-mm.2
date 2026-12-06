Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C45B2606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 21:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=cklrVhna
Received: by kanga.kvack.org (Postfix)
	id A60EE6B05B1; Sun,  6 Dec 2026 16:35:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C5E76B05B2; Sun,  6 Dec 2026 16:35:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 88CE16B05B3; Sun,  6 Dec 2026 16:35:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 53D216B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:35:14 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C2C34A083E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:35:12 +0000 (UTC)
X-FDA: 85514864064.04.B8C0815
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	by imf22.hostedemail.com (Postfix) with ESMTP id DEE35C0003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:35:10 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=cklrVhna;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.170 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796592911;
	b=n6KQz2J1q2+pnTT0PAC+ATJJwnDL2Zhl0PmpfAk0YRF0j7Im9aMG9YqtMr82ECXaNt55Ou
	r1zNIFx6oyMxE98fhPl4gSAb8BznQzDJSEnApJMfTEF1mg0iBHI8Gv7rnJrTiZ0cby7OtY
	wlJevlBeLN7FAW3e+Ye3/aYZzAS/nCI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796592911;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E6UI+cOCl7ItG/T2LRtsp+lUWwttJQMfuDBb9yBWceI=;
	b=rizALx2GyKn9JA9V34tdwu2OjcDYc2co4jijcnxYGICAob8sPn23csAiGkG1Ru2qHUQTH9
	jivR33ypboB6sAhjAcn4zMW2cBzfHOZfNx64Nij7f6e9R6AUWJsSMAdVv+6ok0ZxaLU98Q
	SfWQ+pB6e7CfTNXLrif9mkhCoRX1ra0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=cklrVhna;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.170 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b0d126f631so20856647b3.2
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 13:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796592910; x=1797197710; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E6UI+cOCl7ItG/T2LRtsp+lUWwttJQMfuDBb9yBWceI=;
        b=cklrVhnazCSFddSf4f7349Fzekbs6EXQ9HsRqAY8zQtSebCIYsEAmEtsgp20BxHw8l
         IJRjjtJwtHNKfaIocQFMhlmVsDuJDtg8zDFBOL/wBLGp5J2+rpqMXCMP7wBg3BlkGeJJ
         PexDlcdSkUVf8qaTseJgraaFkZVN9OlETwoIo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592910; x=1797197710;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E6UI+cOCl7ItG/T2LRtsp+lUWwttJQMfuDBb9yBWceI=;
        b=CvJjTo/oPGMzKkjcTJ2Ix4HpEAZPWPjhR85MWkbk008ywvRwZzyBEKmvIaKv/yodxq
         TSQW44aiUfslJ/oG/i/A6tz+/PQztGmS8hImaaSBVBnFgCYJKyqZQLCgrq7tIw2IM6pk
         xDQA7fKqZSr/0m2UYqiL8TVtRvvOvrETmpzygvJ4heAC8dbO932gEfb0uyzFyU8lq0up
         XuG/ZAaf8V+Mi3Uhve7dxs2yB58tT2M1JVMdwcCFxScJg8oGcbjY4xd2uYLmHE7rHeJ9
         1nJqCgjTDAVy0n4aYSmRQIAhzPA0/aDRlN+kKSAFUEXNQSc9IgD/USJbZWmxnuUCkaJD
         DQ+g==
X-Forwarded-Encrypted: i=1; AL+hErHugt0adQuHuhKuWSsQJFMWYzQkpR8cOtVKOeGr0Be7PguwlDa9pqFEX7ZYA8uDOpEjYaCsf1Le2A==@kvack.org
X-Gm-Message-State: AB4q+uHf42MzkdgoSv8hhzRzw37C7EAdkALrXv7jRLw7TapEkVUzaeu+
	zACj73yIguJR+5/UUBU9rC2vejGOmxIQ+A4Bv3p/EqiZW8TejPWmTAni0Eu2dvX7oWM=
X-Gm-Gg: AZFdTZftPIuTxwFbpWw/xdHbOA4ch5ghS/Im6z3K19eW1kcmDUwceWBqBTOzH+SQZg3
	exshPeKP8ss/pRtLTc9gc1GzD20UizuJmyxs95+AHRGqtFG/AnLlqqXWGg7x94W1oMsJ9zz0HKG
	n3muvmWScPpy0p6a8zv93Gqe2hIMMX+vizuXEL1S4z9t2M5LkNmuzTcpGEUqmjfA/RGW2c+jvAb
	gFcD/HM4GP61WRuSUDZmXmIaeGJ3cojInu2OYbNyp2T4dd1T9B4kHEh9KRcUTn/LSfwejlWl6mt
	Q0RdkAj+0PfllsafrIcfW5BSNF9vhZ5iHy7PH/u5+btLMYJczqlJ+8x2DeOfAs641nC6X8kBwk7
	XympcFyDLZVNUbmEFcH9X1XSZk5YnIQAQMVV9oReSPdkj3rNqKDl0Olm62TMMa2nevWI8EKu5nl
	DRiCvtMfPenCWl/avpVlS+sZcvaYKTVCboU48Mz5kr4qS0UR9UzMPkDHMR59hfFALY9ShPY/ekm
	Rc+vn9JiwH7Adm6zHvvhtpF+XiSlK4bsnHfWVUQZa9vNM/I9iOZjtmONDGduFB4NrY5zuDcpKKC
	PjlIk4cFuo96tusDXWjvnR2zpO0dP/gtcjLpfLMwlRBCU2pHBmqdv9coE0qQO+vaznm8TCf2g5a
	SmjEu2eOasA+5qjfw52K9uggD3GaL/7UtEUNGleiGorhxfo0kn8o21Y0xlGGl70JWgqrlwEGdcA
	Re7feVJqumAlmlHCQbqjTsJuXinTiphcw48GrJCDmyB2zO3Uw1Qv7N1Lr9216zq0K0n+zXBoAa0
	UwVQhhbS1I/dU/1dcQMyOPJ
X-Received: by 2002:a05:690c:6611:b0:8b4:f7fc:6352 with SMTP id 00721157ae682-8b660e070demr37214547b3.69.1796592909962;
        Sun, 06 Dec 2026 13:35:09 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660df4977sm37496967b3.37.2026.12.06.13.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:35:09 -0800 (PST)
Date: Sun, 06 Dec 2026 13:35:06 -0800
Message-ID: <d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name>
In-Reply-To: <cover.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH 1/3] mm/cma: honour memblock flags in multi-range search
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    Muchun Song <muchun.song@linux.dev>,
    Oscar Salvador <osalvador@suse.de>,
    Frank van der Linden <fvdl@google.com>,
    Tarun Sahu <tarunsahu@google.com>,
    Samiullah Khawaja <skhawaja@google.com>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Changyuan Lyu <changyuanl@google.com>,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: g8mx5k494gmhrqcsycom65xb8w9usx1y
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DEE35C0003
X-HE-Tag: 1796592910-164602
X-HE-Meta: U2FsdGVkX1/IVuSy5xj098BBE3fB594WhtpQqXLUcnEmqZ1mhwsZWD/FaWl0wneVKYw0RW4i+5alCGkmhBYacjgq7/R+p0d6fC67UJI7sCV1Exkwst5GVc/9lKCnWQUkx70GzvwUDamn9VGEoBDOxERxAqQuZaCF/23liuo6YumbEdBcTcIT4Nu5GexyLN5wVQaCIVpocJvcg1nm24RiKgqgI02LR+eJACtvFJwgxdz8ViV0uoH474V0nm0+6dTsWLL26olI7m31cTmjtFJ9kYmPWO5iodoh3t71kMmYIlBDRgRpU/Q2fkn5evHspd/+T1QvpZ/Ejx3e3tpVDx6J/rVMKw+TEMakwaOnmXkQgo3ZpqeQ7QUwxH5bRf+SSijsfL4gCTq7pOTiiWnoTn3xtIkt83EIFZDiT1DtZsPvTl/uuu5PE4jrVoARRrFgsdfp9m6CWxotitZ7jE8DLfhweNqdCuXUCfxdox7CfESwTMY7QX+MSDr0zdIwZXpTSElC6sTmDpNxjlMLelxDhALAXLhobGMWGuqmlo/apBJWc8saSOhuUv6LaK+N0KBOVzqJDrpX1TVB9+yfarCClGKZbsSuTq8rMVVysFJvi+s9FXU82TWWaZ9sibUG5UA4ApZC72zGuOkJSSmWf4VA508+83IN1MWVeobx07zM/XNmv0nMxUkGuj/QshZQ6uUR//XY7WIlnTMclIcZR+YXu3uSUjt6xregpHMPZgSLLMHtfgENzVfIM4t6W7YkCmtJk1jMNvRAim8+XozxrihtE5Ft2MNIKH3hstpBNoBMitl0ds1tIz4apoancFIdNjQYAccacqLoThDy2NHdkNMuDyCW36KAGG9TLqoJU+XjuMcbj/XU4XMuOiKSFCAbugCF+iaJGTIiXFEhjnMCgq4dNHzsKO2Y7BJGWnKLW0cIe6dHf1vS0Q+TKKHg7bgddOexrHwSaZeX3eIt14OjdvET/CW
 Z+ZT+dWH
 GYsn5yaGEsA7kUfc/y9QSWyPnh7Vi5Af60Uut8hMP1Mq48FTy7J60nKQVQo8aHE4dau6bu2tLflF/RcwHUByas9bgX94V9Qcd2+/irbGRSy2mxOd9Kq3RJMDkf/p+XQZpk+umdEXH8Ys1K44BLitP+HaPbhvHzSvka2z1KtVyxKY6g/C73YkFgsA9MArgnOf6jSwDGCj8b/B5Z97iWbSWSOxyyH7QV0ImI6NgOWwKgmZdP4ePUb8aR3n7D/rtByjx2KePrZQfdrp7mFGW3zd1xFaO5ZrqcedoptmFh7pQmsWBYnu0Ju82IZAay00Nls7/8LJQuAHODjMsWlHHjFv9bLxpo82+KS7kzmn/u4OnE8GIiM3TC1m227EIQeSsf0cE0xlvVBaUX+4W8ZfPb61IsMGFU4RkqkxS7/Kp5vVNJ7MZaZ5IyBYfF9wKXgNIe2Q59181D17W+gY/i6D+6FLZrWvec5OwudVZ+tY4qWp1BIPqA+nFK3P3bWbGgo6OV97o8idAmDwFx/1GOm3se5pbCe+bQBPNSGUqIXUvIMKtixtd7UlCnH+wXor/R+ZQ8GN+F8H0ApvRBuI9y1tAnLql2xFZ3agNlIgsZbvlBTEyS0xNfo20fTjZ3OMDEqlFeZya/1Zf5oLbbdewlnilCaykAmS9u5CdFoyexRP3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suseendran Bhaskaran <suseendranb@google.com>

When single-range CMA allocation fails with -ENOMEM (for example, across
a memory hole) and falls back to cma_find_free_range(), the search
passes MEMBLOCK_NONE to for_each_free_mem_range() instead of
choose_memblock_flags(). On KHO boots, hugetlb_cma_reserve() runs in
mm_core_init_early() while kho_noprsrv_only is active and before
kho_memory_init() reserves preserved pages in memblock.reserved, so
ignoring choose_memblock_flags() can place multi-range CMA areas
directly over KHO preserved memory.

To fix this, honour the active memblock allocation flags so KHO
preserved memory is skipped, excluding mirror-only filtering since
free-range iteration does not fall back to non-mirrored RAM.

Found by code inspection.

Fixes: d59f43b57480 ("memblock: add support for scratch memory")
[cdown: update changelog for pared down patch and reduce to flags]

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/cma.c      | 12 +++++++++++-
 mm/memblock.c |  2 +-
 mm/mm_init.h  |  2 ++
 3 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index de35cfc02340..3e5f69f315db 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -508,11 +508,21 @@ static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
 static phys_addr_t __init cma_find_free_range(phys_addr_t align,
 		phys_addr_t size_align, int nid, phys_addr_t *basep)
 {
+	enum memblock_flags flags = choose_memblock_flags();
 	phys_addr_t start, end, size;
 	phys_addr_t max = 0;
 	u64 i;
 
-	for_each_free_mem_range(i, nid, MEMBLOCK_NONE, &start, &end, NULL) {
+	/*
+	 * Only use memory that memblock itself can allocate from. After a KHO
+	 * kexec, the rest may hold memory that the previous kernel preserved,
+	 * and that memory is not reserved in memblock yet. Mirrored memory is
+	 * only a preference for memblock allocations, so don't limit the search
+	 * to it.
+	 */
+	flags &= ~MEMBLOCK_MIRROR;
+
+	for_each_free_mem_range(i, nid, flags, &start, &end, NULL) {
 		if (start < SZ_4G)
 			start = SZ_4G;
 
diff --git a/mm/memblock.c b/mm/memblock.c
index a450092a80fb..d81f2074e16e 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -172,7 +172,7 @@ bool __init_memblock memblock_has_mirror(void)
 	return system_has_some_mirror;
 }
 
-static enum memblock_flags __init_memblock choose_memblock_flags(void)
+enum memblock_flags __init_memblock choose_memblock_flags(void)
 {
 	/* only use KHO_NOPRSRV memory for kho early boot allocations */
 	if (kho_noprsrv_only)
diff --git a/mm/mm_init.h b/mm/mm_init.h
index 9ee9bcb8e672..245baa769add 100644
--- a/mm/mm_init.h
+++ b/mm/mm_init.h
@@ -10,6 +10,7 @@
 
 #include <linux/types.h>
 #include <linux/init.h>
+#include <linux/memblock.h>
 #include <linux/mmzone.h>
 #include <linux/jump_label.h>
 #include <linux/printk.h>
@@ -99,6 +100,7 @@ static inline void mminit_verify_zonelist(void)
 
 extern bool mirrored_kernelcore;
 bool memblock_has_mirror(void);
+enum memblock_flags choose_memblock_flags(void);
 void memblock_free_all(void);
 
 void memmap_init_page(struct page *page, enum zone_type zone, int nid);
-- 
2.56.1


