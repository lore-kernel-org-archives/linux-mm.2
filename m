Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B56F606A33E
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O1DxnWps
Received: by kanga.kvack.org (Postfix)
	id 1AA766B05EB; Tue,  1 Dec 2026 19:20:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 133886B05EC; Tue,  1 Dec 2026 19:20:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EEF5C6B05ED; Tue,  1 Dec 2026 19:20:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BAD676B05EB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:20:08 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 41E74140135
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:08 +0000 (UTC)
X-FDA: 85497135696.09.72B5658
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by imf09.hostedemail.com (Postfix) with ESMTP id 7612A140005
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:20:06 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=O1DxnWps;
	spf=pass (imf09.hostedemail.com: domain of 3NGQPawsKCJkLNL77G6K3G49HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--suseendranb.bounces.google.com designates 209.85.210.199 as permitted sender) smtp.mailfrom=3NGQPawsKCJkLNL77G6K3G49HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--suseendranb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796170806;
	b=lUQtmLSQUEuWsHKnWkTS1xyeTlbH2Y2yVRg1c3S8ZBH9lm9rteNYryC+rTxAJm+jPqH/Lt
	/dNMmQJywFWfFMH4xQjrvA+/JrgeBzPblWMmtFIWY+JQZ45qE9uP6EaNtVx1zkREJYDcNE
	ej2GZH8un4fvBQrW8ry4oEeYgNRtHkI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796170806;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iZwV53+L9JDTiuOakhACIJJsJ9dnjbcJqyJlnfSfiu8=;
	b=dZ2AJkQYrjcchQ+nu2bLiLUj1+K53dgZFbjEINeZfgvi++k7rzWX/0wkI+AZh+XsLkBOJt
	AxhouEI+w5ZLOuPz4ieJixi5RsHbXacPIh6nlxmTVlKvctyZ1o3ox0UmA9kQ7pqDXim/u+
	BpsytkeCe3v1KyP1OqVJecvwhPAH+zU=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=O1DxnWps;
	spf=pass (imf09.hostedemail.com: domain of 3NGQPawsKCJkLNL77G6K3G49HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--suseendranb.bounces.google.com designates 209.85.210.199 as permitted sender) smtp.mailfrom=3NGQPawsKCJkLNL77G6K3G49HH9E7.5HFEBGNQ-FFDO35D.HK9@flex--suseendranb.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a065e2933fso4847884b3a.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 16:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170805; x=1796775605; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZwV53+L9JDTiuOakhACIJJsJ9dnjbcJqyJlnfSfiu8=;
        b=O1DxnWps5PHQ93uyIoES+7FTinDlxW2k0tOY5DKHNrjkcrbiLJHk7RCvPYsSz36uu0
         JHGdPt4WM42lvgY+FeCoZIumDruqbB4i3ZlyS37y9zhYAWGtqNSgx09BBiqxD/Hwf+1h
         Brfoli+1aGkOTyxBkzkoqAuU25x3lR4Wvl59ufBdUT62PECp/LYbzJlLk2xz2xsnpYwd
         prylHLvXwrryP5MiejntTBJCKoXcicAho08EFZ6eViDyT8UADIa+BF2tc19OnuHavdnz
         NM53pj7dntP4h5ntk8N2H9xlod/Vhw85BlavuYLq6Gk1iZve0irlOwgi6o2YH/UovLs2
         8vJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170805; x=1796775605;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZwV53+L9JDTiuOakhACIJJsJ9dnjbcJqyJlnfSfiu8=;
        b=GWH4LxdX3eaiTr4Elxu/+deDuilcd4L2pthws90e66W5FvnyDe9ACCnoEtoPlySC7j
         6FtuFOyNgXWodbF+nCqUPJ06iiMXXxh8omk8vlOaz4GL6OrLn17mM7YVOZMdmJiEQaOe
         exRzq6347IScFni8xeoZBcDEYAeq7YXIoOFsEx+KAg8hiSvXHH+q2oiN76VNKfT5tT+x
         yhueEB6SMmccyP2apkaZna9P2m2oeWxXUKj6PvtALhbIBT/Sh7pdBvOPofWZAXB7w2pj
         qV2P0uRZ0DXJEeE3Vrc4xpoOTIgwXjh13APYInMJ+DIS62T2ZJHP4BRlnmkAljbRkjX4
         RucQ==
X-Forwarded-Encrypted: i=1; AL+hErESrivVldrY27qjcdrHoa84w/LBgIeQ7hI+xOFx2REZHovQTL2cuJpTIMuEfYAN05+JBy74lj/Pgg==@kvack.org
X-Gm-Message-State: APuU4Z8hibVJIQIWgTGfue3sNJdL9f1Sa8tdDbAxyOWc0J3K/ReVT48P
	vRXoCXg46AyUbBhbBwjulldOkEW8NGVjFlG9DUzvtfJ33SNHGzPAYgUoheqTu677kVDTOxw0G5M
	kXkKqz2akJOmbDTIwkX4UW5h1vQ==
X-Received: from pfbim8.prod.google.com ([2002:a05:6a00:8d88:b0:89d:e040:c63e])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:2d06:b0:882:e3a6:27c9 with SMTP id d2e1a72fcca58-8c87c28e012mr38636361b3a.30.1796170804915;
 Tue, 01 Dec 2026 16:20:04 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:36 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-2-suseendranb@google.com>
Subject: [RFC PATCH 01/11] mm/cma: clamp multi-range search to 4G and honor
 memblock flags
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org, 
	Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 7612A140005
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 3mcmcc3usrhwgdxckyyt3o9njqx9kmqy
X-HE-Tag: 1796170806-558989
X-HE-Meta: U2FsdGVkX1/5HVoX7PLRacWTJGUHYuV+yY8HqakWaWpWGP90xNVbHo0UfcR9ZSdaGGGsx8vMz4OJFS1eY5YIjYh/39BFYD6SfFGNcS5BNjTBgiNFKU0uLQv33PZR1SCim5JpTNxXUjPV9RthUevA+KaPtPcFO1QW7ImlIKSpUXTsFW8DjPzLBoQjmaucO69lsUJoHK2a9+LPC7BXamzk+VpFoEncJ2LQVpE1baQdN4BwuQXrL+r04tqL28R2DkEK6swXiPCD+sihl83E+rDAriCjMRZVx7dWq/fY5aFNb0GJ0hM1aNViv3zAErYmfFeLWwxvgRxmCqg7ehVDglZKJYNihfErJ6/O3UoSxJXfjHC4Fd2s7WUohIKOKnM8D9/fq7rUrOhnXJiJvtDGBrbFpcUTv6sP/w3gBS/hi5OpEpV/aXoUs7kXfLJJtcFzDkrkbWhOIfvt/d0E5OeBMOhMXOTrlaAVcBwaf3xfprmslgOhaRQKWZgxc3lVihHeAJbAi62hljhslGfn98wvcl02ivJVnaqqaSjVRjxnBeCJfLVOWVeUi8DJ3i+IT/dDgqpXPSmkCkWOzMjQvUxgraAT+SZycEdcGC4d/p+EF9b0OnLv7lbaDsuuAlQTR88DL/SUvgq7rUxUEEluNNANLRms+qKI5mAvMR3pxLyUbGCA+RCUiZVmh6xqymwMPalCXwHhIahRsrzOovqO6x+B54DAJYAXNTaRe7OhoVA3CJdI4/Y2cGX8jtIRRYGUTwZ12r4SqW/qxqQlES7cNBf5H8/LROlUZm4e1Jjfjg53wyrvJNehMUz3+sUdX6g3zfNY308bFauI3Az/HsTjSu94kN1rq9fs9vw/uM2JN0i4CjygX7eEXAGdY878w7UF7LQHUz8zFZUZkcP3ptWfHLRjuYYAumNrzFMygV5eSmIex3LYVIM0t/cygNnoBov3UMA9kKU9DQKrknTDPCiBWTeXNRH
 OcVgKmEJ
 i9N5UrPIYJcDexbxa7KlRNodPzGPH1a/Y35NNrULb/Erk8IWGqoDNmgmgPgBrlCyYi8A7lVuDEeac7ampa81cti/Dm1nbet7UkDSPo0O9ww1hZXEE7lWQGt5KXJyi7FfinZ6/aWpO1QxtnI5UVmIsyCqT9lSDxcn6BPtPRzTIQ87dW+ywxzwCh7xqKvZUIa/ouDidox9ktp/gYUT+YL/9C3i1MdqmJ1XVsZbQQOf8SqISr8umXYMR7zfmVKcGrqHjle0FU+fnTdCHm5nRnWJU+lt26ghAQHi3Ok/T+sqNFoxx9DWOjnVEe5HyA32/Zx6Krp1warAAjo6i8be6gTaFTAu2juZRJvrLMBKJEIDjvMak5io0SdbLMAJN0CI2XNqZa9lyqPeELi8w8jEyckWAMgPEYGy6nMMXL1BgmrL5+LXsJgPNMSm2IX2l/cwdbuVMuVARsNaGEZwCzgRcoma+0lUlbPR5SZ090wGJaF+qhQNquRX5BEYKCm2hRs/qtl6lMccm8tBlk3K1dpZebA/+qzGOZdbkqaxGQ5T5Rbf5SeAO/bBVxL+apWVjJ8/oYCa2xwPo8SOXH7yiRmykrkVrrubW6fCT3ejKGODTEwApqTZ/oHeXHu08RsKbBpG5gCDnDBHL/KVBhyea8Y0q4TjqMCcx+JgaQXpc/AXEaRKeAL0qF071zmURyxCZYoYZpWyRaRyA+jcFLb0Ibfu2dol32zO2o1ofD23uEUmQCobo87ETRV60UM2+o6DOjj54BUx3EF6Ons4Yvt3v5wc5WTSLb4mKHwXsl7F44cw493vpF5GFEvCYuwxHLKBwKZ1XZh9FQQz+FETrewAzDzyCdSKwdpj0tg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When single-range CMA allocation fails with -ENOMEM (for example, across
a memory hole) and falls back to cma_find_free_range(), any free memblock
span starting below 4 GiB is skipped outright (!upper_32_bits(start)). On
platforms without a hole just below 4 GiB (such as arm64 where DRAM can
cross 4 GiB contiguously), that discards the usable >= 4 GiB portion of
the first span and can fail with -ENOMEM.

It also passes MEMBLOCK_NONE to for_each_free_mem_range() instead of
choose_memblock_flags(). On KHO boots, hugetlb_cma_reserve() runs in
mm_core_init_early() while kho_noprsrv_only is active and before
kho_memory_init() reserves preserved pages in memblock.reserved, so
ignoring choose_memblock_flags() can place multi-range CMA areas directly
over KHO preserved memory.

To fix this:
- Clamp each candidate range's lower bound to 4 GiB before alignment
  while guarding against address wraparound near the top of physical
  memory.
- Honor the active memblock allocation flags so KHO preserved memory is
  skipped, excluding mirror-only filtering since free-range iteration
  does not fall back to non-mirrored RAM.
- Replace the runtime IS_ENABLED(CONFIG_PHYS_ADDR_T_64BIT) check with
  #ifdef CONFIG_PHYS_ADDR_T_64BIT so clamping to SZ_4G does not truncate
  on 32-bit phys_addr_t builds.

Found by code inspection.

Fixes: c009da4258f9 ("mm, cma: support multiple contiguous ranges, if requested")
Fixes: d59f43b57480 ("memblock: add support for scratch memory")
Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 mm/cma.c      | 21 ++++++++++-----------
 mm/memblock.c |  2 +-
 mm/mm_init.h  |  2 ++
 3 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index 0c97aadcfea4..c0db52b4ae29 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -507,20 +507,16 @@ static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
 static phys_addr_t __init cma_find_free_range(phys_addr_t align,
 		phys_addr_t size_align, int nid, phys_addr_t *basep)
 {
-	phys_addr_t start, end, size;
+#ifdef CONFIG_PHYS_ADDR_T_64BIT
+	enum memblock_flags flags = choose_memblock_flags() & ~MEMBLOCK_MIRROR;
+	phys_addr_t start, end, size, orig_start;
 	phys_addr_t max = 0;
 	u64 i;
 
-	/* no point searching if the system can't address above 4G */
-	if (!IS_ENABLED(CONFIG_PHYS_ADDR_T_64BIT))
-		return 0;
-
-	for_each_free_mem_range(i, nid, MEMBLOCK_NONE, &start, &end, NULL) {
-		if (!upper_32_bits(start))
-			continue;
-
-		start = ALIGN(start, align);
-		if (start >= end)
+	for_each_free_mem_range(i, nid, flags, &start, &end, NULL) {
+		orig_start = max_t(phys_addr_t, start, SZ_4G);
+		start = ALIGN(orig_start, align);
+		if (start < orig_start || start >= end)
 			continue;
 
 		size = ALIGN_DOWN(end - start, size_align);
@@ -531,6 +527,9 @@ static phys_addr_t __init cma_find_free_range(phys_addr_t align,
 	}
 
 	return max;
+#else
+	return 0;
+#endif
 }
 
 static int __init cma_range_cmp(const void *a, const void *b)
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

