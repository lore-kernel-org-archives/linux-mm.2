Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE86C606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2ywM4P1
Received: by kanga.kvack.org (Postfix)
	id 9ACAE6B06C2; Fri, 11 Dec 2026 06:02:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95E0B6B06C7; Fri, 11 Dec 2026 06:02:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84C5C6B06C9; Fri, 11 Dec 2026 06:02:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 608CA6B06C2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:02:27 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id DD592809E7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:02:26 +0000 (UTC)
X-FDA: 85531413492.23.8240FB9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 35FAB1C001E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:02:25 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E2ywM4P1;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796986945;
	b=Jdtqz7kloPlpWFyyA3S156qGPCy4HAUZ/HBcEgJSZlCkDugy9nQcLGBWDrpCh/kVJGdOfR
	cl3kFZEt8ztHxymClWLOWkY0/G1Q6klD4FOxhYbCGHLNBVsyIYMm1HB6SqRzvV3nMVLQm8
	1iF8q1828EF5fomVVuwgdteQtufz6kY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796986945;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VeR4HbzbdYaH+rFNxodG89E4HyPC2VBmg5ZxQGl3v3A=;
	b=tYmCfFvvcviTNf7JQQ9OuaVlXXcSyxwl1N4DZN8RrcU4+WVE2bUYeKZKAMxPGGNc4EnJ7s
	JsFK+5zYVo/0/8nuJbMVyw3pP29t2QSNflwgihQJD2k7OrtvbIULagBOWVPbL25YTALFVt
	nNtOp2nAWT+bo3RnDFsLTJADInh1x4c=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E2ywM4P1;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A302160211;
	Fri, 11 Dec 2026 11:02:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77C981F0092B;
	Fri, 11 Dec 2026 11:02:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986944;
	bh=VeR4HbzbdYaH+rFNxodG89E4HyPC2VBmg5ZxQGl3v3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E2ywM4P1VlpXcehrp8iXKmCh9bH6/ovWg7JNfbiJZ7OGwJeMglJDxz5IQ/P2OUdNe
	 7fcy+4t/v95b/BvA0HChjNVjVDZFTD1zjtV1aOQjX9Jl3bVkuZNJwG12oHeCY/iESH
	 vj3X9bpOD9SA/0cvCMIO6EQEBYmryl4Rlc9hOS2trrV5nj5XgcVU9bQnCgzj9zezu7
	 Rqm1XpuuJVWU9nGqWiFvFFs/6oqdG7BSDNjaNMmEagNbFsfpvpQEU04BOEa1ZJ/MOh
	 gEt5dOAABvFXiBaD32c3LXGZGghzkMIOaksQOz1fc9kcVL0wU+SjyivYbe+1wZHRLE
	 kRX31f6fS+76w==
Message-ID: <sashiko-outbox-263200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 21/65] mm/khugepaged: restrict collapse to common
 memory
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
In-Reply-To: <20261211-private-numa-nodes-v7-21-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-21-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:02:19 +0000
X-Stat-Signature: apw4sye5wxfqsyhjmtgw73qgq6fqnf7o
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 35FAB1C001E
X-Rspamd-Server: rspam01
X-HE-Tag: 1796986945-916104
X-HE-Meta: U2FsdGVkX18RrPlgGA3mlDd3pS/GqnRtONITQcM8h9xidU3mcAEVHJ4hWDB3MGU75gm28RztTALTQ/4fJt6v//djzdZvctJM2ntnJcvkpF7Ejr4Ac5p4vplvklRsDetPAWg2SGeiZgnddfroFAO/HMX9F15k56tFdBC+2NUTFxsQ4RfCLWsXFYuV0wAfUIaLOKxGgT5ehJhUbC3x/EQid1ph0CqX0Abue8DHWj+DDA/l/VBMcHeOMI1bP9cYpRtQktdAwCRJM8IpsHHekXgfwLkq6f/s5oKfWHctc6p23z16lCqVX4inaqfqQOsZtCvjyeHZz2T64X6r7k9PDjjyZXYukNFkINkY1Aq1DQa9qj+xtvU80rBI6d3RGmqXGSDaY1HwvKaGjtPxPWc7WKDmscbORLZ23HYCx/KFw4lAKiFD6rfSaDR/U0/5EQ5W10TVfTE0lzw64KMuKp/lrW1Q4VZdgg7aqmNZ515FU5pP6zXWcWAYNjuId3Na8MQlBEbzNWnHL1tjtxZ2i/RG743Zg5rpuhW+xIr3AKSC8M9GD+Ud+BWCoJuRkem0ld7YSWR/0TR0tNcqsEQxM7aJqA8b6zymWbjL135Vfmr6rmYqRWoFGI6IFRr5fvv7g86KGm2V5OBf4S/GJgjHJsegU4AWQK3M0jXUNBptdCHrXQHTE9t3aV2dR8gLqV3NNkb+lXhE8/IbqaQuiu5wVda3YNNlhMfUohN3Ho6d3SVAhwVwC1OmxuDV/UYre+P4RGKw53Khm5R4ImC5Y7AP74+jtXyAaFktzBMF6ldoGOnlRKIamnnNkYjpnqMID5JC8yHZxI84GbD8iLBePrdDCb8bN0aaicLTLh+JLt+eZdpNk1DiUlkEunsYVFDknDpSlj++0JYBr9CSRMVzyMzvJABVQPEmO5YWdpt3oMZZeBJEohArcyUUhKHhLDBaxaZII8P3zrx42GVUCL+/0nahDavWjZa
 9W9vstU2
 tJNao413sW0Fg5V80RBj1mr44AbqHgvBP0Xx5kOvDRp9ccNPBF3NoBk8zgPjVxHnvQLIqR7tZoaqAyqBCxDoFKjZWw4c+8PN/Nd1UblYk9RVBAMyx9Y6tZ9itkKq7bdNNXIqGh4HtO4V488Dr2z2I60yTqpHYfVyQhtJXk+4cypvJYzRAUjxom4SJKLYVyQWe6WsyssRdSdKeL25Xr4JAM6ocehGZVcNL4tnwG/sVmBv2SdhQ8SHoqhC8OoumGwKnMb1Sf2RR/Clf7SaQzgu3nC1MkheaBHKzrjlxpGyx9k50sCtGkch/ozRwHp4jcup3vlE6kWr/BCX12X/py4CCkE7d0nr6sxOalyw4VTpPqEVi3lUFvHeri1UCzEFiR7KYv6Qa+/ijcp/HW5e5jaRmgm6KU/lPPPqcpeL7d+gU0GhyrYNZyzSk+5wTHFlj8Q35QO9v7zoExZpv/qExReoeALNKwscvnG706VCrgmf/kUPaM64BwHuhxHieKC4EXkGuXB9FR4B929sUZn9RnQtBaQNQzwYIxJpqGP2CJeazMYe6VAsyBKgo9SZU+6o6TtTD188z/yCJkljhdfr8R/KGizEMFSiB/1ZH3OyzdDVhK82HrQ1LuhOdnLk37o7H+520f1idpPehjKMeZJa2NCZ4H+8qIKNNSF/iKlqPiSKdwCJvlI00bv/ecDMJjanCSm/yQAjL1rIK9VCCR/GKfqJrEiGMmthTlDQwB5+9xYrQjGHVsvykdpvCi6rCFXpkCyd7Jm8KjHbi7cGs3kZ2k8tVugJsntuBgI94lwwNutZO56eRbcCcl/L2f692LhLXPDrAGmX9un3QPmAdRejcWrUoqYLV1NEOPUPhHNpNMfAnBAVSUHNGBT4lrlX9+O8YGfN8oUvq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/khugepaged: PMD file folios bypass
  folio_is_common_memory() check
--

commit 0a08ff5c567f123e7baaa9939e35a6f8c40f861b
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/khugepaged: restrict collapse to common memory

This commit restricts khugepaged collapse to common memory by replacing
the zone device checks with page_is_common_memory() on anonymous paths
and adding folio_is_common_memory() checks in collapse_scan_file() and
collapse_file().

> diff --git a/mm/khugepaged.c b/mm/khugepaged.c
> index cad9cb7b39ad9..f9cc855e46660 100644
> --- a/mm/khugepaged.c
> +++ b/mm/khugepaged.c

[ ... ]

> @@ -2397,6 +2397,12 @@ static enum scan_result collapse_file(struct mm_st=
ruct *mm, unsigned long addr,
>  			goto out_unlock;
>  		}
> =20
> +		/* A folio may have been added or migrated since the scan. */
> +		if (unlikely(!folio_is_common_memory(folio))) {
> +			result =3D SCAN_PAGE_NULL;
> +			goto out_unlock;
> +		}
> +
>  		if (!is_shmem && (folio_test_dirty(folio) ||
>  				  folio_test_writeback(folio))) {
>  			/*

[Severity: Medium]
Can a PMD-order file or shmem folio on a non-common memory node still
bypass this check?

Earlier in collapse_file(), is_pmd_order(folio_order(folio)) returns
SCAN_PTE_MAPPED_HUGEPAGE before reaching this check.  collapse_pmd()
then calls try_collapse_pte_mapped_thp(), which never checks
folio_is_common_memory() after locking the folio.

If a PMD-order folio is inserted or migrated onto a non-common node
after collapse_scan_file() ran under RCU, or if uprobe_write_opcode()
calls collapse_pte_mapped_thp() directly, the PTE table can still be
retracted and a huge PMD installed.

Moving the folio_is_common_memory() check before is_pmd_order() in
collapse_file() and checking it after filemap_lock_folio() in
try_collapse_pte_mapped_thp() would close these paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D21

