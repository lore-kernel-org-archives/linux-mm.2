Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DF8A606A33D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gjo6Ag01
Received: by kanga.kvack.org (Postfix)
	id 5CD226B05F0; Tue,  1 Dec 2026 10:08:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A4E06B05F2; Tue,  1 Dec 2026 10:08:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 446A76B05F4; Tue,  1 Dec 2026 10:08:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6411E6B05F0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:08:21 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D89571C48AA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:19 +0000 (UTC)
X-FDA: 85495745118.13.FA7379A
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by imf27.hostedemail.com (Postfix) with ESMTP id BE40440004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:08:17 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Gjo6Ag01;
	spf=pass (imf27.hostedemail.com: domain of 34OIOawoKCEEmwkrxjkwrqjrrjoh.frpolqx0-ppnydfn.ruj@flex--jthoughton.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=34OIOawoKCEEmwkrxjkwrqjrrjoh.frpolqx0-ppnydfn.ruj@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796137697;
	b=BwymVXi1e/IGBj8gF8I91JxiUN3X39OLucJsHUVGCpsqso1BqJo7HKR7usKXBBkq8NJ/oZ
	j0tzy+amlP+UcPdsnDmObedLWEUGbBYCWRUE8ubrYJLxUmKGTH5TywF/ukXYy1ovrxK4I2
	dkOoWBfidbvnHaImfQJ9ykF8j57WN0s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796137697;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e6YV/4uyJhth/kaV168gXeOYv+nCUks1qHs2WojToZg=;
	b=iv0IZVlC5SQeYMStPcrL74zVrHbfV3kmrIK+QUD7mTJZJgyXzprPkXYTQy/FKqMt1klqNB
	Ujx1JAa0mcJKHfrSNifnC0UrzZkXIwhtYRqIzUdgUphHRv6fG8h/mEH/gFgNtvgxB4d89O
	m+g6cvjl54OrxG2AXJXKTMW7vC2WX5U=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Gjo6Ag01;
	spf=pass (imf27.hostedemail.com: domain of 34OIOawoKCEEmwkrxjkwrqjrrjoh.frpolqx0-ppnydfn.ruj@flex--jthoughton.bounces.google.com designates 209.85.214.197 as permitted sender) smtp.mailfrom=34OIOawoKCEEmwkrxjkwrqjrrjoh.frpolqx0-ppnydfn.ruj@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0578f1d51so132096775ad.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137696; x=1796742496; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e6YV/4uyJhth/kaV168gXeOYv+nCUks1qHs2WojToZg=;
        b=Gjo6Ag01QJ7r2BGevc9pWf7dsV8HeMx97Z4tTE0riO4QrtqmP7Oy7boEi09ZOu0KO6
         Yt5gxeWfgFeG95KxMApTGSs1o34clolbgexnHYVXm4oH4mcTHPqO+32cjIz7zF6hRgbM
         TdSuT4B4AaqFUf0OMK6ou/yf+X+gLbizJmB07gZ19r8IMQYY2tcslVBL1tKlDHcCixX/
         ErYxNOVX4d/CJDl81z083QBvYhf0YWdaCmeZpuGEkDj2d26hSxEXLHAcfDXBUgh/nWnK
         Yqg+ilTdVVAdsw0QCflvwKdRQ3tXGP02INRwQgTcvueExWJq65vHnS7RAaMi21b46VLu
         LFdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137696; x=1796742496;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e6YV/4uyJhth/kaV168gXeOYv+nCUks1qHs2WojToZg=;
        b=wP5cZK/2sgewNLabOqK09SnMFON9vJFam43QQ2ni81e7mrEFzDjeBP1ni7v7IhuZbC
         K0gKZ4zuoLo9VzwRqrtrrg+qfRPUTXnwlcXVueUpnKksvSlrSUmEbjpJOhGzkAaWNQKe
         zcf4KYR/4f3R+hTewqi9ep6NAedoJ04j5vcYI7W5jDYbrFGj1mhxE8wjVf4dRD5G260M
         mIYKfBcz5F2ypqg7CHl2lCcw1AIL7v/SSycIozJ9GCDQolxhdhCvFuJAok/1FZZcf2YM
         SRYMN7pW83Czej0CkvB6QU34DdsdJb3Kr3og4xljiNB1VxMPtg3Rx4xmZfY3pngfd+pJ
         DKDw==
X-Forwarded-Encrypted: i=1; AL+hErFH8iwy4k4cOcr0V7gCP+Pa5BxCgolAfwFWOMM0RD9OP1o/hEXkblPd8du7Yjx92VTRuam2hFMnzg==@kvack.org
X-Gm-Message-State: APuU4Z800yuiURtHHY6sKlLPVqi4HaH89bPmZf2Jx3oAgD5FEEnZfEs0
	Zfy503vrbfiF2+YjpXitbpMBmiqwb+0yn22IyslFef1NJ+cUzMhEsdW/xhmUKR9pDCamxI/5Zch
	odRhjlz3vz8YPf4SwC8Ae9A==
X-Received: from plge8.prod.google.com ([2002:a17:902:cf48:b0:2e9:5b68:4b7d])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f683:b0:2f1:1e93:9f23 with SMTP id d9443c01a7336-2f11e939fd7mr141170995ad.49.1796137696242;
 Tue, 01 Dec 2026 07:08:16 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:52 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-11-jthoughton@google.com>
Subject: [PATCH v4 10/18] arm64/mm: Align vmemmap to maximal folio size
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
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: BE40440004
X-Stat-Signature: ighz8mhzyhnaxbrt1spnrhxt3kejpkiu
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796137697-230118
X-HE-Meta: U2FsdGVkX188c3kpgleKXLlbKbuwrgXal7z6wKXczl017rYvmPlXVOx1WhhUl6y8ILvn3PVlCNke0hArunJ94YkKmPNKDEvKwbfeesOhp+ufHqFB5JHAjwQDyQz8jeFUrJ7bZfU5gelmdT/ojLjO8reCrj+qRPJOguTbtABWuXgzxNIz8FzH/D4c7mZoicI984J3Zfzf+jGlZJ46CP9mCOSP80FUpC5P3pQ54QZ38VrCpyO+KI8+oYkSy8+w6+AG/g2e9HrB0krCGQ3X6QVxgO+GQqCH1ro/roQrXzqN/MmYK8FAgnXSWfhYSFr6gGm5QTEQ4Zk0VFHWig+xeaopeUMFyKbdbvP2QFcaLjWh0ZmDe2/FFqF/Z0MIQNO9bptlaWZSgDw0VJPGoKGCircq2rYcDB2AmM/bqJnuNxR0owcn2vCqTO3MGIwuFYVrDdfga6pB4i2tOKIbZzckJEiymEn7ytfoUu48gXCTeyu2h4Bz2/4lbqHile0r5u6wwEIYe9OkGLXSKfWjyS15+N5jsQZF0gu30iQ9TkFOZCaFqdDu+IladuvMLpfvi+WI8bU/HFREyG4lVfKV5jw1q1FQjpxAvy+d3h6Kvoukjjp28OxB5OOj0A/Jt8HvnsbqFdDZ37W/uUeQT7EC0YYpBJHncqD/GxDcC91hnB2rmqA7ZDpgUo13jlmlPRIfy8C1Zkd4foVfu7vC05LP99aI64W7FNjJovH8nbfpP0clsG79fZWujgAwuO6+fol9ySjv48f+HjGhWJEAkQNCrmwO6dZajjuTi9p3GccSyrldE+JgWj8ZffWQ36bxhtakk0HyV0TkOUykGM/HUds/Z1+ZzO/ainZJatEoXUT5FSeWmDcVjevHAMQlzkHm4DeJDilZhqbbY3GwfJEetz2/ODcTVpk4mIF1KZvbeiheRFqx3CSWn58Yvi79B5L0+Sn/hmr3PejS2kK+6cWHaw6Dd1eX7TA
 AG5YrDmC
 kBn7AM0tW8bu0ZFehRjF8QBB0F6jXUlea3pJ56muun0JgrJXAt260K7sQhHGQodHzLIjGkv1pAH9FLPHY03vvIXt9iil7+UlFQqMLB6SdN4Hj/6fF1s8nHqNxcH2SEe9FANlzIQxqEUXbPIuwud7US3OGX7LfWNuLp3j7fn/ecTv10hk3PmONjBWNYyh7Ey/VyC9hUNsDRDgmxp+8fj9lZLZzuRxeFqrUgmgAmihVD13XOw232rOlIxz4+drQ+udqx0JbGaTSI/OZVRvqS0t8l7pY3of0RenPVNIloONrlBJPRMvLM2dBHsP3prcHvMnPI0zdIQpvAD83kdEfBG8ZzPBjjDKwU1tJ37g14jhATIt30hVlvvFJ2QB4xCQAe2+mlQ18WHYT7gN2jckYtZ0FR0IqFvBEc4ks2uv5Ir7rQhyKvlNAz3qdPt4kBlJbT0WdOX37IM9Yspa26WXcZipiOVMr9XjShQ6FGkl62jS6wW9Fa+ImBsl6UE4u7X9X0OWnRn2Ozbp5FgS9lboJ/9UXSBRepPWX5oNa8hu4oKASdZKy8UCXStdmNg7d29BFYzb2YWZeUuoTehxeAgqAgQdRIcUMvsw47YFkzBd6QSlPXJX4Gjvf5+NV4lriQuuSYVxEHa5a7iPI6aI1eW1JLaih4f9SHwyR4/RuAA28qTx/MC8oBJMQp5i69ju1Mdcr6ooICLN+NM7mzxaWwjQ5mm76FMhudYZpdg1An57h7ZD89nPf/2aOxC9v81vLcA1nk+zw4orH1NkPK4Rxaai2sXFPWba1BqLM7QNnW5gV+S+9+S7bptM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_VMEMMAP_OPTIMIZATION, compound_head() derives a tail page's
head by masking its address. This requires the head struct page of every
folio to be naturally aligned to the folio's vmemmap size, up to
MAX_FOLIO_VMEMMAP_ALIGN.

On arm64, the vmemmap is offset by memstart_addr, which is only aligned
to ARM64_MEMSTART_ALIGN: as little as 512M with 64K pages, where 16G
CONT_PMD hugetlb folios exist. VMEMMAP_START itself is sufficiently
aligned for all supported page sizes and VA sizes.

Raise ARM64_MEMSTART_ALIGN to cover MAX_FOLIO_VMEMMAP_ALIGN, and assert
at build time that VMEMMAP_START is suitably aligned. This is a no-op
until arm64 enables HVO, which selects CONFIG_VMEMMAP_OPTIMIZATION.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/mm/init.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/mm/init.c b/arch/arm64/mm/init.c
index 4e7682dfe366..c3e937b842aa 100644
--- a/arch/arm64/mm/init.c
+++ b/arch/arm64/mm/init.c
@@ -35,6 +35,7 @@
 #include <linux/kmemleak.h>
 #include <linux/execmem.h>
 #include <linux/arm-rsi-cmds.h>
+#include <linux/vmemmap-optimization.h>
 
 
 #include <asm/boot.h>
@@ -92,11 +93,22 @@ phys_addr_t __ro_after_init arm64_dma_phys_limit;
  * in the virtual address space.
  */
 #if ARM64_MEMSTART_SHIFT < SECTION_SIZE_BITS
-#define ARM64_MEMSTART_ALIGN	(1UL << SECTION_SIZE_BITS)
+#define ARM64_MEMSTART_BASE_ALIGN	(1UL << SECTION_SIZE_BITS)
 #else
-#define ARM64_MEMSTART_ALIGN	(1UL << ARM64_MEMSTART_SHIFT)
+#define ARM64_MEMSTART_BASE_ALIGN	(1UL << ARM64_MEMSTART_SHIFT)
 #endif
 
+/*
+ * With CONFIG_VMEMMAP_OPTIMIZATION, compound_head() masks the address of a
+ * tail page to find its head, so the head struct page of every folio must be
+ * naturally aligned to the folio's vmemmap size. The vmemmap is offset by
+ * memstart_addr, so memstart_addr must be aligned to the largest folio size.
+ */
+#define ARM64_VMEMMAP_OPT_ALIGN						\
+	PFN_PHYS(MAX_FOLIO_VMEMMAP_ALIGN / sizeof(struct page))
+#define ARM64_MEMSTART_ALIGN						\
+	max_t(phys_addr_t, ARM64_MEMSTART_BASE_ALIGN, ARM64_VMEMMAP_OPT_ALIGN)
+
 static void __init arch_reserve_crashkernel(void)
 {
 	unsigned long long crash_base, crash_size, cma_size = 0;
@@ -218,6 +230,8 @@ void __init arm64_memblock_init(void)
 	/*
 	 * Select a suitable value for the base of physical memory.
 	 */
+	BUILD_BUG_ON(compound_info_has_mask() &&
+		     !IS_ALIGNED(VMEMMAP_START, MAX_FOLIO_VMEMMAP_ALIGN));
 	memstart_addr = round_down(memblock_start_of_DRAM(),
 				   ARM64_MEMSTART_ALIGN);
 
-- 
2.56.1.839.g22a8290db9-goog


