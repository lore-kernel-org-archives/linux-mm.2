Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36545606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 21:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uzmcCaSJ
Received: by kanga.kvack.org (Postfix)
	id AE9D66B05B4; Tue,  8 Dec 2026 16:10:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A9AB46B05B5; Tue,  8 Dec 2026 16:10:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 962B86B05B7; Tue,  8 Dec 2026 16:10:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 72E536B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:10:58 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EA83F1601FF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:10:57 +0000 (UTC)
X-FDA: 85522060554.18.A7D9C64
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	by imf07.hostedemail.com (Postfix) with ESMTP id 986DF40011
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:10:55 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=uzmcCaSJ;
	spf=pass (imf07.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796764255;
	b=lHY1GWdyutoVDBUIdZnVhxY5W7eaAojStF+eahUPlbmZOUeh9I6vu9Zm7ZHfXZ8qy/dBEN
	uFnOofk3kTjTBLSs0Xj9xXzVF2b/PIqlbZWu20pbrDHd4JseAY1bOOuJk5z3ymU4He5os2
	NzFpQFF3pciPrGkiIevsRIeWQkbN5H0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796764255;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aoT5Z8BDaIGfkwVqbp8aJc4xTeoPt7gYJoNs6osDy4Q=;
	b=dbgkDwuU+mJTdsRX9/RFQBnydCczvyUFLcKDcL+1tv5SHkytFy8W9IIIXtEnuTLgmgM8TD
	uF+7zVXmT2ul4JM7PLjm+xf1oUEFt14tr07Kn9xtnCryAxEIxHzhjEq8J7Mj66hK8qa2S7
	gYKNXAk/EqhbvzEoWkh0y93AjZ9E1Xo=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=uzmcCaSJ;
	spf=pass (imf07.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso346582d50.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 13:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764255; x=1797369055; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aoT5Z8BDaIGfkwVqbp8aJc4xTeoPt7gYJoNs6osDy4Q=;
        b=uzmcCaSJwNUNeJHWXUtjGQj0sYmdv6vd+y6H2gDknwvB7yrNHi7sI8m0HiYATFQgHr
         3HnLlcVtgyezFLwmexZX+6FivnXMSZiVaQ8Greiu7LlE2LW0qrow4+eVb2etZC4dC6UW
         RelKW+6d+E5i6KfgxMfJqFCIyc4t5aIfAqSWE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764255; x=1797369055;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aoT5Z8BDaIGfkwVqbp8aJc4xTeoPt7gYJoNs6osDy4Q=;
        b=VvpBQiqayDb3+j86dFFoibOoElc2P1qavDIjyBUx85gZcJ0NapMwbEQSsb8Jb2+KaJ
         dZqx+gUpv/LNScyyBgf70t5WRTIsN7nqvKnzFqoQqqbRngD9MiMhRK9eDx9L1sB5hIfQ
         9R/JASs4fPJVYUiSiuoY8+T2OTu2p6mn0PSTxe8dtWQA3KiAE6eIvwfo/AEZhMqxXlQz
         5vYtgDWm1Crt2GqppbHd1OgGoJrmZh8bkoBJdMbq3wlkMrjWXf5FDG60GS4SztuOb1Aw
         FlLxoDLyIGot4lTJ4MaKtfgR0w2G5IWTXA7KrQJumSnsCFzvOgCvF5BSmnOgV9WixX+E
         nh/g==
X-Forwarded-Encrypted: i=1; AL+hErF5besXHOp42aeKk0kZ0n8AAyco3nfKgzdZs0Vb5MLvo+Vb0ZMvlOmKDewldKTkWHRL2r9/efsMAw==@kvack.org
X-Gm-Message-State: AB4q+uH44MO0XGaPbBbN/gjc61x3k24fUb4CM2cLJXTMjpdMKcjC6tQ0
	2GP5KB7WCjBXPwza2CfdUQuLDV/vbk6AteEGQb8jGuZTz8poNwz2MBYO6/KGko57WGY=
X-Gm-Gg: AZFdTZf4vOm4XsCwzUQoGbeNEOMYLMm8guqNdDdFsKzrWEU88nX23/ZnlzCGfHtFaSs
	pLCVXnkH53+U1N3/w4rdVQbudsE7x91L2KY0BdtCv5UQXgoPUT7TlUg4154tAEr/e+3I2rblFWU
	GmQt3K/Lr1e8xzxh8Vd9zKrHNoK53BgDEGQhyzN7JIFtDVHZ1ffZBglba1wKfCEaAtCkW/AT693
	p1PJ1WPOJvOMJsSS2VBeClKkrC396LJrsZwfRci5EC6EoB8AVNKgQXf71USTgmnTCOyGtxBMSHx
	CPIQqErEdo4VLHK8E+k2Yq6ZOUp/xJRlq80jK11C+49WYxIqnKXHusrFMbc4Vi81oDI4NyjTB0a
	YyE1Jh2utPPSo8yjA56+rzsqzaubtwcALkSJmdkGkTaUv+XSmRql/twxS3YoBK4k2WzJPnj2VNu
	IZg7VRrOw+z0rctPNmhdp07axTHLDbllM7edps3yG1WoVSnn0hhH3aJghhfnp0I7SaWYKgW/ZTx
	X+PoY/Zi+I+mJJJ+xkaatUuLtC4KKZDQlLyg6rQX1I3BTwyp/YA8o+IWOXahofUhdR8ZY+qZF1n
	2SGFWYoEAOes4kExsKCZ147v9xQSiQ1ZIE5gu+iJpYlcHsvoPPZKlMGr9AUV6V7Ic/hB+hrjePW
	wkN/z8OE3Yzm2DJdeOSHU5CWpj8dESog2O1r5txA7XfKtoEF8RgXZIsfKVF8DaT0vqKFhWpZJ5O
	bN5Y8ROXJPdqEvImS2dsEMb1LcERCymwEDAyGevsQIhlMHtm95gdMs8cXsI59oXn1sMivdVCM6E
	WaekdhST8kE/4nUv7Y=
X-Received: by 2002:a05:690e:14c1:b0:67d:c50e:566d with SMTP id 956f58d0204a3-6802da59cd9mr155800d50.19.1796764254722;
        Tue, 08 Dec 2026 13:10:54 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadb6b9sm362048d50.12.2026.12.08.13.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:54 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:52 -0500
Message-ID: <1e07fd2938225bcbf5db495c0734b02b41ea9d27.1796764025.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764025.git.chris@chrisdown.name>
References: <cover.1796764025.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH v2 3/3] mm/cma: keep hugetlb_cma areas out of KHO bootmem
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Queue-Id: 986DF40011
X-Rspamd-Server: rspam03
X-Stat-Signature: cn7bfw6d8cxq5oawwupite4idu3k4i4a
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796764255-255329
X-HE-Meta: U2FsdGVkX1/yw0/8oi+w17xAGUl8xD2ePCa7UztolZOGEUITmNUHALb2UUw2KXaO6B/HK6x/wuW/WQc8z/sFIxZMEXLDb6VxlXAOa6vbmp1CoWvdrBcRly55PhETxd91JiRFtekYBRuqZNT5mMx7SXRL43c03lVnhVt6tduOH8JWcDiuFdkqB8Un3u3dK0Iw+5FLXp/xmuiOTRvueXSqUCcv8mQO3x1Yy80QoEc9MT4vmgTblDU41h11oDzb4CUZ+5tsWpK365qO6lYmVlZgkhbolKv3ciDyVxcAXaVXonsqAt1RqZJSQ7SaA1wRaU9LVnfFD8RbukTgpMbo+MG5axLBnEvVYgCDvsgehNPVyBbDwo7MME7iRrmWYpNuPISAzCVCArYWqLDOL0WAdj5Vnjoie9e52sA5O9NmQ1h9zcGMnTlmhnvIBp4Dq3bE/YxsTmBj+lezGAJqDmM9VPYvsG0d5ncCqFRn2rTGJzKGYTCABA4hkYoO+6wNyzmr4L+OpDPImjorITZh3GQ7fwhGNVKq1oWHBE4QB74fGfHDJgYhBah513LapoOn9/no62AmnDVpINi45P+rlAmrkmrYZdi4BrV7G4keJoxVNskxFr4ba0/DOkJGIdBvrLtZXD6BVtJ8TWUdxdT4g0Oe0+RilT8TjCwJ+IwuxadROfh8oQq3kQnwMS4NmngaNePzH8xsVx4cR9FEBporkFGRORqddBGsdFSNMfMpLIo+tCOuYNUD7CLexa9uYsk9P92FGmgSCYoEmvBph1tyHPb+KvXwUHGDDuYkqFKgv6NTV6aLCR8egaefhn69QB0pK5qlC2A68J4mKqiBwGP6d1FdIJTUtUNxSnZyc8pq/qooHBEGW9aTMxuwXZnmRdKzoNTQvFNv/NPtvxutoeQaKhSHS6mKuiX4hi/HFGSeKhxoXooCwCKcSsgAjcQEjbOIaVKiddrErpi7B2iFDTGdbH+jUf/
 I0h1q+Ad
 MZYDz1FapBf9Zw9GwLwY7Ijrpl/mfE8DQ1KstQIL0Liz94es+C47SYrbY4vBvxRrmn40XB8+ZZ8A5Y+WfzqISod5e+2rbZOooQdOf7gRgThmWMiPXk7zSiv+RBXIMYV9z+APPlERXcL/slX3axCjYI3ead7wSWZAuWXH2e1rbV4IdSTzaHtS/bP+IoBEF95PUjtkU+C5CpTFFu4r6fUu0usMV2xxeep3L6pDJxz1IDk+Z2cNtw8e+yd8K9AiaG58y5h4kcZ4IRNBfm3Gmge38nHp8htdSIL+GKu3vqmjP/dIXgj+rWaBijgHRAzK5GIsfoV/56XqCwVeFBPLTLISYef1TxxO6wjExd6XGXk/Dir94Q97Vjj17K9oSC85RbkaD9uorOwSd7Q5ReuUSoo1BSCrIOvnUZBKKocZUsGaDLWyWUmcwA+lfldTXPx7eQS6K4Id0ckEKGM7YpTSC/wPSkpHmjWlQ3MjFLQRzzAMunZvakGiUIgRLyP5/4nxCFXQfMBlndm75KL/38Mp+Fjf3pfK7BJtsnIh9a2cl0F2s+c7ZfpDREPIlBXG1gwZOZpvtrR3ILytMUT+E6OqiyOutfSAhHyaYGiknqddPETnnyr43Bzu/M+8vviJ/w677cPoShc3hLaCOvjzdhzjMBIVoEZMDioWxAanJ9E7M96kaI5G5rxAacO5UHbV6+DBFeq56DEYLYnshDbAQvcSRlyTbZzpyUWQGm/vZQTV0E7TVi59V3/8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In Meta production, we have seen KHO set aside about 30 GiB of bootmem
on 64 GiB hosts and about 42 GiB on 256 GiB hosts, all of which boot
with hugetlb_cma=6G. Those totals are from a kernel without "kho: fix
bootmem sizing", where each GiB of hugetlb_cma costs 4 GiB of bootmem,
so about 24 GiB of the 30 GiB on the 64 GiB hosts comes from the area.
With that fix each GiB costs 2 GiB, which is about 12 GiB for
hugetlb_cma=6G. On a one-node test guest with hugetlb_cma=1G and that
fix, the total bootmem is 2564 MiB without this patch and 516 MiB with
it, the same as with no area. Bootmem is released to the page allocator
as MIGRATE_CMA, so unmovable allocations can't make proper use of it. In
our case we have seen allocation failures, and in at least one of them
memory was stranded in CMA.

To fix this, let's allocate the area with memblock_phys_alloc_hugetlb().
cma_declare_contiguous_multi() only exists for hugetlb_cma, so the
single range that it tries first is allocated that way. This has two
effects. On a KHO boot the area avoids the bootmem that the previous
kernel handed over, since the allocation retries when a candidate
overlaps it. The reservation is also marked MEMBLOCK_RSRV_HUGETLB, which
KHO leaves out when it sizes the bootmem for the next kernel.

The area also stops preferring mirrored memory, with or without KHO, as
memblock_alloc_hugetlb() already does for HugeTLB pages. On a
mirror-capable system that doesn't use KHO, hugetlb_cma can therefore be
placed somewhere else. That is intended, since the memory is for
userspace.

The multi-range fallback is not changed. Its ranges are reserved with
memblock_reserve(), which doesn't mark them MEMBLOCK_RSRV_KERN, so they
have never been counted when sizing bootmem. They can still come from
bootmem, and since the single range no longer can, a KHO boot reaches
the fallback more often. That is only safe with "mm/cma: honour memblock
flags in multi-range search" applied first, because without it the
fallback can build the area over preserved memory. Making the fallback
skip bootmem as well would fail the reservation in a case that works
without this series, so it is left as it is.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/cma.c | 47 +++++++++++++++++++++++++++++++++++------------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index 3e5f69f315db..d91a2b37161d 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -362,8 +362,26 @@ static int __init cma_fixed_reserve(phys_addr_t base, phys_addr_t size)
 	return 0;
 }
 
+/*
+ * For hugetlb_cma, memblock_phys_alloc_hugetlb() retries when a candidate
+ * overlaps KHO bootmem, so the area stays out of it. It also marks the
+ * reservation MEMBLOCK_RSRV_HUGETLB, so KHO doesn't count the area when it
+ * sizes bootmem for the next kernel. Other CMA areas are allocated as before.
+ */
+static phys_addr_t __init cma_memblock_alloc(phys_addr_t size,
+			phys_addr_t align, phys_addr_t start, phys_addr_t end,
+			int nid, bool hugetlb)
+{
+	if (hugetlb)
+		return memblock_phys_alloc_hugetlb(size, align, start, end,
+						   nid, true);
+
+	return memblock_alloc_range_nid(size, align, start, end, nid, true);
+}
+
 static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
-			phys_addr_t align, phys_addr_t limit, int nid)
+			phys_addr_t align, phys_addr_t limit, int nid,
+			bool hugetlb)
 {
 	phys_addr_t addr = 0;
 
@@ -378,8 +396,8 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
 #ifdef CONFIG_PHYS_ADDR_T_64BIT
 	if (!memblock_bottom_up() && limit >= SZ_4G + size) {
 		memblock_set_bottom_up(true);
-		addr = memblock_alloc_range_nid(size, align, SZ_4G, limit,
-						nid, true);
+		addr = cma_memblock_alloc(size, align, SZ_4G, limit, nid,
+					  hugetlb);
 		memblock_set_bottom_up(false);
 	}
 #endif
@@ -398,15 +416,15 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
 		 * memory in case of failure.
 		 */
 		if (base < highmem && limit > highmem) {
-			addr = memblock_alloc_range_nid(size, align, highmem,
-							limit, nid, true);
+			addr = cma_memblock_alloc(size, align, highmem, limit,
+						  nid, hugetlb);
 			limit = highmem;
 		}
 	}
 
 	if (!addr)
-		addr = memblock_alloc_range_nid(size, align, base, limit, nid,
-						true);
+		addr = cma_memblock_alloc(size, align, base, limit, nid,
+					  hugetlb);
 
 	return addr;
 }
@@ -414,8 +432,8 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
 static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
 			phys_addr_t size, phys_addr_t limit,
 			phys_addr_t alignment, unsigned int order_per_bit,
-			bool fixed, const char *name, struct cma **res_cma,
-			int nid)
+			bool fixed, bool hugetlb, const char *name,
+			struct cma **res_cma, int nid)
 {
 	phys_addr_t memblock_end = memblock_end_of_DRAM();
 	phys_addr_t base = *basep;
@@ -477,7 +495,8 @@ static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
 		if (ret)
 			return ret;
 	} else {
-		base = cma_alloc_mem(base, size, alignment, limit, nid);
+		base = cma_alloc_mem(base, size, alignment, limit, nid,
+				     hugetlb);
 		if (!base)
 			return -ENOMEM;
 
@@ -560,6 +579,10 @@ static int __init cma_range_cmp(const void *a, const void *b)
  * Create CMA areas with a total size of @total_size. A normal allocation
  * for one area is tried first. If that fails, the area is assembled from
  * up to CMA_MAX_RANGES of the biggest free memblock ranges above 4G.
+ *
+ * This is for areas that HugeTLB pages are allocated from, so the one range is
+ * allocated as HugeTLB memory, see cma_memblock_alloc(). The multiple ranges
+ * are not, so they can come from KHO bootmem.
  */
 int __init cma_declare_contiguous_multi(phys_addr_t total_size,
 			phys_addr_t align, unsigned int order_per_bit,
@@ -577,7 +600,7 @@ int __init cma_declare_contiguous_multi(phys_addr_t total_size,
 	 * First, try it the normal way, producing just one range.
 	 */
 	ret = __cma_declare_contiguous_nid(&start, total_size, 0, align,
-			order_per_bit, false, name, res_cma, nid);
+			order_per_bit, false, true, name, res_cma, nid);
 	if (!ret) {
 		pr_info("Reserved %lu MiB at %pa\n", size_mb, &start);
 		return 0;
@@ -683,7 +706,7 @@ int __init cma_declare_contiguous_nid(phys_addr_t base,
 	int ret;
 
 	ret = __cma_declare_contiguous_nid(&base, size, limit, alignment,
-			order_per_bit, fixed, name, res_cma, nid);
+			order_per_bit, fixed, false, name, res_cma, nid);
 	if (ret != 0)
 		pr_err("Failed to reserve %ld MiB\n",
 				(unsigned long)size / SZ_1M);
-- 
2.56.1


