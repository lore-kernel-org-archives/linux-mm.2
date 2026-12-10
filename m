Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85413606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UtS+0ETR
Received: by kanga.kvack.org (Postfix)
	id D8BB36B069D; Wed,  9 Dec 2026 22:24:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D63416B069F; Wed,  9 Dec 2026 22:24:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C030F6B06A0; Wed,  9 Dec 2026 22:24:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4FDD86B069D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:24:58 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id CBFC0A05DE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:57 +0000 (UTC)
X-FDA: 85526631834.20.5785053
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by imf23.hostedemail.com (Postfix) with ESMTP id 0DCFF140006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:24:55 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=UtS+0ETR;
	spf=pass (imf23.hostedemail.com: domain of 3hhsaawoKCIUs2qx3pq2xwpxxpun.lxvurw36-vvt4jlt.x0p@flex--jthoughton.bounces.google.com designates 209.85.216.70 as permitted sender) smtp.mailfrom=3hhsaawoKCIUs2qx3pq2xwpxxpun.lxvurw36-vvt4jlt.x0p@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796873096;
	b=aNFysjidhyDME5EcrW8M+4l7u4zo4okC2tpI3kvrrJyM1xJocVERCwWt1Q66BQJ+K8X3zg
	5Ze03LBF2N9pu2lo+IuiWK8uaPIeNKjfpF5FvT/S6PWigakMXB/zngWIxe2GrszbuG9B+K
	oMab/baA5W/QuUJXu2/3uBuUSn2OkqY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796873096;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3FRZKsIpjQH+llFupzbY5fOXT+WuGwiTN9SfhxPcXmw=;
	b=tLookx3Dzv76Kvbbv05VDA4EoxRuG6W9prNjn/6cUIx+xjVwng8+bd/glYONNNSWs1An0F
	G7tRsXgMjx6iwd1k6ypugkMvB4SpK1xTiYuPQsgS07+Rva7HRU0dPgcsZ+XTIBB0xa4O73
	PsiGLpWR+G4XC3BifuMYAv8+SaoXJ2I=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=UtS+0ETR;
	spf=pass (imf23.hostedemail.com: domain of 3hhsaawoKCIUs2qx3pq2xwpxxpun.lxvurw36-vvt4jlt.x0p@flex--jthoughton.bounces.google.com designates 209.85.216.70 as permitted sender) smtp.mailfrom=3hhsaawoKCIUs2qx3pq2xwpxxpun.lxvurw36-vvt4jlt.x0p@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1144215a91.2
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873095; x=1797477895; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3FRZKsIpjQH+llFupzbY5fOXT+WuGwiTN9SfhxPcXmw=;
        b=UtS+0ETRCZ8YYmiGzEj4yaQVzGTWkg/mCCILkAldUJXsEeBl/nv3riQSyt674d5x+D
         JyrMzAA2h2WY514DsQ9jEHkDX/4n5/bM3nyCz/LaWgCC4sPKhA8opmlw8Zav6IL8iMwz
         /+GoirK63aFJyVcaAN5kYfq/OwGXRmHB/r4ybruzYREC589vnv0VylmehRVVKnXDLG0E
         r/DttQ+uj4KsubVlWysCHpvXppgbwrlpY/FVsRuPyqUQESpi4nhmtqLpjy2b7RMnStM0
         Hoe1HVGlmDBR1wwMtbZMrwB82qseUyHPKv6I/DhyycBiNPRZouxrJB2D1Rd1/qXuGNl0
         wy/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873095; x=1797477895;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3FRZKsIpjQH+llFupzbY5fOXT+WuGwiTN9SfhxPcXmw=;
        b=xy0qNVLVXU8Wshz7nSAIGZGvHP7jPNeLA8FNQsHXejKCC6vnO4dM+QTqssnhQT1shx
         OTZjMoHaHUQ/HmpaPcp4ud03113diQbs2u3AGiIRUt5b5bCKNLQRxkMKV2/XlKm3JAFD
         /Ww3yyVzRQoT7iPiCFcpTzwC5MxhbojjNBDrCqQkrtP0zerhNhCLu3r4knC2/oTFAK1x
         b0IBFP35dB2nxvybn9hzh6ofYbqrt3m+jAP9gQ/v6G4flXSQDED0bsA6D5jECgXfVGSf
         2PMbQV/uhALPSrI6+cfyNTcteg6pty0jb4wNSO0dSYWJH9irdphzGSpfET1KrfTPNT35
         RfZg==
X-Forwarded-Encrypted: i=1; AL+hErE3yOYVVYhXFNnVntTwuIrYxwIvulQAOu2LrIR0gJ3QNbIT/04NBVzExgUUH0NUqOrou7ECLZCR6A==@kvack.org
X-Gm-Message-State: AB4q+uEuLdt1FdfIqdtLwTfOOtAiWjS4GEDvaYLPjeQ+fKZUedlo3YCx
	hVPgwfsot4qGuP5pq5nRUhubB335Q9d4H6zBvO+PTVivNSBTeantyZHIEu+S2Yq92yut7q6gAil
	+KI9NL3BcKSGPb1HEaQ7Tzg==
X-Received: from pjbpv2.prod.google.com ([2002:a17:90b:3c82:b0:3b3:e838:829d])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2644:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3b86f7084d2mr4513714a91.41.1796873094747;
 Wed, 09 Dec 2026 19:24:54 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:19 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-12-jthoughton@google.com>
Subject: [PATCH v5 11/18] arm64: Support hugetlb vmemmap optimization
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
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0DCFF140006
X-Rspam-User:
X-Stat-Signature: yud1d1qwg36d5oxfxprnpy417zzdifhs
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796873095-618154
X-HE-Meta: U2FsdGVkX1+8L9UI8+EO7Rish0M/GBXrnm/FJqnLLSVLfmqKdDHBnKOII4opSlvX9XEmsOZZZLwkF+ed0Y+a7vPeyYspvKH0olVyhOFp5h7laI+6V36v6u9cjzTqQPOLJghzZifGIGFQMQQIGaSedbUdeYDazxYU9T/RNhxQ1fBVq9sd9fSpfYiIEPUsYp3NaYWlrYSgzOd3RBov2WQre9YVn85oG9Z5WSukG3452oFYTiCT+xIJiJo+fqVG2W+OJL6yriaQgbfi2KE0QOqjzOUS8u7GEb6tEH1gdB2SEQLmaiCaIpct7PxUGWZNhjFBs3nZqbl3bpwNGV8FpvoaN7n6Cg2T/sr6Eniy3HBNIX0tD7RUPoF3mN9W2zNeJEuyqTK2tpyIIEt37L+chaLcEx37W7psp7ABfwwLAofPudL/A5sUxEbHlPYbUwz6K+wTwr7Ps6xM/gJslov1mxrxe/QLuOHiTrMuCdr5PZcd0CHvnD27TvsJ+mEGDUISGpcR77uiP6OuiYCwsMATExOXW7+C4pRFuy/9EFwHo+mV4y/LJAGW7+22duSOfFBbWtXaOsKuW/v1yAuE64HbCYZ9TwB6JWRqR4xiurHOL4OybIJ0uiEhCNHH0hRpxslXMm+Xtr0CNtPvL/xy/veEgskPW9zSDKNUDVYGbjxcF90y2BknjTfPjZYFeWnYxSTcpxqFyvWw1oE6qnxcPNmpm87yrP85lqHQqYKaIdY/VuT4JvgrcgvdAf8jU5Gkv/Tgy9NVIX1ayYOXjsQyotkjg0xbNBBEf56VqQbX9R9FsYHdfXYiEagid/DwBpv6v2qjJaVbXCY2c7M+irA36bW5Tn80v5f+Xasj3Q9Q8ll0/XrjdwbFEHHiBVn4BKYgl+/wbPdSTT7PDBmmJoFeWUM2t9v3RdhXriQtptnJm9ISF1I7zUI1mU6nSWmZp4E410/atQaFoBH8ENpbypSBBsZsQrE
 H/CGkvBw
 WY7nDXORjdbXtyOiiZNeVafWJhFMXFTm8jdxyzAom2pkcwwM960dH1tG031/cPCn3DLH5n0uznpKw56aBOldRHXorMQYzi2ZbKYiFFwfkUUg0KtSaOtcFCbGTupxMpAryd1NQFV8+W3CZDJV9iOF4ihoyJQ6lzF8FmO+bRwBrMqkrdwGmX1UlcVIho/w4A99RWkFesNI4fxuW/w5Ci9mEq15qQNFr1F4EK4l77MaGwl4A6up/bMTA3N7uXV4LGdaphuS4JpKZV6sKTznnePJo9CqY3PAJvuKA+8OERHZsVK0sHVUZlCz/DcXwE5pK2pX7uEep2xskqnbMx3DVs5OdgukQfE/vFfU/6PiSOtdVXT11/vraJJgRtq1ASyzhF2W2JekYNKPBu4znOc/tm6/Tyh6j+mIO/OlnKlGQrlGelyFuP8t9TD19jWeXV/9ewpcxJLcBbw/3LYGhM7SqjdLtmJCmE+w2bxE3VBzX19+PLO69OPKRvrGyDHcBIQXJ3TkFKdx3g6qdR2Ngn+CcApjbg8M+GC7G6YQ19b6Gt6HIVqPYga5L3e5fljPyl+g0zV3BGaw8Yx+rWBe9vhcGdSDKKRzdwEtKHLk8njD2mYmjlYKMHDhQGItrcrG5eLXHTdnGAbddipw/m46C641UYU2d8n5Mep9kOyW9PBzSmi3E3w3NY2XYoS+xclMpz7EImc1vTqqaz+mMoQAvjieHxdAaDx+LC1kE+GvOd+3Nedu3KIa+kVpIerJhhZJbb2M63fACeLvdSRjtqwXrZ4xX/T1+a0+ntg1hF+cBqQSA5TO8YbVZefY=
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
As HVO cannot be enabled after boot on arm64, the sysctl also does not
appear if HVO was not enabled at boot.

Because HVO support is only known after the vmemmap has been populated,
disable the section-based vmemmap optimization in vmemmap_populate(), as
LoongArch and powerpc do. Boot-time HugeTLB folios are then optimized
when they are gathered.

Don't support HVO with 36-bit VAs: VMEMMAP_OPTIMIZATION raises
ARM64_MEMSTART_ALIGN to the maximal folio size (16G), which is half of
the 32G linear region in that configuration.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/Kconfig               | 1 +
 arch/arm64/include/asm/pgtable.h | 6 ++++++
 arch/arm64/mm/mmu.c              | 9 +++++++++
 3 files changed, 16 insertions(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 4cce60c2de66..4ec36379d705 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -95,6 +95,7 @@ config ARM64
 	select ARCH_WANT_FRAME_POINTERS
 	select ARCH_WANT_HUGE_PMD_SHARE if ARM64_4K_PAGES || (ARM64_16K_PAGES && !ARM64_VA_BITS_36)
 	select ARCH_WANT_LD_ORPHAN_WARN
+	select ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP if ARM64_HW_AFDBM && !ARM64_VA_BITS_36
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
2.56.1.987.g2ec0ab4260-goog


