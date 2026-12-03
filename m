Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BF6BA606A335
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRqPcyjT
Received: by kanga.kvack.org (Postfix)
	id E64E86B05E8; Thu,  3 Dec 2026 06:45:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3C0D6B05E9; Thu,  3 Dec 2026 06:45:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D521D6B05EA; Thu,  3 Dec 2026 06:45:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B3D6E6B05E8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:45:34 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4BBE71A061A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:45:34 +0000 (UTC)
X-FDA: 85502491788.15.16BD6DA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 79EBB180003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:45:32 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oRqPcyjT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796298332;
	b=O4WIfCc8o/bszWcw/Y+KaJOBLtrNORmp9moCzATgGWsQYkCfBlzgGZ/0s7gIxWiLtRrUEd
	TnjYEp9Motx14MDblOQLo623tNw65t4dIZxpfwQI2MmG42C95grdOhYLgcR5iErHgSoKfh
	uZAmdShYdBnVBWzuncmJn/PttzoUOic=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796298332;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SDEXuY6JLFM9DKmfQzE18Ni0xAzpy9/CcZGQXiuw5nM=;
	b=KyCpIJ6qAS61gIDiCa0lvsZdYX8bTIZdPvKZZg4MkxHLNWWWn/e01PpMPzGByOgmH0teRC
	q7kpxkE61XOKC1eljYVOv89IXEEuUB4lObE9VBD0NouhExsB5m01a+YqWepRMKhTMew3tZ
	AvbJVgBZpfdc5a9gZMERIwRmxGdx10o=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oRqPcyjT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A743D40144;
	Thu,  3 Dec 2026 11:45:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0091F000C1;
	Thu,  3 Dec 2026 11:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796298331;
	bh=SDEXuY6JLFM9DKmfQzE18Ni0xAzpy9/CcZGQXiuw5nM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oRqPcyjTDpoNuTRJhi60dQlt5+4VLwv4t9ZfpM3tLNGh4A7C7SuSgMaggdWox6XyY
	 H241gEggEaiwGILQb8UY+/EYQWHDme4X/7Uv30mO3tbzvrTehIAcuHk+Ne4PDSuU7z
	 C5j6+/riTrQzeeAwnb12VuhOaTVvjQObTsKh7JgewgduBJnOyXz0NWhh71liW1ihVJ
	 6eDLHf5DxiM6G3DyRDwK5z8GDu53qNwRXCNyf1rL9bM2mRZcfAWr3rAgrbwaf1KiEJ
	 sqqfdXhYtn3BtOiRBYHecTYcu+rpNGYCoxtZd578DS6Loh67xWvjDw+ZjpH0I8zNJ7
	 o2THd148UoAuA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 03 Dec 2026 12:37:54 +0100
Subject: [PATCH v2 31/35] mm/hugetlb: count migration entries at fork and
 unmap
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-hugetlb_fixes_2-v2-31-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2527; i=david@kernel.org;
 h=from:subject:message-id; bh=rEtaoSH8GN9S8ztJzOfUpESSemsork7ag/98vUcYlhc=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIFQ2rX3C61cVn8ucb9h7vqvD1P1XgCGD7UyRoFhGqsO
 bDmV9KHjlIWBjEOBlkxRZag4PsGL1+uq61242OGmcPKBDKEgYtTACYypYqRYdWyqm3Vq/sXVtzc
 3ft88ZonxaKh3+tnWWnMaFF90Maf/JyR4U1/QYjr8Yyq6Xob1NQPsS06FtbocbiySLHhh9qGSf9
 ZuAE=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 79EBB180003
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ewseigqsba7xsup6ixq83pq6pqt6qws8
X-Rspam-User:
X-HE-Tag: 1796298332-120738
X-HE-Meta: U2FsdGVkX191RFzBsqY/K9ReBDc6YzYslBeQ7N4V783bV1CvnMlymvwCLdidfxSkDlVkMoYflNoRb4bUnocI1REjOOqLvDN02ntV3t+LEwzsJmwKjqYs1Sbh2JVDN6UAX4enksfbiagfWudSDRkvo7+OwQCHNzHsQSoGNB6yJ4cuLM2drjvMZfVntVmERmEYiWZX5eQBkUwHckDyG8ZJiNgTOnjQb/xkgiryZ2Uf8HM1HUbSF0OLESuRy0XtDHU83i6n5QBDaDJhVbz0KFQQRzyZEoiC+00rlO993rFR5LcT5MQrzvbeQd+cDMz6Qj7aDmPP2+GQ8FuS6XjLAisxsMdpnotqX8WPufbHXBcIVulruj1/Zyv0a/oEBfyV7fmkLCQ/Hu8Tsy887WdYR2c2oCGCeHKqOFtkM1g7uolHKldJ3WK8Tx2tNf6EEdP6YZD+BFdNLLgi2lxD4t5azn36r7aArdnRzfhOli48IWgXRZYtmlbzgkHPP4jQrpdv/zQRvg3g0Kl6REHN19F/+JOl5xW8RNaI300MQ/8i5Cvm/Mo0cHeEfKdcaF+iK5pEBOGwSRKFD3XoFvW1ZOseLfs3cSepg+XuZg5yb2bHOqm+MZotSbgoZ74BHJc2plpZidH08V3Dx7PfdJs5PBfy4Qad3nlFMJk3Dyh1OVrlK9N0wOtHygKECZS3XbjY5x0QV+nEFCNfw+dpsLrKnzhwiFeAAdGcCNCr9ca82g+3prc0aj7k+wufBggp6u5jfYqhE5Km8mTQnWFX7h4UIyvXZM3tL8wOKhsZycJJFN+n4Vza05nvjMr9CpXJlb0zGqoxAwVVe09ErGG6CwU0S5P1peaVDbHP7pmN1zUW78GaRKT4eM2yt6hjI28HMxYWvb/sgZ6T8gnLBj89OF5n6oVfCQAPOr9NlZvlVOiteilQhidUi+NCOvXa2vt1cvU4V5LLXytfHhg2n1MQGdoyAUS4MXj
 NShqSBkr
 IO6ZOK6ZanlJvsxnqxRCajSvfN0nkCQAhWlImNWdiN1U8KWxJx2vUGKHWPWtWoF9h9OjXdpqCnOVzTWwDHzXGdyVhgFd/t5KYExeeac8eMBDWAe6qrHu+9XVjXC/8GPcWlxt3kYltqIuE5yAKNEsAO/Mkj1c4o2mTeSusUCLnDLVrTv53GWtEXXXSEBPHJuDw//YRgGbbdZjjz7BEUwuSe4tGmBW4ZLxcckcoj45+44mCUyqH25/jVYUfwF1iAaLuwqL2pjsbuaNmkcgyU3EdB78kKpBoA5y5phFyRAIy0ONd+UBExbL7Ewy/VPvkniuLeAuYnM4CaHjTtd47jnopmsFSFAa3f8wuGYMfDrRVyPF9dd1ckUgLhMHAFWGrJGcrDkFcb20QHSDpxJtQjLI9n4F+NxEIbanDNpWfBwZ6BtRDM+MFC9K50jqhiBdbXNt1c17LBCKZL8fO5YtUzUc4Zy3fkw8ZGbNvPY4rznXO1Y13WE8whF3xlkZzNTHR9ZZeqNGt4hjFGBN0w+L7Gaw21HQoCg2+lMcmvVr0VOEPR1f2Ttc=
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
index 1c7259d80615e..c1fbe66d30332 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -5153,6 +5153,7 @@ int copy_hugetlb_page_range(struct mm_struct *dst, struct mm_struct *src,
 			if (!userfaultfd_protected(dst_vma))
 				entry = pte_swp_clear_uffd(entry);
 			set_huge_pte_at(dst, addr, dst_pte, entry, sz);
+			hugetlb_count_add(npages, dst);
 		} else if (unlikely(pte_is_marker(entry))) {
 			const pte_marker marker = copy_pte_marker(softleaf, dst_vma);
 
@@ -5502,6 +5503,8 @@ static void hugetlb_unmap_range(struct mmu_gather *tlb,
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


