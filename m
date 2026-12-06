Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C604606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 21:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JGtXXZ+W
Received: by kanga.kvack.org (Postfix)
	id 077AC6B05B4; Sun,  6 Dec 2026 16:35:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 028B96B05B5; Sun,  6 Dec 2026 16:35:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E819B6B05B6; Sun,  6 Dec 2026 16:35:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BBEDF6B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 16:35:17 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 28131A84BD
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:35:17 +0000 (UTC)
X-FDA: 85514864274.01.75CEB86
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	by imf10.hostedemail.com (Postfix) with ESMTP id 3ACCAC000E
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:35:15 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=JGtXXZ+W;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.173 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796592915;
	b=sNs3isdjUe7nGSsgzjpZ8eS/Ctnbt276LecpPVnglsYjsFz3mMW4mQMigXDD5k/F+c9RoG
	U6jvPAgtp9jPVY+El0s5I4i+Ut8+UrrtZpZ9Ylonqu0m4aNHXp7XpP+Sx0JuOyZvWIFJuw
	Qm6xkQn4JiO2qr0X7vWvTHkLbTCfcyQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796592915;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ei3SY2QiEcR3Wyk8RikZdz0wiagnNWv+ULFt8W0bAOA=;
	b=DVxE1LUnmd8OILMeTI6QH2tMuQ0INi5aFG7DuYKDgxo4D+j05cRtGveKFWDcJN94ak2i54
	4LY6k7mKGalcxqiUoVqEXgTiXtoxnvvqMaze/p6dzww3MlXyfEgRL9DeUx4CYCqYfCyWV7
	zSxUbBXlnS7Kfn4IhBjVpkSEG9mlxSI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=JGtXXZ+W;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.173 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b10d24345dso21231557b3.3
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 13:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796592914; x=1797197714; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ei3SY2QiEcR3Wyk8RikZdz0wiagnNWv+ULFt8W0bAOA=;
        b=JGtXXZ+W7VrpJo5//Rd8vJA+6dtygcdrVfakIoDu2jVRcvx4CBpL/rygwgilBvJRNu
         Vfz0e7Y2qhGC4edH4sVEwCTTjQbBBoU36A5064hTs5dnJl/UQukRyBCuBdbUPLpbW0zi
         hHYRZfbNHqs5QAR0OO4IX7xkrvyYN7sXjH2Zs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592914; x=1797197714;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ei3SY2QiEcR3Wyk8RikZdz0wiagnNWv+ULFt8W0bAOA=;
        b=PEMhEGWp8dXovkspws6eaTkLfdSc0WYnl3ysVHC5cSc6/WW2u1fmXJGt2P2xW9ff3V
         JZvp+aCF/eJ6u8z0bZEH20QzsbD10+Hfgq3UmDkmOeai5dQHPSka/Lk3L3y+PsheZ01w
         5LkCjpFddVb+a0REBE/xyc6MMXtRlEpn6oFkJM9OsLyt+Y/2hJ5Vci/VkE9OmGu7iD6s
         SgP36T3Zic26BpYIagzitVjaue8sf5O1UmwY/E/dHrbqBQFHGxCYW2bsFQyvbsSADols
         RyATFoTuZUaG+lUKrFgwdF2W8nxxLZ6FQx9/n8dFCPHYf7xjKUCAottp08RX0X47ro7P
         kO0A==
X-Forwarded-Encrypted: i=1; AL+hErFoMmPb0zCznoGMddcpDEfr8u0l1/FrDE2mmRhUdmpMqGAY3FVH6GDTQn1KnIFmZe3Y2D0Z8aLueQ==@kvack.org
X-Gm-Message-State: AB4q+uEJuXsbNZ8gAJboLy0O9ODOvImwRrU9NcdXRuKB4VV9YHVHpMpF
	WK7vFt7brQ4KWUA7VvWj713uruwAnovqG6Hu1ARs0o2RaScAb59oCvwx8NGAHl8UBqA=
X-Gm-Gg: AZFdTZdjelmvhv2RzyGVdjPdcZKa6SPgOwx3m/VnggdYXFXWgMd8azXt1z1pM1Mb+yh
	zvDEWxDArk9qhjAvXCc9ywedpGOO2LqfKOUYC1K76wEjUkOV6TKNuX2USGRaHnwxYpgBeSafpJ5
	gLny4poJ7qyWZfLJbDC0XYim3dXZhiYqA5kmmAv7evjk0mFYv7JsOSOKkgPzDk5BK1Oz/6li/bs
	O7Ofr0btaBv15i+N+oFl+iMfKEfm+No4JO4hd2YO4us7+caMH//SR9FO7JLigsHoUf4c15+DL80
	zCTHIDo4Z/NixdL+jCl9epYVv59GRzfzK7aHJtgS1FBkUuYNULSuq8A9+WkUMh+rxImWQO8lqng
	drPvwc4C46ymjBVZhmsBxVVt6680Kr64OYPbnRh+s72fUegFgkC8qvjPqjKOtlMaDHwn/llnzhp
	EuYQknm8g0QHlaF1QzG6ljkYcfoZoOWBfrGh3CgtcNMBZ+Ii0D0TtKeAt2uNAd/kn1ms5O4LKwx
	kLkTSFRNCh/P6p/qUozqDB1WPLbdDiE7Y4e2TNUv3EfYuItvYc23BgDsOGfEHZYWmMY7B9lhHRZ
	p84hq2THGh9atg4Y/wz+bZBaV/FJUnN+nIwJTzruv/QATNaRC/7rk0BQm4VNKdXJDIyfa1wkpHS
	QX8JELhGuEkw0LEpnm3d2SgAq0U/gGVc8YlVv+emOTmfIAReqETHrJvloiTo4TXBlfQxQqN4wHW
	SB6vg0QZiDw4D/cndfKajbe2ihLqJtceb03bKsQBdFDyD9YrwVPISe/MbObM7LZGjlQShM97Ibd
	76oVcKBQ/H8MALFKsGyZIg=
X-Received: by 2002:a05:690c:6383:b0:8b3:5121:3d7d with SMTP id 00721157ae682-8b660d4aaabmr38033377b3.30.1796592914332;
        Sun, 06 Dec 2026 13:35:14 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660869004sm37285157b3.10.2026.12.06.13.35.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:35:12 -0800 (PST)
Date: Sun, 06 Dec 2026 13:35:10 -0800
Message-ID: <1551e5c9a0655c307015b88380590c8bdb86c891.1796592593.git.chris@chrisdown.name>
In-Reply-To: <cover.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH 3/3] mm/cma: keep hugetlb_cma areas out of KHO bootmem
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
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3ACCAC000E
X-Rspam-User:
X-Stat-Signature: 3oi8jfgpqiog3xz3gf8krfxocgpuu4k1
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796592915-72711
X-HE-Meta: U2FsdGVkX1/PeQNXj60oJCFeIrq06F/NuQ4YxuAqiIZkxNC+QJM2+D6MBG46dhhL5rS4JJY3GMceON7Uhfh1q/9nYVTqrrWAuZXTG+5lSF0S1r7pEP0zpfAvnGehOwCdgRcGYTS4ALeLihDT6ce4K9PfVFlG4/VWQMp7hgDOjKPvQEyNueM6YHeSYZrFrQjZcT+lXpJtBY9A/q+Ewjx4Q5K7aWCrfqnGY9uYU626tAMVR6saKNd6nYxq+H2pHHA8MEpmlxfFGWmktXQNY+/WpZxJlNSGgggq2TuSCDzNm8YmctP/xmEAqEsue2nxlrJsqsofKL4gwmHLFAG64xxibix0pLHPgYyox0s+al2LC3wymtge/SHREHuXvO+U8uRRK+SVHvJuvIeBs4GNAOrGBtKZsZ5eUTH78PXl9rPK56WB5MSulBarYQyOHYTCCT7NGFIEDtjDheipqko8H43Xfj3NiHizV4flDHvH9PDoYi3ov5VceVIbL4Mvo0ZnsuoF7PZAfW7HRAMxQK9QE0SEvx3QFofcbZLvAV33XHyvrrPZSIkvOYmOCe9mPr7aTcSy+EfnusAIwAC1zr4nWIWary2O0mbeAIpo2v2OTCw1k5CMqY2+e8vZJMNtWrxKpj0Z2XGdbsrrd+gsXEKoyeH4khj3dlPFXnJsTlLTnG6phL+epNiU4XDOQI+JRdYah/C8rbyZRhaZI64VnAmOoS3heh+WBShmIvIjZejQo8pPERJtOZCjc/RJiADOSPfaRhkNZcia5U3dxJ6FGFuimJWmfz2kYp4i7RRlKZZGZ40BA7y/zVANNZpX5JCAl+k8G1XqR98HMsY3HsACPQ8cjoQDWnWEID0hQNdmipjL0jj2udXwtNJoaIvVbgNHyWWvVNLrJu8dRp3mCZygxXahVS6wMhS1l9uhFVfNsp4xICRlVtTp1Uzr+trEc7b3mio5wPx5Kio2+bebOfrI8ddTZpu
 Q4PfHq+6
 W7vIt8GqFcURXITrdHV7YTr0ROAC6P439GpWW0VO5h9y8COQQ76LUD3BG6U0JvMyhAttRrdBZYf4vAiuEAxNLsEEgPliK8EG3Zwc5W5Cf1zwm7MxKhCAC+Jg5XE+rfcaCKKTvOWr3Si8E6YRtGuwG/kBOg1IuCsWny9ZD8V+2tvX6qH72k2NgJG2WSWqgpifm4gEML4Dp0C6TP31VzKKpm8wQWUpGRiv50Kz6CgA0A5wglj196ZJxVhqO6ooxcO8y0vJtPfCrc0LMFzJA99B+KY01x4UktgDteYLCYkvuUamIXidguZxapAhG0XgtiI3qH8oYEWgDhAvnKfAYt1thtaYoG444uMfbhMk7CD1gNmwntXfBzO3iZtxBjPEvoQnZQgMnOVMDR8c+DBRCWNwQNMqvYeyxvXJh0qcKSQx1WpXHDk0ru0sbsw5WjQNXCPEq9BgOT53JSkA/04UQyN84ocJhoAeuYoNf7E+91f2L0g9JAkorDqMfCOvfPO0VhiSfBIYd72GnjfciKI++6cy+04R3FWgVEogUqfRORUwgjmRZ3EuI2okLde5M/ps3tqIj5qBRh8q9IN6z/Sxr1vBbJM3eT/UiR7UlRP0DkGWonnURh9sGXQv0yZR350h3d7mzpCAQotOEdZull/ya09eanjhkvGE5Yf9WL1UoLLLBGApKqgvzh5Wf+c++59SR7bpq8QMo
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

The multi-range fallback is not changed, so its ranges are still sized
as bootmem. But the single range can no longer overlap bootmem, so a KHO
boot reaches the fallback more often. That is only safe with "mm/cma:
honour memblock flags in multi-range search" applied first, because
without it the fallback can build the area over preserved memory. Making
the fallback skip bootmem as well would fail the reservation in a case
that works without this series, so it is left as it is.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/cma.c | 45 +++++++++++++++++++++++++++++++++------------
 1 file changed, 33 insertions(+), 12 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index 3e5f69f315db..c035e67e9353 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -362,8 +362,24 @@ static int __init cma_fixed_reserve(phys_addr_t base, phys_addr_t size)
 	return 0;
 }
 
+/*
+ * Importantly, we mark the reservation as MEMBLOCK_RSRV_HUGETLB which keeps the
+ * area out of KHO bootmem.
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
 
@@ -378,8 +394,8 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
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
@@ -398,15 +414,15 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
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
@@ -414,8 +430,8 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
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
@@ -477,7 +493,8 @@ static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
 		if (ret)
 			return ret;
 	} else {
-		base = cma_alloc_mem(base, size, alignment, limit, nid);
+		base = cma_alloc_mem(base, size, alignment, limit, nid,
+				     hugetlb);
 		if (!base)
 			return -ENOMEM;
 
@@ -560,6 +577,10 @@ static int __init cma_range_cmp(const void *a, const void *b)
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
@@ -577,7 +598,7 @@ int __init cma_declare_contiguous_multi(phys_addr_t total_size,
 	 * First, try it the normal way, producing just one range.
 	 */
 	ret = __cma_declare_contiguous_nid(&start, total_size, 0, align,
-			order_per_bit, false, name, res_cma, nid);
+			order_per_bit, false, true, name, res_cma, nid);
 	if (!ret) {
 		pr_info("Reserved %lu MiB at %pa\n", size_mb, &start);
 		return 0;
@@ -683,7 +704,7 @@ int __init cma_declare_contiguous_nid(phys_addr_t base,
 	int ret;
 
 	ret = __cma_declare_contiguous_nid(&base, size, limit, alignment,
-			order_per_bit, fixed, name, res_cma, nid);
+			order_per_bit, fixed, false, name, res_cma, nid);
 	if (ret != 0)
 		pr_err("Failed to reserve %ld MiB\n",
 				(unsigned long)size / SZ_1M);
-- 
2.56.1


