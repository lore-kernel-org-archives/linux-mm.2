Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB935606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 12:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DQWbBfqM
Received: by kanga.kvack.org (Postfix)
	id D6B846B06F1; Fri, 11 Dec 2026 07:23:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4432D6B05E6; Fri, 11 Dec 2026 07:23:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 332636B05E7; Fri, 11 Dec 2026 07:23:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AC51A6B05DE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:23:03 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 42A22A0A94
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:23:03 +0000 (UTC)
X-FDA: 85531616646.23.D63FE24
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 7BD85C0004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:23:01 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DQWbBfqM;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796991781;
	b=zsrQDMuD283mnblLv2KwgzCmNY63JP4B/ovCoFNfPsIjURDBN0HI0d17z4Hho92kWeTI3p
	XlQhIIjERB6ryxxMuKVXnD0PWggU73XUVoaS1kgZhLt7BRJuvfVMeRpEJ1ghVlsnsh/w94
	hbBj6ZqigOc6Np3fi+Yb+maTyNJYzeQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796991781;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=d7XAh4eTzIHYeXqGy9oOenRvQYnKiHNrCQ5u7Eu8OBo=;
	b=utJzqG47k/VC/Mw83A64Rw++v53wghQZfWrhfl6FROFuzh/Gdutc10G46/ceJUzISMrlOo
	xwszcnJsLyFOfQyYvv1SAfZN8l6UB8B3bsP9NrC2gSQu2NoSfvpjOKf/GMJYHa4jjiJSK2
	SZPJT4c6vUc6rAfcvc7XO+2prmOrOYk=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DQWbBfqM;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AAAF840386;
	Fri, 11 Dec 2026 12:23:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EF471F00A11;
	Fri, 11 Dec 2026 12:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991780;
	bh=d7XAh4eTzIHYeXqGy9oOenRvQYnKiHNrCQ5u7Eu8OBo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DQWbBfqMcMmZG19vVDh/dOisR3Lsl0s0yjsBWoMKupi9pqEeakbxdp9vE0tw/brJl
	 yrmwnJtjmrj6b4qmT+nI6OPhBsiVuvgOVAomFpQ8u6acQK/gp1wNqopYVz/t5issjU
	 vKNzS7b5Leb5d6kdQ0Xg7P93PgEHpZuEHQx3xhWslSOxLbv3sC+nlUmRaiYmzf4dk/
	 y15aOtBTixiPDNuZ7GqSWa3zxt2qjHKN+h8yKqncDt+upoobe0p/lgctL2Nu2Bsl2x
	 /LVwnEIBHWH6DXIrNwvVzZZnZZxP4VXv56gRpEByIMc835F2umLvBDhi8e0iKPayQL
	 46EM/hM8E64mA==
Message-ID: <sashiko-outbox-263373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] mm/page_alloc: add cma_pageblocks handles
Reply-To: sashiko-reviews@lists.linux.dev
To: "Avi Kivity" <avi@lists.scylladb.com>, linux-mm@kvack.org, kexec@lists.infradead.org, "Alexander
 Graf" <graf@amazon.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Brendan Jackman" <brendan.jackman@linux.dev>, "Zi
 Yan" <ziy@nvidia.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Pasha Tatashin" <tatashin@kernel.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Oscar Salvador" <osalvador@suse.de>, linux-cxl@vger.kernel.org, "Avi
 Kivity" <avi@scylladb.com>
In-Reply-To: <20261210-kho-runtime-disable-v4-1-1cd6fb99a347@scylladb.com>
References: <20261210-kho-runtime-disable-v4-0-1cd6fb99a347@scylladb.com>
 <20261210-kho-runtime-disable-v4-1-1cd6fb99a347@scylladb.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:22:59 +0000
X-Stat-Signature: 4fbtwdjbxrinj9rrwuwegud5eadnufy5
X-Rspam-User:
X-Rspamd-Queue-Id: 7BD85C0004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796991781-671662
X-HE-Meta: U2FsdGVkX19gqKchgYo0L4Tj0oqZ295DC9T1ZqToDPFnSxgcMTTCRUaweT57GexSQ6rSZrSA7sOBP9Kalpwy4hbmyiZNgtF/Onh3DHhzpdOEyBNStScSk6abSE+NUnC1dvc85O0z4emwkjzQUIWoEjMOhb2/ikS+E0cQD4kd90hPTy11FanqlBNarqDukaeGkQjP1yxDBeXNsQ5tQ2sDZynXibR02oydc16Enz7rfQ0EXZgEyMfJyvdDmoRdobwx8KEaQJeY2y+Zec4Jr1HYdE66TA4QneK+sjGPAU1CqeYclDq7kvZXCZZw9igIA1hX7thKLRgK7SEBdSlVsK6lYZJLQUuqdLuzUfnaDlqE+Sny0/yGCVGuDZYPt1XjMLu3l1PoeBdAnOn6GIAlgCoAPp8cYW8w9viqAW0cF5J907VIXK5Lz34NGj5bqT3qUS/fwiL9IyrsY8GGt1s4/ssGAAn6uOCN5kxhBYR0MVDnqHNwG7a4VgrBh+nQ3mKv8g6dx3Ce1xnxtsKuLXt2GkNGCtFvFZMg1Ij74CUVX7wcFwN2oXaM9SJs6ocTiWDEHF+9areQFlPgRphVZmTpdOOdSllAHhJgISBAS2Q4I9Ze+ECVy84jC5hRqOnpYh3dy/N+rZN5IEWfbXmYl3Gx2cS0iCC21AtuwYkBK6VQh/SA2uHvnglLIcVCu4miOKxoLhQExJeBt/ce7M95XuXN5mqrZXUIOd80tQHPy6zxlpoaVK2H4c7XIIrg7uSDaVhaGZDEj5aSalc9eUYLPCRIQG78msLwvyBdbt7Sbq5piHAZ33LO3WlO7q68koarAS7v9V22d8TUUjURiTsQG78tcAeo/6aBrgeEE7NbZjcaRhZ/fCeK8BIiIT5GeUzqQRqjIz2Fhe473ko8KnuQ9FQqB1S2cRPbZxAIVpd6ygzhWIJkg3C1KsQhaOtwK8Ido4cPCDlAkIjW/qO9wHiZAVgrszp
 7tPVeTGH
 pr+CiY4+7NPRlcWPjsSJdSBVffxFi+PKmLFjAv6XRR61o5gY5eDn286WbPhvrAa0jq59AJpmDFWAFePxR8udbw7WvogJaSdbqWPNQMJcjilKALMS8WuBM0tFP3TZz1xsB8ni3BRvfBfbjK8jjPjVjEYZQ4OSGnlwN14wPIm6fHR394FuEXpkTj5UZj4f/gQOmC8ulWdaD2XK05UI0FtkzGLz2n9j4r8IRI9hO3IsnEN3G0zMEwm5icUzddCrTJm67dSjBQv4dpHxrYctbMv8AQUNsja1n994VmLVZas5ZQvJAMWsNkQXLqKb82fmqOEvESo+HD/zh+KwmhrV3BheBWQw9WgGfHd/sItVjdQJSUjqDzxOKTNJ4LYScdqbkrYSe2gxSokmPD0FQb44bXHpB/TVEDTHG6kVXK13xKQfsqS2jyfKYi+rHMmdveS+a3Ee02yi88bQVO3mcbmG2iP2Y4sKCKgu4+4cGoGk8HYMMrWVsb8ymXdx+KDmHiPc1BA9ssuoiKPbZ6Nd2r5wr9bqlt4Zvj2Aqg0dSsDj78cFLhEH0QyWLtNL4iFtc16JQ8r0PJNb/ffURuOsSrxfjvJa0oQZK5Y0wNg9CgviE92beWLkTWqm5dGe6EZGzOLIdrzPibLztqTPvh+6klcd0gTtq8D/jjOylG12YL3af74OIgRv226kZFsTtuvHAI+WQzKImAM86AK7XwP+xGtpNs1PslUxr8pE1/jNASul7mc55ZnSobUlNnjfZbG4X1wAS5PbdYLSmva3rNax9CTqWuFWFrXvgcHN9/xrG+pEoeuwIhiVgUL1/FoY0Ljoy4uiBIh6JhghW1Va7j1kUMXDebBKiykjtE47z0fqCH9JK4NhhPA35uGCS8Q7WM1628A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] mm: unresolved maintainer objection to KHO-only core-mm CMA
  teardown
- [Low] mm: missing READ_ONCE() on concurrent zone->cma_pages and
  totalcma_pages reads
- [Low] mm: comment in auto_movable_stats_account_zone() names wrong
  release function
- [Low] mm: unsynchronized totalcma_pages accesses with
  cma_pageblocks_release()
--

commit 4adb0d695c9a595a3a75482f47be5c1dc6c45a75
Author: Avi Kivity <avi@scylladb.com>

mm/page_alloc: add cma_pageblocks handles

This commit introduces struct cma_pageblocks and helpers to set up, claim,
and later release MIGRATE_CMA pageblocks back to general use, along with
updating zone->cma_pages and totalcma_pages at runtime.

> diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
> index b9f02bc6ed0d2..83266da20bd77 100644
> --- a/mm/memory_hotplug.c
> +++ b/mm/memory_hotplug.c
> @@ -790,10 +790,13 @@ static void auto_movable_stats_account_zone(struct =
auto_movable_stats *stats,
>  #ifdef CONFIG_CMA
>  		/*
>  		 * CMA pages (never on hotplugged memory) behave like
> -		 * ZONE_MOVABLE.
> +		 * ZONE_MOVABLE. They can be released concurrently by
> +		 * release_cma_pageblocks(), so read them only once.
>  		 */
> -		stats->movable_pages +=3D zone->cma_pages;
> -		stats->kernel_early_pages -=3D zone->cma_pages;
> +		unsigned long cma_pages =3D READ_ONCE(zone->cma_pages);
> +
> +		stats->movable_pages +=3D cma_pages;
> +		stats->kernel_early_pages -=3D cma_pages;
>  #endif /* CONFIG_CMA */
>  	}
>  }

[Severity: Low]
This comment refers to release_cma_pageblocks(), which does not exist; the
function added in mm/page_alloc.c is named cma_pageblocks_release().

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913c..84d4ef1549fb0 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> @@ -2052,6 +2053,200 @@ static int move_freepages_block(struct zone *zone=
, struct page *page,
> =20
>  }
> =20
> +#ifdef CONFIG_CMA
> +/*
> + * A range of MIGRATE_CMA pageblocks that only ever holds movable
> + * allocations, set up at boot and owned by the page allocator.
> + *
> + * Pageblocks of the range that belong to CMA areas managed by mm/cma.c =
are
> + * left to mm/cma.c. Free buddies can span several pageblocks up to
> + * MAX_PAGE_ORDER, so the range is released in MAX_PAGE_ORDER chunks;
> + * @releasable records the chunks that lie within a single zone and do n=
ot
> + * intersect a CMA area.
> + */
> +struct cma_pageblocks {
> +	unsigned long start_pfn;
> +	unsigned long nr_chunks;
> +	unsigned long releasable[];
> +};

[Severity: Medium]
As reported by David Hildenbrand (Arm) on v3 [1], does this still add
KHO-specific runtime CMA pageblock teardown machinery to core-mm despite the
objection to core-mm changes for KHO?

Although v4 wraps the teardown in struct cma_pageblocks handles, it still
adds the pageblock conversion and runtime zone->cma_pages / totalcma_pages
mutation machinery to mm/page_alloc.c, mm/mm_init.h, and mm/memory_hotplug.=
c.

Even with commit "kho: allow disabling KHO at runtime",
kernel/liveupdate/kho_core.c remains the only caller in the tree, while
mm/cma.c continues to use init_cma_reserved_pageblock() directly.

[ ... ]

> +			WRITE_ONCE(zone->cma_pages,
> +				   zone->cma_pages - pageblock_nr_pages);
> +			released +=3D pageblock_nr_pages;
> +		}
> +		spin_unlock_irqrestore(&zone->lock, flags);
> +		cond_resched();
> +	}

[Severity: Low]
Can these runtime WRITE_ONCE() updates to zone->cma_pages and totalcma_pages
trigger data races with readers that still perform plain reads?

auto_movable_stats_account_zone() was updated to use READ_ONCE(), but
zone_cma_pages() in include/linux/mmzone.h still reads zone->cma_pages
directly, and meminfo_proc_show() and __show_mem() still read totalcma_pages
directly.

Running cma_pageblocks_release() concurrently with /proc/zoneinfo,
/proc/meminfo, or __show_mem() can trigger KCSAN data-race reports or load
tearing on those diagnostic counters.

> +	put_online_mems();
> +
> +	WRITE_ONCE(totalcma_pages, totalcma_pages - released);
> +	kfree(cpb);
> +	return released;
> +}

[Severity: Low]
Is this unlocked read-modify-write on totalcma_pages safe without documented
caller serialization or atomic updates?

WRITE_ONCE(totalcma_pages, totalcma_pages - released) runs outside zone->lo=
ck
and mem_hotplug_lock, so concurrent calls to cma_pageblocks_release() on
distinct handles can lose updates, and unmarked reads in meminfo_proc_show()
and __show_mem() race with the store.

The kernel-doc for cma_pageblocks_release() also omits that callers must
serialize calls and invoke it in sleepable context without mem_hotplug_lock.
Converting totalcma_pages to atomic_long_t, or pairing READ_ONCE() in reade=
rs
with a documented serialization contract, would avoid both issues.

[1] https://lore.kernel.org/r/13507f59-5ae7-4ea8-9fa8-c3bf3be0db73@kernel.o=
rg

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-kho-runtim=
e-disable-v4-0-1cd6fb99a347@scylladb.com?part=3D1

