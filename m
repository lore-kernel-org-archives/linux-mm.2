Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1EB36606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 18:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wb5/ioRl
Received: by kanga.kvack.org (Postfix)
	id DB5FB6B05B0; Fri, 11 Dec 2026 13:26:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D65D06B05B1; Fri, 11 Dec 2026 13:26:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C06986B05BB; Fri, 11 Dec 2026 13:26:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 510D26B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:26:14 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D12984043B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:26:13 +0000 (UTC)
X-FDA: 85532531826.30.554F3E4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 22B7C140004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:26:11 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Wb5/ioRl";
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797013572;
	b=BkrXLF76DunO7PPa2ZbUuEdepOzr3I/f9QJ2oHrflJUeg/ChIZhBLyRqq7lPjG+KNJgzSc
	napY4OEiuFVlHusIZ7FFx8SayvD37M7fpU4eab0VgKW4rMQd9AKVN7d7bQ9qLZifzdvSjj
	WA6wx2/5cjlSrJfNVZpBQMAuU2nhIlU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797013572;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EhFcCYwG053lX4l00Y//BvqZT6sYsu8cVaSJc9GdOjg=;
	b=6VNfVCOXVMza3BTQ5Kjy+9Uyvkga/h8v/tWN9doFi7NzNX2qg54ZHUy0DH28UalHBiWSw/
	3bCMNHItQLoQKNBudrC0smulKBl5azlIAmc7OgPNohDTvRWshyYBxpfVxX54pGkTCDmklh
	b40KeJkQiq7TuPlKkVDzg95W7CjOU7I=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Wb5/ioRl";
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D0A745198;
	Fri, 11 Dec 2026 18:26:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 465E81F01562;
	Fri, 11 Dec 2026 18:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797013571;
	bh=EhFcCYwG053lX4l00Y//BvqZT6sYsu8cVaSJc9GdOjg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wb5/ioRl0Cm8cPRE2wxciEUIJmJSNviz+80RGw2gINGS/jLJVA9er2dRVoITckHq1
	 xGXcN93IrXKLDAiSYFBQYdBO9V0WG8kdZLbe/IGXuxEKRcRVIvn3d8H+OlJKs/6sCw
	 eCrQWPHSObem0UXrW+75T68cpgm1y6tWgVX4PFlxLE76W7FhwkZSwp9N1fSjEFqmMH
	 92w6XY2aqDsbtqH2algDK6371YWJHugtGi/1w9xCDmjk2ZB8wKAfgpfVUgC2Nw/mTr
	 IqyQ12AqwMjow96XwXI8t8veSLph7PX2hC9Jy9RGIPHLX8VRHUah9AO2hc1F2fkNaL
	 kwBfamfQiyq0A==
Message-ID: <sashiko-outbox-264287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 57/65] mm: restrict explicit migration to
 N_MEMORY_MEMPOLICY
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
In-Reply-To: <20261211-private-numa-nodes-v7-57-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-57-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:26:06 +0000
X-Stat-Signature: q6bdpcfwsy4i8daoss96s9ng7eitt9k8
X-Rspam-User:
X-Rspamd-Queue-Id: 22B7C140004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797013571-213321
X-HE-Meta: U2FsdGVkX1+QKabPLAc7WKE/4TFNIi8ji5RUqAxsaEbiwiQ+hxYcSSTlPAXoVu0fgehpG32OmSURVH/RB7un6eI+SIrnoEEDucAW3J1pMrIzxt1KCwaSdZgy7WsMma2MQjZiocueeI5eV4zAaxumvVUm+bX5ZAcaSH54+LgBxUfRtPpxHVL84wOGRZPpuqcMwYbVxRl0E2xNjc3tRnYba5Q+SUAmnYfZnFEf/UFG7CoWDXbltv02aD3Pg8PFXBRSEuhnj2y+LuggFncoksWAF0UDvkI/2/o76wulG4vDeKX64XzxEULgm/69rnh3WAuE+US+rkhsV6Xc9qlShkyrhZpfP1wlntvcq+OuOEXvzqHkafUayK1qUJoCGYDPC1eG0HU6t1IMhCBCnckJOmP2v43/+eM0a3xWQf0jzW/GyzKLpJC+XLhh8QnaBOVFqiA7aB1z7glI8MlnquVyeVqy8CO9bWKra9u4uYrDE9l1OAo7l9HVyO8q4N2UXJL4CHQSuOWKu7xiCeU66hbmwdbL01gq0QtHw9+MBXYhQUKTozfk2CV+bkZQOlXE4BVWHMVxFF47wg6dppVn7shl6tOci9Osu54+DPeCU3C354JiDtGhx1wfkba0OAdKCyDCVC/znc4k9dvcmyHinXOx6x8C2pyfphYTj2kCfLbwAQAi6XFhkvz3/C/w+BbCB4OAysM0ig5Bt0PlLo68ZoPM7GsKdp+coWYW+XeTvppTK/0t2UDmm4YSdUwhQjrY3chPMIt/oC/WrlSaPiB0dHfT9OGEimQmLIaZAc2hvUJbYaeG+KA745g54EzIzoocWPgjlebUBt5OZWbtUZXn0SIUe/sHLzTdp0opRfJ05OARtHr08aXLYRmdlefWY5uHyxpBT9TjNf9sw/Ovf5C7BYlKBRKDUfifdyMFobxvJ/b+ZLD+f4+hPkw2Tp2qg/4fjKAmT0ipQc2xauWO6n/ajUadYxi
 buzZGuK1
 K4/JEMiDB5a/b1+WAUMCJyfDPU7km3oAI0qKjczTODBhrrZxI5W86tSONPSwiwUxtvzQtdgsKws57Caligh+v1t1f5FD+lvdxmWMEr8yPaZgrYyp58+WsuAeqUVL5m5Q8zHqmnL3DRhqipnMGvtZBJca2R3nGdEsb6VjBDjV3A5OIvyPYWkbWxQeDSwZnV3jp1aDli4CoiiGx3Z0b3pKRQMQO8pdokFp0gooc8HlQ7hgeV2bVpSqFaKJYBikfv/IkjAPCfiyDjI4xdE8Fs2SRAISA4U5DokuevJC74NwSt4NEFCICzScwbkILv7h1S9OnHZe/h5KSie/knBxNs4Cw3dHBQYBl3ByUss1eshN5hj6W6fhlVqKtNtBUYZ1bYvIqnR/uHAGShy/H3zFvJ8VKN1JWQVdxeups2Dmq+WQRSKyygBOUZ3bF22VcWVGx/wLQ+fc0FDbHcLxy4bxCHp0XxzsfY7CDwPSbq7qR4bV8kAbW9wqkkXC85+0Vfsho3FGOnQNhEjvUTrvf3qEU/p0JBOpNWJIDNOJ/ZRPEEo9qafBKqopRpRzaCh0R6PIK6PNhnUZ3+gWvn7ypMAIDagPU6EcXtuPZjbkCJDOZ+78rO6yXpUIkYIWSfyvlhCEZd0iltKGenWw/3DKWTubTM1E0GY2b+yDD4zFiT5ADi0wTBd1EaVTuh1sGI9xeedf9hOPagmCRZBPFEKUMIq7BOdbE+Yi5SjVQ8vZDq1ro9czh2jlrD5tJb7qC5zYXW8qe51O87r8Gh43/I9OeldUpvjunhR8WvFcNt+b6m/NQWTRH2rF7ogFUuiWi8G0sIEUpvZ6I6WWwayKzWoExpk0wFJPuLMwOsgI2Wf6yFrZ+ocK88MHtjOI/dgKzwDrCkTS03JtkghWU9/dyOLt+xP7YDrpnSSqwWEbDjh2F++IpEoQM+xUFF6Pl+ZlTrXOQXQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: folio_allows_mempolicy() exposes private folios to
  cpuset_migrate_mm()
--

commit 46da68807ea2104106c6509b7be64c35688da602
Author: Gregory Price (Meta) <gourry@gourry.net>

mm: restrict explicit migration to N_MEMORY_MEMPOLICY

This commit adds folio_allows_mempolicy() and uses it instead of
folio_is_common_memory() in queue_folios_pmd(), queue_folios_pte_range(),
and __add_folio_for_migration() so explicit migration can act on folios
on N_MEMORY_MEMPOLICY private nodes.

> diff --git a/mm/mempolicy.c b/mm/mempolicy.c
> index 1e3a39e2cced4..42afffa0e7409 100644
> --- a/mm/mempolicy.c
> +++ b/mm/mempolicy.c
> @@ -709,7 +709,7 @@ static void queue_folios_pmd(pmd_t *pmd, unsigned lon=
g addr,
>  		return;
>  	}
>  	folio =3D vm_normal_folio_pmd(walk->vma, addr, pmdval);
> -	if (!folio || !folio_is_common_memory(folio))
> +	if (!folio || !folio_allows_mempolicy(folio))
>  		return;
>  	if (!queue_folio_required(folio, qp))
>  		return;
> @@ -767,7 +767,7 @@ static int queue_folios_pte_range(pmd_t *pmd, unsigne=
d long addr,
>  			continue;
>  		}
>  		folio =3D vm_normal_folio(vma, addr, ptent);
> -		if (!folio || !folio_is_common_memory(folio))
> +		if (!folio || !folio_allows_mempolicy(folio))
>  			continue;
>  		if (folio_test_large(folio) && max_nr !=3D 1)
>  			nr =3D folio_pte_batch(folio, pte, ptent, max_nr);

[Severity: Medium]
Can cpuset_migrate_mm_workfn() now migrate folios off a private
N_MEMORY_MEMPOLICY node?

cpuset_migrate_mm() filters mwork->from against
node_states[N_MEMORY_PRIVATE] at queue time and runs do_migrate_pages()
asynchronously on cpuset_migrate_mm_wq without mem_hotplug_lock.

When a private N_MEMORY_MEMPOLICY node P loses its last memory in
offline_pages(), node_clear_memory_state() clears P from N_MEMORY_PRIVATE
before node_notify(NODE_REMOVED_LAST_MEMORY, ...) calls
cpuset_handle_hotplug(), so nodes_andnot() leaves P in mwork->from:

CPU0 (hotplug)                 kworker (cpuset_migrate_mm_wq)
offline_pages(P)
  node_clear_memory_state(P)
  node_notify(...)
    ... -> cpuset_migrate_mm()
      /* P not in N_MEMORY_PRIVATE, kept in mwork->from */
      queue_work(mwork)
online_pages(P)
/* folios faulted onto P */
                               cpuset_migrate_mm_workfn()
                                 do_migrate_pages(..., MPOL_MF_MOVE_ALL)
                                   migrate_to_node(mm, P, ...)
                                     queue_folios_*()
                                       <-- migrates private folios

If P is re-onlined and folios are faulted onto it before the work item
runs, cpuset_migrate_mm_workfn() calls do_migrate_pages() with
MPOL_MF_MOVE_ALL.  queue_folios_pmd() and queue_folios_pte_range() then
accept and migrate those private folios, including shared ones.

Passing an internal common-only flag from cpuset_migrate_mm_workfn()
through do_migrate_pages() to queue_folios_pmd() and
queue_folios_pte_range() would keep the walk-time guard for cpusets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D57

