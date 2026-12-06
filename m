Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E676B606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 01:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=zQUi4Su9
Received: by kanga.kvack.org (Postfix)
	id 6D4986B00EF; Sat,  5 Dec 2026 20:34:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6AC4A6B05B1; Sat,  5 Dec 2026 20:34:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E9F36B05B2; Sat,  5 Dec 2026 20:34:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B6BA16B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:33:59 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 04C9B1203C9
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:33:58 +0000 (UTC)
X-FDA: 85511836998.05.6631B77
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 22D3E80011
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:33:56 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=zQUi4Su9;
	dmarc=none;
	spf=pass (imf02.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796520837;
	b=XJLBQGxatjmGe4/auV2xBLuv9P9KqcSbi4Jo+kzUocpGFjxUY4D3rxgblDxWsENBNI/jhe
	4U/PShTb6mJmDaBPNEDzjPaFQ/W9yu0Hm3CRK3CMKhGjhAEIZSA0ofCxwkDjq1yGDIez6d
	RrGrKic2NDnoYqfByCLHfK/HX6bctxk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796520837;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VLkhTdflZc+3lMhNc9IqFr1JEnH4YTV4dkiMjL1LE4o=;
	b=oBqxD9jZnZ2s36+SqoUEtCdRxNBMSYWzkGi1GEDUulNZWk3y5H+qK76omXElHaRK+stMw7
	6nw95UNmFwY1FGsLJMoQFw7Jm2Nil8TtDt4qvTOhbxHbcpMozUpRUVki1GA3yny8n1yOBE
	D9/XEYeE4T23sTmzQpPs5TEd99FQPD8=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=zQUi4Su9;
	dmarc=none;
	spf=pass (imf02.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4004843221;
	Sun,  6 Dec 2026 01:33:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D38401F0092B;
	Sun,  6 Dec 2026 01:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796520836;
	bh=VLkhTdflZc+3lMhNc9IqFr1JEnH4YTV4dkiMjL1LE4o=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=zQUi4Su9OOCvxXy24M9DDb9i7ZtstyUZT6YqNmQHrc3D0Moyth2fSCn5lQMpZjH4k
	 ZoukMpWU0mAxK+VmE/BslYdwcwoLF42bj5rmOeXS8T4nvvLNt53E/z/oJ42yTDS1Tz
	 2Nhc2FimYqiPDyj3GoOVhJTDDZHnwvi+gobdvYdU=
Date: Sat, 5 Dec 2026 17:33:55 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Oscar Salvador <osalvador@suse.de>, Miaohe Lin <linmiaohe@huawei.com>,
 Mike Rapoport <rppt@kernel.org>, Muchun Song <muchun.song@linux.dev>, David
 Hildenbrand <david@kernel.org>, Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Joao Martins <joao.m.martins@oracle.com>, linux-mm@kvack.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v3] mm/memory-failure: fix races when handling free
 HugeTLB folios
Message-Id: <20261205173355.b23201f43437ce8a182a7d27@linux-foundation.org>
In-Reply-To: <20261205121205.83068-1-songmuchun@bytedance.com>
References: <20261205121205.83068-1-songmuchun@bytedance.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 22D3E80011
X-Stat-Signature: zgua6jp7hww9ria61pq48a94rrhe8t9d
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796520836-940785
X-HE-Meta: U2FsdGVkX18b8ALiLJZhKI1UvoChUg/1FnNvMtJALPxZytgLFouXMhwtufw44hS1Oh5VFUaFHKq79Ualz8XZo4p+uiypOoAcsR7iowU53UlAFHzRUqDZwsw//WrmkI0PljP3Oary0fu7FzQQ0hh8JGZpWjueRKJdnzXt+RnkkeTJLVOLHiMMijx3F9fJPO7r5JTZv6mzZQdrnDVMMprldhO8zyZ9gwayvReVi9V34h5ismIAP+z6jB+nXPD9m0rttwbFVELeav3O6/SBP3HDwSip88cIo30C5EnFM4weA8Alo95J40ETaWCVfE8RHiBfHefvMXLwEnplCPX/ElUcRUgdZzZ7l37IZ6fjvkL+IOv0Rvp7GFFEofbMG5WkjR+weB5o7Fkq+z5fNFTk3/F/spQIJ1MIyQlBFcOwDQzEOygyoKhQBExNoVtEkyHX8lnAD5IymSBbuoZd4He1oqPuZAX0F7YWf/CUozkjL5bkApI5lSAc+9rw3Gmzql2iDKjlgqq1YM0hAyIUYOxsCfz3s5rgvabpqPUR3Njr4bb52pkE2ucsymuntIxhh/TDNqU2rHADVyd9Bp6PC4VbwODcdPpf01pAewZmK/SDG8wSF5OsFIGLsj0Kly5XoLjkeMyMgPVsZMkAvMtuPnnhKsH0+i2cqqtr3xxz/gR00uRFXIxQO0KejE3j2loxX9Vitk5qqT3MC29d5ngkqDfaG9rMkeHuqKvHFW/d2PA/QsjJ6H608MpWxH8J0RjcQ2ITYCdCDS8Hzys7EIOSQKTaRIuZm+Mricy1eFGMF9lAruiF1TuH3ZBxAcnJtu/JowA4+Xo2DGXkt7sS2XQ4HAyCukKceE1n7OA1Db04949Qs2Zv8HVh8DcjX6IzzaSwEQIrRsFtJJU+jqCPVxD0/KkS9jq8JAfXGY09oIEOLbPPWDbY4jXmw26rIAq9bFob3kYCij0WMVF8mDfPmDM3CBMwBlw
 ShPN4YJS
 ZVXcZRTYlApDz+lLsIvuoaEImCZqtvL9WUuqVdrjTkqLQO7wR6LUm/LO/ewE7gtdmx9Q7xfkc5l9oxHJfQmqjZR306W9jigI4G0Il2U1nAXYBKNryWvteSM8yB9D3DSVNH8CsiXWg13StCqgO0nZ/e2z/E9IvFrI6tRGw3+UzkdBfm1ysgOtLe/psG1lFEP9WHm+2bmQM7wCXtoK2AXO6E+Vb7m1BAGZBwodfT12ASMqq0WfJB1tCkn7ygVPLL/EqtP9gQ9U4ur5n3SOadZY6YiM1vxpgRMokthATD3CX5TE9v66kx+fLMu4YxZLVsNvKLq6u5xVVCt7XQFW1GxNdt/0AdjtvgN+oWoElyAIM5V2ImMlI4C/4gmf1l3gQzc0qr4A34bzLKCYO42/675v4Y1Prz4bgzd0G80U9JGD3X87Ty9vy0Nqvzg811d7taoculxUqCdOffGjj0Fg5Z6EkpILddlUMky2HZTfAIsUkJxsIpkQNZosvO9BBanm6K+F4INEbVBsL3amnlLNEyx+cRFxAi+nAH5RVdCn1S+SASnDJL7n+6cHAILLXnEGFZWvPDWWI6ouXWDzN2rycpV3eTvXVpaZp0gQQgQibeiRqx9zgshSHLJK37jYOOre24BrUelN2aQbnAlu/cGKw+zfZN1mXCg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat,  5 Dec 2026 20:12:05 +0800 Muchun Song <songmuchun@bytedance.com> wrote:

> try_memory_failure_hugetlb() does not hold a folio reference when
> get_huge_page_for_hwpoison() returns MF_HUGETLB_FREED, but it still
> locks the folio and may clear its HugeTLB HWPoison state after dropping
> hugetlb_lock.
> 
> A concurrent pool shrink can dissolve and free the folio during this
> window. Locking it can race with the page allocator's free checks and
> cause a bad-page report and a leak, or modify a page that has already
> been freed or reused.
> 
> ...
>
> Perform free-folio filtering and HWPoison cleanup in the same
> hugetlb_lock critical section that identifies and marks the folio.
> This prevents concurrent dissolution and vmemmap restoration during
> cleanup.
> 
> Only lock in-use folios, whose lifetime is pinned by a reference.

I did A/B testing of this.

: A test paused memory-failure handling after it found a free HugeTLB
: folio.  Pool shrink then freed that folio to the buddy allocator.  On
: A, memory-failure handling resumed and locked the freed folio, despite
: its zero reference count.  On B, the same ordering occurred, but the
: patched code returned without locking the freed folio.  B's injection
: returned EBUSY, so the result confirms the lock safety fix, not
: successful page recovery.  Neither run showed reuse of the freed page.

Tested-by: Andrew Morton <akpm@linux-foundation.org>



I hit another issue while testing.  Please check the proposed fix:


From: Andrew Morton <akpm@linux-foundation.org>
Subject: mm/memory-failure: don't leave a filtered HugeTLB page poisoned
Date: Sat, 05 Dec 2026 14:50:00 -0800

When hwpoison_filter() rejects an error in a HugeTLB page,
memory_failure() returns -EOPNOTSUPP but leaves the page marked as
poisoned.

The filter rejects a page when a tester has used the hwpoison-inject
module's corrupt-filter-* debugfs files to limit a memory failure test to
one filesystem, one memcg or pages with certain flags, and the page is not
one of those.  Nothing else registers a filter, so only such tests are
affected.  Found by reading the code.

Depending on where the error was, the folio stays poisoned, or a tail page
still has PG_hwpoison set when the folio is later freed to the page
allocator.  free_pages_prepare() only refuses a PG_hwpoison page at order
0, so that page goes onto the free lists.  When it is later allocated, a
kernel with page checking enabled (CONFIG_DEBUG_VM, init_on_alloc,
init_on_free) quietly discards the allocated block and retries, so the
memory is lost.  Other kernels hand the page out with PG_hwpoison set.

A/B testing result: the same hwpoison filter rejected injections into
four distinct HugeTLB folios on A and B kernels.  On A, injections into
the head of both a free and a mapped folio left KPF_HWPOISON set.  On
B, the head flag was clear after those injections.  Tail injections did
not leave the head flag set on A, so the observed A failure concerns
the head cases.

Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism of raw error pages")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>

 mm/memory-failure.c |   36 ++++++++++++++++++++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

--- a/mm/memory-failure.c~mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned
+++ a/mm/memory-failure.c
@@ -2003,6 +2003,38 @@ static int hugetlb_update_hwpoison(struc
 	return ret;
 }
 
+/**
+ * hugetlb_undo_hwpoison - undo hugetlb_update_hwpoison() for a filtered error
+ * @folio: the hugetlb folio which hugetlb_update_hwpoison() marked
+ *
+ * hwpoison_filter() rejected the error for which hugetlb_update_hwpoison()
+ * returned 0.  @folio was not poisoned before that call, so all of the
+ * HWPoison state which it has now came from that call.  Remove it.
+ *
+ * folio_clear_hugetlb_hwpoison() must not be used for this.  It is for a
+ * folio which is being freed to the page allocator: it moves PG_hwpoison to
+ * the raw error pages, and it does nothing if the folio's vmemmap is
+ * optimized.  Here @folio stays a hugetlb folio.  Only its first four struct
+ * pages are written and those are never in the shared vmemmap tail page.
+ *
+ * The rejected error was not added to num_poisoned_pages, so it is not
+ * subtracted here.
+ *
+ * Context: The caller holds mf_mutex, and either a reference on @folio or
+ * hugetlb_lock.
+ */
+static void hugetlb_undo_hwpoison(struct folio *folio)
+{
+	struct raw_hwp_page *p, *next;
+	struct llist_node *head;
+
+	head = llist_del_all(raw_hwp_list_head(folio));
+	llist_for_each_entry_safe(p, next, head, node)
+		kfree(p);
+	folio_clear_hugetlb_raw_hwp_unreliable(folio);
+	folio_clear_hwpoison(folio);
+}
+
 static unsigned long folio_free_raw_hwp(struct folio *folio, bool move_flag)
 {
 	/*
@@ -2076,7 +2108,7 @@ static int get_huge_page_for_hwpoison(un
 	 * and reuse.
 	 */
 	if (ret == MF_HUGETLB_FREED && hwpoison_filter(page)) {
-		folio_clear_hugetlb_hwpoison(folio);
+		hugetlb_undo_hwpoison(folio);
 		ret = MF_HUGETLB_FILTERED;
 		goto out_unlock;
 	}
@@ -2164,7 +2196,7 @@ retry:
 	folio_lock(folio);
 
 	if (hwpoison_filter(p)) {
-		folio_clear_hugetlb_hwpoison(folio);
+		hugetlb_undo_hwpoison(folio);
 		if (migratable_cleared)
 			folio_set_hugetlb_migratable(folio);
 		folio_unlock(folio);
_


