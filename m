Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99964606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivamB7/m
Received: by kanga.kvack.org (Postfix)
	id B6CB26B05CC; Fri, 11 Dec 2026 10:50:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B1D106B05CD; Fri, 11 Dec 2026 10:50:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A0C516B05CE; Fri, 11 Dec 2026 10:50:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 77C236B05CC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:50:31 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 061A440A8F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:50:31 +0000 (UTC)
X-FDA: 85532139462.13.355AD29
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 3F73C4000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:50:29 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ivamB7/m";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797004229;
	b=8eW7XZBfT0xqIPFYQysuvLRIH4cLIK6fCrSJJIaSS9kIAPka3GLJv+G59uIa9oHe59BfEl
	NOpcCNedjn0WErIeQJwlAinLvEDh3C3b8GCKRCSg2i57gGw4Fu4JQKumKkw/l75x2Icccf
	Y3Ui/v4JxG7gMSIgpqDBlhx8UsPbplw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797004229;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=grRP2XoxkJzMAyME1OF21AUUsKsXFPbKt/1UU7mzwaQ=;
	b=fKHDaWw/tiWzdMqf/VUiJb6U0MM1K82C7ZU+dXRD5O8R21pA7MMSsLMZCYKbE8BHi0vYT1
	rwa9lZNfG8M6T2MZr+ICYjlDbptL7VazkU+y4UKKHnvNYRuU1yMsa9CpQKkzXilAv5v4t2
	SDsV+nYWfOjBfYGexojBSl9pBpwkrc0=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="ivamB7/m";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6F88D41712;
	Fri, 11 Dec 2026 15:50:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81291F01567;
	Fri, 11 Dec 2026 15:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004228;
	bh=grRP2XoxkJzMAyME1OF21AUUsKsXFPbKt/1UU7mzwaQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ivamB7/mVqTVco1mYVxkcWnMxwEjHohFN91ZsZnpns+QHQ9JNziTTu7y24wVqj85H
	 sk+vt1XyCgYMDsExSt4w/melrM5jsAje0VVgFH5j6jBwCU8wwSH7vfKl0sW03B3C9w
	 yzAs234kwxhliDIAgO6RutVW01nOTAQxbpQQNv5jMA0a3xiDABRVJaylbMmniIc2l4
	 1kveYm7DHhsW/u8pgK9XPSUZDvyKlevC06H0vF51vs1wbHJFnE59nk6hdH/bQBWlXQ
	 1+g13PAXhJyz4AEBYxX4BON8O/dGoe5N4BhQ6DxI24yrJAEXdPrJQAYDGSM2asiqco
	 CsL5gKzyXXHmA==
Message-ID: <sashiko-outbox-263874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 43/65] mm: fail private placement on exhaustion
 instead of OOM killing
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "Yury
 Norov" <yury.norov@gmail.com>, "Rasmus Villemoes" <linux@rasmusvillemoes.dk>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Oscar
 Salvador" <osalvador@suse.de>, "Johannes Weiner" <hannes@cmpxchg.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, "Johan Hovold" <johan@kernel.org>, "Joshua
 Hahn" <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Ying
 Huang" <ying.huang@linux.alibaba.com>, "Matthew Brost" <matthew.brost@intel.com>, "Byungchul
 Park" <byungchul@sk.com>, "Alistair Popple" <apopple@nvidia.com>, "SJ Park" <sj@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Kees
 Cook" <kees@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "David Rientjes" <rientjes@google.com>, "Len
 Brown" <lenb@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Xu Xin" <xu.xin@linux.dev>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Lorenzo Stoakes" <ljs@kernel.org>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Chris Li" <chrisl@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>, "Nhat Pham" <nphamcs@gmail.com>, "Youngjun
 Park" <youngjun.park@lge.com>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNs?=
 =?utf-8?b?ZSk=?= <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Waiman
 Long" <longman@redhat.com>, "Ridong Chen" <ridong.chen@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Dave
 Chinner" <david@fromorbit.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Dan Williams" <djbw@kernel.org>, "Vishal
 Verma" <vishal.l.verma@intel.com>, "Dave Jiang" <dave.jiang@intel.com>, "Alison
 Schofield" <alison.schofield@intel.com>, "Shuah Khan" <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, damon@lists.linux.dev, nvdimm@lists.linux.dev
In-Reply-To: <20261211-private-numa-nodes-v7-43-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-43-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 15:50:24 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: e4opbo3whxikcu5noh6p1aymi8whncr9
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3F73C4000F
X-HE-Tag: 1797004229-752121
X-HE-Meta: U2FsdGVkX1+91O+1z5TXDXp1qzZSsFyc0sDIpkuYYxEcY5MnljtqRMtQpbyMt6YlA/cwfr73Zpxg2U4Ve8UVoKcU/VyvxE8bKOgJIwZ9K9xOAbEktpt41P3RcFTjWWWL2ZYfs+CAOuT+20yFDCaSpEuB0YbavNH93gJdLNeZnvus6M6dFuO8i2dhsYe/DfKSIDZqc+/TWe0wB76RW17igbehmbSVHw5jNPgESMwVDykSzIMA4egG06ar6o3Pt6TFZiYnpkhWFvY6/WuYL1L2n0uvWnsv87emV4FAHbZMS9jRWYsyGrVn6BLTqtl3T54fcwfGbZhg+UgwLA80GkXgdt5Q/XfHiET7G5uQB2njMLUAWjqRTSwkAXI2GExrz+BorxUFZse0dFDLfwetBD5f8fP66pOyETm4Nohj8Rkc0d0FNnMTrOpyJMqS5QhK1ldqCxhlJb7cVQkOJXfRagS3mjTUCKI9A0Ke3dsv8TDbWST/xtQXYh4yFJiB+Ctn4a4NqU9JEHNyU/+Kv5xqDGdAM1IHhvWkKjOBAv/AHgYtzGFBDm62lQ4vem3eOg1LQJoFSJBttRl9FpOrx28+IOCofRvCg62P8eanm5OLngN7FsTdwIYbnbSvVzkiyEisPVAmvMDovarG1No1yzjMp0bT3DnCvYmGIFIMFRC/yO0uY1VDgt63orzhmLn1rf92UCmg3PAznSkRuorPfSloAsuUc1+j+j5khGDe0KUmPgFdUCQFddgUWTJQU1MYquyDpD/8EN7wH3bAk91nuCBrCkEbyo62XfmhYCdZurpQS7ht0VgIpsciDhTdwaimVxVXaUZ9H3S8kDh3gZq7UsGVvaX+sT+2++8VUp/p5wzYsFH1cLbKKtlp/3534S90KSX8H3w+QPBy1Z2wV6swpaWhBWqRfOPU/5y5HXN2z4u5FojoanPpcHNICyYZCHEbcj+YRkEdYOhp5l/ilOOO0GlIXs+
 BwQpzjcr
 X6jeneq8YSisDPkS5XhsWuHjBGS3w6JpxeB9RLIGutEoBM0igRLLpGIV2NxmdCyuPBGiXoPBKwSn/FWJ2Vt/5nn+8fhf8zbq5Y6gWWxrlWsEfsWdr1wVK/pyQ/OZdfOybK0TH/QbvzttT+KrogmuGuas4g8sBgTfDVNdA9VvN3tCbIihVOd6DMNvc/e53gVXYbqpWFtFGY2nYtyXoL+Bk6Kz+fPBfLR0v91Qw2wKZ72wmWQzKRAGzrBC49H3/zTTTSSwgpa9LUohvcu5NwaT2DC7tVxV2hgNqO3BNYaLSOlGvJvCnvsAYwdtNOM1mBnlRDgydtEx/I4EOVGehiNlhE6QqZ5a7jFMiRUIJLWjpD3ZZ2P4DW2eBwvVCKWeTF0hPCl9zh2IvEbZJAJYJY+ueul0CIxa7NC/NJ4+QHXxiNoRI9wVCD3zAGt1zet/bsS3f/1VPzE5Exv0PyOglGtmNWnClzFjzfFQcPLxcwlQGAypsPkSfkK7ImcCbB9gPPwyvHl1AiOLnDdLEarBLwskrA+cWxlYzI56AY3Oi3jPq0OUlSN97AAe3D8qHm4+oH0+9i7pmpDjYwAG8XEaJeqAdtvVTeRiPa1+WQUgHr14JA8IuLG7E/G6b93iJY2cH0k1+AR6oTxSBl8OjbbcginpHIpu2Nl9yXG9eRi579v35fGeHvLCMhV08B7tNhcO1b4J4Qlyd6lZfwKWsih3zyvqSVxtuemLg4c7pF5StLzB9Yma8uSEZUeHAQH+ZdXmy69gUiwOLvvXPjkLqids7PD4+bB70CjfKBF+Z58mzOoZC+Rhu2N5WWDJM3TtwOkn97dunEUSf53++sYTchTc+BDUDd02LIOoPdTv+fshibPVD923b/8Gt+p9a+7HfP8jbrrQLWXO9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: stale private_alloc_failed misclassifies filemap/memcg
  OOM as SIGBUS
- [Medium] mm: __alloc_pages_may_oom() takes oom_lock before private
  zonelist check
--

commit 453eb3ba7d181a777f49bd07ef54c8392f3a3506
Author: Gregory Price (Meta) <gourry@gourry.net>

mm: fail private placement on exhaustion instead of OOM killing

This commit skips the global OOM killer for ALLOC_ZONELIST_PRIVATE
allocations and records failed order-0 private allocations on the current
task so handle_mm_fault() can convert VM_FAULT_OOM to VM_FAULT_SIGBUS for
user faults.

[ ... ]

> diff --git a/mm/memory.c b/mm/memory.c
> index 124b816b066c6..17f41078b6523 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c

[ ... ]

> @@ -7038,6 +7040,8 @@ vm_fault_t handle_mm_fault(struct vm_area_struct *v=
ma, unsigned long address,
> =20
>  	if (flags & FAULT_FLAG_USER) {
>  		mem_cgroup_exit_user_fault();
> +		if (unlikely(ret & VM_FAULT_OOM) && private_alloc_failed())
> +			ret =3D (ret & ~VM_FAULT_OOM) | VM_FAULT_SIGBUS;
>  		/*
>  		 * The task may have entered a memcg OOM situation but
>  		 * if the allocation error was handled gracefully (no

[Severity: Medium]
Can a stale private_alloc_failed flag from speculative readahead turn an
unrelated common-memory or memcg VM_FAULT_OOM into VM_FAULT_SIGBUS?

__alloc_pages_slowpath() sets private_alloc_failed on any failed order-0
ALLOC_ZONELIST_PRIVATE request, including __GFP_NORETRY readahead.
swap_cache_read_folio_sync() clears it before reading the target swap
entry, but filemap_fault() does not after mmap readahead.

On a retried file-backed fault (FAULT_FLAG_TRIED), failed neighbor
readahead on a private node leaves private_alloc_failed set for the rest
of handle_mm_fault().  If a later non-private step like mem_cgroup_charge()
or pte_alloc() returns VM_FAULT_OOM, the task gets a spurious SIGBUS.

Because this check does not test !task_in_memcg_oom(current), clearing
VM_FAULT_OOM also triggers mem_cgroup_oom_synchronize(false) and silently
aborts cgroup v1 memcg OOM handling.

Skipping set_private_alloc_failed() on __GFP_NORETRY failures (or clearing
it after filemap readahead) and guarding this check with
!task_in_memcg_oom(current) would prevent the misattribution.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 49fef3a6acfe9..927059cdcffc0 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -4147,6 +4147,10 @@ __alloc_pages_may_oom(gfp_t gfp_mask, unsigned int=
 order,
>  	 * failures more gracefully we should just bail out here.
>  	 */
> =20
> +	/* Exhausting a private pool is not a system OOM. */
> +	if (unlikely(ac->alloc_flags & ALLOC_ZONELIST_PRIVATE))
> +		goto out;
> +
>  	/* Exhausted what can be done so it's blame time */
>  	if (out_of_memory(&oc) ||
>  	    WARN_ON_ONCE_GFP(gfp_mask & __GFP_NOFAIL, gfp_mask)) {

[Severity: Medium]
Should the ALLOC_ZONELIST_PRIVATE check happen before taking oom_lock in
__alloc_pages_may_oom()?

As placed, failing private allocations contend on the global oom_lock and
retry get_page_from_freelist() at ALLOC_WMARK_HIGH, even though
__alloc_pages_slowpath() already tried ALLOC_WMARK_MIN and private pools
never invoke the global OOM killer.

When concurrent private faults or an unrelated OOM hold oom_lock, a failing
private allocation loses mutex_trylock(&oom_lock), sets
*did_some_progress =3D 1, and sleeps a jiffy.  __alloc_pages_slowpath() then
resets no_progress_loops and restarts up to MAX_RECLAIM_RETRIES passes.

Holding oom_lock across get_page_from_freelist() can also delay real OOM
callers.  Checking ALLOC_ZONELIST_PRIVATE before mutex_trylock(&oom_lock)
(or skipping __alloc_pages_may_oom() in __alloc_pages_slowpath()) avoids
both the lock contention and the retry amplification.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D43

