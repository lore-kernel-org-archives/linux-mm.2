Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3783606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekh+Xkub
Received: by kanga.kvack.org (Postfix)
	id 2824B6B00EF; Thu, 17 Dec 2026 02:39:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 232906B05B8; Thu, 17 Dec 2026 02:39:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1208C6B05B9; Thu, 17 Dec 2026 02:39:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DAAD46B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:39:01 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 558CF1C266E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:38:59 +0000 (UTC)
X-FDA: 85552673598.12.CF0247B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 9BCE22000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:38:57 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ekh+Xkub;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493137;
	b=CGYvbNZMXG2gphg1/A5KOOYDsFqPbwsNZn5MgJ4omHmFjG1SxaqsO3wFLXGsUHoZBEsoh7
	kmy9/njWhH3R3NHqG/mDd/duHryDwYygxznxeXOhnIQJnS5GIawetIlsuOkCbHHPo3FdKL
	5edi8dMMW9gs4PMIojZe+RynOfihxS8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493137;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3sGqeixo/oPUKBSrlH9J64pCsnlgUanckzHxPVGt1UU=;
	b=7REDMul6/2Qvlq2QHka1yzKM0RaQU/OtqltAy3iXwUNi8blajeXbfGZ5agPwpHshuiruJf
	azz7hSd4XR3qfBBJuXHS9JKnJbHstV1CpLVUnlGbQ9qO31ITFLh1Qfhm8/XmKOA0EVyWh8
	9dwTrGW/Kt4KthdhBV6mZhHiVAO4xrw=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ekh+Xkub;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E1FC3434C8;
	Thu, 17 Dec 2026 07:38:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BBE61F00936;
	Thu, 17 Dec 2026 07:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493135;
	bh=3sGqeixo/oPUKBSrlH9J64pCsnlgUanckzHxPVGt1UU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ekh+XkubnfLn3J51MdKvPc8xvIaAC+4lWdrspE6pCxg7+OlbIc5+vUkxpXb1hIe8k
	 oSG9fZ/L2iLzu7/D7RxdTwfn2wKfmNIDY9rs1AJeb4QaK5UgPw8UewUF7vVzzHioAo
	 Hb9njPNxzTqsFAP/Z0Z/jVkwfa7qQ8K0KZdYtlZL/xg59R3YsUeNZcAzjIPzdjDQAW
	 Rhc5BHssvydd5uJWaLT7u+nDIHzrt0zeSx3vfTf6XhK7kOH0mI8AohvWAcUoiBWCCd
	 ziYNgo28XcF5qh0XcKpBhZ+SzUTueBwmYCl8qwXLFuOE36GbJP5CKgEGlq/d82mZ8C
	 B2uxHg9zlMO4A==
Message-ID: <sashiko-outbox-274695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/28] mm/migrate_device: fix splitting the fault folio
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Balbir
 Singh" <balbirs@nvidia.com>, "Yang Yang" <yang.yang29@zte.com.cn>, "Xu Xin" <xu.xin@linux.dev>, "Xiaokai
 Ran" <ran.xiaokai@zte.com.cn>, "Oscar Salvador" <osalvador@suse.de>, "Dan
 Williams" <djbw@kernel.org>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Peter Xu" <peterx@redhat.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "John
 Hubbard" <jhubbard@nvidia.com>, "Saurabh Sengar" <ssengar@linux.microsoft.com>, "Wei
 Liu" <wei.liu@kernel.org>, "Naman Jain" <namjain@linux.microsoft.com>, "Michael
 Kelley" <mhklinux@outlook.com>, "Roman Kisel" <romank@linux.microsoft.com>, "Dave
 Airlie" <airlied@redhat.com>, "Gerd Hoffmann" <kraxel@redhat.com>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Anshuman
 Khandual" <anshuman.khandual@arm.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Jens Axboe" <axboe@kernel.dk>, "David Howells" <dhowells@redhat.com>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, "Muchun Song" <muchun.song@linux.dev>, "Dave Jiang" <dave.jiang@intel.com>, "Steven
 Price" <steven.price@arm.com>, "Rakie Kim" <rakie.kim@sk.com>, "Mel Gorman" <mgorman@suse.de>, "David
 Rientjes" <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Wei Yang" <richard.weiyang@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-3-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:38:53 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: jrypj5nuaowhhy4pmjw8qzrxak36yjcr
X-Rspamd-Queue-Id: 9BCE22000E
X-HE-Tag: 1797493137-662364
X-HE-Meta: U2FsdGVkX19TojIXXBUIEnbgQOIB9tZONqWaWdezAJm8ne2VCXrHA8Fk7nawI0kKvEJ/QHCZgJvgqdxneXvu9MAvvOBO3z8zpm6As1fbHvZU7ZaE3mTzmiYCicnXw8J3FSDuS+QP/e7QkfPbhoIB4OS01y1/c7I5/e6u6R+MZqyAiwQXEBGCLg3qc9mfzrgdvP65jP1HZHWz3x51Rnfq1uro+Xy5pzZpXL0t8AguP8315eZchHH/PXZrSXUx4ndpx8ZkZVwMBlxIFlJurxQmYJOPus1o6+LN6OgbOutKtYoAQuNLKm948z94M0gxqm4irQ5qlksCYEw1GHgdmy3RyNROeRxQs9s8BT6k+dbIJsabklCOJ75hJsECPEJl+3oe/p+M3YXig6b7vQND/At5+e1t4p8/zj9o9cc3YL7yV/JW3525j/wWDfLZYAO7ds+RmAoh+NXc8WISVjFuLPLVp3t2TQL5zkrkLQREz2vBtnZohTMWyOW0HiHKutVQVbBrVfpyoB/jthLvUrsxgjQ1ay1D5agMHjM5c9VmKQZs/H8iJzFo9x8jd93QKwbhGzJmN6567gncM7kzdJKTNsuNeVC0AyU8KZFiq4by6ywfMSa+EDAD80MHhsXiq9O+5QaW5hFEsPafu+BpKSh3xh+/2ZN0VxFydAGVfsJ29WGLOLyCAjPE4VrL7/RPZLuD4/YZ738c0yybDb0/XfSfzwj6pkKbf9u0YbDUt8wR8oABDyt2KHQwNyZLPxMawP3haBvPcYPZ5AyJ+/ya8uwe0u0KYPJMSCYoMioC5OoSq8MgrcM+ZtOuCQssX1TXsIw77y00BShRoztH1/03wKXgRoJR+rY0lef8uEqJgW7jTJjz5a2whrsmVKnkgot7Kci+f0Hk6fG4WpwbsL7UPZOAh7T7kHVL4mSyWkW3V6vvyU1xa05VEP1PgbspMHZA5lBDLmkEoALwjRVT3PYa7/xmsaJ
 jyxW67Wh
 Y3biqKj04KjGl+jPhrzGrK63YYLV9DF6M75zS7xXd1Wz8QYJJsvRj999Z5tZ2+QzdRsnPKCwR30Y2P/vj7Z1wbNCd77xtUQhfZ7+AYJGSyUSaQgKT+hjbSGYtH8TS5pkbRV7QGiMqqGg2q9lIbgWeX1kBhhn/338r7PzvbViFbEoNKXOkm/f1NzPjf72WzRtqB9qLXMwMM9Vg50rZDOXdolc0DBqxIYdVFu2QO+aDDicLtnLySfZQXk7ILG7WKlkop2pz4SzKyLpiPz9bVugEwQ9hfUMZxJOARMuQPpw6ICvaxMIL5fh8RW8ofAfFvwQZyS+WPU7xELDFO/JUy/Olae/05y2s0Tw618eVG8PC8zmk6nt+ZVuo6aQZg/xmQklrjW0C7ggvdBWwXKPRb80ToA4FsnTgYeTG8A7p2WIJyV74BDRLUA5UEg8eIfXO4i5Yc/VBvmFj0cnAwe3cwGtWNmN2WDdvHf+AwvXpWNzI+nY3M0aBviNRaXucIawonMpfhpzWkIC084gsjzqUExJl3EsN4fRmNYLWrGFyqpcX67z0W8H4SvWIzktUOETnGw3U5ieul5H7exkvPoOKZdtzRjxgEVo3hSvUMslN/zCwgVfgAXWzLKTtLbZhVQAaKdtoT7k9dUbvqfEQLK9giZ+SZ0rktYQawaqYMol8BJJrTjFU6xdxeMKJNoXqKsqQGQ9u82eBkDAyEIIpPE9q4QQVSct14zZ+Y0V02TOSNisOtXIbel2Ig4Y/YrOJdys6m86WyY6ZkICIRvrO0nT4zR7I813KI+aYlcJngobqkHl93rwPYxW69cnk8jWA/cnbGpw/K9ZquEX6F+O8u28NRH+1UpMdRu+HT1YpXjSp0Aizc4wQlzHc8yUfODuMUdmxM+3M891azA9pAMODJX51PD+FCqgYJFIGSvWkftdB3tB96f4uGtkYE+ph7uPYKg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: unnecessary folio unlock-trylock in
  migrate_vma_collect_huge_pmd()
--

commit 265b7eda9660bdf5ef14986ae1d2616c35813527
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/migrate_device: fix splitting the fault folio

This commit fixes splitting the fault folio during device migration by
using migrate_vma_split_folio() in migrate_vma_collect_huge_pmd() and
temporarily dropping the extra reference in
migrate_vma_split_unmapped_folio().  It also factors out
fault_page_folio() for looking up the fault folio.

> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index c7c7752657298..4f2f9f5576005 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c

[ ... ]

> @@ -222,14 +227,17 @@ static int migrate_vma_collect_huge_pmd(pmd_t *pmdp=
, unsigned long start,
>  	spin_unlock(ptl);
>  	if (!folio_test_large(folio))
>  		goto done;
> -	ret =3D split_folio(folio);
> -	if (fault_folio !=3D folio)
> +	/*
> +	 * migrate_vma_split_folio() expects folios other than the fault folio
> +	 * to be referenced and unlocked.
> +	 */
> +	if (folio =3D=3D fault_folio)
> +		folio_put(folio);
> +	else
>  		folio_unlock(folio);
> -	folio_put(folio);
> -	if (ret)
> +	if (migrate_vma_split_folio(folio, migrate->fault_page))
>  		return migrate_vma_collect_skip(start, end, walk);
> -	if (pmd_none(pmdp_get_lockless(pmdp)))
> -		return migrate_vma_collect_hole(start, end, -1, walk);
> +	return -EAGAIN;

[Severity: Low]
Can unlocking folio here cause a spurious 2MB migration skip for
non-fault folios?

migrate_vma_collect_huge_pmd() already acquired folio_trylock(), then
unlocks folio only for migrate_vma_split_folio() to immediately call
folio_trylock() again.  Callers without MIGRATE_VMA_SELECT_COMPOUND,
such as svm_migrate_vma_to_vram(), hit this path for every PMD THP.

Besides the extra atomic round-trip, folio_unlock() wakes waiters; if
another thread grabs the lock before migrate_vma_split_folio() trylocks
it, migrate_vma_collect_skip() skips the entire 2MB THP.  Deferring
folio_trylock() to the compound fast path avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D3

