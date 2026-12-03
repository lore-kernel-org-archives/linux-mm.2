Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C83DB606A338
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYs0QUPZ
Received: by kanga.kvack.org (Postfix)
	id D1B6C6B05BD; Thu,  3 Dec 2026 07:29:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA4ED6B05BE; Thu,  3 Dec 2026 07:29:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B934C6B05BF; Thu,  3 Dec 2026 07:29:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2AB346B05BD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:29:42 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3CF95403A6
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:29:38 +0000 (UTC)
X-FDA: 85502602836.17.DC721F3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 96A61C000C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:29:36 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CYs0QUPZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796300976;
	b=XAVuZzgoz8YjZ1Jxys/GxVnNpmz8Da+htH2UoCwWxwSNozx5IN65tE4qLAx7PW2JhLV68t
	Kf2fKz1SppWUX2WdTZNZRMgAgmYH9FZids70yYLIKOcyuj+5oY3od6lTsNO6y0Z/X3FEYR
	tJmlPVJs5IThfqlzoLQGNi3aTCJekwM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796300976;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IEBz4bOoOnvgDVrUF+F3MRHGyGjHdqL/96JOUy/b/kg=;
	b=FgVqvYb9LZX7GH4SYjarvSNqM7Oqv0OPqqJ2cjgtpm+P31pVY2wBvi8B71WnF/2eZlliXo
	xnbe0vNlGlm1w9nyF1+iqokuJhIukmGzLh9+1reybdctx2BmtyS81MWlt+2rw8RcjYzcT8
	9OXV6JWXIgOk8ua113+u1EDqa/eJCrE=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CYs0QUPZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DE10243683;
	Thu,  3 Dec 2026 12:29:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC9231F00896;
	Thu,  3 Dec 2026 12:29:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300975;
	bh=IEBz4bOoOnvgDVrUF+F3MRHGyGjHdqL/96JOUy/b/kg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CYs0QUPZjOiuayZXMaPmxhFf4SDSrzCapN1JB1XUfIz7sq17ts5GyJJsYuh6nzKPv
	 uDhJxxMxCMlnjv+x6nWF70XFhgA+ira3IBLR6FnK7EgsX0mZCISZ+U4qfEvDptPnan
	 iyA5STz+75CAlR+YsILEUZDHu8+JUIDw26C/bK+xFSjQtiCDA7KE2zjp3UJsBgFnTE
	 yoWH9SVNpOu+MHTWLq2AwwPIB2ygdt39NHGyYbVfgZLMyTId22P8/lsb9L5ZuFKgu4
	 cpAXi0gZLw+B2u0rzWhmDl/L8umnfZCssbwTjBNGdlq4ZinD5fUZgB0thvkoDvsGAq
	 mOjKY6I3mh/FQ==
Message-ID: <sashiko-outbox-247750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 27/35] mm/hugetlb: only check PMD table sharing for
 PMD-sized folios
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
In-Reply-To: <20261203-hugetlb_fixes_2-v2-27-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-27-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:29:33 +0000
X-Stat-Signature: me4etqiuaa91us8ak9em9idzzhck7zd8
X-Rspamd-Queue-Id: 96A61C000C
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796300976-928247
X-HE-Meta: U2FsdGVkX19bAkhr3ywR/JCwRO6Dlx/EJ9W9B/qL/IzBNKgSH72qo12Gr5RaRQCw1pdComNAojw+AclGm//EKUTg2ds3Usqdz5wejSe55MPy4krrpc7mHj2Rlo9PwSBk7AcwBnGNEFdwh2PfZpLHzPWIaH8YmA/Tlj1C2LPdvNddDZnp5vM1R0toei+U33zFXvonIlLQj34ofWbMEeZGC5mE0u4xz/+p6RIFd80Mt5ylc1cySX76swHInRo07U7xMiMMADHr+pkh80qXcGT/vhRoqFsb7Rd+mAJXqBMechdUUxlfJ9gIAX+12Cl3uXsOz3TD7e+XqDB0XQgon3hPp1s1sJc1jxr7qpJYRiYTvG/t2iikgpOE1TFoIW3U8BoGQWt6U74da2Cn5Snnw/qNPio1iZx2yU2ofZlfqwIx8kOS9I7Z+tXYyy/nkH45BrY5WdDv3EURtFJwTtIgi94cUmoS19MMp1XKbhwEqauijaEjbRIdUqTQ8xDIPI4gVwDNkMhHTpAb3DFqX7bFRctTah+/9sPAtJlSrpneCIukeNvoilEhaPjnEpuvHfEadnOnEBHO7vE5ea+mLwTZdCv1eAUZL2aFh0WEMwE5QH6sNrpaQAterNaAqJ1rul/0W5Azhr/pzh3gqjvG956cZnrXGKz73OVzhGn/6asrEMehCyy1aXBFj3RugdsC4QIRoIMSy8t1SC8S1/OxW+19HJP8qQyeIvh9IjkKdJBQ/YbW/ug25sjMDOuS0R6dILB2BYH8O2QSBMU2COa7LoJpM6F5rBt7Dsopa9HWB3Lcw4Y9xOEQ/oa99mCXdKOMnFtiGUhhO7EEyQ1z7rmf0PHUmYMtjjaLmwynI7m7dlNHo9KDsjpPXMI98mdXU/LWKbPFnNZZpzBKd8CuuuUCv9CEMX8ImzPDOVOGRPhFp7GJnWpzA82BAROQyktyhTaUb4NFLH9nyeiPN2wnKXLQAKy1kOW
 XPaVNd+k
 bSZnO2buL4pEHYSJUiemKi1S0l1YurK//7g+HwY/2KKy0QqyS7bPdNIMJ2jntoBVE3Nz3BnBhzX88kiF6iQmGliMC3f9VuRvJASmXFbX/+GF0rdLYHYfnXzAlCMkfeU7z+8UEGEEHwJAEJM3J1cuigVXRkKI0unkVFH5AXu6n2OQWpRKmyygNPXsyfhkRehLo/dhnIP/mv/0Ol4Gm5z75S7iFlN6z2jF76cpl9a2ZXcuT7q7Rrc78TJqu3mpn6egPa2UZzHdekY5gt3qbMONGohc0o7KSuLru9p4J5IMzSCB2MrEoJ9Vvc85DKR4mf4O0WVJFT5GL6a70WEBMiCj+XpwfPjmBEkBz5fZGDFJ9s455NvscQxeBbMeK8c59Je9mTkivL7fPgvJgYwCbT1RaIHC0yFlH+XdjGT6H6Lz6LTaWIwOxVa0zSFoYbIULkEt/FORmMhwMmRwgdU1f0mxlDNhzD//SNPpzkzfrtOuggxOWeJt3PMEdRY+xGZffp+f+/svl/iWKbv+S0zCI/SWR3THihLTL5gM+CubURsvjy0RPqy1yGAA4tC//EiIiGcIDZSZl/Dlvp0KoJnX0WZiKAwCAhBLRghPV2e1rC6DXRo14bDrkmSbD/dU0grqAkVX/N0S+soSqNg9vb4NI79zfKO0DdGLMCZwCwgRY2ytS6RlIDPedTJTIOtGNvilXRdq58DlEJyJnQF1PK0ImuHEEuQI0EFIkJ5QwahKT0AR5PKgqKIfOfpXySh13L6V674Esxor6A7SEwoacD9Q6bmbdrOiBIHDqamjkJ7V5uubgGmBsZjQyKazp53+O6EhZmwi/q3UwWRXlILO3DsT/RADmoUi3BRg6VXYYfVHIy5vTuPDHO3pD2+RmJ8k2LC9dl0ThXYbdmk9Mr03Y4dGVJmZwHC8/CFjqOkai/SyqNx4cbVBJLV8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: update folio_maybe_mapped_shared() kernel-doc for
  hugetlb_pmd_shared()
--

commit bede3b675b31c20070ddfc902b25a666f7cf92fc
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/hugetlb: only check PMD table sharing for PMD-sized folios

This commit adds hugetlb_folio_maybe_mapped_shared() to restrict the
hugetlb_pmd_shared() check to PMD-sized folios, and switches the smaps,
pagemap, and mempolicy callers to use it.

> diff --git a/include/linux/hugetlb.h b/include/linux/hugetlb.h
> index 0d5414392d870..49dad5ae57512 100644
> --- a/include/linux/hugetlb.h
> +++ b/include/linux/hugetlb.h
> @@ -1386,6 +1386,22 @@ static inline bool hugetlb_pmd_shared(pte_t *pte)
>  }
>  #endif
> =20
> +#ifdef CONFIG_HUGETLB_PAGE
> +static inline bool hugetlb_folio_maybe_mapped_shared(struct folio *folio,
> +		pte_t *ptep)
> +{
> +	if (folio_maybe_mapped_shared(folio))
> +		return true;
> +	return folio_size(folio) =3D=3D PMD_SIZE && hugetlb_pmd_shared(ptep);
> +}

[Severity: Low]
Should the kernel-doc for folio_maybe_mapped_shared() in
include/linux/mm.h be updated to point callers to
hugetlb_folio_maybe_mapped_shared()?

It currently says:

include/linux/mm.h:folio_maybe_mapped_shared() {
 *    #. If hugetlb page table sharing applies. Callers might want to check
 *       hugetlb_pmd_shared().
}

Leaving this unchanged invites future callers to call
hugetlb_pmd_shared() directly on non-PMD-sized hugetlb folios and
reintroduce the same ptdesc union-aliasing bug.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-hugetlb_fi=
xes_2-v2-0-9bbeabb555d2@kernel.org?part=3D27

