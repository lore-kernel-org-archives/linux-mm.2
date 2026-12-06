Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B9B7606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 02:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fbO/g7tx
Received: by kanga.kvack.org (Postfix)
	id 1C9A96B05B5; Sat,  5 Dec 2026 21:26:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 17AC96B05B6; Sat,  5 Dec 2026 21:26:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 090346B05B7; Sat,  5 Dec 2026 21:26:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 976A86B05B5
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 21:26:28 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 9E52C160758
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:26:26 +0000 (UTC)
X-FDA: 85511969172.26.C44659F
Received: from mta0.migadu.com (out-20.mta0.migadu.com [91.218.175.20])
	by imf04.hostedemail.com (Postfix) with ESMTP id 6BFF640002
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 02:26:24 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="fbO/g7tx";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.20 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796523984;
	b=AfW4BfcqP1Ca6bCickoJBMXGBeYl4f+oZrPvn7b/oobhSKM4BtKGMWcbne+bJsqLF7OpsI
	WgRMDZghJYAN00oaC+i0F7qTw6+F9qzBxk6RHuCiPteEaZpIhOur/vCvtnqHBn1XUlZtNF
	8af74dWftciylTk31hq1Ru+InrH3WxE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796523984;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iMz1Oa4ntTfX61+F479jiTR7vC4nkyCGGn60qRfta3M=;
	b=5qXPqhItdAKx6R5yUbSMEydhl3KhKc4SodaUePDYMnRbf74bvwthpiCftelIczB5uDTa5J
	ZkUBby7u01HXEvIBSyy7BYR9zoU7bBFDKBH5JEFfpcVaCYjkn3GBjR2chWqpuhqlnqvqPe
	6/M1hJW3jrZ1hZzAVibML1IOexD4EnI=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="fbO/g7tx";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.20 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=AmLhGLm4DaWVnnu4lImx/4akIwLkrwpNNReGlINdlxs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796523982; v=1; x=1797128782;
 b=fbO/g7txxXBk+w+6/o/NQdj19k4+lA1WFXpW6KScR5NOz8Yvt/3SRzCMcAeI3IgJEqE+zFSo
 Oa+KMxrgBPLcuRWDL0RGoeKVi/cC57qc0NL2Jeg2aO/rUp/fZJYl/a7HqcTblzdUynPBWDBdZPY
 orBOG00+quwJ5T4bzxy30UaY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id faa71b1fc85788c5;
	Sun, 06 Dec 2026 02:26:22 +0000
X-Mizu-Trace-ID: faa71b1fc85788c5
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3] mm/memory-failure: fix races when handling free
 HugeTLB folios
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261205173355.b23201f43437ce8a182a7d27@linux-foundation.org>
Date: Sun, 6 Dec 2026 10:26:05 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Oscar Salvador <osalvador@suse.de>,
 Miaohe Lin <linmiaohe@huawei.com>,
 Mike Rapoport <rppt@kernel.org>,
 David Hildenbrand <david@kernel.org>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 Joao Martins <joao.m.martins@oracle.com>,
 linux-mm@kvack.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <E5A4AC14-C85D-4FF6-8C1B-878AF16F5E16@linux.dev>
References: <20261205121205.83068-1-songmuchun@bytedance.com>
 <20261205173355.b23201f43437ce8a182a7d27@linux-foundation.org>
To: Andrew Morton <akpm@linux-foundation.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 17btn8phzw5b6ywiifagsrwqiw8rk7ym
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6BFF640002
X-HE-Tag: 1796523984-42564
X-HE-Meta: U2FsdGVkX19jjRCs1nSZu6Nk8WMS7khDFl5t0yrJfQN6o5IXqoKVjqG6qLM2SMXw87a8Yxe6yAyG9W8hzgaKt1gRAlfMBtm5iAi3YlYZyZL/sRh0YNGrYPCN+K2KpVx1HNsjRyXItmQ3R46B77e6hRnFYa2R45+6/u+MHhigfW6HMi9ZcR9QJNCsqUvpPmLjnxpyd4Mqd4SMuEuX95iASTGncKPgMxjSbpCTiEr7ZCfhRQE78D5FZSEEnK9Cs/vR7JhEV3269XUQBFeKgUDyaovq8H+8z0iWQ/gAedW5f4pyql00B8aP7a9Qa2FeBpIznaIa+Zwb5XlrbAJ8TVWbmlS+wmCeW44d8NcCUHuZMd+yF70KGgmR7LocBKusCoPzjujthMnB654k0vx1qvngmNFpcwRe4kAZ94vbtlhiYACaGjPtkP/x2TZpr92r4CuoeQ+E3oP9dLCSJK8jaEYM7BpqTowr6P4mK0yewc7G3pRjQLVnOlKCRPxv3+i6p6/+AZZQJxBthoMXLHl8NtEqIw+zGJyAvrEwc+ZuCyptB1bs/dG67U/muinzEHUxTa/PaS051HSytb+jNgzyk2e6nooBR0mAEWGQQyZAVTc8wFqOZJtxsYXbXHL7Ak9RlfU1FyeFudvCfOgHXWxMa/b62nCFJ9FFV0WHJb3ch/jDJOs1lBqVSQJdl7Oe911LLveaGJZp700B49o4/1KPMIwo/sOKY9koblFDuyebGYJKw0unFEbqu8mgChPTgQW/LAY7Y/0fNtK9NhW0prOHjwDtdOG1b1I8+lXS1L5rpPcgjkkJB8P7GT5Hie6qoXrYAdNQJo1AuGBtLh/fAdOZsLAni/WPODuGzXFs4DE89Q1yLvarop1HTKVk9RWIl2vFs+hChghLDwpNG2wDU060jzRfLXfKThk9FC7E8oo782jeJ2EEQR7umImrmkg3k53S6yODPLn2djMPxCoZVVe0PZi
 aWeDei2L
 QxWvCn4ENm6Fws1smz5quKvLhd0Ltsrw/bRlRVryMVV9d+aKzemUiJ2Hdm4rzWLVoDDjnQGX2JqQWM4O0Tx0YyDfQJXgzvtUu7jAowOq/oLP7e37pJpw9G8S1DORqlZwGcnroM251dzD9Ut/qoqi9E4tyJ8+QMrBsmZlMelCslA4ni+ion9X7BBtHjXKjdSGy48SkJ0K0q5PgNgAMQm1Hi3JVEUvbKojoFW6+KjZIOttiqAkfEkFuUsO31kr9f1y1yDrSUpPMX0CMog1oCLm6J5VlD/BZSb3ffhamE2UDsIExdfcRlcDezCZOr/ZRpYF+cVvZQAv2+9fwmVCV0TAu5QywyB+kvN3xymicBi6El+L9kV3Dn+zjFqKkR4yfuwO/wRjmMUzPx6E6o6wmkMVh7niiq6s0oCZAG5HRoOvx0sYzIsmJgxEVuxdnnRHe5KIOl2GUWGMrxgdMa4uQfQzLVOS/Vl0mQtpPyl++z2q/YJx3Ea27Loq4htqc36R4RSvZysBU+KO8puXjVc1K6cElNfyfuQCUKbUkBijr63KME9jb4Heabs1ijhZ1QpcXLNcQc7srrYkIby0MBXgdYwn0MTV3KDPHoyQA3j+eSCmJ5cO3DezF20bI4QqurLWHnsKTnhX9qjxC1RRd18RqSPj9eXDF6ZcHCh5TPeSB+Ju8r3NswtYXIDzG+jCAfwrIuUNrQ7bQX77CTi9hAx0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 6, 2026, at 09:33, Andrew Morton <akpm@linux-foundation.org> =
wrote:
>=20
> On Sat,  5 Dec 2026 20:12:05 +0800 Muchun Song =
<songmuchun@bytedance.com> wrote:
>=20
>> try_memory_failure_hugetlb() does not hold a folio reference when
>> get_huge_page_for_hwpoison() returns MF_HUGETLB_FREED, but it still
>> locks the folio and may clear its HugeTLB HWPoison state after =
dropping
>> hugetlb_lock.
>>=20
>> A concurrent pool shrink can dissolve and free the folio during this
>> window. Locking it can race with the page allocator's free checks and
>> cause a bad-page report and a leak, or modify a page that has already
>> been freed or reused.
>>=20
>> ...
>>=20
>> Perform free-folio filtering and HWPoison cleanup in the same
>> hugetlb_lock critical section that identifies and marks the folio.
>> This prevents concurrent dissolution and vmemmap restoration during
>> cleanup.
>>=20
>> Only lock in-use folios, whose lifetime is pinned by a reference.
>=20
> I did A/B testing of this.
>=20
> : A test paused memory-failure handling after it found a free HugeTLB
> : folio.  Pool shrink then freed that folio to the buddy allocator.  =
On
> : A, memory-failure handling resumed and locked the freed folio, =
despite
> : its zero reference count.  On B, the same ordering occurred, but the
> : patched code returned without locking the freed folio.  B's =
injection
> : returned EBUSY, so the result confirms the lock safety fix, not
> : successful page recovery.  Neither run showed reuse of the freed =
page.
>=20
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
>=20

Thanks for your testing.

>=20
>=20
> I hit another issue while testing.  Please check the proposed fix:
>=20
>=20
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: mm/memory-failure: don't leave a filtered HugeTLB page =
poisoned
> Date: Sat, 05 Dec 2026 14:50:00 -0800
>=20
> When hwpoison_filter() rejects an error in a HugeTLB page,
> memory_failure() returns -EOPNOTSUPP but leaves the page marked as
> poisoned.
>=20
> The filter rejects a page when a tester has used the hwpoison-inject
> module's corrupt-filter-* debugfs files to limit a memory failure test =
to
> one filesystem, one memcg or pages with certain flags, and the page is =
not
> one of those.  Nothing else registers a filter, so only such tests are
> affected.  Found by reading the code.
>=20
> Depending on where the error was, the folio stays poisoned, or a tail =
page
> still has PG_hwpoison set when the folio is later freed to the page
> allocator.  free_pages_prepare() only refuses a PG_hwpoison page at =
order
> 0, so that page goes onto the free lists.  When it is later allocated, =
a
> kernel with page checking enabled (CONFIG_DEBUG_VM, init_on_alloc,
> init_on_free) quietly discards the allocated block and retries, so the
> memory is lost.  Other kernels hand the page out with PG_hwpoison set.
>=20
> A/B testing result: the same hwpoison filter rejected injections into
> four distinct HugeTLB folios on A and B kernels.  On A, injections =
into
> the head of both a free and a mapped folio left KPF_HWPOISON set.  On
> B, the head flag was clear after those injections.  Tail injections =
did
> not leave the head flag set on A, so the observed A failure concerns
> the head cases.
>=20
> Fixes: 161df60e9e89 ("mm, hwpoison, hugetlb: support saving mechanism =
of raw error pages")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

LGTM. But some nits bellow.

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

> Cc: Miaohe Lin <linmiaohe@huawei.com>
> Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Oscar Salvador <osalvador@suse.de>
> Cc: David Hildenbrand <david@kernel.org>
>=20
> mm/memory-failure.c |   36 ++++++++++++++++++++++++++++++++++--
> 1 file changed, 34 insertions(+), 2 deletions(-)
>=20
> --- =
a/mm/memory-failure.c~mm-memory-failure-dont-leave-a-filtered-hugetlb-page=
-poisoned
> +++ a/mm/memory-failure.c
> @@ -2003,6 +2003,38 @@ static int hugetlb_update_hwpoison(struc
> 	return ret;
> }
>=20
> +/**
> + * hugetlb_undo_hwpoison - undo hugetlb_update_hwpoison() for a =
filtered error
> + * @folio: the hugetlb folio which hugetlb_update_hwpoison() marked
> + *
> + * hwpoison_filter() rejected the error for which =
hugetlb_update_hwpoison()
> + * returned 0.  @folio was not poisoned before that call, so all of =
the
> + * HWPoison state which it has now came from that call.  Remove it.
> + *
> + * folio_clear_hugetlb_hwpoison() must not be used for this.  It is =
for a
> + * folio which is being freed to the page allocator: it moves =
PG_hwpoison to
> + * the raw error pages, and it does nothing if the folio's vmemmap is

I think these comments were generated by AI, so they're not very =
concise. I feel
we should rewrite them.

This information is suitable for commit message, but it seems a bit too =
clunky
to put directly in the code.

> + * optimized.  Here @folio stays a hugetlb folio.  Only its first =
four struct

The number "four" here is hardcoded, which isn't ideal. We probably =
don't need to
mention HVO details, since this function doesn't actually manipulate any =
related
data structures.

> + * pages are written and those are never in the shared vmemmap tail =
page.
> + *
> + * The rejected error was not added to num_poisoned_pages, so it is =
not
> + * subtracted here.
> + *
> + * Context: The caller holds mf_mutex, and either a reference on =
@folio or
> + * hugetlb_lock.

We usually use lock-assert. We only use comments when the code can't =
express it.

> + */
> +static void hugetlb_undo_hwpoison(struct folio *folio)
> +{
> + 	struct raw_hwp_page *p, *next;
> + 	struct llist_node *head;
> +
> + 	head =3D llist_del_all(raw_hwp_list_head(folio));
> + 	llist_for_each_entry_safe(p, next, head, node)
> + 		kfree(p);
> + 	folio_clear_hugetlb_raw_hwp_unreliable(folio);
> + 	folio_clear_hwpoison(folio);
> +}
> +
> static unsigned long folio_free_raw_hwp(struct folio *folio, bool =
move_flag)
> {
> 	/*
> @@ -2076,7 +2108,7 @@ static int get_huge_page_for_hwpoison(un
> 	 * and reuse.
> 	 */
> 	if (ret =3D=3D MF_HUGETLB_FREED && hwpoison_filter(page)) {
> - 		folio_clear_hugetlb_hwpoison(folio);
> + 		hugetlb_undo_hwpoison(folio);
> 		ret =3D MF_HUGETLB_FILTERED;
> 		goto out_unlock;
> 	}
> @@ -2164,7 +2196,7 @@ retry:
> 	folio_lock(folio);
>=20
> 	if (hwpoison_filter(p)) {
> - 		folio_clear_hugetlb_hwpoison(folio);
> +		hugetlb_undo_hwpoison(folio);
> 		if (migratable_cleared)
> 			folio_set_hugetlb_migratable(folio);
> 		folio_unlock(folio);
> _



