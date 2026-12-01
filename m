Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1FF81606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lPcI+wJ7
Received: by kanga.kvack.org (Postfix)
	id D46F06B05EF; Tue,  1 Dec 2026 10:08:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF8236B05F2; Tue,  1 Dec 2026 10:08:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C0DDC6B05F3; Tue,  1 Dec 2026 10:08:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3A6906B05EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:21 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 5FB9FA0491
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:20 +0000 (UTC)
X-FDA: 85495745160.16.D3B39FC
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by imf11.hostedemail.com (Postfix) with ESMTP id 8BB124000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:18 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lPcI+wJ7;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf11.hostedemail.com: domain of 34OIOawoKCEEmwkrxjkwrqjrrjoh.frpolqx0-ppnydfn.ruj@flex--jthoughton.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=34OIOawoKCEEmwkrxjkwrqjrrjoh.frpolqx0-ppnydfn.ruj@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137698;
	b=6rK1gIhG2ZAlQ7yjhxXkXe/CgBatiYNBy9oCKYaddVV4hwbvOFb7Hf/kPtWD8tvjY8U052
	ZHrAyIlz0lkqCG1FtfeDOV9cdFxCE3YSOTUDuHQeNh+uNZv5itRWHVilZqYZINUhqjDw+w
	tf2r83DKgENjTdhwVG8aColAKzGECxY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137698;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lzqRfGJF6L+GLZP/cq02Yvms4a/cPKqaoMdRu1x+FIo=;
	b=hHsJxB0wjy/IlQnJ0nMhAD3glH3M1p8aUBWcTZd37Qplnn2V/nuRnHCFpkA8qU27HAlP3p
	KZyGgotsbgefrVAr5q/thspf4Cpm9CPrVahAz5wMyZuLYXNtkQNmTvnjhIaGm93hbjPCK6
	U2Q+v4JwBQwyA5bnO31f1bFx3fX678I=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=lPcI+wJ7;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf11.hostedemail.com: domain of 34OIOawoKCEEmwkrxjkwrqjrrjoh.frpolqx0-ppnydfn.ruj@flex--jthoughton.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=34OIOawoKCEEmwkrxjkwrqjrrjoh.frpolqx0-ppnydfn.ruj@flex--jthoughton.bounces.google.com
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0f5721453so42719115ad.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137697; x=1796742497; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lzqRfGJF6L+GLZP/cq02Yvms4a/cPKqaoMdRu1x+FIo=;
        b=lPcI+wJ7EjyMMd1fEUyvHu/VuBKwdbJxG8X6Dg8p4phoSEcoAr7kxLjlto82JdWAF8
         nGmxTWNfxk9NAvilXfeWneYLIaiNu0pYcIzLB/yQoGkDSZ6shlPiW30Kc4MhUHlEWqhD
         B+XvlMgvJsCX/ip0scI9CdWON5xWCGtKpcBhfNFVn2DyrRbB2v0Ax42bTPEtmmy0J8Lp
         TtgffYHt/0dbef0n4eEPV+BUIYw8nUQpaR1ZfXKHZe7m8ibRDKb0RCchIAWjgHS815Wp
         8cTU2wbyHiSKysrtCgUsnWDK3za0SygHnCp7YGjnZmBniboubr0npFKXzKZRmbBCkxwP
         IzEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137697; x=1796742497;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzqRfGJF6L+GLZP/cq02Yvms4a/cPKqaoMdRu1x+FIo=;
        b=Y/U+y3CglKGexHTJDP4wx+4oJUDxH2LX2CgPEMJ8lxZW+0ryD+r/Wc2txX2dWEgmuL
         NAypK6KbD6nEdKvyAOx+99xSwgbnHgeAuyptmg95jlVFBjiV4+COme6gZWFKVN6fQgNY
         qVsh1+evKEslIPh2qeDG3MWxCMJZS6PlA8ImlmK/90mToiB0m7nj6ZcAUEdfQzDEcvMz
         tUaVpYjyG2XZBKaNyt+j2cNweXMKZNRscqc4GrdQ+bOHjwz45P82uXhoV3c2iPX8c0HD
         1ijlLLBfQTjnKVDyKK+FQ3VOYNkFmspOn+DbnNEthM/TNN5TDwP+bmdH7YShJLN02RD3
         NnnA==
X-Forwarded-Encrypted: i=1; AL+hErF9AvALqF5QpjzAfrEWxkgxdRtQaC9CkTBIkgHlxfCpVrBvxNhAtiVCvdb7H73ueOkbN3YkfsMsgw==@kvack.org
X-Gm-Message-State: APuU4Z9x1npxNGb05aCZFMY/8tVuUWFmdmvYcQszgy1U4v0vKOjSTxod
	tQgmKIZ1FHcpFH/DITCz3v1dyFVVmd+tK3bg/BiR0gJyOhUye/uQBLBhC6ubDX7oQlDGfwV08jk
	1y16l9Bdj6xgF9nPVr8+WCQ==
X-Received: from plri16.prod.google.com ([2002:a17:903:32d0:b0:2ed:de1d:fc13])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e845:b0:2ed:379:159f with SMTP id d9443c01a7336-2f03f0fcd59mr355256815ad.20.1796137696969;
 Tue, 01 Dec 2026 07:08:16 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:53 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-12-jthoughton@google.com>
Subject: [PATCH v4 11/18] arm64: Support hugetlb vmemmap optimization
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: jo5anw39hciog9iefc68gdzipqrs1rzp
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 8BB124000F
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796137698-518832
X-HE-Meta: U2FsdGVkX1/bl3cDTaVSmzvpB0+MMSL0J5F3YnCQlNyh9GpzQ6/hNMAb6y2vzSuGiSjbK/B+SNNQGcVtkpPyjHI000FkaZcxVrN8mTB6TNxAh41+YiuKFQwUqmhMM6pdJ9anJVFzAl7GVcOHGfpsfBhRFPFcXYszrzwyjEMAhzk7LoMA+JPu1S+t5l2slatiq6InPx10IaeoWuUJFZVdQQf4c6FzFnXprz2Wt6TTfM+LOkuHcH1qXkgY5B6I2Wqf06mwR7FMBAyQuaG4AyAOMpx2B7hPKnYpbELtuIEI22u3xGePvUbiyivR8eVCfMgj8PRnueLmR6cOaLv7ltywln7CsAm1VN1JrKK0gZnvKQJjWvkXf97NJibI6N8pZZp+Z/640xJtOmjjUNhnZox9I/8z2mSRzOHUwgn92TQnH8TeQP0cnZt+yDHbV+xB+gisAjWYhUFB9poHdqCWJ5ALPZtsai83z6ZPI9C332l7JVfEwjCxASGCuiUhLG6XT0CizhE2Cn+RVKSMl7OMBAyfuEFsBKCpC/fV4aiKZ8a1gdozWfQwnoysqg8fwCFPbZGeS6v8Zs/PQxb1n6HgBqeKKhRlq+QEniBjCnmaJ8H5UmPW9Rh3PqkYevlUEgJnyTT5qx7KhdVx/WZ1iDfRmkrh5ldClY5PkGae0DUOfepQicUzQNxEzu6feJosI0XTN6wBnNdeP7VQKiNlJpD+9lB0+gq/2bGG13ctyYZMpLkA36R/Inb9bSgAa9UDr6k1Tn2w7b0NQXTIsCiAKaQpd11MLOycWqSUjRE9j4c+35ZDCHOpxt8ZXpaTk02TJp40r1Zni7WggVWub8PFdZg4RMnid632B+qfXoXC1F9YvhZtw68z9SsUI+fOnxy65VwkXRwnelbNBX/zdq1Qb3ZmlJFMDHJVqNJH82yr91h5YlCzy5pijECGOQ+Cauy9lfGRu5RB4hn4dBcVTnbnBgulw8L
 hQfxmqFn
 pgZAmJhCYLrG6QyErvR+ciGhCK6MRZMyuwwz20RnQ9yA9HMjsRkh3qAEpU79n2cc1vm3phMApHGmqSpf1qBtFL/bphgPH1l8ylZ3N9wv4mc5CeH5No0qHQsNiup8n7e/OWVNB6ItCCnzA87azIQHwlqVGZ/tTtbIvnDVKti0212sU6/E1QcNLqg4AWr3kS5LiWTOcEohvUfnXOwUWhNgPS/f51pxkf/YOJpzY4Z+GLPqf4nFaW8KIkaC+eH2c8wUut5xvzTU9r3JZQ0TsqZlycwahoi6I3Y51alyU1+gAbXs4RIZmaCv8uyIuUCal+QM58XOfqjcAeFTlY1jsRpRf9EUv0BEZj86C26o3pLF8p8woYr09zmG2h1zdaPqoFCyV/xgazpgnS/VBbMDYALhhydvuE409Fk6NetGVOH4CCVhajXn0ujlmo9b4vomKAANROiOxEYPRpYE7AW8nJsSV85otcRvynUq6kjZ5EMFzkRtKPEmjr13uWVxEVWsBZgkES1vzX12fP5+jM75YcUafSTdv6RxRh81Lo/L7ARsLXEpob9zrxhyuzsqCNiehRV7iTuzq83LedsN+RIDNwUZ7N+rdulq2CC7CiEGkFLQPAi553YW1PhGLTyzDmYiYL47s2KC88rM1XolyrdEGZ5VHRtNv24Gzg6qqyglEUgDjdkbW3Xrgh1c3VNusP/PPq9Oi/3ZNYWp5YnrjBy3DBdUjxqi5b0SBEqwgBVKwhvsdX1y0IQ6lNN6IBzx7yolL01HJ/7GoFWq5BrxWnAuMAWpSxIQOIa6ApSSOdsx2e5TL3AP0HP0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Support HVO if HW AF and BBML3 are supported. These are the required
features for the vmemmap to be modified in place: HW AF is needed to
remap in-use vmemmap PTEs with the AF trick in vmemmap_update_pte(), and
BBML3 is needed because HVO shatters in-use vmemmap PMD block mappings
into PTE tables (see vmemmap_split_pmd()). BBML3 allows this block ->
table transition without break-before-make.

On arm64 systems that do not have the required hardware features to
support HVO, the HVO sysctl will not appear, and any attempts to enable
HVO (either via the command line or via
CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON=y) will have no effect.

Because HVO support is only known after the vmemmap has been populated,
disable the section-based vmemmap optimization in vmemmap_populate(), as
LoongArch and powerpc do. Boot-time HugeTLB folios are then optimized
when they are gathered.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/Kconfig               | 1 +
 arch/arm64/include/asm/pgtable.h | 6 ++++++
 arch/arm64/mm/mmu.c              | 9 +++++++++
 3 files changed, 16 insertions(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 4cce60c2de66..b13618f0ace5 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -95,6 +95,7 @@ config ARM64
 	select ARCH_WANT_FRAME_POINTERS
 	select ARCH_WANT_HUGE_PMD_SHARE if ARM64_4K_PAGES || (ARM64_16K_PAGES && !ARM64_VA_BITS_36)
 	select ARCH_WANT_LD_ORPHAN_WARN
+	select ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP if ARM64_HW_AFDBM
 	select ARCH_WANTS_EXECMEM_LATE
 	select ARCH_WANTS_NO_INSTR
 	select ARCH_WANTS_THP_SWAP if ARM64_4K_PAGES
diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 199ca086b430..b7bf3d5c0855 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1931,6 +1931,12 @@ static inline void clear_young_dirty_ptes(struct vm_area_struct *vma,
 
 #endif /* CONFIG_ARM64_CONTPTE */
 
+#define arch_supports_vmemmap_remap arch_supports_vmemmap_remap
+static inline bool arch_supports_vmemmap_remap(void)
+{
+	return system_supports_bbm_through_af();
+}
+
 #define vmemmap_update_pte vmemmap_update_pte
 static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
 				     const pte_t pte)
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index a61464cf7367..ac89c8438df7 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -30,6 +30,7 @@
 #include <linux/mm_inline.h>
 #include <linux/pagewalk.h>
 #include <linux/stop_machine.h>
+#include <linux/vmemmap-optimization.h>
 
 #include <asm/barrier.h>
 #include <asm/cputype.h>
@@ -1843,6 +1844,14 @@ int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
 	/* [start, end] should be within one section */
 	WARN_ON_ONCE(end - start > PAGES_PER_SECTION * sizeof(struct page));
 
+	/*
+	 * Whether HVO is supported is only known once the system-wide CPU
+	 * features have been finalized, which is after the vmemmap has been
+	 * populated, so the section-based vmemmap optimization is not
+	 * supported. Boot-time HugeTLB folios are optimized later instead.
+	 */
+	section_vmemmap_optimization_disable(start, end);
+
 	if (!IS_ENABLED(CONFIG_ARM64_4K_PAGES) ||
 	    (end - start < PAGES_PER_SECTION * sizeof(struct page)))
 		return vmemmap_populate_basepages(start, end, node, altmap);
-- 
2.56.1.839.g22a8290db9-goog


