Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC245606A338
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L24cgNYf
Received: by kanga.kvack.org (Postfix)
	id D995D6B05C1; Fri,  4 Dec 2026 07:52:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D4A3A6B05C2; Fri,  4 Dec 2026 07:52:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C39306B05C3; Fri,  4 Dec 2026 07:52:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9C4A16B05C1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:52:37 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3B01B803B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:52:37 +0000 (UTC)
X-FDA: 85506289554.04.BAC92D2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 73419C0015
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:52:35 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L24cgNYf;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796388755;
	b=6AUM+AKPmUagI271PfOZVAaouuTUcO03P0OdIDRbNWnPc46CAsWVTdmTF/O3/M6AXktyKR
	fYf2YIS3y53bhjvlTeip8NU8Klwq5+bY250pBpyku1jm7U2PyBEr52PyST4QEIluU8AqVq
	QgLB/sWMh5sgOaKgvCERsRZ86iYyJJg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796388755;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=y3xNPQO15Sj0yyr0idzcLi+49a85zp/Rvtslvk6tKNo=;
	b=LyrQj3IknZ2dAJJ6DqgJUWZv57giJyT7z7R17cP+Ey8BCbniNBuvk+uFlvXTFBMtKlZPrt
	bVfgXuiKm52muMFN6q1HvD+r1zgsyG9hfvjjwgxJzlGTli4TS+oTZL5RBWp8Z5SD04Gjha
	HYiIaeochUh3RP31K+HyR8nd4e9IwrI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L24cgNYf;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1055863325;
	Fri,  4 Dec 2026 12:52:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D98651F0092C;
	Fri,  4 Dec 2026 12:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388754;
	bh=y3xNPQO15Sj0yyr0idzcLi+49a85zp/Rvtslvk6tKNo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=L24cgNYfDgNnIiB+pgkONrYyXpfssMc8SvVRQ1VqEG3df0OnZYpkBRr3wWkiCGvs5
	 Ywq+pAft4BJ/2kb8VgDxMJkRFiHpENq42702B+lVIziOu1ptFeCI2zCBtOl8Sk3zGX
	 ekgahGjVzBZzxCTK+x6i0xc0X2G64y/0X51dei9xcZtVJoSgxOrWwInQggh0xx0hKf
	 jRexzxeTv6B1I2FUt338R7foanGhs3s6T/WAEjH/FEMyToEo5rDY9ut4QI6CYgHvNf
	 AomaesyNBXjd5HSYOcCbZRYWdoSsN0mmMz3II9HZG/DDUuPh6NM88jb3qvrHt/0BYd
	 jXPhCVQvAcP3w==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:49:58 +0100
Subject: [PATCH v2 07/31] mm/khugepaged: check the VMA before walking page
 tables when collapsing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-7-9aad65727632@kernel.org>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
In-Reply-To: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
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
 Chris Mason <mason@kernel.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3245; i=david@kernel.org;
 h=from:subject:message-id; bh=1C0KxuWCfvmTR8XR3823kedHrgxYMzuZ3ZmDHE1TEfU=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtv3rk9R3iTkvds9eQHXqvn2mPTdf39339Jrmi2vGC
 v8Xlz6P7ihlYRDjYJAVU2QJCr5v8PLlutpqNz5mmDmsTCBDGLg4BWAi6sEM/yMVhSrfrHdcdbvy
 Zcqla00cLtLG2Tfi68/5z1po4rKw9xjD/4IJC5a4Wv4IzauNUuIRf6r2IXhu8mp2oQ++fW/q9xy
 /yggA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: e4junj8qkote1b1ds8kkjtaoykkbhtpm
X-Rspam-User:
X-Rspamd-Queue-Id: 73419C0015
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796388755-260862
X-HE-Meta: U2FsdGVkX19R33pMPs3mj4iWZQ7gs2yMn9LTSjZuDMF7zTTUe3TWl1mg54PI9gOJntrLLQNfPU2rCkVC35GA9uyI0CbIWaSd0X4x+Q602liaAlEHcYsS4XefnujKy3CviNSioRrhZKNgc2V/sQTFaytjhL1qrvWA6H3pJff2qLF2hVRHXRW/rb+GAyYgv398JKcgygKPkK4vEaRTzvS+UQr3VSEUSUsTTz8fEMb2t6E8G6a03wMMAxwOD/lOF68cI7+/2HOrf8OTx6+wnAfKqxdNXcY7nrP1tcIwyb62micJh2WzdU36hgxQ8Ei8oaa8/OB/6Y5qwLrTyCchML1PVGsTVL4WzzHW+yNbzzbl8iTImjvxImIMjNfccydHptXGwyXC1fvWp5563EGcOPu/fuIPeTwhjsiW6qe7rto/hlVpmUTmbaUXJhNbFCKgBYqG/XFJBFuIPZoR/PBU0OM4918TfZczyYgbZbjLeNtm03Cv9gB5E6kJ4gGGqNY91DG/MlH/U51PNfBfQ/wpaApP2Erb6dSHgQjrZVbC1QZC3PloWvBOfLG88wuFaAIWCTZzbiEPytLOTKiM73ukdzCgRHQgZPUo2K6ntrYW6IUVHP36Jc8QZoY+gXlGc73er8yx7sCgG8HKBY6YZ2JWop01uj/CkdTz48cWrkcQM4Xx4wkSMNBRbmYvvI1g3ox92tv8tEIJm0u4qkX6AGlS4SlmK8cJFGmeBs5/G1G4vsFnEVinQ5rVzpJpbMISI0ydtsd0XDkJYdGaEpzFQ090mtPn70nbFxfVDwKZGelYjaWdlgx3yxQRrB+kK179oBROOSRNM9b4jBiU1NpLDOKS2kxlkplm66TyFyheS9jVWNQBRgYzmZv95MC263Gi6OMcEpWfV9ZL5CMTu2zAu4gFaBqvLCwE1tYV5GGrzMpwhgc8NLDuuZFiD2GGfEoqXnCjLAOzevmhiihyCubbjwkmQZh
 3tVHqzIg
 eAG4/aHQC4IDrYcWP45wAessDzRu3cZfPiWSI8mYmMOJD7/mKEPV/P+wh+LWIYgMZVPKNcfDhkehzdiAVdX9TSNR6hS/F2Dx6SnREoryVvP7GZl4RTt2Mbl6DVSDncJOgMe38DTkdVYO4reqngW2WM0i6SNMZiruYiC4vQ41W5v0FWMjMFeR+x2Z1alN7rnM4+cmGfrzHGNz+0qMZmit80Tu3TiWQWSLFDNOehoc4XnwPNDQYqpSBz1ZRqZq2mD0x19nTTJJ9e4ofvStfIULFeUMIyBOpBkowwqzSlW7TwUlfNy+h5rQx4KaOlPGTM2WJPF6gDHgoDcnsvlmDlUkKtPnsrR5pQ3+xT8j03qlrOIjBA+PXchdmlDYkBYQ+pHmfGxGUc6b99OaSvorOoF6CPYEzIQgZgzKm00Mdlg3phHYCxkdoXnXrmcL9dV2nWLEAuiGmcImXDrdUrVkBmST3W0w5iZP3xZuAWVj4n0i9dJNZBQB6GvqEbl04JMuXwGMt2NUvAAqCKtoBxontwkLOrv8byzUSCi8JHMFca4qAwAKil0dBHxLM7YYBVq2UkozxbeOqc/H5OuQkmRvB5eIVqAVUY51a84TdaBd8Gd+WKDIA2WDG6IAOuq23zd0sq8iHTqOB0CEylw7V8X6I53AdNZqIYE8sg3jlWPQkBSRyYsmQBAqYJevuS7DKjZHRvS3cMn+MOZfFkpr5Kc4qFfdqKoZOd5f76lhsyugN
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
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Dev Jain <dev.jain@arm.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/khugepaged.c | 10 +++++-----
 mm/rmap.c       |  6 +++---
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index d7fd5e4717832..6658c1da02903 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1895,11 +1895,6 @@ static enum scan_result try_collapse_pte_mapped_thp(struct mm_struct *mm, unsign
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
@@ -1910,6 +1905,11 @@ static enum scan_result try_collapse_pte_mapped_thp(struct mm_struct *mm, unsign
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
index 06dcc83e72d10..1a96b072e37b9 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -888,15 +888,15 @@ pmd_t *mm_find_pmd(struct mm_struct *mm, unsigned long address)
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


