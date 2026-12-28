Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9185606A335
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 19:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ilFELx27
Received: by kanga.kvack.org (Postfix)
	id 5D54F6B00EF; Mon, 28 Dec 2026 14:41:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 560D86B05B0; Mon, 28 Dec 2026 14:41:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44F346B05B2; Mon, 28 Dec 2026 14:41:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ADA0D6B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 14:41:49 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0014F140709
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 19:41:48 +0000 (UTC)
X-FDA: 85594411896.27.3233719
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	by imf26.hostedemail.com (Postfix) with ESMTP id 36B9114000D
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 19:41:47 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ilFELx27;
	spf=pass (imf26.hostedemail.com: domain of deepshah146@gmail.com designates 209.85.167.182 as permitted sender) smtp.mailfrom=deepshah146@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798486907;
	b=ZgmMeA2y8vuEogEm6epMQWuzfeXkx+4TR9XJChKzQxQotdPqt8520wY1M8YWyPoaK8FEsu
	W6RgGhntZLkI+Q9AVC/6xJnXfq7CPY95of0vAKXa2TEIpPHEb1GCd0RQW/I/g+bYAclNvJ
	Xy2fixq4ElF2Bxf6HNl287acGpHDsrY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798486907;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=KOhqZzhC5fXUO7s/akFEc5z/C4oInC+XYGqrHZ6ZSZQ=;
	b=cjvumG3HULPFfdGcqTb52/+a3BQ3QLvCEylRNjyzOBml6A4oCMikAQdwbMN/GXt8FKtm8W
	Fe/xveODuUIUuH/V8n1Pr7ZiAmeW8hqe4qRqYZ9oIXtP7UF7hYgDNAjX6nfqUeXepGVhor
	WTVoklc8y+bnWsmcxB829mWVHguBLeA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ilFELx27;
	spf=pass (imf26.hostedemail.com: domain of deepshah146@gmail.com designates 209.85.167.182 as permitted sender) smtp.mailfrom=deepshah146@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-5883d42c34bso3013043b6e.3
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 11:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798486906; x=1799091706; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KOhqZzhC5fXUO7s/akFEc5z/C4oInC+XYGqrHZ6ZSZQ=;
        b=ilFELx27OZF2F2p7YuKzR6+P9KKnIzL153gCGxxaU4GNjgumtfUqh/qSu1L+ESDSln
         dHZebn5/1RaenklmXUyvmm92gQtGCXuUZJp5K/balPt82BdPP7iPrAkq5FX24B+0JSMx
         n7CINh1ztM3xiM52PecdbeHn2rpukoidTnWOG53hw1ghhtq86en9cIFIOOtNcGsQJsXf
         b/buwYEyvkuSUzMyyvc0EmJFRvOnr8YG+9u9RzuazhRpVpl4PkGsP7G4GLuRxyPBtlzb
         ulYxIURnBr/zvQWcyaTEHZsaS954mTv6kFITKiGf8rWe91FGu9W2B44N4yYYA+Uj0CQ8
         SJwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486906; x=1799091706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KOhqZzhC5fXUO7s/akFEc5z/C4oInC+XYGqrHZ6ZSZQ=;
        b=EKkqWPYs/Se8K/4RTN0QqzOmlstKCpObI9xmikTg5i6Ge9HSVpfVYC01j9ShEBuZcw
         T5ko9aZbA56cHpFCnVbtq3YArQ8E0CNy4GpI09d1oM0qelKxs6Cm/8YqiS5QYXfpg9tY
         vpWWb+hsTGqKeBqj88JW5RQWPgZbIwrMagOFeMmTPRg9LcWY+R8Yb4A3RHn2uLN5caAd
         VBZUL6eWMjEKDqEco+Q8E90qJu0+pIQgqpgSN7XFHDZKcAIbmUk8/QVRaUfHrsbuCKSJ
         hzCJ3CukHtNk8dmICmtBVsOg0Ph35wo8o+fY56Jx0KGAQ8uF1PcmpIOoN4/tGDGUnk/p
         Cwzg==
X-Forwarded-Encrypted: i=1; AL+hErGiS6t9X733OIl20TFpAsty3TihwXwJM+ZYdffGsq/v2tVfcRrj8eVzipikhQk8NhAtldTVXOJbfQ==@kvack.org
X-Gm-Message-State: AB4q+uG+tFU6PImo31emkV5rh82O0o2/I6kmp9xxp3fROe5wDgh7U21S
	CpZiIYqrhacl9+iAUz1OwTL4xjZmDU8Pm6DTActzVLG+EBY92ijjYa7EBT7yVLhSAws=
X-Gm-Gg: AZFdTZdIcjP5yHbkkirb9PHhDH3LWWp5Y3YdZyNJboKDK9SD801hqQSjTUx7xXtEh+g
	LzCWMXqIk0v43HSRuSbAyZuHxY+dyx19xonlei0bhZWD9Z9/Aq/DOspe9M9BHyd2CpTqNkBGh9Q
	9aauWGeu7C9oP5dmLIxiPMxGi0zxErkDL4WNtWuFxZEZjfLzB1u92PLnOiw3I3Okczvhb45p+Ih
	g0RcbtonqYLlAXVH5SDbJb9bxr1ETmHQfGgtewBwj9kWDlar+7aQ7W71nKJQTekQtHAxtVPw7/0
	UEqXtP031Qp9ZPwzhTUz7LTX8ii31yb0YLa5+U0LolhsstcBWEBth/8HOGZZXU1TSaEvHLrCIvm
	RLyVVR03ICJ1T0MIQj+Pg5SAE9z/iEOfGxiAwxow+9OvRYWWNBhxmtZtMfR67BQmgjpg8gjxys0
	rFV/KPxyAF4j/JXZW8VWMjJLNLz65XrdWOgWH/Q+BQkZEOIibQGb7tVGZ6IR6AK40rULYopp9UN
	5IzoWAZF58saZEV76ca1fOmL0CuR3jP4FKHGuasKo1FT8T4tUcKYZ/7sJuuOhi422OAzBUyUX5V
	lOZffJ+ZU/UzB55QzF8ytAAOjZcFp4swOcqeuDp7Iwt/xBfWaaHQ0D1awzSCiCQwKQMsZBvLB1m
	RhEgqs5lon8FkYn+vwP08lfU08Bn9sNMB2LN6y7f6H8roj4ZzFFXN0UtZIrbfE+GUtfaWlQUz
X-Received: by 2002:a05:6808:1305:b0:582:e503:915b with SMTP id 5614622812f47-589a3ea2974mr18955460b6e.55.1798486906180;
        Mon, 28 Dec 2026 11:41:46 -0800 (PST)
Received: from localhost.localdomain (c-76-155-138-2.hsd1.co.comcast.net. [76.155.138.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm16646754b6e.16.2026.12.28.11.41.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 11:41:45 -0800 (PST)
From: Deep Shah <deepshah146@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-rdma@vger.kernel.org,
	linux-mm@kvack.org,
	Deep Shah <deepshah146@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rdma-rc] RDMA/core: Fix page lookup in huge page ODP MRs
Date: Mon, 28 Dec 2026 12:41:32 -0700
Message-ID: <20261228194132.44867-1-deepshah146@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: r88uku73imofgnbyzfkx18e9c41wpptj
X-Rspam-User:
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 36B9114000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1798486907-333869
X-HE-Meta: U2FsdGVkX18ee9FwF/RSGUaZ8ccHhDE8ClfiULJ2DOQauYTCmTy7G80OJ4uK7c6WI9AZ+XEzNTcFLJ88lTNQp6UOeW0sbITrQ8bpllURQ/urXHjWyzXGuex0s4DsduA8v/4+w1pMRa6kAbTqSjT3IrPGXD+D8/oZGY7B7w97SsNfGKrcn3wbbw4pxhLn4WOnprM9PtiBuM7zd5wEYTDo9b/Zk2oH7sfTmA6JZc3sJoJc1ItsyL0tDEIp6f7ZiFuGOrH4st6q9XVWou+OsZCwoyV6aGOgiY4MFe3KQ0qYMDUXWecjupnhsQk4SZv+jWN2vlndmG6MallW+/WFMlgRo0w5S3cukvDXxBo5MXlUmwrEbshC9ZWm/lEmyb+a6R0n/sM7n1SWTaCiCdqVbMG/XBybWY6lVaHv85tlQ7k8TcRh/dcvFDmyrd6fbwRddmJgVkys5/6y35+7w6Pk+VMb5sZzLX524oyUx4Kt+hBg6tjJEH3OyLnkSbk6FC5Gq9VATVTA8vpd2M878/4y5mUKNor50aQuHRW5SEV9xqiDnVtHikLLKihCUHClzZNSnNbj2L8gUizMbZM0ghfoCaFh0u4V8b6QtXRPBsTsKcFgriqWmBioJsdYlWWll7DWU5UN4g/6MHCEFjZf3d9bxSuneFT8i/AXTATQrfpWW3sADbI9NXbxeCtJEWYFBCc8zO9emp8t8SeTFQ6VyPH9dAnCL5PkJYvEJYUmrKylacybaBl+uPteuLif5bRTwybos9DzNJaEw0H99b/FYrvvdGaVat7/X/TmENYrCty1W6AceZJcvkwC+shJtUQP4BCg4/chI8vt7+0YEak/pKzQ6rQ2OSPPCklY1oOL0H3pb98/nPVfatyD2XXjxHPku87VJ6wRk00NkgeYepjuxXK72M0qSVKwZic57eflzg0+KK1mPEEp+QKnDTMiGfzkJB5amTIPvITgWK664ti1j/mWr4w
 rSc1IAOM
 fQkoPPc+yLhfRd4t9u8aarLrPNuBWnDqMLMo5UjrKgNIPPNbhF5VOK/SujTlQqe2J6FkUiCApZjTtDLmcae6LD3FeCsOngmE2R3SacrytuMIBOgr6KQnxXKj2/1iuCkBkM0d5INWhp1aMHnn+JZhKJfq4f0BqJK2/iUSGKO2a3i7paz6mIBz1eLgxThqLAVYtw6iGB39uFlRNWKVBsbXHni1wdgJDt5cBdd+89fnNLABrybhr9a1C1aiqYzImCjzshmdFnoqR1e8EPcA+IC1gYHcvj7ycCVx590uZE/l9rVr0wsISqulc+NC/8E6/3W0ZYK0sMx+pHvZMGQd4qy9m8Hat+gFz6rqmRUS2azFSgbIkBLh56fTyrnXLrrg2k//dPFOwA1vfMimnqmRtfaZkrNB2IgYkCDHTcrma4HXu6WQIu1aSKQurmRsmQCYfWKmjq7Bm6reRRR4p9Gp52KdKjpTx6j4NeTYHBEcDI41NXUpAK1Y2F0dFhkWsb/i4/LL9nwU6zxWBO89faS/6EWVKSqoekBHk0EJ/acgaH7nF3qrDBClCPly9jeUFcOgonwX3ut6ODz36bczs1ycJPujTeY/rnS+raGbneWwhINqZ/NaU+4MTAM5NWQ6QPTlNIl14nE6sYdhFvRgJOgt6QoMaZDCLReXQBhtJX8M/oQEHhuBTtiw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HMM populates map.pfn_list with one entry per base page. For ODP MRs
registered with IB_ACCESS_HUGETLB, each ODP page spans multiple base
pages. However, mlx5 and ib_umem_odp_unmap_dma_pages() use the ODP page
index directly as an index into map.pfn_list. This advances the PFN
lookup by one base page per ODP page, resulting in an incorrect PFN
lookup for every huge page after the first.

If the incorrectly indexed PFN entry is valid, mlx5 can map the
wrong physical memory. RDMA reads and writes can then complete
successfully while accessing pages outside the MR, including pages
belonging to another process.

If the PFN entry is invalid, mlx5 skips the corresponding MTT entry
and the device can fault repeatedly on the same address.

Convert the ODP page index to the index of its first base page before
accessing pfn_list, and pass that index to hmm_dma_map_pfn() and
hmm_dma_unmap_pfn(). hmm_dma_map_alloc() sizes pfn_list, dma_list and
the IOVA range by base page, so compute the IOVA byte offset as
idx * PAGE_SIZE and keep dma_entry_size as the mapping length.

Cc: stable@vger.kernel.org
Fixes: 8cad47130566 ("mm/hmm: provide generic DMA managing logic")
Fixes: eedd5b1276e7 ("RDMA/umem: Store ODP access mask information in PFN")
Fixes: 1efe8c0670d6 ("RDMA/core: Convert UMEM ODP DMA mapping to caching IOVA and page linkage")
Signed-off-by: Deep Shah <deepshah146@gmail.com>
---
Reproduced on a ConnectX VF on rdma/for-next at commit 3e89eb91d933
("RDMA/iwcm: Prevent re-entry in iw_cm_accept and iw_cm_reject").

Without the patch, RDMA operations on an ODP MR with IB_ACCESS_HUGETLB
and more than one huge page read and wrote memory outside the MR. In
one case the device read and wrote a page belonging to another
process. In another, a write never completed. Page faults on the same
address kept repeating (measured with a kprobe), and the port retry
counter (rnr_nak_retry_err) climbed with them.

With this patch on the same ConnectX VF, both out-of-bounds read and
write cases completed and stayed within the MR, leaving the unregistered
neighbour and the other process untouched. ODP MRs without
IB_ACCESS_HUGETLB, single-huge-page MRs, and rxe (which rejects
IB_ACCESS_HUGETLB) are not affected.

A reproducer is available on request. Claude was used for coding and
test development.

 drivers/infiniband/core/umem_odp.c |  3 ++-
 drivers/infiniband/hw/mlx5/odp.c   | 11 ++++++-----
 mm/hmm.c                           |  4 ++--
 3 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/infiniband/core/umem_odp.c b/drivers/infiniband/core/umem_odp.c
index 327ee0958c900..f3ac54715c3fc 100644
--- a/drivers/infiniband/core/umem_odp.c
+++ b/drivers/infiniband/core/umem_odp.c
@@ -433,7 +433,8 @@ void ib_umem_odp_unmap_dma_pages(struct ib_umem_odp *umem_odp, u64 virt,
 	bound = min_t(u64, bound, ib_umem_end(umem_odp));
 	for (addr = virt; addr < bound; addr += BIT(umem_odp->page_shift)) {
 		u64 offset = addr - ib_umem_start(umem_odp);
-		size_t idx = offset >> umem_odp->page_shift;
+		size_t idx = ALIGN_DOWN(offset, BIT(umem_odp->page_shift)) >>
+			     PAGE_SHIFT;
 		unsigned long pfn = umem_odp->map.pfn_list[idx];
 
 		if (!hmm_dma_unmap_pfn(dev->dma_device, &umem_odp->map, idx))
diff --git a/drivers/infiniband/hw/mlx5/odp.c b/drivers/infiniband/hw/mlx5/odp.c
index 9c91e76029d4a..9d183077130a9 100644
--- a/drivers/infiniband/hw/mlx5/odp.c
+++ b/drivers/infiniband/hw/mlx5/odp.c
@@ -169,16 +169,16 @@ static int populate_mtt(__be64 *pas, size_t start, size_t nentries,
 		return 0;
 
 	for (i = 0; i < nentries; i++) {
-		unsigned long pfn = odp->map.pfn_list[start + i];
+		size_t pfn_idx = (start + i) << (odp->page_shift - PAGE_SHIFT);
+		unsigned long pfn = odp->map.pfn_list[pfn_idx];
 		dma_addr_t dma_addr;
 
-		pfn = odp->map.pfn_list[start + i];
 		if (!(pfn & HMM_PFN_VALID))
 			/* ODP initialization */
 			continue;
 
 		dma_addr = hmm_dma_map_pfn(dev->dma_device, &odp->map,
-					   start + i, &p2pdma_state);
+					   pfn_idx, &p2pdma_state);
 		if (ib_dma_mapping_error(dev, dma_addr))
 			return -EFAULT;
 
@@ -272,7 +272,7 @@ static bool mlx5_ib_invalidate_range(struct mmu_interval_notifier *mni,
 		container_of(mni, struct ib_umem_odp, notifier);
 	struct mlx5_ib_mr *mr;
 	const u64 umr_block_mask = MLX5_UMR_MTT_NUM_ENTRIES_ALIGNMENT - 1;
-	u64 idx = 0, blk_start_idx = 0;
+	u64 idx = 0, blk_start_idx = 0, pfn_idx;
 	u64 invalidations = 0;
 	unsigned long start;
 	unsigned long end;
@@ -305,13 +305,14 @@ static bool mlx5_ib_invalidate_range(struct mmu_interval_notifier *mni,
 	 */
 	for (addr = start; addr < end; addr += BIT(umem_odp->page_shift)) {
 		idx = (addr - ib_umem_start(umem_odp)) >> umem_odp->page_shift;
+		pfn_idx = idx << (umem_odp->page_shift - PAGE_SHIFT);
 		/*
 		 * Strive to write the MTTs in chunks, but avoid overwriting
 		 * non-existing MTTs. The huristic here can be improved to
 		 * estimate the cost of another UMR vs. the cost of bigger
 		 * UMR.
 		 */
-		if (umem_odp->map.pfn_list[idx] & HMM_PFN_VALID) {
+		if (umem_odp->map.pfn_list[pfn_idx] & HMM_PFN_VALID) {
 			if (!in_block) {
 				blk_start_idx = idx;
 				in_block = 1;
diff --git a/mm/hmm.c b/mm/hmm.c
index 2b307992f86c8..e28809115daf0 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -923,7 +923,7 @@ dma_addr_t hmm_dma_map_pfn(struct device *dev, struct hmm_dma_map *map,
 	unsigned long *pfns = map->pfn_list;
 	struct page *page = hmm_pfn_to_page(pfns[idx]);
 	phys_addr_t paddr = hmm_pfn_to_phys(pfns[idx]);
-	size_t offset = idx * map->dma_entry_size;
+	size_t offset = idx * PAGE_SIZE;
 	unsigned long attrs = DMA_ATTR_REQUIRE_COHERENT;
 	dma_addr_t dma_addr;
 	int ret;
@@ -1028,7 +1028,7 @@ bool hmm_dma_unmap_pfn(struct device *dev, struct hmm_dma_map *map, size_t idx)
 	if (pfns[idx] & HMM_PFN_P2PDMA_BUS)
 		; /* no need to unmap bus address P2P mappings */
 	else if (dma_use_iova(state))
-		dma_iova_unlink(dev, state, idx * map->dma_entry_size,
+		dma_iova_unlink(dev, state, idx * PAGE_SIZE,
 				map->dma_entry_size, DMA_BIDIRECTIONAL, attrs);
 	else if (dma_need_unmap(dev))
 		dma_unmap_phys(dev, dma_addrs[idx], map->dma_entry_size,

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

