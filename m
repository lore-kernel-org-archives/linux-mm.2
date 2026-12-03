Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB195606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PR4M6uKA
Received: by kanga.kvack.org (Postfix)
	id 022CA6B05BC; Thu,  3 Dec 2026 07:29:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EEE0A6B05BD; Thu,  3 Dec 2026 07:29:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB5C06B05BE; Thu,  3 Dec 2026 07:29:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5D0F16B05BC
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:29:41 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F05AA1A0620
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:29:40 +0000 (UTC)
X-FDA: 85502602920.07.21C8DB5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 58914140011
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:29:39 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PR4M6uKA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796300979;
	b=kK1G5Yje5HFol/3PSebS/sHE+sVGvJm7aMth7ZQZybnFs9VM5ZwvZoljDK1JB3cPeGfGu8
	kJUuRoIlsXgGtEag2/kaFbvLQEAe6PemPXadOEv0zZXM7W61JaDrwdc74X3hv2is74YgUO
	ZoHbnvlVwH3DgMH5nf2Fmi4z+WMAfI0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796300979;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I5Dg4J4B8ciTCKkdT3qbVR6wMtnRN/BEe9F29CJ1uaY=;
	b=LPu3y5h9QquD1Dt7aofboUfy+pAE5MLF9FcpbYBF/5qvyPc7jTSo+Me6wBBW7sAPFj+6oN
	B7g8GUyJgWxK5Ib8Kc9k8YMp0zp2+UvJYCSzzFNOcNNf0q/kVc9+CNWo8fEQiqzujBNDz1
	380XifLK2jOfC2jbi3avm5yZhJ8V3SU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PR4M6uKA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BCFA5444E3;
	Thu,  3 Dec 2026 12:29:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BE691F0089A;
	Thu,  3 Dec 2026 12:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300978;
	bh=I5Dg4J4B8ciTCKkdT3qbVR6wMtnRN/BEe9F29CJ1uaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PR4M6uKA3Q5Om1yLtPNFOReC7/58RY8pVhI/R23OdwkxBP5iCu5J3cI3HPxOezfS7
	 9bPyDz94KisxHkBK1KLew4B2V2Q/ZCa0CMR3tUM0hefOESRZPA7cJDkwULkQO1/uZx
	 qd5KTCoFUrkjC6uBUjVwWrl0dN7zMSLngQgdKcUtyNtBc5DLRRt+QjP4B/J0b8Jznf
	 A38xJ51dJUh2uI9PoPEa3FY4ypF1WvkoY85Vck0Kblv5K26ANNmw3WId5F9BAuCdxA
	 1KVfPeUB0MWTWhZUmULjgHYVdFL1zpnratydninxiPypfUbuZ0PRs1lJv3rqxiTagW
	 vf/1E+fJXbGAQ==
Message-ID: <sashiko-outbox-247752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 29/35] mm/hugetlb: don't share page tables of a VMA
 during mprotect()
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
In-Reply-To: <20261203-hugetlb_fixes_2-v2-29-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-29-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:29:35 +0000
X-Stat-Signature: 8yaqds4y1kar3be3tduqqd4bjk8ub7g3
X-Rspamd-Queue-Id: 58914140011
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796300979-383346
X-HE-Meta: U2FsdGVkX1/L4jVtH9rloqhCKLB03a67SOxWNYAsuVfOPbcq5zLOHLHnaVgsSu5RPCAGSD0EEw62YQSglA3xV3h1ht8Y7XZ1GIdh87I+8yG6KUFgez72tbMT6IqMH2gjLH7l9OQ1+P2igHCHXX4BIbhEq4zZPHl3FIJXCUKEjfl9j1ZobRjYC+eeTfq/3KxGxxwlAFNXIqZ45lspXnwgHPou1S+6r357l3XZo1JJ107pP6rEeYXTEcBkBMaQHZjgAODXvgAnxwg8oJpM5k9TjRXN2DZTcA6idMqJT7SJ7bGBpoFPh4yEMJac4VoNZtNFj/hvzhrFBX9FoReo02EVWhFIiJogtWnWP4BfHjfO++TItBa/cg9x0CCIMzpJrg61xB0tK49gs8IisstZiV1YZdU06h1hoSs/Tua1Z4VdXXfNlEY3GkhvmjReheWrFyOUvl5t4mACoWt8/xvwsA7H+avIFz3z7wv6yLvrR5ScuF+COpGvFFBHjWFT4RxyeNA846mGLlVMcqo0frhiLqL09zbaY/pU7CCIEp3ommAjngWJqx0tz3JKTyPR73Tj6/OCgQAc6OyuqYlql4gfAnfnXTVQ8c51WVlxkcN5vPOwoSoTbDLWvUHfCbRKEOxjUVHTc5sxVgTgU7JAlcBAnWC9XXYx0ToqE43s1FimIs3k7wzhCdLx7vB5CnwidMx0JmBWpUY6YXJJoP6lq9wUjMx+inzW7PrYVyXeL7xfuGbRY41SLtKGPRe9AJVsfadTngfkMj8+LXqtyALfcsAES0rYa6JTZolSVvMmQOqx4nXbcScHtL5kChrgV4L57SHPNNWSXI0oV1JN8UHJMT5BQDy9rWF5EOeycV4U4bNFwLmIDBeyTnYrOexRCnpHOysZg414G1XwtJ0ptMaZ+Y6JuNljN/2R5OAIWqdRrEtplgTNcrKdNqiKjncavXNQI6kt24NHJTUjYYibqLQc0uwiuKg
 gwuWS9Gs
 kfiNnkBEBoshQ1zKQGdYCxouIU5/4m9F2TLifUthiozxheoo84qHFe8zmlq5/ZKT9/K3/XOEU7EP+hd9S3AGStVwfhHKdcVu6hICEcmXC2vZH0bEVriJbyU4DBmpQu2qa4F4o9BUPVZSzbDMy3Mk2vCl6mLc3V03lsO6ANyL/ZsT8HaX73hcH/Tz77hUoH/b0P0UWD+yiHKuZBGbv75DzAwbxqTv+LgPQ0twYnpwEqnZnBYSfW8RnlGHxHTFcGczAqJyXTK2+hQDRRK5EgkcEfFp4ZGYgoz5wyBub/+FApaC1XfNOEz1iM/Q1pAuLkwzUn3j82F+9vWSq9kWRzQgP2H8xbLQb0n8BgH16RCP0DEZ69RVSVnHQCWHk4ml3vah18xGVOkp5J1G2iNcIUFN+JVLbUz4n1q168ze+u+se96tBK7wG6ix2lQmCuyTyFx3ynaF9TXZZTpnPxy+qx4ezGrgRacofjJ1uHuG9j9j61huVYvNU9QISbIQyJxISkCdf9bgydRz6bTCmriBBWgF4wq19YSwf8lLZJJUauRF6oJ9becjXEJ1QruoDVOvGdkN89UTgj21dJzeN4dpDgstueOYCrkBKX9w2UtUZuqQkQU9Bi7QizauzizS1gqLH3clroAust4q2/l+qehD7mcc0pKx+xJBLfIpo6rAO3RFPLgTGxKqChsXTrnBSriMi8tgMbsLhRH97v56BTxeTxxwP4IYq1c7sGSGgSoo5Tipeb+mckMGe9DHtdDnejCs2Ldx+zx0Uhi7/lM9O3pGODuDC/3IgkO9qWWHu9BbgBW/EhKnuTak5X4Bui6tXK7/hl7h46EZ7mIqonUm12bpViqap6H8OCHfho2B9MwPUeXJABI/2sZMR9QS1p3d92/bPiMxvfVVrZCYXSUX9CTqsyP6go7Ve0f1AQBSlZK38Vx9OUpvy9D0=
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
- [Medium] mm/hugetlb: unconditional mmap_read_trylock() per VMA in
  huge_pmd_share()
--

commit 7cc2082640f3ff384fba3f898a1612b0c39ddaf2
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/hugetlb: don't share page tables of a VMA during mprotect()

This commit takes mmap_read_trylock() on each candidate VMA's mm in
huge_pmd_share() so PMD page tables are not shared while mprotect() is
updating that VMA's flags and page tables.

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index a23d36e7b8e93..e529994ee9f73 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c
> @@ -7303,15 +7303,23 @@ pte_t *huge_pmd_share(struct mm_struct *mm, struc=
t vm_area_struct *vma,
>  		if (svma =3D=3D vma)
>  			continue;
> =20
> +		/*
> +		 * Stabilize the svma flags, as mprotect() changes flags
> +		 * before adjusting page tables.
> +		 */
> +		if (!mmap_read_trylock(svma->vm_mm))
> +			continue;
> +
>  		saddr =3D page_table_shareable(svma, vma, addr, idx);
>  		if (saddr) {
>  			spte =3D hugetlb_walk(svma, saddr,
>  					    vma_mmu_pagesize(svma));
> -			if (spte) {
> +			if (spte)
>  				ptdesc_pmd_pts_inc(virt_to_ptdesc(spte));
> -				break;
> -			}
>  		}
> +		mmap_read_unlock(svma->vm_mm);
> +		if (spte)
> +			break;
>  	}

[Severity: Medium]
Does calling mmap_read_trylock(svma->vm_mm) before page_table_shareable()
and hugetlb_walk() cause avoidable cacheline bouncing on peer mms?

Each trylock/unlock pair dirties two cachelines in svma->vm_mm (mmap_lock
count and owner) and contends with unrelated mmap operations in that
process.

Because mapping->i_mmap holds all VMAs on the inode, such as unpopulated
VMAs after fork(), concurrent faults in multi-process workloads bounce
mmap_lock across CPUs for every skipped VMA.

Could this pre-filter with page_table_shareable() (using READ_ONCE() on
svma->vm_flags) and hugetlb_walk() under i_mmap_lock_read(), then take
mmap_read_trylock(svma->vm_mm) and re-check svma->vm_flags only once a
populated shareable candidate is found?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-hugetlb_fi=
xes_2-v2-0-9bbeabb555d2@kernel.org?part=3D29

