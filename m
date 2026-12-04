Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B6FD606A680
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 12:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTfnuMdz
Received: by kanga.kvack.org (Postfix)
	id E437D6B05E2; Fri,  4 Dec 2026 07:59:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E1B046B05E3; Fri,  4 Dec 2026 07:59:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D31866B05E4; Fri,  4 Dec 2026 07:59:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B3B5A6B05E2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:59:52 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5B9D7403E5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:59:52 +0000 (UTC)
X-FDA: 85506307824.25.8CE8DC5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 7768214000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:59:50 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DTfnuMdz;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796389190;
	b=WJyLThZSoR3r+nRgCTbJBEQxbGh1jRI/O9ZB1quns1J56AZRMkKvUotZRlMAgl4j04Ldk1
	f6iMHMA7MZ2Uan25tpwVaxAPRwx/PMyEehSzfLsh6oCmW7JeOOShw7XRkxSVolU0idzRjY
	Gmd1H2sIGgTaaE1BfzNFYdk6LBv1870=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796389190;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tLpEN+dI15k48jyFCnWGjVJRFe8tets2BEbockSI/c4=;
	b=I4BRctAxb3M2/5NV3eaK2hbGmzzs1uisReD3rqoY2us+R9qWi0wwRntY+v4lAnPq+yoLPx
	6nfjfj4Ggd92YAb7gTAc9yeuHbl75X5JD9/yX656VSI8kHJzrESiQPjG49uUHHl4bNDdvc
	46vl2Gm/RsG8UDaPC7EnGWBhlyM+Osk=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DTfnuMdz;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BCA6145C21;
	Fri,  4 Dec 2026 12:59:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACA1F1F00933;
	Fri,  4 Dec 2026 12:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389189;
	bh=tLpEN+dI15k48jyFCnWGjVJRFe8tets2BEbockSI/c4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DTfnuMdze6qxg6Jfs4MpU6n3DWiKBkJXsOeDDeOnFJR8AxJHhQQk1b2a0QnWxrJLL
	 lU0jDcY8Rl6GKTnIq0U4iOCY5ZgvNG7UgaNIdSKTGZ97fj6zpHr1mtDJns8RVEoOdS
	 q6pUmorBGFbOPwdkp0OLd1u97xsZRZvyXwCcws4fw2k1IWgOWVSFKhYwy9PG2SS6Ou
	 I87dTiMj+jmzLpwV64mWXWsznCM7Rm2pUFDGROoa4expM2aebI7Knsxe/xoGkDTPpg
	 Gbx+OsN5zmhnLEf2IHSlxyG+BH0z2kliVbbRJ8Jo8X0B6bwhCPrQWb6Hn7zGsqKlyi
	 c+KOqmzBYWwGA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Fri, 04 Dec 2026 13:50:22 +0100
Subject: [PATCH v2 31/31] mm/migrate: use consistent folio locking logic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-fixes_core_3-v2-31-9aad65727632@kernel.org>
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
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4829; i=david@kernel.org;
 h=from:subject:message-id; bh=KkOQ1ALQw0JxLHGeT0IdIQyYuVFA+U2FC6/HN6WkOrw=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLKFtjOGvTq19YxsNN/KzCl5ciZ/hGdUpITwB/kXiPGKV
 Uz7Zi/cUcrCIMbBICumyBIUfN/g5ct1tdVufMwwc1iZQIYwcHEKwEScmBj++wl/fCovF6Gr/O+I
 YIPOowPqblM+F11NanD/Erd4/vqTAowMW9MV8javWOj1ofXhwrUL4me3L62W+sKwoP7X8m/fPu/
 NZAEA
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 7768214000F
X-Rspam-User:
X-Stat-Signature: 518dwxq37nhzkd3erjqkjn9ih5kmjjxh
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796389190-300100
X-HE-Meta: U2FsdGVkX19Tq2GzrdC7LrFbG6R0c99wAP2azUPViUWDS/jrmvVsvs8+LpDqK3rcrd4fteSCDekai2QVzcCgPEMvCzA5U2DRnIdZZH+VgbGSg8ks8qgZ9F3vbi53txEQgYL9uceDyeRZLL7rznXFbsGq4vCP+EYbnvXAJkWdOY7RFfcX4/foKWWiqQbgxaNn7N2EB2QgiWUPiQQeoU7EKYOj3O52Mg5jV4Gvz1rD2bqzOUzxnKJZfGjVs/wcPKcfFktAV0tolUh3f6E1CRhue3kPkyAC/zXNIBk22CEDrWlS2G4TXXp0Pa2avgLzb533wqYHaFn59tAlfVGND3WJbcbSff6HJLJjet1boJpautf5+7CCIUD1tA/rc6u853HDZ7vDYbGQmdX3mxna6x2BxGFdoBIXC8nMyHdiyHeqIwCoFBoBxBkriFc/HBCfs9QM7SmVG49PJdawj7idapROzdAhfHSRSWLGva8uK1BNvwzen2WoESP1d17gTmaIV7cm8BuAoVp8mNJFKHjx8aT36d/c0ZDY9J90pYnYNvDk6iH0QyJRLUektCyg+IrxEfFtVJfoLv3BzhDp/DuGIErEuBPvvW/o3jW7w8wKL+nQrOTeOZF6Sb+ySZtVQgSgGmHtoDdHG3Kk7m5bikqyTWLNAHZzQQD4Z8mvV9RZvRtLrFRv1avi/UXt8dXYp4yLOx2xAjuHlSsKbMPvOfIy0lbk3Pb7TpP0LHyZl8fo1+vDibjypEIbv3U3X0BWXO5bBmI9nBykE0V+LgWgRbqGJOBOhMAAOyun0G/mDeyoc310vyJV2niM5oyuxU567KwEPHaTjQ8Ux9dD50oK61vUl+qOQ9wzJAfZfuXoYcAvKh68O8so0ZO5Nm7NycAQIPsXt5WmiOXQJZCCK0R2rwcIJKnmZifyBmHYMp4NMVRO4Yx6Yk+zuD7C7VWSAXShfayraYDjLQfxI+W9FqQDym0pP0r
 hIpIdoE2
 hJ3pdfPOr5n98ZzbTsc8y9lXdvh6QP+a04QWydhmXLYhUrQ7W+UflXzBe73m1hE7aKen5QrSxNahNdD7clmqfR9ir8XmCJyVm/dAYn82ysWN5v+jhluZ0LhMe79OmcWVMCD78BCpUAuZIQEGW+WtP5lN3PdKAmVIMgWO2x9oAGEX5Olb7blMsi9LoVf1mYGO6dLzZOf49UDIZ3/Zc3EMJnAeHLsGiWLCYhcN9o+8B2EmQhEO4rrTdAibyJXKufxh1DdKOF5nVCT+OGKRGyRuySW1D+4+tSOr8CrPnn5F0kHIR/MHJfVLB+aU9fi5Y//zVvZo4Vfke1ZFuM3gQARCEq3TnN/tGKJUmA7rqGEm4grUicLsV+Z9mxXwCDNCDrqjHCIvZbE8+o/UJ4Qln0MkYsCLxOgM48cZm9X1aN5FEZkWW8c5XkxjbVEYR9+w+zGhXWasRC8sJQ2lfSbYbsfqaxFjR1W8u0cpNx+R5+2rtA2EffxSjqbYwLSupdyTXc+9MKHbY4ctCprYlXSPUy+SpvsVwzr4zd4IIP7F4XrgAQjZdZpI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

migrate_folio_unmap() never blocks on the folio lock during direct
compaction to prevent deadlocks, as the allocating task might hold that
folio lock itself. Further, in MIGRATE_SYNC_LIGHT mode, it does not wait
for the folio lock of folios that are not uptodate, as that would
effectively wait for I/O.

However, try_split_folio() blocks on the folio lock in any mode except
MIGRATE_ASYNC. Consequently, a task that holds the folio lock of a large
folio while allocating memory could deadlock when direct compaction tries
splitting that very folio:

    folio_lock(A)
    high-order allocation
      direct compaction
        migrate_pages_batch()
          try_split_folio(A)
            folio_lock(A)

For example, shmem_swapin_folio() can call shmem_replace_folio() with
the folio lock of a large swapcache folio held, where it will try
allocating a folio of the same order. Some conditions make this deadlock
currently impossible: direct compaction skips folios that are not
smaller than the requested order.

There are no known cases where we could currently deadlock. But it
should be the right thing to do to make this locking logic consistent in
migration code.

Let's make it consistent by factoring the locking logic of
migrate_folio_unmap() out into migrate_try_lock_folio() and using it in
try_split_folio() as well.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/migrate.c | 71 ++++++++++++++++++++++++++++++------------------------------
 1 file changed, 35 insertions(+), 36 deletions(-)

diff --git a/mm/migrate.c b/mm/migrate.c
index 4743bd76e93f4..4bd10c6170d42 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -1255,6 +1255,37 @@ static void migrate_folio_done(struct folio *src,
 		folio_put(src);
 }
 
+static bool migrate_try_lock_folio(struct folio *folio, enum migrate_mode mode)
+{
+	if (folio_trylock(folio))
+		return true;
+	if (mode == MIGRATE_ASYNC)
+		return false;
+
+	/*
+	 * It's not safe for direct compaction to call lock_page. For example,
+	 * during page readahead pages are added locked to the LRU. Later, when
+	 * the IO completes the pages are marked uptodate and unlocked. However,
+	 * the queueing could be merging multiple pages for one bio (e.g.
+	 * mpage_readahead). If an allocation happens for the second or third
+	 * page, the process can end up locking the same page twice and
+	 * deadlocking. Rather than trying to be clever about what pages can be
+	 * locked, avoid the use of lock_page for direct compaction altogether.
+	 */
+	if (current->flags & PF_MEMALLOC)
+		return false;
+
+	/*
+	 * In "light" mode, we can wait for transient locks (eg inserting a page
+	 * into the page table), but it's not worth waiting for I/O.
+	 */
+	if (mode == MIGRATE_SYNC_LIGHT && !folio_test_uptodate(folio))
+		return false;
+
+	folio_lock(folio);
+	return true;
+}
+
 /* Obtain the lock on page, remove all ptes. */
 static int migrate_folio_unmap(struct folio *src, struct folio *dst,
 		enum migrate_mode mode, struct list_head *ret)
@@ -1265,36 +1296,8 @@ static int migrate_folio_unmap(struct folio *src, struct folio *dst,
 	bool locked = false;
 	bool dst_locked = false;
 
-	if (!folio_trylock(src)) {
-		if (mode == MIGRATE_ASYNC)
-			goto out;
-
-		/*
-		 * It's not safe for direct compaction to call lock_page.
-		 * For example, during page readahead pages are added locked
-		 * to the LRU. Later, when the IO completes the pages are
-		 * marked uptodate and unlocked. However, the queueing
-		 * could be merging multiple pages for one bio (e.g.
-		 * mpage_readahead). If an allocation happens for the
-		 * second or third page, the process can end up locking
-		 * the same page twice and deadlocking. Rather than
-		 * trying to be clever about what pages can be locked,
-		 * avoid the use of lock_page for direct compaction
-		 * altogether.
-		 */
-		if (current->flags & PF_MEMALLOC)
-			goto out;
-
-		/*
-		 * In "light" mode, we can wait for transient locks (eg
-		 * inserting a page into the page table), but it's not
-		 * worth waiting for I/O.
-		 */
-		if (mode == MIGRATE_SYNC_LIGHT && !folio_test_uptodate(src))
-			goto out;
-
-		folio_lock(src);
-	}
+	if (!migrate_try_lock_folio(src, mode))
+		goto out;
 	locked = true;
 	if (folio_test_mlocked(src))
 		old_folio_state |= FOLIO_WAS_MLOCKED;
@@ -1630,12 +1633,8 @@ static inline int try_split_folio(struct folio *folio, struct list_head *split_f
 {
 	int rc;
 
-	if (mode == MIGRATE_ASYNC) {
-		if (!folio_trylock(folio))
-			return -EAGAIN;
-	} else {
-		folio_lock(folio);
-	}
+	if (!migrate_try_lock_folio(folio, mode))
+		return -EAGAIN;
 	rc = split_folio_to_list(folio, split_folios);
 	folio_unlock(folio);
 	if (!rc)

-- 
2.56.1


