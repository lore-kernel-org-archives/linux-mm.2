Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0852C606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBPio8c3
Received: by kanga.kvack.org (Postfix)
	id 26DD86B0622; Tue,  8 Dec 2026 09:56:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 245176B0623; Tue,  8 Dec 2026 09:56:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 15AB46B0624; Tue,  8 Dec 2026 09:56:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E5F1E6B0622
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:56:52 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 427BE80C5B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:56:52 +0000 (UTC)
X-FDA: 85521117864.25.5B71675
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 69BAC180011
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:56:50 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aBPio8c3;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741810;
	b=vuqmX/UfOzdCRkKPNUj/3vUI5aq6rkD0QTu+F361JyitYbru2oeGerbdtIAfEcKO0Ch+Uy
	mo32R0UqkJEpDD1xVJOqo/IYTvtqQlbg5okGNU9+KikKfFwu0uEW9fOwLrp+Kc/QRSIKL4
	2USwWPw2ey69OHVEEFwaH5z3tCRd3BA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741810;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NrmKniGWDJ/vwDONbPBJJOKyJLjvhF0E79jhQWqpQkM=;
	b=GVSFBSONJcbG9zvkx8mScEHb3woFwczR8dohKWu3qizwttLZ61qmpzdqt4yoOtaTcQT0fO
	/1By4+Fx05pgq1z3RkCEQjT5tx28xgCNdZMMl2aNt5xX07O30ZkH7m481PdfWb98AOBcLe
	d0Re76ezJ7jnq1B6eJA3c3dpw4SRrPc=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aBPio8c3;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B043141643;
	Tue,  8 Dec 2026 14:56:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3CEE1F00A12;
	Tue,  8 Dec 2026 14:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741809;
	bh=NrmKniGWDJ/vwDONbPBJJOKyJLjvhF0E79jhQWqpQkM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aBPio8c39sbpWekU/zSWdTMjXE0vy7sHCcBG6EvABANj5XxctRjgdVl3l6ocu5DxP
	 XZevTqTboeAtGloYNLZG+z8r79HTWSgxYUEs8VJT6qqS2F6HOYfGGa9vM2ukWUO05T
	 VboOk2xu7K5XNLXmIFmv1r9Ffiaz1pETsC1kmFVomEDX8olh5CuiW0Y9BxJkENnVMn
	 lw9Lkd7IvEJWo39CEY+qi1aDLd5cb7dgL886VKaokGw/qAwKw59U78P2d1caQDEsfG
	 toQS6i5U7sdHIBQALzqBOWAmgfAjh7uP1rQa53T573LFN4tqKade3o5JNAyOr64CCb
	 mR3SgFn/7J4Qw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:18 +0100
Subject: [PATCH v3 26/33] mm/hugetlb: don't share page tables of a VMA
 during mprotect()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-26-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 stable@vger.kernel.org, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3223; i=david@kernel.org;
 h=from:subject:message-id; bh=rrlzbCUGz++Pd04YgMGB+8P8h8z5463iV+oDk0zPUBw=;
 b=kA0DAAgWx+nLGEVVu3kByyZiAGsYGRqgu9B+z3w7uVNox8K+N44E7kCyg9pmp8FfVdaY1/f4v
 Ih1BAAWCAAdFiEEUlPfMOnprn17Rg4Dx+nLGEVVu3kFAmsYGRoACgkQx+nLGEVVu3kxPgEA3XA8
 Pl+XE6CNXKjVlYtEDIRlaewUOXzytqSP60raVX4A/R6dQ3LPQ8elI1MCJibO4vlRgv2AHyejFFp
 JuYXzmxwE
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Stat-Signature: 4fw44p8wdgzuwg494opz1e975w1pmquf
X-Rspam-User:
X-Rspamd-Queue-Id: 69BAC180011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796741810-147173
X-HE-Meta: U2FsdGVkX1+0YxTwgJrFrB4fzYtFSK9Azwo6RgLzkvOWSvZRq70XhIOItTPd/rDT8mOh3E3Xd2WSUm+w5aVQG+9xTw2Qw+7hiURn6pm/5tot5PIbOpwMxfZfn2f198I8GNO6+Do967ZtMGjwbDsXCMjKKvnS2f+moVZP4JYP3Ss/rfAcbTB+ZhicB7uoTdaOQibeAM9EtWFsFGtBjs6vExMIz3boagAfVYaduguT6podl3J9br4UmKpE7aG9CvRzP7Ynkd7xPBhxdHwXbIT7yA541rj0BfNx6MoEdUFxEiPseqFM5wVLGSMB9ttlMuwKHyKSPSBFtCXV+NFnKf3zrRLLqZpY9ICY8P7tlpyG582LR/WfisPIGv8bITDzBE39iRsFAlj2GgnIYhW0pMCZvNUM4UIEkRfrBS2r5D03ImdTqVNs/iuIxDR9uLzTKdutKLeIJuVg/FNbs/BUTloybFXNi47cEGN6sCk+8n+xFopS+Rfggj5obuQQBbua/dSpJqkBkW5hqwHY/aS8jXIKUfXmRrZn46yxCIO9Vsn6LYvlWVMup3AZec0DL9TZsrS7vjm6VBjoY20UhqdzJTivcaJF+tTY/YvCSd6mGFHnCMcUUzsu8FGEO95xvnUy7WRMR9el8fo2JbVxjjcDQRj75cIYpo9hSpCjxsBMF+92Myc/UMop6RLqnm2QppdGhXmQjN+cadtX4NFy68PSqnL32TdB969KPpjOCD1+DBU/Lth1fjShDuFcMJ92KWxigw5zWD1/nPItEhEaOX6ahd490dGWBLbmu8RecsF2PXYggEweRzBQy1/xQ50vt55Bs+wgIfzJNTwNFjrKb3NtiNDKPvVxqR1U+jvedarBAyegfZMqEko+z1W42/DAmJLAdKMBy9re0XtkOOhxkMJDH2hGIITyBa1pNnJ0lthr4WMZ52h8SXmKEfSoSpHxFc/mvHBBmrJScmPBpfZPE11suP8
 u9rsnQL5
 EjSL4RwBIX+vEUHM7Tu9hZP5PkJ0UIBnJ5Twu88wO5hM2jVQCgmZWqGEgZLZcyQay7B7qjPv84CStB93LhLiShpIVtt40oJhcSM8aRDFODSRQM+n0TklmZy2zB4EBp1rLyC5aHfIYKTjDwzMNaUQfqo7nHj8kdjR1eIvY5A3zkIfJvIXOGZB330SF/03tpJ8DAEGF6RTU7GTP8F4FfzGIpExyq86JFWkigh3uqMZXQIcmw9lv/vMflUAkWyglEf46E/t+Uq/EY+ov1QeskPVXRIpALfyBndqNposjaKvNrCjSPGAnmyiSXj2AqH2vuzebcEjOuWz/oM/ihEcFcCMOaJm7+dVIGq69m2DT/2/tQgOgUoDYP4dXU1UY8AIexslJp1OQJxMglitLNVJMLU8URkJnie9svwtXrK4BNbiP+q1/Bh4yMSw90QVPgHxlTVr9sUlvqrfGDq2PMsm6v/4V29R1UYk67fbH8N+7abL//07N1Dy9FVFOfBPdPXsajTWee9IUe6OVeJaSsadOYu/2ran2K+uL6KiG8m/GKbYzCqT0QjM2RyB2Nll42pI2NNh32r8k
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When mprotect() of a shared hugetlb mapping races with a hugetlb fault
in another process that can share the same PMD table, we can end up with
page table entries that don't match the VMA flags, such as writable ones
in a PROT_READ mapping or PROT_NONE ones in accessible VMAs.

huge_pmd_share() takes i_mmap_rwsem and shares a PMD table if the flags
of the two VMAs match, so while that lock is held the entries in a
table have to match the flags of its VMA.

However, mprotect_fixup() stores the new flags without i_mmap_rwsem, and
only hugetlb_change_protection() takes it. A fault in between shares a
table that still has the old entries, and the walk then unshares the
table instead of changing them:

    process A                        process C
    VMA is RW, entries are RW        VMA is R, PUD is empty
    =========================        ======================
    mprotect_fixup()
      VMA flags = R
                                     huge_pmd_share()
                                       i_mmap_lock_read()
                                       flags match, take A's table
                                       i_mmap_unlock_read()
      hugetlb_change_protection()
        i_mmap_lock_write()
        huge_pmd_unshare()
          clear A's PUD, return 1
        skip the entries
                                     VMA is R, entries are RW

mprotect() changes both the flags and the entries while holding the
mmap lock in write mode.

Let's fix it by only sharing the page tables of another VMA if we can
try-read-lock the mmap lock of its mm. If the trylock fails, we simply
try the next VMA, or allocate our own page table.

A trylock is fine, as we hold i_mmap_rwsem, which is usually taken under
the mmap lock.

This has medium urgency, as it can result in endless page fault loops if
mprotect() races with PMD table sharing and we end up with PROT_NONE
entries in accessible VMAs. If the kernel accesses such memory, for
example in copy_to_user(), the loop happens in the kernel and the task
cannot be killed.

Fixes: 39dde65c9940 ("[PATCH] shared page table for hugetlb page")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 827b480894ee3..67b33d732e136 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -7300,15 +7300,23 @@ pte_t *huge_pmd_share(struct mm_struct *mm, struct vm_area_struct *vma,
 		if (svma == vma)
 			continue;
 
+		/*
+		 * Stabilize the svma flags, as mprotect() changes flags
+		 * before adjusting page tables.
+		 */
+		if (!mmap_read_trylock(svma->vm_mm))
+			continue;
+
 		saddr = page_table_shareable(svma, vma, addr, idx);
 		if (saddr) {
 			spte = hugetlb_walk(svma, saddr,
 					    vma_mmu_pagesize(svma));
-			if (spte) {
+			if (spte)
 				ptdesc_pmd_pts_inc(virt_to_ptdesc(spte));
-				break;
-			}
 		}
+		mmap_read_unlock(svma->vm_mm);
+		if (spte)
+			break;
 	}
 
 	if (!spte)

-- 
2.56.1


