Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D36FF606A327
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 08:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=0LxYjNdU
Received: by kanga.kvack.org (Postfix)
	id F405D6B05B4; Sat, 12 Dec 2026 03:38:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF1836B05B5; Sat, 12 Dec 2026 03:38:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE0176B05B6; Sat, 12 Dec 2026 03:38:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id ABA766B05B4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:38:07 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0FE071C45D8
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:38:07 +0000 (UTC)
X-FDA: 85534678614.17.204E2F2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 1B0D9C0007
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 08:38:04 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=0LxYjNdU;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797064685;
	b=0rntX4zYXapog7DCQPCLGPXmIxTVgBxmVlXcGnFYn/TQ3nNW68mMYWKyaJQtYgSQnrKkEw
	rgvZJUuUWzqhK9ZRQKA3GidBgn1Os986yJzVviE82nxw18hWOE5L5OtD83mnphug+Is1XA
	jMcYBTlxkKXyTzmMfAwlHOf2HJRjxwk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797064685;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1k2AEgnF5FqXI+kYg/CkKxP4sap8CR5tdE85BKD96X8=;
	b=yb6nqLn4TFYdW/HDptJYKFgTNt5vFdoB1cb1o0mgZ4LCkWEXeWa/951DjboSrIcVk8OFAt
	sGL5LaCbk3Ht6zI/+YOFhom17kiWgC4mifJ8CKZGxr6zh8g9Pt3P2Ga5PFXb2KtQxfqhBc
	4yJvqg1WZccVvt4NwidpSzUpp6yHuzo=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=0LxYjNdU;
	dmarc=none;
	spf=pass (imf22.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 698EB4071D;
	Sat, 12 Dec 2026 08:38:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8DDB1F01562;
	Sat, 12 Dec 2026 08:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797064683;
	bh=1k2AEgnF5FqXI+kYg/CkKxP4sap8CR5tdE85BKD96X8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=0LxYjNdUaYCJcvugb685E4N20dJW4GBf/N17bRhuTXxX/1SpE9qyzDdS76hyVZ4f1
	 x8JyMbVrCz2m1DteaFIVfBht7sECnPc50w5M92qpGivDGQozgGfM0CBNI761+5R41d
	 Ewbj//KaMbp4OPKrG4DJP+uqeCbCr6V7bVMq+dAc=
Date: Sat, 12 Dec 2026 00:38:02 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Michal Hocko <mhocko@suse.com>
Cc: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Shakeel
 Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner
 <brauner@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph Hellwig
 <hch@lst.de>, Greg Thelen <gthelen@google.com>, Greg KH <greg@kroah.com>,
 Ming Lei <tom.leiming@gmail.com>, linux-mm@kvack.org,
 cgroups@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND] mm/vmscan: Fix legacy memcg reclaim deadlock
 against filesystem freeze
Message-Id: <20261212003802.76a21fceda286f65d209d3aa@linux-foundation.org>
In-Reply-To: <awlMzHMo6_Vj7gmq@tiehlicka>
References: <17d0d1395c0237d201a1abb2473d51f5@kernel.org>
	<f188775aea9580f9ab2b477788503434@kernel.org>
	<20261126180228.9b672a945d480e3d3f301985@linux-foundation.org>
	<awlMzHMo6_Vj7gmq@tiehlicka>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 1B0D9C0007
X-Stat-Signature: 4pk4ekei9oip64d7bp3idka1mkr6asje
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797064684-601317
X-HE-Meta: U2FsdGVkX1+4Yp7hwit2wwuAydqiGAPAIFaOw/kcosZfCxiQw5DGDboI4WSWo87XtCKF+qyJ9yNtMcQf43y2bO74qVSouTuP4HBn7m+kTrXltEZBAs2RYFEik38N88WFe/m0ibPt8hKs9zZ7Aa6Pp+Zr4a56XYSOKNXOTfnRx30ftvnqyVFsaSvnlhTmdazMqtoz097yf4lHVHydEb3yxUULX5xSrl3/BpKRo9X60LB+sdhEQR8B6DMBAgYcTstxweCciowIs+x03+ukhEE77lBNBuoV0DQeIZ+vU2zDUQE96JrYryg5AbRUGY2TWB+UIPQOuWAOmg0/Bf2dvYrq++zj/osWest7KrCDqDD3Hq5uErcOJfvHrtj19yuDnX3digBLft9cQMwp1/CGSg51C+Uxp9of+AJPVdLG4dw4UW/+PVMMC8ni/FBSiM5dbPKkTdLqSDRToAdyQ0BU5eqNU+6sqyxZI5PPZ/5jGau6Op7AeaxMIp3AW7awHDxoZ0CyoBaKV8soeWkKgzTH7J8xSMNji891D8dPNWUrKFQb2iZflDW3GOLxayPYqDPMr71q8F/N5ZHxwheMX5Uf1M3wRq9keVhjKITLfFhhNvGmwJHz5urLpibqamUOARoEJ1nprEeoRi33h6t2tA9W7+J63zNkHSOU6dB/YkU1n26flfzaZbNmfzsMy8ZUF+hTkkbah99rL15RkNJ9M9d2uyRCQfmpnMS2qzMTZVEqHwHpIjJjbMCoxgHPMDy5N1EogPs4/LMh6B8LH0OkwDqa8ZKUAfiozXTnNhe09vIRoXjFfXdyX24ihyHBE8vQcvdEQW7tZgVMHvowNlbBa1x29EqGeY5yP3I+aSIRFVctWmKq5VLV4+IJ1F3MfEOZhPKlI71V5pnmNjlBhcu9Vb59GiV8o72gZmERE/HB7i4qiqzzp8AgLEc/nV7jN+824OUQgvVNNtbaSgTKW6plVCcALMQ
 samxnXNC
 IAXsn4aY3wLgLLxex6gkjmITyq5xR5o1BULcO5PhMfn/oL8Ue5GWIQcAymz2CrAg9V76eBRhiB9zolUB3cl/D+wQUafFaSvqM1Y/ymdCJY/2EFEbMDTixxxzk8G01e8o5sVdv+vd4Grkyi6W6WpK3i4vhZEPF+RYz6EQ0rTxCb4oAWntIckNcgaHRZC5DOymzio0jipplWmV+bIpAlpEJN/vEYyz16VAnH7/DWi+vxCyPD5X8LJkjSY5amumvyxtYXRJjdKSuQxpG7vwbITLFtA3iKl3ZFHT97NqNDEq9oXnQyjQmzltqf2avAOcAvGf1r5Y6y08iZTn0rwLTtO+APIflCoyS3Pq0CfgBC0Hv8j4phKU2hwfxBeMu7HxADeDw6iv1lUASO2WtMct64o2vjzQpJ47fxsfi7LYrNhaswL1B/3uQLSuw2B716LUtmt0GPspFQzLbKcWJIXbv/GCmPQ25ylZsLebG0mHM7fOOQ8iwZMLmmVBHEq92g9uaxVItVOoCL45zewShy3EAP0ovMuhGUS1ZfiSNOxZUCpEK6ud7CrkLMF66rLXWiiZQq1dhC6o9OERdxnODrYi6HzjMm1bMe92iybybrPxkNMt5EmpsE5TLD9VI64NEejZPbxrJ7yS/6N2Y2Uhs2Cl81ApagcMpcQ5z1M/jeP7I+EArm3WClpvcpXs2qR5zpkGAUAoF6q2n614+4LWB0mkzrPD2G/ZNlOaLQfqghPKoIqsK6VXmYfwhlzCHw5dSBTDictaXMO/ItkNq7iX+bgNQCraJz4ISElIrmEz94ZTpw7TXuuBKc5tE4Yn1gSteKKlm4JbwIFv7DZqd/Qoe550BMDkwJTl5GQvQsI9/fVbrbKC9R5OBs1V0pvn0Aj6D6iBaeDHbqnN/hivDTdxc1UQDQceoJhJ8A9tYspXjGoykwP7B3jqzHweE9woXlT8SCQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 10:26:36 +0100 Michal Hocko <mhocko@suse.com> wrote:

> On Thu 26-11-26 18:02:28, Andrew Morton wrote:
> > On Thu, 26 Nov 2026 02:17:38 -1000 Tejun Heo <tj@kernel.org> wrote:
> > 
> > > Hello, Andrew.
> > > 
> > > Your follow-up, "mm/vmscan: scope freeze writeback skip to the reclaim
> > > target", applies on top of this patch and tests fine here.
> > 
> > Cool, thanks.  I'd forgotten about that ;) It was a hastily slop-coded
> > "maybe you'd like to include something like this in your patch" thing.
> > 
> > Can people please take a look and suggest whether it should be a
> > standalone patch, or just fold it into this patch, "mm/vmscan: Fix
> > legacy memcg reclaim deadlock against filesystem freeze"?
> 
> standalone patch. And quite honestly I am not convinced we need this.
> Let's see what other memcg maintainers think but I would keep the global
> thing as this is a global situation.

Other memcg maintainers are shy.

Chris, I'll drop this.  Please pursue if motivated.


From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm/vmscan: scope freeze writeback skip to the reclaim target
Date: Tue, 17 Nov 2026 14:04:43 -0800

The freeze workaround sets memcg_wb_wait_skip globally when a memcg's
writeback wait times out.  While any superblock freeze is pending, this
makes reclaimers in unrelated memcgs bypass their writeback waits and can
drive an otherwise recoverable cgroup to OOM.

Store the flag in the reclaim target memcg instead.  Use
sc->target_mem_cgroup, not the folio's memcg: reclaim against a parent
limit scans descendants.  This also keeps the skip across successive
try_to_free_mem_cgroup_pages() calls in try_charge_memcg(), each of which
creates a new scan_control.  Reclaim against a different target must first
time out on its own writeback.

Reclaimers sharing the target can still OOM early during a freeze.

Reclaimers of the same target can run concurrently, without a lock
protecting this flag.  Keep READ_ONCE() and WRITE_ONCE() for its lockless
loads and stores.  The flag does not publish any other data.  As with the
global flag, a clear racing with a new timeout may cost another 15-second
wait; the timeout path can set the flag again.

[akpm@linux-foundation.org: update memcg_struct_check(), per Chris]
Link: https://lore.kernel.org/20261126180228.9b672a945d480e3d3f301985@linux-foundation.org
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Cc: Tejun Heo <tj@kernel.org>
Cc: Al Viro <viro@zeniv.linux.org.uk>
Cc: Christian Brauner (Amutable) <brauner@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Greg Kroah-Hartman <greg@kroah.com>
Cc: Greg Thelen <gthelen@google.com>
Cc: Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Ming Lei <tom.leiming@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>

 include/linux/memcontrol.h |    2 +
 mm/memcontrol.c            |    2 +
 mm/vmscan.c                |   52 ++++++++++++++++++++---------------
 3 files changed, 35 insertions(+), 21 deletions(-)

--- a/include/linux/memcontrol.h~mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target
+++ a/include/linux/memcontrol.h
@@ -255,6 +255,8 @@ struct mem_cgroup {
 	struct list_head memory_peaks;
 	struct list_head swap_peaks;
 	spinlock_t	 peaks_lock;
+	/* Legacy writeback wait timed out during a filesystem freeze. */
+	bool wb_wait_skip;
 
 	/* memory.events and memory.events.local */
 	struct cgroup_file events_file;
--- a/mm/vmscan.c~mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target
+++ a/mm/vmscan.c
@@ -1057,39 +1057,49 @@ static bool may_enter_fs(struct folio *f
  *
  * Reclaim can't tell which filesystem a writeback depends on. As a crude
  * workaround, memcg_wait_writeback() times out and, if any filesystem is being
- * frozen at that point, sets memcg_wb_wait_skip. While it is set, legacy memcg
- * reclaim neither waits for nor throttles on writeback, so that the task a
- * freeze may be waiting for isn't held up in reclaim and can drop its freeze
- * protection. This can cause premature memcg OOM kills.
+ * frozen at that point, sets a skip flag on the reclaim target memcg. While
+ * it is set, reclaim against that target neither waits for nor throttles on
+ * writeback, so that the task a freeze may be waiting for isn't held up in
+ * reclaim and can drop its freeze protection. This can cause premature memcg
+ * OOM kills in that reclaim target.
  */
-static bool memcg_wb_wait_skip;
-
-/*
- * Test memcg_wb_wait_skip. It takes effect only while a filesystem is being
- * frozen and is cleared here once none is. A freeze that starts before it is
- * cleared inherits the skip.
- */
-static bool memcg_skip_wb_wait(void)
+#ifdef CONFIG_MEMCG
+/* Retain the skip across separate reclaim attempts against the same limit. */
+static bool memcg_skip_wb_wait(struct scan_control *sc)
 {
-	if (!READ_ONCE(memcg_wb_wait_skip))
+	struct mem_cgroup *memcg = sc->target_mem_cgroup;
+
+	if (!memcg || !READ_ONCE(memcg->wb_wait_skip))
 		return false;
 	if (atomic_read(&sb_nr_freezing))
 		return true;
-	WRITE_ONCE(memcg_wb_wait_skip, false);
+	WRITE_ONCE(memcg->wb_wait_skip, false);
 	return false;
 }
 
-/* wait for writeback of @folio, see memcg_wb_wait_skip for the timeout */
-static void memcg_wait_writeback(struct folio *folio)
+/* Wait for writeback, unless a freeze stalls this reclaim target. */
+static void memcg_wait_writeback(struct folio *folio, struct scan_control *sc)
 {
 	while (!folio_wait_bit_timeout(folio, PG_writeback, 15 * HZ)) {
 		if (atomic_read(&sb_nr_freezing)) {
-			WRITE_ONCE(memcg_wb_wait_skip, true);
-			pr_warn("memcg1 writeback wait timed out during fs freeze, skipping waits, may OOM early\n");
+			WRITE_ONCE(sc->target_mem_cgroup->wb_wait_skip, true);
+			pr_warn("memcg writeback wait timed out during fs freeze; "
+				"skipping waits for reclaim target, may OOM early\n");
 			return;
 		}
 	}
 }
+#else
+static bool memcg_skip_wb_wait(struct scan_control *sc)
+{
+	return false;
+}
+
+static void memcg_wait_writeback(struct folio *folio, struct scan_control *sc)
+{
+	folio_wait_writeback(folio);
+}
+#endif
 
 /*
  * shrink_folio_list() returns the number of reclaimed pages
@@ -1237,7 +1247,7 @@ retry:
 
 			/* Case 2 above */
 			} else if (writeback_throttling_sane(sc) ||
-			    memcg_skip_wb_wait() ||
+			    memcg_skip_wb_wait(sc) ||
 			    !folio_test_reclaim(folio) ||
 			    !may_enter_fs(folio, sc->gfp_mask) ||
 			    (mapping &&
@@ -1263,7 +1273,7 @@ retry:
 			/* Case 3 above */
 			} else {
 				folio_unlock(folio);
-				memcg_wait_writeback(folio);
+				memcg_wait_writeback(folio, sc);
 				/* then go back and try same folio again */
 				list_add_tail(&folio->lru, folio_list);
 				continue;
@@ -2025,7 +2035,7 @@ static void handle_reclaim_writeback(uns
 		 * enough for cgroupv1 writeback throttling to work
 		 * on a large system.
 		 */
-		if (!writeback_throttling_sane(sc) && !memcg_skip_wb_wait())
+		if (!writeback_throttling_sane(sc) && !memcg_skip_wb_wait(sc))
 			reclaim_throttle(pgdat, VMSCAN_THROTTLE_WRITEBACK);
 	}
 
--- a/mm/memcontrol.c~mm-vmscan-scope-freeze-writeback-skip-to-the-reclaim-target
+++ a/mm/memcontrol.c
@@ -5923,6 +5923,8 @@ static void __init memcg_struct_check(vo
 	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup, memcg_cold,
 				      peaks_lock);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup, memcg_cold,
+				      wb_wait_skip);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup, memcg_cold,
 				      events_file);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct mem_cgroup, memcg_cold,
 				      events_local_file);
_


