Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3DB5606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLaTBAs6
Received: by kanga.kvack.org (Postfix)
	id 4E0DF6B0627; Tue,  8 Dec 2026 09:57:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B7E46B0628; Tue,  8 Dec 2026 09:57:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A6DD6B0629; Tue,  8 Dec 2026 09:57:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 105246B0627
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:57:35 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9E454140B5F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:57:34 +0000 (UTC)
X-FDA: 85521119628.30.F6455F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id BE0861C000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:57:32 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QLaTBAs6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796741852;
	b=5Obkdxj/72k4NktUSOA3fj3dpVe40vJ0ugpwcrBLrS/TEvQJm6tofQxvJtECCdeTHOl+ku
	9Ub7z3+nKFY0sYKwuS4UBCdWJPWmIrQ66gURhFQzzoT4z45yxDAYSzefg2S0QKhOaFhUcu
	ng2y91G/Pm9s8v0lP7RJMxwHEYZaf4s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796741852;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3zp0+rZ8sB6GDT0UHz+LPYNdUhR4kIdVwQq/TbbjKhc=;
	b=YQNOiWSbo3KTPYFwI1Qxn3rxJmyOtwVP0XJQYh0vEx15pBqNQwEZsq7RtWj403U77K8KME
	2P/2NxKlUEd726pQ9fIo+pbroIKOvylvx5up9mjszdl97hnTIwl0xvQkXUZPw5NXu4Ki0n
	x70kjiEjh5qGeyq1eaNcHv6LIVZRKY8=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QLaTBAs6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DFC9741A89;
	Tue,  8 Dec 2026 14:57:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 496061F00A06;
	Tue,  8 Dec 2026 14:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741851;
	bh=3zp0+rZ8sB6GDT0UHz+LPYNdUhR4kIdVwQq/TbbjKhc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QLaTBAs69GMuR3GUehCnpdGLhZ5+rBC0ZQp6nOHntmONK6i5h4gnyrCZNBIm2E+Co
	 msqj5froF7ou1IPSGCtkimil4SAKr+2z6D1wkX8yK+/Vy6T21NhSRxj67BTO1/aIjF
	 honYNNd8dA1x58TB0kFoXJcb5TsNNeiIT25vFs6fkx4UNP9fCB9nGPtn1ez72s136l
	 BmMlpe8FwwvoIhouKFonG4cLmOttVTePgXT+s0gFHR44bl3gR2iMAHL2sBNBq2D6Kq
	 cmAsKhpS4hzME/vqXt2XxEiw7hcRDq9xPyRxWdWJmwPpRqAyqXr5Jc3aTBOeLsyyDb
	 5IHc/xYy9tYRw==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:21 +0100
Subject: [PATCH v3 29/33] mm/hugetlb: count migration entries at fork and
 unmap
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-hugetlb_fixes_2-v3-29-c58829b0625c@kernel.org>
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
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2587; i=david@kernel.org;
 h=from:subject:message-id; bh=5ZavtJF9NjzPn9B5Cp+zvPEgOx1PcqyydhG8oSmNv0s=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJKVsjrBv0LyiETXrcf2b3mRvBvkqixvaOpu3trYpv
 Ndnu/ypo5SFQYyDQVZMkSUo+L7By5fraqvd+Jhh5rAygQxh4OIUgIn8/87wh5dtkbazYJLqLE1R
 9lU/anatXsGSKGl+aSfH96fPdZxz5BgZjhppPLJUPOerHKxc8WP1JSt16fKfR/fybwiTbG1Xye/
 gBAA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: c511utyhmbdcweuao5kf9fqkwbmts7pb
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: BE0861C000F
X-HE-Tag: 1796741852-671784
X-HE-Meta: U2FsdGVkX19PRM2O+xZRMij67Omi296DhCt4/PLgag8DXslJ2ST8BEQUzb6CACewNhQQgSr5qxMX5zDlS2nB4V0/NCGyDu6UmaPbafwCET0pUZRgOCyrTfyuEWaLD/lLepzXNGOWhucp+c79v1vcF1rh/MXQJYsDepWpw2q4DU8ByvzAO+El6ugSfhz+5J0o+k4Ivirg9KlZiGWY2FgaftvPkR/ZPh99psBLaKz/B2S00Hf3FEhWeeVD24eWsSg0Bc61bPiT90/2DsQD1UegHkR0IbZR7+KOsU+Wq9s+MRpvJK8dlwNzRbUoRctdQg1JolracWMiNt6mvVCu29+fLylz1ufgDI8kTx7m8y4wmr1RbVw1QRCkESiZcsKDF7rO1lxrXfToY7xZXA5r/2vFz6iXEkdZiSLuLfOB1jQIX5mUyENh9pcFOujBfCS80iAByuUOWQBqBmcS52RSwaHNbA06qHCPnL4ZjCdJh8jvWrSR7ADZBjgTI5Gc3sRjzm1s94q0nDPqIc7zG4g96lnCf+w6y8ZGiFKiRWn+YoIIusdIrsRMqdxlK0beWKwyvj69vTDl6AniAD4llHJGBZ4WDlYkiF7bLBJOG9/0Iaeeytbe4CSOclCryNBd/DBJmh8nqe2rcRfNapDiMUlzo7PwODUxUopzAxinLg6ZHWd5HTndW+oYQc1SHZCH2B+NUfGKbq0vAcAvaoXCpiuSgVaVHKjG8adM3CHuKJDPh2GQnVzbA8i+qpQ6oc4Fik3caM2DN1u6sqWExn1gYs0aSmc+CxVg1cxuT+fkleUqcqAYWIFDSQ6pKVgSy+iQy+nlMBB1B/paFj/Yncto8wHRhTlENC2dIu+8tpX72i2PEQ8EtYidG8VhEgT8q2Aqzo00mE38EioDOHhCQuym5YXQgBGnXlkau0LrhrFZhJYdlW6O+lR+fGIDXjuCUKMVbysMTVWU9fX7BRhlTgA7U0mrs/u
 6VCUkByQ
 caM08Lty2JbXbf+tAaKSyLVAVDoNH92I65WYbDVCjjARy+sTbCC8RbnsSyDkqKgC1X42s70S0t3k7RUKtbJfKkyTykEeKMCytm5lheT8MsTADmkBON5tG1d6GDl/RKBtan3APVnEEF2PtWalXe9TC/tlyBS05CFF4hQDDNJCiyZCAqF+tBnuUTTqwCGg8A6kaoz5Gk+p0rgnCWIUA5jdqKZaiQabNKTlxYwupI8XaGYXJHpyPmCvqGZVgofx7UzvOaIxXRJrobEZ2r6lMAgUUBMrU8b23nL0OLBDwxu0G+9+zeHnEJxcEDgNZBEGj/EsmPdZTjW8aBBHBr7UUU7UloHR+LvWErU9HxCs0I4Zk+R4u7lr8b+3btbenjz0Pme6CtdKFTviNDjQSbTGACz0xKSDTCRlSXUNil/O2V2sD9hDi4qMHobps8bCvRXoT8vDAoYFoaOz3KyUVCAoa499Ra9gcicut8/QXN4c6afn7gY8txxJ4s4ZEcwpYpxmeJ/91MWtUmpt/MD9CJrWvrqsIqj3JpopTS+biwlXJmU66D8pWQiwgs3XPXXCXUW3DzsVvJ9gm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HugetlbPages in /proc/<pid>/status can be wrong, and even drop below
zero, if we fork() or unmap while mapped hugetlb folios are being
migrated.

There is an inconsistency: when installing migration entries we don't
adjust the counter, treating them as if they were present. However, when
copying or unmapping a migration entry, we don't adjust the counter like
we would for a present entry.

Let's fix it by adjusting the counter also for migration entries in
these cases. Add pte_is_migration_entry() like we did for other softleaf
types already.

This has low urgency and given that this has been around forever and
likely nobody cares, let's not CC stable.

Fixes: 5d317b2b6536 ("mm: hugetlb: proc: add HugetlbPages field to /proc/PID/status")
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/linux/leafops.h | 11 +++++++++++
 mm/hugetlb.c            |  3 +++
 2 files changed, 14 insertions(+)

diff --git a/include/linux/leafops.h b/include/linux/leafops.h
index 4c1476ae32343..c315a3531485e 100644
--- a/include/linux/leafops.h
+++ b/include/linux/leafops.h
@@ -587,6 +587,17 @@ static inline bool pte_is_uffd_marker(pte_t pte)
 	return false;
 }
 
+/**
+ * pte_is_migration_entry() - Does this PTE entry encode a migration entry?
+ * @pte: PTE entry.
+ *
+ * Returns: true if the PTE encodes a migration entry, otherwise false.
+ */
+static inline bool pte_is_migration_entry(pte_t pte)
+{
+	return softleaf_is_migration(softleaf_from_pte(pte));
+}
+
 #if defined(CONFIG_ZONE_DEVICE) && defined(CONFIG_ARCH_HAS_PMD_SOFTLEAVES)
 
 /**
diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index db46cf7225a2e..670f98cb95846 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -5155,6 +5155,7 @@ int copy_hugetlb_page_range(struct mm_struct *dst, struct mm_struct *src,
 			if (!userfaultfd_protected(dst_vma))
 				entry = pte_swp_clear_uffd(entry);
 			set_huge_pte_at(dst, addr, dst_pte, entry, sz);
+			hugetlb_count_add(npages, dst);
 		} else if (unlikely(pte_is_marker(entry))) {
 			const pte_marker marker = copy_pte_marker(softleaf, dst_vma);
 
@@ -5504,6 +5505,8 @@ static void hugetlb_unmap_range(struct mmu_gather *tlb,
 				spin_unlock(ptl);
 				continue;
 			}
+			if (pte_is_migration_entry(pte))
+				hugetlb_count_sub(pages_per_huge_page(h), mm);
 			/*
 			 * If the pte was wr-protected by uffd-wp in any of the
 			 * swap forms, meanwhile the caller does not want to

-- 
2.56.1


