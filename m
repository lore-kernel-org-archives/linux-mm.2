Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B4B5F606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TyZ4s0le
Received: by kanga.kvack.org (Postfix)
	id CBD4A6B06CA; Fri, 11 Dec 2026 06:22:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C6DCD6B06CB; Fri, 11 Dec 2026 06:22:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5CDE6B06CC; Fri, 11 Dec 2026 06:22:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 91A476B06CA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:22:14 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E20C5A8622
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:22:13 +0000 (UTC)
X-FDA: 85531463346.26.55069E6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id E301AC0004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:22:11 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TyZ4s0le;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796988132;
	b=M8mil8rRTW3MP66wye6X9TnFfPpdgmeINMhQSARNq+r5cN1hw5du4WbNPbvmgFOF5xhD+S
	xFYLFwmv4VVXoEUTB3cawSGae2odnp3a0bmOYOejVL+vApTF+DG610qTtaDOUhsyxY/u4I
	0OL4vwQ7/9NLdV+vd1prVjkiykbEAqo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796988132;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Kdq5CjfZbnIz3PRPjo4yuZpNA65qJ5E93MItdeBjW7w=;
	b=K+/EV6TbcsVfGMpn0SyzVjZdGoyVcezEq/uEHbjv6IRu/vWbBj+qylqJKQv2DXn8NVD1bE
	CKF4yhH1f3QlphzfBUg+AIxjWa5EBkhUuK1WHYoyjcLN6Ki8KaZlhpKOqy7a/b4XzktgAp
	k7m7W/5rcHDa9WMXEzGk8KDJ1Q8yKzM=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TyZ4s0le;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D1F6F44405;
	Fri, 11 Dec 2026 11:22:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 219C41F0092B;
	Fri, 11 Dec 2026 11:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988130;
	bh=Kdq5CjfZbnIz3PRPjo4yuZpNA65qJ5E93MItdeBjW7w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TyZ4s0leXi661FU9GtxYiMkI/qIEwTG4MRvoTMf3eEnWcsXEo+G+iE8SozKt+wRJ5
	 wg+Bfd1qoRh1bjCVF4WDhJU+LqLNQe1lNR5ziXp3aoNRL5sSNcQi4EwSa9e1YklnsO
	 EfbZQuhH3EjGbOm3xILoiVhqCQ/NU7F0VV+C+5tLmoPF64ZD01DLp0aabRsurrXKhR
	 3UQNsv2ZIhoGr+l6uN0F0dXM3xl+eIwdKvBc8bBcyyNTdZSwXkBXaVhgpCAinv4DFE
	 czC90E4C+vhHsCqW7NUz7wVji2XUrOz1z2MAl00YokVzd4l0WX7c/jIs/nbz92Jy04
	 /OrRRFzh8zsiA==
Message-ID: <sashiko-outbox-263253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 23/65] mm/damon: restrict DAMON-native folio
 operations to common memory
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
In-Reply-To: <20261211-private-numa-nodes-v7-23-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-23-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:22:06 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: E301AC0004
X-Rspam-User:
X-Stat-Signature: dgd9u7mw3beprmqsb68fhnrprfst7ch8
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796988131-45644
X-HE-Meta: U2FsdGVkX18oJk0lfKbVXCBFvrJa4iRjaT7sXw44DsPFwpqb20B40q/txaMQaimUQ8VrghT/Z6CBB1KEHjI47Ja9M07Y2mpIX3IVw/7xaoRDBGtEp3c+B4cCoLfRUnt7e470KZ9rcB7ZfV9g/rTDh+lmjlPBBq32P9BLt6UzHeNSr8ZCthVndtgpfkd96DlI6RgPhzMh66UbEfn7R6Rliv0JP3ooAj4Z/Mf8mwaEScbj3ZE8E26xdWld4XfydBAPy8hkbrGeKDfR9FVmQNvNYvF5CnwnOFSHtE/7pDsS85S/OHc8FMvELTh9Qc2cOu4H8m70LxmmQ213QPebcrWYtb4IDweaDHa2xHq9Wu8xN9lN6lgosILHg1mrLszFINM5VT1Wzm+WbB6Lb+CEKEGdTIx+KTOtJsCQxqgT02xJYc6wMwWx/BKeR5NEkOA4gH1dOFnNfolKh9htg5PBWQFa5A6bRQPyrNUwsjAD07TFCE9erMBcyEtqb4WmqEu0voqPn9Kt/It2YsnKz5sw4DJC4/xcoGqFrECCVLRA1wpW9GkYjsdUP03IeqUauhvU66r0PYpoXVOQZN6gnUi2vuoW9mC2fDt8kZt6Jwo16FD9u7X8lSn08JWl9u2v2dfZUzOYDYzhQgkORpolvYa7JKCsyABlrh0NmCWhqaNztG0jU6i34TRS3TcjtKT0ZQVrLmSjv0LowPW16FdUDfalF7xkbKOZqX0Sl/umkCWm9bJ0F+IF5l6VoQ3ePDstx94TZQx6vmfZmkvHtQldDyhPSZUi5URTWuokHHMdeSdv0NpwKKnnTkz+a8OGsKWgoUBx6A9/W2Re65Kksue5GRU1bg8Qf77fPnCyiFWxH2M4NwSMws+HZWkUwb1wGosg+ZrqLEaS8IyyRR9EuYz4tjOOl3vr0V0CkBJUpRYbFdUouVix3j79RsY9yMkzm7FCsKJiDC6XIa1DXM2bUt1DC7DpRZP
 /uikeaoq
 51NthI/TaI1VI9B6bnoqLaSPpCAEjQ+Qf/TuFX9pJV3K9Rdaqhz6QfkYLPZPbzRArvumboIA7N12iVuzxMMivXpIG8sP6S/KGRUGL47/BFCS+ILErDE0yb4kOnbF/+A+dvnl6t/INMr5yRE0un5Pinuj+AAXGO8PEr/dY2vNs6jJ8TkfS7FFTSHYM+kYCY7hasLMWdpBO6TCKcLa+jvJISc8WwPSzPWpREvABszdXQ5RiRFjbW1UEdREWQSPtJFXzjDWx2UhW5BW7sTJj8j1ddp016xK0dFGOQtXldm2AOmIw3acD67FRmT0J+io6Y+PXYEBfND9hhTKXU5NFoH+0AFYUd0OOu7ckY4NXC5CVE3ELd/9LJKBMMdEfnnvNxjUv3+lqTmEEEVNPZcf2nYDlixOPrlC9QSFjoUqaJ2TGt0st/B5eAWsTiiWp2nCQaBtG3ThtMaBk54x5BCARAZ/cgHyEHsqtmpUwHjle/iv73qngYN9LtB1SHojXn3QNWI+Klxya+OjuW67XrevqcFVeu8qmQtJ3lO2FUSBXse84i6rWqMqSVVuSBEnv0LEOULKmHbHhwY8EfO5IEquU7EbbRR+l2eXAADANZYHvLp6bJkTXF7Sgi5wkgq1HzVU7UGSt4YafyGU8063jWVImEjXgKHLYnhsSNFls1/yDIodTfwh200XVLtEdSO+g9zbg2URzNInolEhu/5jdznMJN/ZwMCAxqs9rCokokNxQKTcFfLBJG75LVRn8nqJFlvyh8FcVJTf1LeePvkJAWVqV/tdKHDr9I5ZHohGkVpSvXJYFzlbAGI3sO9Xo21ZTu5uoWjBg2NROw7dPQ4qK0ZOsnqkIK8Op1yH8anJ6mryna2TN8oD3siWt14RyQbdITLma+wqoXte7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/damon: check N_MEMORY_COMMON after folio_try_get() in
  __damon_get_folio()
--

commit 27a04510e6f5814cb0fa00c77afb06df1364c99f
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/damon: restrict DAMON-native folio operations to common memory

This commit restricts DAMON folio acquisition in damon_folio_acceptable()
and DAMOS virtual-address migration isolation in
damos_va_migrate_dests_add() to folios on N_MEMORY_COMMON nodes.

> diff --git a/mm/damon/ops-common.c b/mm/damon/ops-common.c
> index c20b69658a38d..29bccc1415356 100644
> --- a/mm/damon/ops-common.c
> +++ b/mm/damon/ops-common.c
> @@ -17,6 +17,9 @@
>
>  static bool damon_folio_acceptable(struct folio *folio, bool monitor)
>  {
> +	if (!folio_is_common_memory(folio))
> +		return false;
> +
>  	return folio_test_lru(folio) ||
>  		(monitor && folio_test_hugetlb(folio));
>  }

[Severity: Medium]
Should the N_MEMORY_COMMON check happen in __damon_get_folio() before
folio_try_get() rather than in damon_folio_acceptable()?

Unlike ZONE_DEVICE, online private memory returns a valid struct page from
pfn_to_online_page(), so rejecting it here makes __damon_get_folio() run
folio_try_get() and folio_put() on every private-node PFN lookup.  That
speculative refcount churn can also race with folio_ref_freeze().

In physical-address walkers such as damon_pa_pageout(), a NULL return also
falls back to PAGE_SIZE stepping instead of folio_size(folio), turning a
2 MiB THP into 512 iterations and 1,024 atomic refcount updates without
cond_resched().

Because private nodes are registered as System RAM and damon_pa_young()
reports them as not accessed, cold-memory DAMOS schemes repeatedly
prioritize and scan them.

Checking node_state(page_to_nid(page), N_MEMORY_COMMON) on the online page
in __damon_get_folio() before folio_try_get() would avoid the refcount
churn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D23

