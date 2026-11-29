Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD946606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8udjvDS
Received: by kanga.kvack.org (Postfix)
	id 0C82B6B05BF; Sun, 29 Nov 2026 05:09:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 078946B05C0; Sun, 29 Nov 2026 05:09:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E82E26B05C1; Sun, 29 Nov 2026 05:09:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id BF86E6B05BF
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:09:14 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 002AE1A05B8
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:09:13 +0000 (UTC)
X-FDA: 85487733828.16.DE1A59C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 228882000A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:09:11 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A8udjvDS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795946952;
	b=muzm2iyDc0JMnIg3JvE2HArDLqiYaCQx3FGL86vaFqxHckePS4kKaTYV3cSwurhioIszwA
	o75XoIojRTk0uETgtkENaFZJ77Xvi0bVkSvq5FVatoF3Xirut92x/skL9+5tXO7KoCIVAk
	mG2er8yvf7R/e6VBsrFEChsAfQNO38o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795946952;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qbCQ5R6PbV/EsJLtswhQf92fs5tltMDUfu4hdVUAz5w=;
	b=2K4SZENCT1HFiJpo5jGLWM7kzjbqfre9IM9y8ez+2PBmJN/M+tgZPoaeqfdi0nsf9v28VR
	t1xKtL8/MLxy6VhrYWPUpQki9BLmITLW+grGvraDPT2ZcVQ94F1bbIg8UUGDLU5i/viPtu
	pO7LYwDoWbUkSPJPlvcGOBc2Y/K9JzU=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=A8udjvDS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4CF3A42D76;
	Sun, 29 Nov 2026 10:09:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C70F01F0093B;
	Sun, 29 Nov 2026 10:08:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946950;
	bh=qbCQ5R6PbV/EsJLtswhQf92fs5tltMDUfu4hdVUAz5w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=A8udjvDSzcKbNuRJoLshJEgChVlZlLfn6UC6VxgBdbO1YxlSPmWhAfPmYUzDrkE7K
	 Qfv1fJ6JnyqNw5skJAYb8C+L5zPzkdzi7cuRX8sSU4NSb+M1xnKm2tsDoIn0JIiHdq
	 4JwcT3Tb7bIdpXaBuhcr6zuDM2KzSByk6duWICrpWzhVoWwSJSFMUcjxLDLina6JXM
	 llCwwkhzHtqiwZPVMeTU9DzX0ItUczIiKqmzwZpPMq6IOR78Q51ki6fCD2dr52exXa
	 EoN2dHX+naAJmlK+XPyBOWeaAK4NZ83iS13YznVcRakJ33YqUsrLc2d7MUm37+jbjB
	 +8LlaYZjWNYHw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:06:38 +0100
Subject: [PATCH 07/32] mm/khugepaged: check the VMA before walking page
 tables when collapsing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-7-f66094116801@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
In-Reply-To: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
To: Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>, 
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>, 
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
 David Stevens <stevensd@chromium.org>, 
 Kefeng Wang <wangkefeng.wang@huawei.com>, 
 Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, 
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>, 
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
 James Bottomley <James.Bottomley@HansenPartnership.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>, 
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, 
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>, 
 Christoph Lameter <cl@gentwo.org>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
 Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, stable@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2939; i=david@kernel.org;
 h=from:subject:message-id; bh=v18LjUKX2xXVMC/ffVr+r77098g5DslESQaba6SkGTk=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f2ovu7ebtW/+KbvAEK6wuqgs8+QvmuE/3385dXLmz
 euuiYZfOkpZGMQ4GGTFFFmCgu8bvHy5rrbajY8ZZg4rE8gQBi5OAZjIAlOGP3zKHFycwty+33rm
 iQQUvYxLW9nNVNKxXH596pHDvQ3XAxkZHtW5xBR3SJ6fz5pQrz7d1U0jk3dWN28A85erP6LZzIW
 5AA==
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: dju7pqeehddcwwtwhrrqtd6camrysz8d
X-Rspamd-Queue-Id: 228882000A
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795946951-295160
X-HE-Meta: U2FsdGVkX18ljaW81jVCZbC+wPEV3MsOiiYoDDrLyef1yUaJYxPbHLbZKLH+UDZApqhB4NeRpf1JTYbZcWOfycllBnVQIPEtJGG3IUKFjh/M8AVoeoQ9WN2A03ZXBO+HK6iCAUG5C5YX7NZzuzGx/X6eopfEAecYQJm+zuo59JAU1QsVg5JjA/NyK9UgAcJn6H19dSPXd5zncTqg5GkuVRlu4d8vjYLk/Iwi1OmVB/RTUZodfWwlftjF9Wu4bcyB6T4JeUoboxjLsTqdMGbZx+AWxfg2h1/cyLKhgcYhQkTnfG7y37rzYY4NC5I3n7flqlwhR7JtETVsw5YL51QGDbvoUeOmEuO6zV78RwYQTMxFEOawNQROyJrzZ8sY+ERbSbWx5wfJhnSUHHAw6zrNtLIl5MT+EVw7YMfZKlbRrsDWQFcwdofs16FQXf+RiL7PIBpXZePPXqjqPeMg2jpPPyCsdE/+uAgyNIAPzEo27IfDq53etNErxOs7dVpNLbPJa0ZD6kj2qAJLBvzpF4+hiYKTFLXB9DNyxy3w5LzKIeRLfANhaCos4ddr17IpKcevoJbWRmbwWY8brYtqMQ3XQnk16qmPFTWZhSXyKKQkuj3DdjnxnyLzPkZwyIxzUlZeGZPvw7ckEFcQVF7i+uEFF2uiWiK/Gak43EJcgfkLpGqBz+LPdw6+f+C+vhqyqxQTEbxi2xeThoWHO8Han7MLBOc4LkjUgCA4hv9ej4atQFi0M+6tO5NdDT7pJc4DSELmuVPA9LMcQxi/lCfwCCmNjL5tC17Z4yXgNca5yBj2oic6p2HG5R3o2vmBmcypXbd8xVanGZB5rVsE0cHumfCScRtJwf+g7fJ0WVh5Bg3t6FEC+cpcbNLb4DtIp33/EiXBG0KBjQQjR9L7Rqgrkwqp6XKZl0EieoR4iG13cHZSMmKnk7u/X7T1GhVsg9S0paIhpE5njzb8w9rRGT7AdMY
 JdhJb84W
 MAvneQuI3XoEjN5313pR3qV3re4rjqkk/zA7dkfA62x71bDHX6IW0MzSWrq3rKvf6GT2r2ZqHkE4wAn2qtq4Z2J2ZtZzM7y/pSJfc2JPNOMbL2v8XPKwGw27Qiz60QdEpLXHcBGhWbviueboGRn+imdJ5sBJf9KEyRq1ReQD+tWAovk4CwD6HbY8g1GHAOK4Zh8sgEHEkhl96uQtos8R0EB9dS5KdJvlPyCpWK6WaMnD2oJF0qOdfx7YxCWx5lsXUN+9tDTrWOunJB1jC90eUvuv7yWq743XXEfGmW9mDW7wAhc3SVzwwmIIfZBMpfoxTCgzHBmYH5tTbw9R1nfiJBI4ajpCu3j3xt6lYg3MUhdOcBOfxtzKJAMp9ScnzHl7EgCgf6p9zPsZOXX6fUZnwFtOraY8D059w3PJZYZviPUTs1zOpnOJwgwBdcqHCKceMQ9UkaQ25GVGT/8gkDIHj1HTKYLoYXUe7cwu3kYDKPBDfLlyhrojNwAzqkWEASnMQlAiqVj53JUstYFP7byvtGubBsjauWKSWVkL6329tYRmhNyA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MADV_COLLAPSE and khugepaged can end up traversing page tables of a VMA
through find_pmd_or_thp_or_none() before verifying that the VMA is still
as expected.

Calling find_pmd_or_thp_or_none() on a mapping with PUDs
(hugetlb/dax/PFNMAP) is invalid, as it treats every present PUD entry as
a pointer to a PMD table.

Consequently, we can end up interpreting the memory mapped by a PUD leaf
as a PMD table.

Let's fix it by performing the thp_vma_allowable_order() check before
the page table walk.

Further, let's also make find_pmd_or_thp_or_none() harder to get wrong
by rejecting any pgd/p4d/pud leaves.

This has high urgency, as unprivileged users can trigger it, although
getting relevant PUD mappings (e.g., hugetlb) should be rather uncommon
in most setups.

Fixes: 58ac9a8993a1 ("mm/khugepaged: attempt to map file/shmem-backed pte-mapped THPs by pmds")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 10 +++++-----
 mm/rmap.c       |  6 +++---
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 93d4a6f159e81..b133c378dac72 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1894,11 +1894,6 @@ static enum scan_result try_collapse_pte_mapped_thp(struct mm_struct *mm, unsign
 	    !range_in_vma(vma, haddr, haddr + HPAGE_PMD_SIZE))
 		return SCAN_VMA_CHECK;
 
-	/* Fast check before locking page if already PMD-mapped */
-	result = find_pmd_or_thp_or_none(mm, haddr, &pmd);
-	if (result == SCAN_PMD_MAPPED)
-		return result;
-
 	/*
 	 * If we are here, we've succeeded in replacing all the native pages
 	 * in the page cache with a single hugepage. If a mm were to fault-in
@@ -1909,6 +1904,11 @@ static enum scan_result try_collapse_pte_mapped_thp(struct mm_struct *mm, unsign
 	if (!thp_vma_allowable_order(vma, vma->vm_flags, TVA_FORCED_COLLAPSE, PMD_ORDER))
 		return SCAN_VMA_CHECK;
 
+	/* Quick check if already PMD-mapped before locking the folio. */
+	result = find_pmd_or_thp_or_none(mm, haddr, &pmd);
+	if (result == SCAN_PMD_MAPPED)
+		return result;
+
 	/*
 	 * Keep pmd pgtable while the uffd bit is in use; see comment in
 	 * retract_page_tables().
diff --git a/mm/rmap.c b/mm/rmap.c
index 81a97b94ca4b9..e7e2a0df1780b 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -883,15 +883,15 @@ pmd_t *mm_find_pmd(struct mm_struct *mm, unsigned long address)
 	pmd_t *pmd = NULL;
 
 	pgd = pgd_offset(mm, address);
-	if (!pgd_present(*pgd))
+	if (!pgd_present(*pgd) || pgd_leaf(*pgd))
 		goto out;
 
 	p4d = p4d_offset(pgd, address);
-	if (!p4d_present(*p4d))
+	if (!p4d_present(*p4d) || p4d_leaf(*p4d))
 		goto out;
 
 	pud = pud_offset(p4d, address);
-	if (!pud_present(*pud))
+	if (!pud_present(*pud) || pud_leaf(*pud))
 		goto out;
 
 	pmd = pmd_offset(pud, address);

-- 
2.56.1


