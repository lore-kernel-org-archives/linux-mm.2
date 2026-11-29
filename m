Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 969E7606A332
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 10:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mj0McRD3
Received: by kanga.kvack.org (Postfix)
	id BD4686B05E1; Sun, 29 Nov 2026 05:16:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B850D6B05E2; Sun, 29 Nov 2026 05:16:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A4CD36B05E3; Sun, 29 Nov 2026 05:16:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 847F16B05E1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:16:23 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 208D4A05EE
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:16:23 +0000 (UTC)
X-FDA: 85487751846.20.FF2B0DD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 6F6D120002
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 10:16:21 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mj0McRD3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795947381;
	b=jjRNo3m7Cv9E9a0a/CzlmuwaSIYWq6J2J0cf+ulTULOwPDyq8Uz25vUoGqTdN31WCZ1nPM
	4aXGMVMxqc5PcxJZK2a9KrNsf79y8ql8vAO13qKGQpGv7cmJHUM72NyxR4JJpVIadbiBhZ
	lRg4npCiOe+VBiPN0DsPcKbEHuUKxT0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795947381;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7SOLWywnS1YGYszspR2gepWpPyi39NWjcMWuYou0e2o=;
	b=PltOGtsQ87A77suiO7sg7W3lXyFMjXm/a73UGszJsIbQOcL02DHYpT8JdEq1dweKlDlIA2
	anY+MWr7TcV2m6FceR0/whCI4bR8qDKNoS5AMONpjEPBfTqECUYCml8m2bcCYpjWbuVucb
	z/KpRZRxAt5YuHe8CUlvfbO1jcoBVTE=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mj0McRD3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 14221612F9;
	Sun, 29 Nov 2026 10:16:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FD1C1F0089A;
	Sun, 29 Nov 2026 10:16:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795947380;
	bh=7SOLWywnS1YGYszspR2gepWpPyi39NWjcMWuYou0e2o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mj0McRD3SkxhRZoZXzSqv8IA1JaFQHV4v1H/z/fC9cPN9M/FV713iW0ORDoyFGxa9
	 ZEkQjgPybBcYtq/Hw2Qrldc6dQzi8Rwjof0HifLHZ3PqfenYreRQXPx1CbhVq1YfAX
	 Mtfi0kk2LyNa/9kErcIQEjHBQM4SzWAwwwYwBQGygRoCL1vc4R3SVpMVJ4G0ty/xhQ
	 02cRpScnmeAjGUs//mT/IHcvfAdxyG9wnwQssE7Xto3u5fTbhGFKSQS1XE2vwSgROc
	 HQyqguWdsDkyQZ9sm2ExuLUtHc9ihQDQYqjSHFFvTvzDQzVrnR+f2xM89Mok4ItTqT
	 A0seUq2SeaQNQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Sun, 29 Nov 2026 11:07:01 +0100
Subject: [PATCH 30/32] mm/migrate: fix KSM oddity by checking expected
 refcount without mappings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-fixes_core_3-v1-30-f66094116801@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5312; i=david@kernel.org;
 h=from:subject:message-id; bh=1yX6k9D4lD59saFJIWFNqSw53skOx2qPMb3pvSwf//4=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLK5f+rxsbwO961blPD19yTtt8Uis9eeVXdTjzM2YXh5n
 /u16OtvHaUsDGIcDLJiiixBwfcNXr5cV1vtxscMM4eVCWQIAxenAEzkrhHDP+U+xqmFO6yjJyhZ
 H/PwcDh7rloqppf764+bGYl7w5bz7WFkWBHLKygSfyt/yYWCLZe7Tq87Xueq6XBrXaHeBCmtDY+
 LGQE=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 6F6D120002
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: i4kmrfxukmes9fqyar5tzorr63mgepr6
X-HE-Tag: 1795947381-616060
X-HE-Meta: U2FsdGVkX19fJ4g54NnSXMndyGkNlc+5dHRVc7LxLnAv9EuWEgVjQF62AJq43sI5CDAKDt1HxW/LC0dFvGBi6UeYIHLi+26KcB0RkyYm3w8d1nxdGy4nrvHTI/OBZL+l1rGQCW+M2tUxWUN92Smz1TLPPzgnHXFcrB+3slaExJVHrk/BX+vSIIH2yrfbofEax7J9fjJCGppFkyZemZpjBcXrAT6cr3awjLt4KE+mo8of28sazVJQaO+ZQCCCEnV+fesp5XRFSCNTlYjfD5wBRbfN51J87FIkj7tfFsF3uO/4Xv2FxMZm6dPDS5Ookh1rFIaiBgIeZcPo0iL55DYPKAoyoMZ3RxB0LLbXLeZ+e0N6MslveO/W1HwiwFZ5IB4zbkphMn4gjgtdAYxatwXmSd1gRabfd7jF+nfnUrv0I04eMcxPnjp19yvpSjEY2e9FXouXRZkIyCh2P/sXjQStiLtunHk88wNuPzY4ceDA3cjaEfuJqMqV7xIXj3QqM5iNNoIcvybR5LHDwc8Ru+06FqPi/2iWi67Jidei4iymHDBRQWPA7yIMnbxZ+IPN2Y5RF/gl7UN/orzNN+VjiOjcjRReG2teWz203Y5L0+giOMeOgcBP+8Ii+oWt2crr/xu2I6N5XH2hkezdRud0ygj4GPUv0dMtRmxYdYTjTI1dIwwh3QchpwQMRynwTEAKdD4aXzplYfWONWmohEFsdDTcJDR5bhBXYtBoKu9jcNXMdl9d0nAzYG9P414MD9TgWuCWKeeQyAv/n7FiQMYBFk2F0+rf0uXhlBepwJ9jsLan6bSBlm+RnFAResjg93vYAIDf3aspuPgv3JV/tIXsRgGJZtUz3112jJurS0M0tf/VltY2P4KGkLBX6gSg6I/w4RBgGSPVm7o7uFEgruQFkka1LAW7wEVK2BgpEfgnjlly2Y++rEogESVTf0hIo5ZZxxGP5XoBErCmJEnXnxG+j6W
 e9UoR4Ut
 g3zYqMBuIAyEJ2GGmY+ZCJwhwD5uianZDUoeUZth8+LxdnaArKWxX3zAA8Dae8rpedJGn2fhiKqa7KbqAOeGTxY/TesPbvp8x3xoehe6oXAL/45KcYviU+XXeJKNzM1VWntopjL582lWRMx1f8mKxIF4sqrSgFVHe76A6ArwOfWKwZiZ26jb2preTFJCFWnskPnlR0WQO+CUnFHbthhiqbURzoF3IBOu5VJBb6CirnVeu6WP51IxXwQQGr6XU5qtI+yudTGldHSM3mO4G1DNhhOzjNWKNumqDAMsNoD0Rh8n5x9cVnXJ+0XPp0iWYKwa8jcmyI7zYcaCUhTXM1QhFgQLsFCk5Z705feZmkCwq4XHLpXbrayoiDQ9BS8HEJIeeoPorP2eFMhOgV3Wf39eTqna3nCYko/WjsuaP9vwkRb+zOPuxzI0HkJM95rDU5bl9zbzgw1aTx45lPI/zxjc8KjFe26AGVg2qz+OI/YF/L659OXPjMwjYXtOinR+Fjo7gPf4RqgYkUnulSBBMNZR2J5grkgPjUoiKDoyT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KSM can add page table mappings to an unmapped folio while it is locked
and getting migrated. While that is completely inconsistent with
everything else in MM and should be reworked, changing that is a bigger
task.

When ksmd establishes a new page table mapping, it holds a reference on
the KSM folio from stable_tree_search() to stable_tree_append(), and
relies on migration to back off due to the raised reference. However,
__migrate_folio() considers the mapcount as well, assuming that it is
simply 0. A mapping that goes away after the mapcount is read and before
the refcount is read can hide ksmd's reference:

                                         refcount  mapcount
    unmapped, held by migration and ksmd        2         0
    replace_page()                              3         1
      expected_count = mapcount + 1 = 2
    write fault, COW                            2         0
      folio_ref_count() == expected_count

Consequently, folio_migrate_ksm() clears the stable node of the old
folio, crashing ksmd when dereferencing a NULL pointer.

Let's fix it for now by not considering page table mappings in
__migrate_folio().

This has medium urgency, as ksmd can crash due to a NULL pointer
dereference, although the race should be very hard to hit.

Fixes: 86ebd50224c0 ("mm: add folio_expected_ref_count() for reference count calculation")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/linux/mm.h | 62 ++++++++++++++++++++++++++++++++++--------------------
 mm/migrate.c       |  2 +-
 2 files changed, 40 insertions(+), 24 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index d09173a94e9cd..a8cb634a227d3 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3212,6 +3212,42 @@ static inline bool folio_maybe_mapped_shared(struct folio *folio)
 	return test_bit(FOLIO_MM_IDS_SHARED_BITNUM, &folio->_mm_ids);
 }
 
+/**
+ * folio_expected_unmapped_ref_count - expected refcount ignoring page table
+ *				       mappings
+ * @folio: the folio
+ *
+ * Like folio_expected_ref_count(), but without references from page table
+ * mappings: any page table mapping will be detected as an unexpected reference.
+ *
+ * Returns: the expected folio refcount, excluding page table mappings.
+ */
+static inline int folio_expected_unmapped_ref_count(const struct folio *folio)
+{
+	const int order = folio_order(folio);
+	int ref_count = 0;
+
+	if (WARN_ON_ONCE(page_has_type(&folio->page) && !folio_test_hugetlb(folio)))
+		return 0;
+
+	/* One reference per page from the swapcache. */
+	ref_count += folio_test_swapcache(folio) << order;
+
+	if (!folio_test_anon(folio)) {
+		/*
+		 * One reference per page from the pagecache.
+		 * Use data_race() since folio might not be locked.
+		 */
+		ref_count += !!data_race(folio->mapping) << order;
+		/*
+		 * One reference from filesystem private data.
+		 */
+		ref_count += folio_has_attached_private(folio);
+	}
+
+	return ref_count;
+}
+
 /**
  * folio_expected_ref_count - calculate the expected folio refcount
  * @folio: the folio
@@ -3226,7 +3262,8 @@ static inline bool folio_maybe_mapped_shared(struct folio *folio)
  * the LRU cache does not apply.
  *
  * Calling this function on an unmapped folio -- !folio_mapped() -- that is
- * locked will return a stable result.
+ * locked will return a stable result, unless it is a KSM folio: KSM can map
+ * these without the folio lock.
  *
  * Calling this function on a mapped folio will not result in a stable result,
  * because nothing stops additional page table mappings from coming (e.g.,
@@ -3247,29 +3284,8 @@ static inline bool folio_maybe_mapped_shared(struct folio *folio)
  */
 static inline int folio_expected_ref_count(const struct folio *folio)
 {
-	const int order = folio_order(folio);
-	int ref_count = 0;
-
-	if (WARN_ON_ONCE(page_has_type(&folio->page) && !folio_test_hugetlb(folio)))
-		return 0;
-
-	/* One reference per page from the swapcache. */
-	ref_count += folio_test_swapcache(folio) << order;
-
-	if (!folio_test_anon(folio)) {
-		/*
-		 * One reference per page from the pagecache.
-		 * Use data_race() since folio might not be locked.
-		 */
-		ref_count += !!data_race(folio->mapping) << order;
-		/*
-		 * One reference from filesystem private data.
-		 */
-		ref_count += folio_has_attached_private(folio);
-	}
-
 	/* One reference per page table mapping. */
-	return ref_count + folio_mapcount(folio);
+	return folio_expected_unmapped_ref_count(folio) + folio_mapcount(folio);
 }
 
 #ifndef HAVE_ARCH_MAKE_FOLIO_ACCESSIBLE
diff --git a/mm/migrate.c b/mm/migrate.c
index bae9b801d7fb2..fbe12c4cd8abd 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -914,7 +914,7 @@ static int __migrate_folio(struct address_space *mapping, struct folio *dst,
 			   struct folio *src, void *src_private,
 			   enum migrate_mode mode)
 {
-	int rc, expected_count = folio_expected_ref_count(src) + 1;
+	int rc, expected_count = folio_expected_unmapped_ref_count(src) + 1;
 
 	/* Check whether src does not have extra refs before we do more work */
 	if (folio_ref_count(src) != expected_count)

-- 
2.56.1


