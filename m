Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02374606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ky4RjgE6
Received: by kanga.kvack.org (Postfix)
	id 26B516B05B3; Thu,  3 Dec 2026 07:29:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 21C736B05B5; Thu,  3 Dec 2026 07:29:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 10B116B05B6; Thu,  3 Dec 2026 07:29:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DBAC16B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:29:22 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7E4E71C3ED0
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:29:22 +0000 (UTC)
X-FDA: 85502602164.01.332799A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id D7828140002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:29:20 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ky4RjgE6;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796300961;
	b=EQ4UlO9sqUX0XePdtZC3g/PDZvdQ/LsIZ3DPOQA2WRyex2dOM4ICF/HrCdtRj18OInUfL3
	0Sj65CemzYnaDipRipZwyoVwMiTpVVxd6Mmy3lBo4O1Nkbnm4EBjQjJ43A3BIbxW/CMvG2
	9TVu6L73zI2ssDdjsKHXasBDKaLtylY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796300961;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gr6tSA31rGxnrYdoLmlAr00TtptDLYjQCUxgeG5Rj1o=;
	b=qj1tmjKe0LMacZwiDNEP8nyimLQK9/UQLecffTWnnphcLFSNb9ek0VI7t/YelMBCLeIK8O
	hhQzvjDqpac/fJL110LTbeE24M2HPg20LYdG8wzlT3bWDOrJmpPBSzX9i34VzhUKqr4p1r
	EddsVeag65pCo3ihREp0SmlsujnxUsU=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ky4RjgE6;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 07D8E4237A;
	Thu,  3 Dec 2026 12:29:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9ED21F000C1;
	Thu,  3 Dec 2026 12:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300959;
	bh=gr6tSA31rGxnrYdoLmlAr00TtptDLYjQCUxgeG5Rj1o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ky4RjgE6cGiFd16J2d3zqqacQqw1cX9s0S95k6s1Y1wS0ObXStMZAapcGv2s286Eo
	 RqP9ACVOLuruo0nDBt195JnlrQx97tUmDhc7+vIALd7dbewxIRErGuB+Yrcbzx4onc
	 qiLAmzbkdLdk6YgZQ2v4LcV3Wj1AiyXfFANIZ3DDj2sEQJ+dT+3urw9PfAmFpS63gI
	 0p1LqW0thwWYHyOUOt3CK49zVZBtapt4CrBIYWGC9d0hvgkzUJa9Bip/o2cjMyXdT6
	 w3ahJ03hIw3aEvB2Jj39k1yqxzzHQWnCO+dxrSv3tswK3HssV+YAYBsd+ay/iY/9Wo
	 uKO9rSmOAkSTw==
Message-ID: <sashiko-outbox-247727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/35] mm/hugetlb: return the reservation to the
 subpool on error
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Muchun
 Song" <muchun.song@linux.dev>, "Oscar Salvador" <osalvador@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Hongfu Li" <lihongfu@kylinos.cn>, "Jinmeng
 Zhou" <jinmengzhou22@gmail.com>, "Mina Almasry" <almasrymina@google.com>, "Davidlohr
 Bueso" <dave@stgolabs.net>, "Naoya Horiguchi" <nao.horiguchi@gmail.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Mel
 Gorman" <mgorman@suse.de>, "Hugh Dickins" <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Dave
 Airlie" <airlied@redhat.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Andy
 Whitcroft" <apw@canonical.com>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Andrea Arcangeli" <aarcange@redhat.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "Jann
 Horn" <jannh@google.com>, "Guillaume Morin" <guillaume@morinfr.org>, "Yang
 Shi" <shy828301@gmail.com>, "James Houghton" <jthoughton@google.com>, "Rik
 van Riel" <riel@surriel.com>, "Harry Yoo" <harry@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Peter Xu" <peterx@redhat.com>, "Sasha
 Levin" <sashal@kernel.org>, "Kiryl Shutsemau" <kas@kernel.org>, "Christian
 Brauner" <brauner@kernel.org>, =?utf-8?b?U3RldmVuIFJvc3RlZHQgKEdvb2ds?=
 =?utf-8?b?ZSk=?= <rostedt@goodmis.org>, "Hongbo Li" <lihongbo22@huawei.com>, "Gregory
 Price" <gourry@gourry.net>, "Zi Yan" <ziy@nvidia.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Rakie
 Kim" <rakie.kim@sk.com>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Byungchul Park" <byungchul@sk.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Andi Kleen" <ak@linux.intel.com>, "David
 Rientjes" <rientjes@google.com>, "Joern Engel" <joern@lazybastard.org>, "Aneesh
 Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, "Gerd Hoffmann" <kraxel@redhat.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Chris Mason" <mason@kernel.org>, "Jiaqi Yan" <jiaqiyan@google.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-4-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-4-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:29:17 +0000
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 7tsdipned3qczemxiof5us1f3hmwcfyy
X-Rspamd-Queue-Id: D7828140002
X-HE-Tag: 1796300960-50515
X-HE-Meta: U2FsdGVkX19ZfO5KAhMeCUoJxgqwqpAMHsEm9C+H+Yuj6QKviaF1Y0/H4JxHkv/uJYbJl9gT3IOz7mHLBBaqj/n3wZsFLXZyqrl3I1Tg499MT1Ghd/hwmp1rPxOuw+GSsZbT6Ss6a8w8Pom4LyWekyxpKMiWOJdTOtHgJ8KZZty0x/TwJWVeGLJDntCSFRp6eFnjXtPzkR00ewQH+9651w2ZL8VdeV/YvkL8l4caYIqStfNSCMNPD8Hpl7RejI14PxO93tCKjlY0X97tnVCTAsWLOmNb81uewqZg9hlqmYQwRi8Eylvx+s7IYOH43EjyAPn/LSkB1dVrhq8t8UIIgwq/Zsj6vEYhhzI8hUlijdP9PGj92w+41Oh3rirOJnZkW3ZJ2LN3Jd44FmK4Mj+W1OiJqpvMXwXI9F+2BfcBvhOIvv/lQweQDoXw0lg8uVps2ZDtqeCSBVmvaGntLp2Jk/zmSymdEf2uWlyPGS6ptFThpAb4QoHRCDYf5aUHAQcu7BQsTe/kWQC/GFBx+Oc2G1SLHfO+cmnHNv1kCkoVnaTI35/XtgSuP7iHSXrsq8CX+mnEP+4t2t6KT/ZDF7yMkH4fikbWBBETBY+IvRrbQzgyrL6XKx/jOaF1pEQDNmNutR/ktUWrDmIM2YC1P3kEEn1vio8n39ByG3xyK03d7c9prLeWKiHZGdwxlR05m8ENHHrcq7PJLJQwB/wUPbnZUXeSbrCwkLWmh7/AdXRnVEvKSAVH3HcxNIM76ZqINSom8GXx0Op46O/Tkpk/Dw6o3FQhzGb/tCfeh/rchZZuTw8RimqoMrJjBpRhTDJtaQMJVWls6AwIFW4WnKjZMWJFKG3COQgGUXujIq0CMtQLfnUmGfpydHcb51AKiEPvyyU0N6QuXauZhz75Pf8E7rm0T4VBToacQvcWDTBoXZ2EpJfs4fyFA2TgEPX3b534LBVFzlJiYvV7Kx/pUPuYAYK
 yKVs7m9m
 EJj21JTBUOUW+MD9s8BE8ZJX/hG9tNjcXM8rFnpy0BUSodbGPK66cWy5RMIW09hEfzzlLZWZAclg5qhRdsR+IBy1VK272fVDLtqhK8GRFhwOSDdAPqLQc/TipyerWe1Vvbc86qvhlu7EXnzNxOxp1UM8P/Dq6v99lB9AzVII5P4649Yt5QCDAVRkeMn9M6SyzSSPBVTgPzsBgdDPR4+1LxefNgmSm1Wh+/49qcRly8vM5udEv8ksn1AH1Hfkr3S9VykTxPxFPX+GTW2mh+RbCCSikpd7Aaaih/o7LphSTEr04e23HKf89fDoTFUSoV8OwQin5Bl+eGJ7cXsTqQ3nxybp+RICpvGV8/MLAUfXZbz84FlP1YR2JXTl67/NoiO+Ztz83ADR1yf9p6aQgJmaD6DeCgipvlHiUEXsDHkSWr52vrIKo3IhvWVCRh9WZVIPKKAMFEVXHqvgqA94p935OWGI3Lu7H5Il06XUyG46YpQngi7LCIuG9M6aDHnAdSrutA2iG4oujN7ylOOdYBNINuj5fkAn9f09u5a7WkFxc7huOMSsDtVVpbuxM8QmLl0laX3ZRQRTgWp/zsA1hO/RQAp/ePOWTzFEbjmklj3aFWEH5Koj8vzLtiEQD3sEHV1xHRA+XZ+lkW5N5uAnNeFpm4sNXDg9xIa5NS2Vc6SWjmopFeS1ZwvQN34jO0sy9IpqZ3HaDskIL5+8+pmf7DrfiDt47PFZdxXcATyngvYZg2xHT92S345m0I/uBtA7S6OxeVRCMlOswlCbUJu4D8nLtQB4067PQ/9hCqa3h8jNaOz833zf3R5G6KopAXY3x+jFjjzWA/loheYA4BA5o4usQKmHybc3zkfK2VGybQutQRpuvoytwgWGqYKbbYDAE1XJP+8V2SkIXsF7ExvI4jX4JUdLatXXC1gYfpft6QxYyUBd738o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm/hugetlb: stale CoW-only HPG_restore_reserve comment in
  hugetlb.h
- [Low] mm/hugetlb: inaccurate Fixes trailer citing 1c5ecae3a93f
--

commit 60d3433873fb76ac98b3288706485f76d8784a94
Author: David Hildenbrand (Arm) <david@kernel.org>

> mm/hugetlb: return the reservation to the subpool on error
>
> When we fault in a folio in a shared hugetlb mapping at an index that is
> not reserved yet on a min_size=3D mount, alloc_hugetlb_folio() can take t=
he
> reservation from the subpool minimum, and we perform the reservation for
> the folio's index in the reserve map.
>
> If something goes wrong before adding the folio to the page cache,
> restore_reserve_on_error() is supposed to undo the reservation in the
> reserve map, and free_huge_folio() is supposed to return the reservation
> to the subpool, like we do for CoW mappings already.
>
> However, as the folio consumed a global reservation, it has
> HPG_restore_reserve set. So restore_reserve_on_error() keeps the
> reservation in the reserve map, and free_huge_folio() restores the global
> reservation instead of returning it to the subpool.
>
> Consequently, the reservation from the subpool minimum is stuck at that
> index until truncation. As vma_commit_reservation() does not charge the
> hugetlb cgroup reservation, a later fault at that index will consume it
> without a cgroup charge.
>
> Reproduced with a failing UFFDIO_COPY on a min_size=3D mount, followed by
> a fault at the same index, inside a hugetlb cgroup:
>
>         hugetlb.2MB.rsvd.current: 0 instead of 2097152
>
> Let's fix it by clearing HPG_restore_reserve in shared mappings as well.
> On success, adding the folio to the page cache clears the flag.
>
> Note that we have to clear the flag before vma_commit_reservation()
> now, such that the race handling can set it again when we raced with
> another reservation.
>
> This has low urgency, as it only affects the subpool minimum and the
> hugetlb cgroup reservation accounting on min_size=3D mounts.
>
> Fixes: 1c5ecae3a93f ("hugetlbfs: add minimum size accounting to subpools")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

[Severity: Low]
Should the Fixes: tag cite d85f69b0b533 ("mm/hugetlb: alloc_huge_page
handle areas hole punched by fallocate") instead of 1c5ecae3a93f
("hugetlbfs: add minimum size accounting to subpools")?

In 1c5ecae3a93f ("hugetlbfs: add minimum size accounting to subpools"),
alloc_huge_page() ignored a zero return from hugepage_subpool_get_pages(),
so unreserved shared faults did not consume subpool minimum reservations
or set PagePrivate, and free_huge_page() always put pages to the subpool.

Consuming subpool minimum reservations via gbl_chg =3D=3D 0 on unreserved
shared faults was introduced in d85f69b0b533 ("mm/hugetlb: alloc_huge_page
handle areas hole punched by fallocate").

Skipping hugepage_subpool_put_pages() on restore_reserve came in
0919e1b69ab4 ("hugetlbfs: on restore reserve error path retain subpool
reservation").

Removing reserve-map entries in restore_reserve_on_error() when
HPG_restore_reserve is clear came in 846be08578ed ("mm/hugetlb: expand
restore_reserve_on_error functionality").

[ ... ]

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index fbe79ae4c0f3c..025aae6d0b72e 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c

[ ... ]

> @@ -3200,6 +3202,18 @@ static struct folio *__alloc_hugetlb_folio(struct =
vm_area_struct *vma,
> =20
>  	hugetlb_set_folio_subpool(folio, spool);
> =20
> +	/*
> +	 * On error, let folio freeing code return the reservation to the
> +	 * subpool, unless we consumed a reservation from the reserve map.
> +	 *
> +	 * In private mappings, the reserve map might not exist or already
> +	 * account for another folio at this index. In shared mappings,
> +	 * restore_reserve_on_error() will remove the reservation we are about
> +	 * to add to the reserve map, unless updating the reserve map fails.
> +	 */
> +	if (map_chg !=3D MAP_CHG_REUSE)
> +		folio_clear_hugetlb_restore_reserve(folio);

[Severity: Low]
Should the HPG_restore_reserve comment in include/linux/hugetlb.h also be
updated to match this change?

Both Documentation/mm/hugetlbfs_reserv.rst and restore_reserve_on_error()
were updated, but the comment above enum hugetlb_page_flags still limits
clearing the flag to CoW mappings:

include/linux/hugetlb.h (above enum hugetlb_page_flags):
 * HPG_restore_reserve - Set when a hugetlb page consumes a reservation at
 *	allocation time.  Cleared when page is fully instantiated.  Free
 *	routine checks flag to restore a reservation on error paths.
 *	Cleared when allocating for a CoW mapping using a subpool
 *	reservation, which the free routine returns to the subpool.

Leaving it as-is contradicts __alloc_hugetlb_folio() and
Documentation/mm/hugetlbfs_reserv.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-hugetlb_fi=
xes_2-v2-0-9bbeabb555d2@kernel.org?part=3D4

