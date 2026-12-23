Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D492606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 14:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMVgvKAZ
Received: by kanga.kvack.org (Postfix)
	id AD8176B05B9; Wed, 23 Dec 2026 09:37:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A39BF6B05BC; Wed, 23 Dec 2026 09:37:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 901A96B05BA; Wed, 23 Dec 2026 09:37:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 598CA6B05B8
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:37:57 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D9A2B1A0794
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:37:55 +0000 (UTC)
X-FDA: 85575502110.22.4DA3A85
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 2943B180006
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:37:54 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OMVgvKAZ;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798036674;
	b=LWLxGY1T84/eFuLcllq7UTP1ab2MSM7ul5aayzqGGotwKfXPpzBzjfbgFEcXzaYJR5l9fk
	P0aWqgYmtnWmVcsUd6C4/T9DEsnq+rH3Cl6DkH9UhvJQVVIFW11T44zirs015RI38nqyC9
	G7f2RoexCVZI+r0tJiKeW22HNtwL5dM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798036674;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EwcniavL9Ny6kAAwish+1Za5GgCDdcQ1E8SIkhIsIkA=;
	b=XAWyMepJ44FFpT0AJsGqMqWuWBzzS1v2hAETuSlJK16eBfmQQu40ic4VC4PvgISxpMsiJv
	s66vj6vY1U03EPL6LphWszIPL8cG0qg0AS6kIA/GRBgbXc91ol9fBpEa5PvwbpxYKm78n5
	ISz4qYge50mZ55YP8rTTGvQkkxn7U1g=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OMVgvKAZ;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 79D4F43F56;
	Wed, 23 Dec 2026 14:37:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC73E1F000D9;
	Wed, 23 Dec 2026 14:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036673;
	bh=EwcniavL9Ny6kAAwish+1Za5GgCDdcQ1E8SIkhIsIkA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OMVgvKAZmRYKOWRRz4dtJ0wKUlpqmN8yKM4zP0oZ6oTjpjFlVy/+dwW8I1nqdmLDQ
	 t2UpE5uqCWXXlg7QmnmyMyPdm08LwEtFagmqoXli1rthD74GEkR1GL0XE97fR3MrA/
	 jXjDavduJPF4qTZLd4bK4c56CtTHP0f6ZSkP/4Jx8PcujlNjCZORbnCow/DORXunie
	 JWedqV/r5OOJGafLhWxSTqdXSe8KV3icjuOJEzsEEwH587AjmBVTm5CZ/FmRX6hHAe
	 vtD3h6HApjIMkPbtZdbFZGEjPkhyUGbkE4LQLUKbVQi/i0cQx3TH7djcjNiA2DT1le
	 XAod48hE7ep6Q==
Message-ID: <sashiko-outbox-286289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] mm/hugetlb: fix reservation loss when UFFDIO_COPY
 races with mmap()
Reply-To: sashiko-reviews@lists.linux.dev
To: tom <tom.fw8687@gmail.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Shuah Khan" <shuah@kernel.org>, "Andy Whitcroft" <apw@shadowen.org>, linux-mm@kvack.org
In-Reply-To: <20261222143648.13115-2-tom.fw8687@gmail.com>
References: <20261222143648.13115-1-tom.fw8687@gmail.com>
 <20261222143648.13115-2-tom.fw8687@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 14:37:52 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 2943B180006
X-Rspamd-Server: rspam03
X-Stat-Signature: e3s7gywccasgzopmy4xmbgw9zn57mfrr
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798036673-690033
X-HE-Meta: U2FsdGVkX18hMD2mI55OlMV73LWA68nmh9yjQxSCge7lhRYd/Uwg4U93c6q1QxOkqH4gnG8VfPdsNXeK5ddlwAPEnwQI7WNMFfPpoMJ9R+rKIzWnW5IHbeINA85dSUcLnsy4Rw6kTGtzcMwD7aNpfy3NpyPaFHSVVmKiomjR5K54Tgl8ZtaBQotoySxfGzYKjA9IF9OyR0xRiyuE84JPZcn/mBXOIp23UitowNCGLN7GvbJPyWa31QXZ+6DShrA4GSoiid5AiFPmZLIoIHkgpgQkZFbuYD9RaXTZn14FnJJAzch5DsMgUWlF8uEoS16aQgWHC7e8LqN7p4izhJHqJBgZ7KFfXDhWVxSw1afCMtn+qhOj2PnNDIy76NELMEU8yn57F667/tEg9vGSQnRT2v4TcJ+MpbOMq0hE9GKGo0Gu7cZEsDoXpbOasjB8luvjxLWDn3NyiwPSekt3zehpXjq7H77q4UxkV5XEmshsQJjNOld9II2axkaJvX7C+jZTwGaJe8P99tVnvQBVG+kZTZfWPsIOIgFi/FAbNAAWWOAlEgH7uGdRynTpoSrdDhkipwDTHjS2bBzHzpe9wtaDv9ohe6SeHoGJPD6wOSA+xPJRSwSPOJMccdcOGqunsZGRkQfHEBpbU36FtFpSUNtMYjbzm+RViU3lPTCv3okHP0ubbT/RNuiVf3xiIcVY2UO9Rge5zHaOkM4c+KpwHkX8FitzFJFfPDJuNGFlQmulaLaIn2joMKc49JvsnM+RKm8sYVkt+3OaXqCum+Ydkm0GJnn7rljlkqnhZkfLuBsQUzlgVaz/x1bPGWqxb4KuO6X/24ZL1iWSJYrOhQIAuvZIjsw9TqtFBdI/OOrGmZUgfhWUUjazvH1BTK1BA9bb3cSJOr+qbZ2aD5/nkdwPz9Fr6RSSpugspfV7IAgsqkxsxPVScOxqwPG6yGVB7aZ9Kre2Yti3iZ1QVK+QHHyovuO
 Lswhyvsw
 NT5n37W8t/ao/EAjoZUcNhPP7+BgHFejOwr/h/tHOohb5bLuvtiQmJHtspk8c/X08BmIENVESh+oIxrPBfEY2y+yNffDakwT7ItdUXK/TbXCmEKjkp1OMU/xUJo9fvY4e5uR/NalXNykPSxjz/1YwJTRBQVt/atLGA74BmPMXUu8aYA9ElFEzJlpgsF+9o1DNvdJQWfV1Eazare34UbSHFQ5FSzNNiuXKiH/9irQOaXMRRtVsmYbtnsqHe6RDcLPqVnZl9QX8NlAeS4aQjeNi0SAzhpZncrrqDXxYGyLrnCjISBaVbwehjRkD4OkfpFqmSjvHCxtBmuga+MfVqad754mOhuOH56Op7qCehwb+sFOLihStI5bq/BoGdz1a6eB9OHWhG3ct306LGig8YCvlddOD34RTYRavHMH847NAKxUiciWcLkg3CHNNZTwRiY2/kcHSrk1PLY3iCyTaovcoefGcf4OJgks/cp15rOVKsMPMxjpghM2zhZE2zgzSGMKZzuv8GTEXVgpKsSujqb+7fIrs1SuebcOLE4Zz0NTgNV7msJ/ioxxba+YBSAd89bFvoS+37ZKcQ8kRxTNo++Z41RZGhkd+TtZvGOSHCmReIQ0w0XCM6RPTFwHNamF0tbIwvp6R61JA/wfLULnAYI2RbsNMUnrSoot2dgIOkTxbfM8PxRWqw2QGRLopFIoJstqs0LB+phJV/DiBiRIckfx4Zj4gdgTnWUZoMQo5h2Rs0uehIzCPxdhzkGPUhLdCn9jHiPpYS0d7Qp1A4Kneb1687X/x/aOg4MpPmTbJSNBFgi1kxzNqbT2gg1fGYnZqwlqIPp/lFQidZmNyxc8C6irdvb+lt9gJcKRY2QvxkaAzCkYLVVgIIU9wDFZkoxI7UfEZ5vs2WzavUqWhmSQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mm/hugetlb: UFFDIO_COPY bypasses pool and cgroup limits via
  temporary folio
- [High] mm/hugetlb: shared VM_NORESERVE UFFDIO_COPY fails with ENOMEM
  on tight pools
- [Medium] mm/hugetlb: UFFDIO_COPY breaks NUMA MPOL_PREFERRED_MANY and
  node fallback
- [Medium] mm: unconditional -ENOENT path in hugetlb_mfill_atomic_pte()
  degrades perf
- [Low] mm: inaccurate Fixes trailer citing c37f9fb11c97 in hugetlb
  UFFDIO_COPY fix
--

commit 78268ffad7d30135db8195c0fbd3cad3128bf1bf
Author: tom <tom.fw8687@gmail.com>

> mm/hugetlb: fix reservation loss when UFFDIO_COPY races with mmap()
>
> A shared VM_NORESERVE hugetlb mapping has no reservation of its own.
> When UFFDIO_COPY hits a missing page, alloc_hugetlb_folio() inserts the
> index into the inode's resv_map without setting HPG_restore_reserve. If
> copy_folio_from_user() then fails under the fault mutex,
> restore_reserve_on_error() treats the entry as pre-existing and deletes
> it, and free_huge_folio() does not touch resv_huge_pages.
>
> hugetlb_reserve_pages() from a concurrent mmap(MAP_SHARED) of the same
> file runs under inode_lock() and does not take the fault mutex. It can
> lose its reservation for that index in two ways: region_chg() sees the
> temporary entry and reserves nothing, or region_add_limited() finds
> add < chg and releases the reservation. The deletion above then leaves
> the new mapping with neither a folio nor a reservation for the index.
> Once unreserved huge pages run out, faulting that index gets SIGBUS.
>
> The -ENOENT fallback is the common way to reach this, so for shared
> VM_NORESERVE mappings skip the real allocation in the first round. Go
> straight to the temporary folio and let the caller copy outside the
> locks. The resv_map is then never modified on this path.
>
> Tested on aarch64 with 2 free hugepages using the reproducer added in
> the next patch, 200000 iterations. Without this change it fails:
>
>   # iteration 58: HugePages_Rsvd 0, expected 1
>   not ok 1 hugetlb reservation kept across UFFDIO_COPY vs mmap race
>
> With this change it passes in all iterations:
>
>   # reservation kept in all 200000 iterations
>   ok 1 hugetlb reservation kept across UFFDIO_COPY vs mmap race
>
> Fixes: c37f9fb11c97 ("hugetlb: allow huge page mappings to be created wit=
hout reservations")
> Signed-off-by: tom <tom.fw8687@gmail.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  Commit c37f9fb11c97
("hugetlb: allow huge page mappings to be created without reservations")
predates both hugetlb userfaultfd support and restore_reserve_on_error()
deleting resv_map entries.

The UFFDIO_COPY -ENOENT rollback path calling restore_reserve_on_error()
was introduced by 8cc5fcbb5be8 ("mm, hugetlb: fix racy resv_huge_pages
underflow on UFFDIO_COPY"), building on 846be08578ed ("mm/hugetlb:
expand restore_reserve_on_error functionality").

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index 1247da08a90fb..8391d6061a31f 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -6664,6 +6664,31 @@ int hugetlb_mfill_atomic_pte(pte_t *dst_pte,
>  			goto out;
>  		}
> =20
[ ... ]
> +		if (vm_shared && (dst_vma->vm_flags & VM_NORESERVE)) {
> +			folio =3D alloc_hugetlb_folio_vma(h, dst_vma, dst_addr);
> +			if (!folio) {
> +				ret =3D -ENOMEM;
> +				goto out;
> +			}
> +			*foliop =3D folio;
> +			ret =3D -ENOENT;
> +			goto out;
> +		}

[Severity: High]
Can calling alloc_hugetlb_folio_vma() before alloc_hugetlb_folio() bypass
hugetlb pool, subpool, hugetlb_cgroup, and memcg limits?

alloc_hugetlb_folio_vma() -> alloc_hugetlb_folio_nodemask() dequeues free
persistent pool hugepages without cgroup or subpool checks, or allocates
fresh buddy hugepages via alloc_migrate_hugetlb_folio() without checking
nr_overcommit_huge_pages or cgroup limits.  Returning -ENOENT then makes
mfill_atomic_hugetlb() drop locks and block in copy_folio_from_user()
while pinning that uncharged folio.

An unprivileged user using UFFD_USER_MODE_ONLY and a stalling src_addr
(for example, an unprivileged FUSE mapping) can drain a host's persistent
hugepage pool or pin unbounded uncharged 2MB buddy hugepages across
threads, leading to host-wide OOM.  This also regresses error handling on
an empty pool or zero-quota cgroup, returning -EFAULT on a bad src_addr
instead of -ENOMEM.

[Severity: High]
Will UFFDIO_COPY on a shared VM_NORESERVE mapping now regress to -ENOMEM
when only one free hugepage remains in a fixed-size pool?

Round 1 unconditionally dequeues a temporary folio into *foliop and keeps
it pinned until after round 2 calls alloc_hugetlb_folio(), requiring two
hugepages at once even when src_addr is resident.  With the default
nr_overcommit_huge_pages of 0, round 1 consumes the last available
hugepage and round 2 fails in alloc_surplus_hugetlb_folio().

For gigantic hugepages, round 1 also fails with -ENOMEM whenever
available_huge_pages(h) is 0 (such as when another mapping reserved the
index), since alloc_hugetlb_folio_nodemask() cannot reuse reservations
and alloc_migrate_hugetlb_folio() returns NULL for gigantic hstates.

[Severity: Medium]
Does unconditionally calling alloc_hugetlb_folio_vma() regress NUMA
fallback for shared VM_NORESERVE UFFDIO_COPY?

Unlike alloc_hugetlb_folio(), alloc_hugetlb_folio_vma() drops mpol->mode
and passes allow_alloc_fallback =3D false to alloc_hugetlb_folio_nodemask(),
which adds __GFP_THISNODE for buddy fallback.

On multi-node systems, MPOL_PREFERRED_MANY no longer falls back to
non-preferred nodes, and overcommit allocations return -ENOMEM when the
preferred node lacks contiguous memory even if other allowed nodes have
it.

[Severity: Medium]
Is it acceptable to demote every shared VM_NORESERVE UFFDIO_COPY page off
the single-copy fast path even when src_addr is resident?

Always returning -ENOENT allocates and copies each hugepage twice (once
in mfill_atomic_hugetlb() and again in copy_user_large_folio() under the
fault and VMA locks), drops and reacquires all VMA and fault locks with a
fresh VMA lookup per page, and triples global hugetlb_lock acquisitions.

When available_huge_pages(h) is 0 or 1 and alloc_hugetlb_folio_nodemask()
falls back to alloc_fresh_hugetlb_folio(), each temporary folio also
triggers paired system-wide HVO TLB shootdown IPIs on optimize and
restore.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222143648.1311=
5-1-tom.fw8687@gmail.com?part=3D1

