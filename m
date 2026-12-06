Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9C54606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 03:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=rsl5O1IR
Received: by kanga.kvack.org (Postfix)
	id 1BF616B00EF; Sat,  5 Dec 2026 22:12:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 170306B05B1; Sat,  5 Dec 2026 22:12:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 087206B05B2; Sat,  5 Dec 2026 22:12:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C04EB6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 22:12:56 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 265394079B
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:12:56 +0000 (UTC)
X-FDA: 85512086352.24.D0BC9C1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 610E1A000C
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:12:54 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=rsl5O1IR;
	spf=pass (imf15.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796526774;
	b=lnC5vAY18prh5dIIYwD3LysSKWT2//ddKEt/c+yAHhAtkcN5Q5G2mFRAEutsucSh6yptSB
	mErfI8+G64kiBlJJwKELenu1Uacs6w7BCh5T3R8EalGJTk/QC2klVWnuyYkfiDsQLavKrb
	eS8YXYW6DjzVMKsHFqBJU1R6J/lrSes=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796526774;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K+ijP5UvnJ2URJxdknv+uMbAqHTSeLTexWYkAeBR3hM=;
	b=FaNZWK5NRQy/dxmWLxE97BItsr8xbZVAunD1T8taHrCeAGZqgSbiKU9u6UW//+51XZG66s
	aOGk76egsaVgDe1Ba7iF64LP/SAXbgPvUnAnUu2AbP+eJVqkXV0cbkE/dX5BDF2e4jYfB7
	cq2qIUNabyae8RaETnSWlGDoVGn2Rh4=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=rsl5O1IR;
	spf=pass (imf15.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 81C63611A0;
	Sun,  6 Dec 2026 03:12:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E88A01F0093B;
	Sun,  6 Dec 2026 03:12:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796526773;
	bh=K+ijP5UvnJ2URJxdknv+uMbAqHTSeLTexWYkAeBR3hM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=rsl5O1IRTx4nRl5lHSO8Ch+GGB5BG1DBfvwmvAjwE9oXZYUltwNHeknmcr/hEFS2q
	 CSD85ISoLTDpshMr+GE0c0QW8eSqCpKIgrBCF2zxMTcft5IVoxnE8ZYgRVGAmHdAfG
	 8mUuDp0pLUz5FxfIdc0ybaXeLC8XO1vGUdC/qDlo=
Date: Sat, 5 Dec 2026 19:12:52 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Muchun Song <muchun.song@linux.dev>
Cc: Muchun Song <songmuchun@bytedance.com>, Oscar Salvador
 <osalvador@suse.de>, Miaohe Lin <linmiaohe@huawei.com>, Mike Rapoport
 <rppt@kernel.org>, David Hildenbrand <david@kernel.org>, Naoya Horiguchi
 <nao.horiguchi@gmail.com>, Joao Martins <joao.m.martins@oracle.com>,
 linux-mm@kvack.org, stable@vger.kernel.org
Subject: Re: [PATCH v3] mm/memory-failure: fix races when handling free
 HugeTLB folios
Message-Id: <20261205191252.7d9d0b3b2d15b00cef8aefe0@linux-foundation.org>
In-Reply-To: <E5A4AC14-C85D-4FF6-8C1B-878AF16F5E16@linux.dev>
References: <20261205121205.83068-1-songmuchun@bytedance.com>
	<20261205173355.b23201f43437ce8a182a7d27@linux-foundation.org>
	<E5A4AC14-C85D-4FF6-8C1B-878AF16F5E16@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: u9kp1hctx6b9d4daybwx6xhdgwsdbjof
X-Rspam-User:
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 610E1A000C
X-Rspamd-Server: rspam01
X-HE-Tag: 1796526774-850288
X-HE-Meta: U2FsdGVkX1+x28SjEZSVkgSDVylOd+C2RQfjLNrmT3gqkSQgX2YVRKXDYdU/NrKpbu52hFiwaSYyEM8HmkXbLYMt/Nc1TPn/SD/HJfWsdu9nN2kHYqsr4iRQjnE7lwejwS4OPP1d2Nxzde0sv2hmGLFhqUn8S8tMc0C4joifM8FM9eK6Hh/4nMY2AXJAVPSyFAnAJmsZ03U/cLcz9adBFYmFP2KgEfsQj0fYGghx0CFYe2ExD1clkxltSqV7LydNlFHyfNXPRHl8oUv4unlMaXUtqKkPwi4Mx+JmVrnXHGqyOXVpySjl4mV3XQXWa4J3ltlmcpjl9ccGEi6JS9+wTpRLFu0cBpBS8VoLd8/nD66wVEbWTunRk7f42LEtww4G2aUopCl6khkHIZn/mMU7rFAkG0jy6Us0X26YfVmtc0FBWw40nK91bpHIzfKpDQ0M2nxNyre+Iqu6NgDOCYGAXr4h4Vt6wLFNwN1Hb3V52lggavhRrg2FcepVt5BtHPs2e8yahWdDqxJO+Geh/z262RWQmRT+TolZEdrADcqko0gwfWXJIQlnbLNovteRb59uYLycN2dK244WemQzvFwqQr76xtFK+9pUJfEZRVFmhrEejtpnsMJc6HmuVoJUBb9keqsqn91dlnuoBxzNTeaDklafoLJhwTaNvrHQl/1nA1XhzBnWo5OG31Il50qc3iG4mH7sEIYYnLJMXEPgL5E3NuUa5f4l4GkG3NWaIlJnxoUKMLBlIbq0orl3cpAxj8lGIEyUVz8XxYK98ffSW1+HzIsH7fxAkn33DHHka/XbYHk7Bvp1OeFClw951B/ARoFwcvxNjBv0ogyAhvAGSTZPaG3giuRBb7KWT1mgUfc8PfYyhfjt46u3kHhiIiASxZBL+ScGZ6mOGu7iY6WA/AtDt/WzFfbbPGaKVBJWlKFzo7kwQd8tRmiUrHcKiJ/0G9ikg5t9V+1Ijqe5eeLn7KB
 eezN5ldh
 69g9KAHTTkB1KUZu4VVaLL3oxzlhFcAada3s3p2/FZjyddbH0WY2NPkAl0ZnvRWBovON5OQaVT/yTBaQ7eA2j+w5DcObAWnj6EanQp7cEgoZy7/MiIOyfAwXdwMtD7ZC/3lNt0j8mD4GqUX50v5bm3ljvvC4rK7k2zI1bCjkEJE834CiazbNqKnClVBR1gJOKEBg2sPp6lsn8SUyuTuepkee9myOurQaJl+oEzGiPRkaPTvWKhQc+rc2vDdabrW000g9DvoAYjndcUdlQmcxvSSgG0YZai3IFWRq6U6nuhvWzTkWy+t+t6ZvrHtJPwaAOgLCdfGIMoZ7o9hbeVsjeScuDtUCOIevn79pMa9qjGD5zlm4skESXv+JgPiUyn0jPhs2ezJIsDINsrhUyFUS5zS6d7wElK9LF6VDvNx+yNXGl2P6ybEAO+/LVuoV1TdF4NBJR/sFR6sfgvIhDtizqE7Faa2WP/NRf+CM13l1DI5cUvak9VvQCZK9b6XBmVeTzPxsnyt+sPlZv4GflUTkuC/R1Is3vrDizqaOTig08dTgh/mnSWJ7grZcewr5KtRBH0LY+TkYIlcSxrCCVbY/7+yui5EKBeGcMLvI7fj9f4+cnvBF3TJohCkAeE8pb2vAUnR6T
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 6 Dec 2026 10:26:05 +0800 Muchun Song <muchun.song@linux.dev> wrote:

> 
> 
> LGTM. But some nits bellow.
> 
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

> 
> I think these comments were generated by AI, so they're not very concise. I feel
> we should rewrite them.
> 
> This information is suitable for commit message, but it seems a bit too clunky
> to put directly in the code.

ok.

> > + * Context: The caller holds mf_mutex, and either a reference on @folio or
> > + * hugetlb_lock.
> 
> We usually use lock-assert. We only use comments when the code can't express it.

yup.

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

The filter paths undo hugetlb_update_hwpoison() with
folio_clear_hugetlb_hwpoison().  That function is for a folio which is
being freed to the page allocator: it moves PG_hwpoison to the raw error
pages, and it does nothing if the folio's vmemmap is optimized or
HPG_raw_hwp_unreliable is set.  Add hugetlb_undo_hwpoison(), which removes
what hugetlb_update_hwpoison() added, and use it at both places.

A/B testing result: the same hwpoison filter rejected injections into four
distinct HugeTLB folios on adjacent A and B kernels.  On A, injections
into the head of both a free and a mapped folio left KPF_HWPOISON set.  On
B, the head flag was clear after those injections.  Tail injections did
not leave the head flag set on A, so the observed A failure concerns the
head cases.

Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism of raw error pages")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: David Hildenbrand <david@kernel.org>

 mm/memory-failure.c |   23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

--- a/mm/memory-failure.c~mm-memory-failure-dont-leave-a-filtered-hugetlb-page-poisoned
+++ a/mm/memory-failure.c
@@ -2003,6 +2003,25 @@ static int hugetlb_update_hwpoison(struc
 	return ret;
 }
 
+/*
+ * hwpoison_filter() rejected the error which hugetlb_update_hwpoison() just
+ * recorded.  The folio was not poisoned before that, so clear all of its
+ * HWPoison state.  The error was not counted in num_poisoned_pages.
+ */
+static void hugetlb_undo_hwpoison(struct folio *folio)
+{
+	struct raw_hwp_page *p, *next;
+	struct llist_node *head;
+
+	lockdep_assert_held(&mf_mutex);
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
@@ -2076,7 +2095,7 @@ static int get_huge_page_for_hwpoison(un
 	 * and reuse.
 	 */
 	if (ret == MF_HUGETLB_FREED && hwpoison_filter(page)) {
-		folio_clear_hugetlb_hwpoison(folio);
+		hugetlb_undo_hwpoison(folio);
 		ret = MF_HUGETLB_FILTERED;
 		goto out_unlock;
 	}
@@ -2164,7 +2183,7 @@ retry:
 	folio_lock(folio);
 
 	if (hwpoison_filter(p)) {
-		folio_clear_hugetlb_hwpoison(folio);
+		hugetlb_undo_hwpoison(folio);
 		if (migratable_cleared)
 			folio_set_hugetlb_migratable(folio);
 		folio_unlock(folio);
_


