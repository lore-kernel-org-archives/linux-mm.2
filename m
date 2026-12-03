Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8CB06606A337
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 12:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f82gml7j
Received: by kanga.kvack.org (Postfix)
	id D90B16B05BE; Thu,  3 Dec 2026 07:29:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D1A336B05BF; Thu,  3 Dec 2026 07:29:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BE3086B05C0; Thu,  3 Dec 2026 07:29:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8E39F6B05BE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 07:29:46 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 47F97120666
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:29:44 +0000 (UTC)
X-FDA: 85502603088.04.C28F829
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id A4D571C0008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 12:29:42 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f82gml7j;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796300982;
	b=eflKB2WOYyby/0IRR/KvQ/7YZaturgG6mD36Bt/+9iNk0qyIvUZcVyT2xsWRMl5viVknbF
	EERwOaNR+EWLe//7iJQ4j/bB0D21htWzHvBAB9hhPHA8VyDy7CoWYYz55M50cIylRxPIYl
	29AE337PMFwLjZpN+44rG+EK8EiX6/w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796300982;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HqNwVWiZkDAVrnqaBS9VWEIzKVeDeWonqGwr6RhlpS4=;
	b=4W1WYs0BG4Lr8sIRKrCemDWtZFN/HWJRpzoEBkdeqoZ4XJeyUpYfD8wyGosPKfrBeOQ6JO
	vrpYBkXOJqWPHlcIiCUMzaMEhJVl80snwiE8CYsysWgO9tJYqHMa7D0QDBIkI03dZZDLp4
	tHpF7cIHsaktMXoop7lWu4cpT1C/DOU=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f82gml7j;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3BC6560E17;
	Thu,  3 Dec 2026 12:29:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 137321F000C1;
	Thu,  3 Dec 2026 12:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796300981;
	bh=HqNwVWiZkDAVrnqaBS9VWEIzKVeDeWonqGwr6RhlpS4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f82gml7jXfSaWV2334TG9J75kdzm7/TrlabLo5HKzNFYry281RzDe0GsZ+43Myoo4
	 d3pptcW5PM5ksiZozuJs0fynUNbLZHYyr1dmOSctH62SsjMIk96e0+K+98fODYwjb1
	 o+HV/wBA7KgE1e++ilLXSNEhn39UhGoNlzJMomujHmtFqhC9QCEUgh3DbwY8b0/0no
	 taCGBIiABwbdtz+F5n0in1lqihVKB32/lgdeqn4qzKSJgZQ6LVNUZVweONmBShMqyW
	 KKOQUfksN6wOQNpyY1bdDoEjstHXV3YKi1x9BlUtC1KtdRDlAR7BDLLR4sRh3ACVMI
	 P6lC1PqUHHxGQ==
Message-ID: <sashiko-outbox-247753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 30/35] mm/hugetlb: unshare PMDs of a split VMA if
 allocating its lock fails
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
In-Reply-To: <20261203-hugetlb_fixes_2-v2-30-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-30-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:29:38 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: A4D571C0008
X-Stat-Signature: kkhodj59hpt8nf4k7h845js9477cq9rr
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796300982-422082
X-HE-Meta: U2FsdGVkX1+3RBvc49L9GwcvKUjLLQCsgJmiHLoCGKmCZejQFQ9KIuxHQVLv0XX9RxXS/CyAMBhv3iEldq59E3lu45DjQ1wrmOA2RUmDm5V+OxGKJmcM7hgHA5v6ck/0tmPgTcWrHq6FsVgzDvyDs/1x1ZJIO9aQTv2IEt0KVNRJ9eqZt1nRFfSfRMOq1+izMSPQ6s2g1jlnRVIh1QV3Scn4JK2dx9iEWKovvLV2dY4kpx+UETUEkfhOJZqZTP/iLxaCnWWsRsRIKZJ4kb+kcJvWgs0K53apbbsjp4qyWLDnqNjb0u8YlF1mmz+frSUC701xQ9TWAw4uekoVbitLjs5++VgQUFkmPwS0+khAlziwlMpkm70IQDCoPhFbva5Ld0pVNCC2PBA1//OjA17yYfj2Y24ZP9sg+t29mMSBsMIjlHFa3sLjdP2YJDkHeTSj0FvRBcC9QzyMW2DVPBphXVjsHKDnTxZcjvL5Q2V+rasoSQl0MPiwrcYvInwluEOEEMOUE4XUUFDnGMeOq2tBdy9vRpnLT9X3zvYaP8PvhiFTkP6NdU4XBjbvzVgyDsSHAI8AGZ6QUpOPUz7k3YgypaYfzgky9aaEdU0H85Qhz/UaRIMT/yuszmRfA1+4PkxBlpzA4jIEPOh/sO/H6E2tHfqFlKdqICs2LdRP6Vb5jwIEElUocK1ClTTClg/3FTPMzr4pFrEiod2hmV6BDUcB4RStDRiASaX6pmbnUxnf5dZJcjM49sNKA8SjYUFqflwSZcU+6fUnctGAz6725tmzR8K0mIGHJ+0giJyU4J5Y87I1wnkuWJ+zm21g811IwuGFfUrQt8N0z1xNPxTk980NaWW4SlQMhZ1G0Qjy9Oo8n6H+pxZi3RpIqg8fww+eEnHJ965JTHN8W+N3tW/VibczeQh7FVb/h730cBRr/NDDAs9teT7UgMnxuja/66aEho8mvLe/pBox51dlNXhqOz8
 9w5vQ8ia
 lS/wFb7SZ39lhQTbUeQ+PSinRZQLB45Yb8TLipNUSnhsKnHcBIzN+5dqGIBauyD+vUGEhJwOWeZ2tKunBHV8STOz7rRveoH+jC59PMp5x73U5NOh7kG5MinQXwzzmOA8ZXbRbJscEfXOHV7hIST6Rc6QnmMtehVe6XMLmcc23jXQtetn6EukElMuqsu5TXKB8bvxsBCb+rMglg25JOq5/lJbm3285Ws8Y1RCsLaf/eOtulMyjU+DvYZfbxs6rZKUuTN1t1t0dS0WVDeOCRVPP/VNTa6uaem/XaATsmGHlV0Qb8KzHchjkdVXXlVPjXTRMNUk3ncHulROFVgkNgLDY9XSnSwdWuxHLxgo53aNf+AKYEpZV0TlBh2QgU4tzb5xtfPBpVTjnwNsEfE/U0ne1DTTr+7AN309HCcW3PcTrgU1YBRg2pTXEVWuVw+Lmcia+On3O8H98fAqZQvwNt5pn8dIghyuM5GI3d+pQRadCyEUaoo6TtaQ3YzToMzEbI+eYyth3k8FlmBaj3moj1Aaw5EmiXKHQwGp3W317FMab2/MHAZgKdfNzZ5XO56AA6FLPF3u2yTcxyDOpykmT/eJOu2LzzsmcYKr6wzzGiB0P2EIdvaZiCYQd4ZNIwLrIzOsEV3BNLeKvBVAE371o+QbxNieslYA4dIDZykW661lKLp/ldOjuEBQIK4bldt42uqj3yGywFO3kFsAu9CQZSkMfE9KeUDXJPI/AMOBASwiXTqlRMk6ypvezr1hfp61aEQkEbDpfHfNpooIWoLxzJrZ2Ljqbgrf6QSgrRZSVtC7/DZnHn+yAXdv0Xm+ndr5LlIbcJguJLWue7gDWDmQSY/fYSg+2N1cd28TA0AnbcWM5lNnTUAsLN+0bg9K2DntkdV3NYNZmmKadab8E1QhTSuFYBuzo41tygkxQAsnWpfnrA2o4oSU=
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
- [High] mm/hugetlb: hugetlb_split() sleeps in atomic context on
  ARM/PA-RISC
- [Medium] mm/hugetlb: ALIGN() overflow in hugetlb_split() wraps start
  to 0 on s390
--

commit 75f9184dc32acb09010de15401fba05ecb4fa173
Author: Chris Mason <mason@kernel.org>

mm/hugetlb: unshare PMDs of a split VMA if allocating its lock fails

This commit updates hugetlb_split() to take the newly split VMA, return
early when the original VMA has no shareable hugetlb VMA lock, and unshare
PMDs across the new VMA if allocating its hugetlb VMA lock failed.

> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> index e529994ee9f73..1c7259d80615e 100644
> --- a/mm/hugetlb.c
> +++ b/mm/hugetlb.c

[ ... ]

> @@ -4920,8 +4921,13 @@ void hugetlb_split(struct vm_area_struct *vma, uns=
igned long addr)
>  	 * walks (except hardware and gup_fast()).
>  	 */
>  	vma_assert_write_locked(vma);
> +	vma_assert_write_locked(new);
>  	i_mmap_assert_write_locked(vma->vm_file->f_mapping);
> =20
> +	/* Shared PMDs require a hugetlb VMA lock. */
> +	if (!__vma_shareable_lock(vma))
> +		return;

[Severity: High]
Can hugetlb_split() sleep in atomic context on architectures without PMD
sharing, such as ARM32 LPAE and PA-RISC?

In __split_vma(), vma_prepare() holds flush_dcache_mmap_lock(vp->mapping)
across hugetlb_split().  On ARM and PA-RISC this expands to
xa_lock_irq(&mapping->i_pages), holding a spinlock with IRQs disabled.

Neither architecture enables CONFIG_HUGETLB_PMD_PAGE_TABLE_SHARING, yet
__vma_shareable_lock(vma) is still true for VM_MAYSHARE VMAs.  Both the
existing unaligned-split path and the new !__vma_shareable_lock(new) path
then reach hugetlb_unshare_pmds() with xa_lock_irq held.

hugetlb_unshare_pmds() calls mmu_notifier_invalidate_range_start() (which
calls might_sleep() and sleepable notifiers), hits
WARN_ON(arch_irqs_disabled()) in flush_cache_range() on SMP PA-RISC, and
takes huge_pte_lock() inside i_pages.xa_lock.

Returning early when !IS_ENABLED(CONFIG_HUGETLB_PMD_PAGE_TABLE_SHARING)
would avoid this.

[ ... ]

> @@ -4940,6 +4946,15 @@ void hugetlb_split(struct vm_area_struct *vma, uns=
igned long addr)
>  			hugetlb_unshare_pmds(vma, floor, ceil, /* take_locks =3D */ false);
>  		}
>  	}
> +
> +	/*
> +	 * If we failed to allocate the hugetlb VMA lock, unshare everything
> +	 * that the new VMA covers.
> +	 */
> +	if (!__vma_shareable_lock(new))
> +		hugetlb_unshare_pmds(new, ALIGN(new->vm_start, PUD_SIZE),
> +				     ALIGN_DOWN(new->vm_end, PUD_SIZE),
> +				     /* take_locks =3D */ false);
>  }

[Severity: Medium]
Can ALIGN(new->vm_start, PUD_SIZE) overflow to 0 on 64-bit s390?

On 64-bit s390, TASK_SIZE_MAX is 0xfffffffffffff000, PUD_SIZE is 2 GiB, and
HPAGE_SIZE is 1 MiB.  Splitting a shared 1 MiB hugetlb VMA in the top 2 GiB
when hugetlb_vma_lock_alloc(new) fails wraps ALIGN(new->vm_start, PUD_SIZE)
to 0 while ALIGN_DOWN(new->vm_end, PUD_SIZE) evaluates to 0xffffffff8000000=
0.

hugetlb_unshare_pmds() then sees start < end, invalidates MMU notifiers
over [0, 0xffffffff80000000), and loops 2^33 - 1 times without
cond_resched() under mmap_write_lock and i_mmap_lock_write, causing a soft
lockup and RCU stall.

If the process also has an unrelated 2 GiB EDAT2 hugetlb mapping in that
range, s390 huge_pte_offset() lacks a pud_leaf() check for PMD_SIZE, so
huge_pte_lock() misinterprets the data folio's folio->private as
ptdesc->ptl and can crash or corrupt folio->private.

Guarding hugetlb_split() on CONFIG_HUGETLB_PMD_PAGE_TABLE_SHARING and
checking for ALIGN() wraparound (start < new->vm_start) would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-hugetlb_fi=
xes_2-v2-0-9bbeabb555d2@kernel.org?part=3D30

