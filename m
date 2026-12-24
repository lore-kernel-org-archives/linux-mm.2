Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D295606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 05:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RpJ1L52Q
Received: by kanga.kvack.org (Postfix)
	id 5CA426B00EF; Thu, 24 Dec 2026 00:40:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 57D2B6B05B0; Thu, 24 Dec 2026 00:40:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4914D6B05B2; Thu, 24 Dec 2026 00:40:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2295E6B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 00:40:18 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9EB081C4368
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 05:40:17 +0000 (UTC)
X-FDA: 85577776074.16.AED0C8A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0040280004
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 05:40:15 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RpJ1L52Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798090816;
	b=YSBDXT0P8j9HIBn2J8sz95N7RV2wt/OClQ9FBgO5+SYihhU2HEt+ibq8s12AwiKN+CwnwI
	ZEGdT+3f6L3ZROYpQoNZ445ddjeUSDM81ntfw24wvyamZOCAEDeCOnQ+APzhoVN6bUBq3y
	IH7/OdUyY0A0kdGuLgU+feqkb0V4Oyc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798090816;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FeTec0OJNpKbTPPi/IhmQqP5Fn/H0FN1p4XBEYY0POQ=;
	b=IqhEU8QrIVxrpeZ+S4xLSO3RJRCKzrzgwtlcdwAVNJGc4qHT4C6vg7mu1z1nnEJusdkxJe
	ROX4Wt7/mC1ZofW3bOpUSnddnMrFPr7BwTllaJhuIuAOc9P8zqzYXMB+dsBhJq00SvoPVz
	JdLEG8WDWrEAATQuO/IxicDgVlKTv6I=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RpJ1L52Q;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 44E18601F7;
	Thu, 24 Dec 2026 05:40:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B07151F000D9;
	Thu, 24 Dec 2026 05:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798090815;
	bh=FeTec0OJNpKbTPPi/IhmQqP5Fn/H0FN1p4XBEYY0POQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RpJ1L52Qzc3qdSzWiWAqtjxw9R588j1MebJGH2rz0GUkAFRSnrSq+uQx9ItCKl+Pd
	 /zv/nro45b1EcH8lCtMEyxb9utcx3o3MOi0UdOx7N6XxpWn1O7Oz0/8Pv9iPRjc6U1
	 CYdPdCH6pzIQOkz/SwGV8mjh2b9gCuVvWmoLsBao2Ut3kKIc67EHgCDldAJceHuKPt
	 XMS3eHBfCWWg/QYi4sBzYOJRNbQaq+s7IW1G+u1kF40IcyIIG+4Z2AigFH/z9eAUVo
	 c+K0MwbfJ5+6+cVGrfXhYqRO10yiR1GQJ2sYB7yLzjYBNcBf7MeiFUJB8RWo4CX2fd
	 edWEYr7CTfyRA==
Message-ID: <sashiko-outbox-286900@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/hugetlb: mark boot-time gigantic folios as not
 tagged
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenwen Liang" <zhenwenliang@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Muchun Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>
In-Reply-To: <20261223053956.168184-1-zhenwenliang@google.com>
References: <20261223053956.168184-1-zhenwenliang@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 05:40:14 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0040280004
X-Stat-Signature: e7a84ur1zrqatozpwouembdsg5ceze7w
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798090815-939359
X-HE-Meta: U2FsdGVkX19rJxazWLBzQNlRP8NxTO1+ZfFETFHC71EUeE4h+DRcSr/x6JUWR08yH+JyNYgRCzZCmT/e8CvzJM4LzIzOBZxnEe1uHpJvpwLQQAIUNTz53AnpHc4QemmeZ5uSPgR0SIolRe0AuRaMtBYDY6vA6oWJ+XGRoZNK2BdPmX2m2fVgeD8J5j82N1hQm5lUXIUXlWgWhDK+/mASV78ZUDWjorreVXZpkMUdgaQGuqWMyTb7hZiCB1BM8NIzKwYLEWQRFJfgngPdNwJapgpWwM6pu0fAZWHrKYjICL6d1x2bnPMXPSQbHGPI0Ncp/jYPOQcYj08t1Yrdsk+rEzXk2LmI5NtDRrkamfgIGu4XpwIQIPvXwdXjgGvgfYHYelL78fPfHZlJottFv2g1uJ0Pqxe7u9oBZH0S8EAAo0lt5bflOH0QkJqebxJ8KtnZ2GMaVeGnAnc2u5EUqKrt8wPTiVV2CRx3f952FcKdKpJz2Wd7RZ5tqrPdCabc8asNtqBpdHclBtuuetGYINAaDIZrPkOt0m320yVXB7HUsIQ2cdOj3wZaLY2wAxOFNwhrf206I7bvhvhQ6wXHcOGTwPBZaYYa6LlMSu8hu6HNyjJXOcLr+zNqpbE9VxOCVpx+KG0kRflIoXUjrd9MFlIquAmQWz+HTomvyLAR3LO1VLWtIcXu+D6SklvRt16bGZp3Sds/dcjKXl4JjdyKvogZOcDr5Mj4vAR6fQ3iJ5lPoKP9tQo+HDKOY7sy3yIFDXfOH4mdi++d2b0AG7zebx76eqa0zFTuUJeqpQMXTOi21XM0JJyJ5nVxaKuzEDj4yMvZkUTlAcdk/XKY5JFe8uLQ5O3lrrj46CtTvUBCrhcG0n1+/2RNTGcVLw0DYYXm/2ZHu1wur+Y5W50SMt1kUAiSQtyvt/DQUO8kuiz7rbozw6Lz29vyXT8qpxStGgr2GOHJ5vp29k5fhN9Uqcrm38r
 KbDz1U+a
 jUF6U33YOMz4b904xBEtGZNCsCYsatUvX4Y6j0l5pALU29a/wila1hXW2KaCwlCqmaResLiEgWLHYILUkDIq8ne9nNhfaoj4u2J+5iz5f4oId6AY0XzyTg8NV9vtc6hN0QXxOeT2Tf6Mi3PDsWakB4R8oPstr/SPxZMMjo1k1j89F5E32q6qGoaGoyH+Ab7dV7d9oMI7d4Rzh+PhsHK3vceJYtAKudUVLwVFNBLILpHWPQ+tZn950Xh2HqTceA14jdtD+TkXNI23YLdORnZfz1yka1Qd0/Mmh2eHxFtVvc06wnwOHGZ6lyV1tStyhOSGCrUHOXn0uFFZ+SKb/GsPic8pec7oxpSMqILmuhyivhpfOWzTAxJQ1J3R0QfmabsIA88VWGDuwPH6xsB9VCHpr9OuRoJ+4fRGTJCAeKgk4lVx7QCcaDP89Iglp894Zc8PG2P7PDSb8Sbzk9hoB58SBFA8ieH76myg67vJLr6mM9GxQgPv651TqH0MOH1YpxI3GTji5BTludFC1n2I6Zi3AwN/fxjRAkFmJTrGARt4Ox9Znvdsud/IlGybAoMEIykqnXBJeNRKn4EQ5Vmt3ok1QTAwTet5lXrpowQyotJya8ODCZLxCjUVx22oAJcy3XoN7TxJne2akB40BJEnYSbvq1V47hUMyys+CPYkGfUT6m+dx6SOParyNikfyjLkElFGFpwZYPcuYcVd1UQ0cPJ4G69977mr91iDEmnOgLChHiIlXFRJdi/GrJD0fZGgZszEf0VMcTO27PbS6lVo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/hugetlb: demote_free_hugetlb_folios() races with
  vm.mem_profiling toggle
- [Low] mm/hugetlb: handle untagged splits in pgalloc_tag_split(), not
  hugetlb demote
--

commit 46637125c8e2ba68a9fa04d33c5f528eaf290266
Author: Zhenwen Liang <zhenwenliang@google.com>

mm/hugetlb: mark boot-time gigantic folios as not tagged

This commit clears the page allocation tag reference on boot-time gigantic
folios in gather_bootmem_prealloc_node() and propagates the untagged state
to split folios in demote_free_hugetlb_folios().

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 1247da08a90fb..639a0dfda900a 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c

[ ... ]

> @@ -4105,7 +4107,7 @@ static long demote_free_hugetlb_folios(struct hstat=
e *src, struct hstate *dst,
> =20
>  	list_for_each_entry_safe(folio, next, src_list, lru) {
>  		int i;
> -		bool cma;
> +		bool cma, untagged;
> =20
>  		if (folio_test_vmemmap_optimized(folio))
>  			continue;
> @@ -4114,6 +4116,7 @@ static long demote_free_hugetlb_folios(struct hstat=
e *src, struct hstate *dst,
> =20
>  		list_del(&folio->lru);
> =20
> +		untagged =3D !pgalloc_tag_get(&folio->page);
>  		split_page_owner(&folio->page, huge_page_order(src), huge_page_order(d=
st));
>  		pgalloc_tag_split(folio, huge_page_order(src), huge_page_order(dst));
> =20
> @@ -4124,6 +4127,9 @@ static long demote_free_hugetlb_folios(struct hstat=
e *src, struct hstate *dst,
> =20
>  			clear_compound_head(page);
>  			prep_compound_page(page, dst->order);
> +			/* untagged folio: mark the new folios as untagged too */
> +			if (untagged)
> +				clear_page_tag_ref(page);
> =20
>  			new_folio->mapping =3D NULL;
>  			init_new_hugetlb_folio(new_folio);

[Severity: Medium]
Can this leak alloc_tag byte and call accounting if vm.mem_profiling is
toggled concurrently?

When CONFIG_MEM_ALLOC_PROFILING_DEBUG is disabled, root can toggle
mem_alloc_profiling_key at runtime via /proc/sys/vm/mem_profiling.  Because
pgalloc_tag_get(), pgalloc_tag_split(), and clear_page_tag_ref() each check
mem_alloc_profiling_enabled() independently, a folio holding a live alloc_t=
ag
T can be latched as untagged while profiling is off and then have its tag
references wiped after profiling is re-enabled:

CPU0                                CPU1
demote_free_hugetlb_folios()
  pgalloc_tag_get(&folio->page)
    -> NULL (profiling off)
  untagged =3D true
                                    proc_mem_profiling_handler()
                                      vm.mem_profiling =3D 1
  pgalloc_tag_split()
    alloc_tag_ref_set(..., T)
  for (i =3D 0; ...)
    clear_page_tag_ref(page)        <-- wipes T without alloc_tag_sub()

Even if profiling is re-enabled after pgalloc_tag_split(), the i =3D=3D 0
iteration still wipes T from the head page.  Because __clear_page_tag_ref()
clears the tag reference without calling alloc_tag_sub(), later frees never
decrement T->counters->bytes or T->counters->calls, leaving /proc/allocinfo
permanently inflated.

Handling untagged propagation inside pgalloc_tag_split() under a single
mem_alloc_profiling_enabled() check and head-page lookup avoids this race.

[Severity: Low]
Should untagged split propagation live in pgalloc_tag_split() instead of
demote_free_hugetlb_folios()?

Working around pgalloc_tag_split() here duplicates the head-page tag lookup,
redundantly clears i =3D=3D 0, and writes every sub-folio's tag reference e=
ven
when CONFIG_MEM_ALLOC_PROFILING_DEBUG is disabled (where tail tag references
are already NULL).

It also leaves pgalloc_tag_split() returning early on CODETAG_EMPTY for oth=
er
splitters such as __folio_split(), which can split untagged high-order foli=
os
from kho_init_folio() and leave tail sub-folios warning on free under
CONFIG_MEM_ALLOC_PROFILING_DEBUG.  Checking is_codetag_empty() on the head
page inside pgalloc_tag_split() and propagating CODETAG_EMPTY to tail
sub-folios covers all callers with no overhead when debugging is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223053956.1681=
84-1-zhenwenliang@google.com?part=3D1

