Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DF6B4606A330
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9YJ0znX
Received: by kanga.kvack.org (Postfix)
	id 0DB436B0600; Fri, 11 Dec 2026 11:37:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B4A06B0601; Fri, 11 Dec 2026 11:37:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F33856B0602; Fri, 11 Dec 2026 11:37:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8C25E6B0600
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:37:27 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 331F9140A86
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:37:27 +0000 (UTC)
X-FDA: 85532257734.16.DE1BF2B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 84A031C000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:37:25 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d9YJ0znX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797007045;
	b=BkYxlFw+WiGIoJkLITQIamH2YDAfVh8VhLyuzz1eWWghPMYJqz+v3Onm/yF2Lukn0XEiR/
	/CDnN58cd9SAgYtHDERjFSZd8U6cNEZsNGzkXa5lMqXvMtSOk1O3t1wT33X/eoKx3qud7l
	21CPlA+3dOUvcmrRFFD0OTP27FJBzyI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797007045;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ye8zg4NmUCj8pAi13RyZ7S1Y5J5Q0tGo6p6KKdgoTjQ=;
	b=NmNESqehiKo9nAGLLbMLKj9rB/b9nug41JIIbMNzTRLXlByZCc/8k+vYQ16N9Mha3D9ViS
	WMW6qxWbMElqes/IEKdR/tIxs2XNoTthNfKstq583Y4lmuYNf4/nWCcMu+2heiFA6OGP+K
	pFCj5wV0CJyhWhoNm3hyGXGfHq8fvvg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d9YJ0znX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CE32F62410;
	Fri, 11 Dec 2026 16:37:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA671F01562;
	Fri, 11 Dec 2026 16:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007044;
	bh=ye8zg4NmUCj8pAi13RyZ7S1Y5J5Q0tGo6p6KKdgoTjQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d9YJ0znXfD1zMPKNMHY5ta80ViiNd6VQ5HlUsQBdO3/hp/TtkWCQ9VRdxpLFEzor1
	 x+531MG0YQP20GWEBpSvVGCRZJpa3j/4RcqllFb3xdzEZ/TycPl/e+KVpXI/0Kw08n
	 0jvFozrHeI6Y+QNpSbNLw2DXInOXus5ouPgCbp+Yo8Wio95HdLsDssls+Vl/kKvgci
	 VOtK0zLAoDZyPB7pCgdBxpOvOVBL/2xnar9ALOAJf3bvbB0aaa8ntYmgTNPu/yw/2E
	 G0o7e40tKHwBjpLnlNPSROKubhZS19v0TvM0fmlb+dVxF6ro2ZpN8LUFBbEobuJhdr
	 VmQ8vU67kqP1Q==
Message-ID: <sashiko-outbox-263978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 47/65] mm/compaction: restrict compaction to
 N_MEMORY_COMPACTION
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
In-Reply-To: <20261211-private-numa-nodes-v7-47-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-47-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:37:15 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 567uoe9jae1tzpzajngjhzaizxby8yig
X-Rspamd-Queue-Id: 84A031C000C
X-HE-Tag: 1797007045-614002
X-HE-Meta: U2FsdGVkX1+fHFuzA8tqmdI0mUQF2HZKRfCUM1G9VI5MipSbAbu9zFRhFep8Tgu5GMVzmFG2ETb130rptUKMeKkbXP3CCa028fmGJp4/C/BsZHSD2jyS6MDbC3QGmz51Sqkxb12ujXIoaE8a0UnVDxX8iQjVlHDL+zmelTiGSTfliyPjsoH4Qb8Ki1eqo7khlIgnmQUnsPADqqEG7D7f29sAXrJ3SK6NKhaMWyGUfXNPfJgnAaHqfa8blCMQJDhSFMawkwTLvg6NXLcq6Jp5ULJzmE2undvQrBbOFVCqDUDecjXIjTTyHgEjKnReQvvpjomLaxFnCIGQvicqR+xHpl0ZkIVXJGs4lteAIctxosGFvg2hNf8cjaKBIdbEH9ICvCY+D5hqGEJsjKD4btdi3Lcu5df8YkeuOgfZVlz/Tjari3X6LtOlcnuTpynMK4k3BwsIjdFjQ3PLhLkHWtxpGI+Ij2x9Tvb5rHtkP33NH8PkdwjenrwjHd4rkhes76KVKhNqxTQy3m8WQpJ+k+ORMFULeObKpjVg1o+PgjwGYx0yhJOVugFXdmfNXZ/DbJCGmQak4dh6nXN10kbnhVueXwS5h+wGWqPdXVMDthBFHYxRlRJXU+fgWZq8RUDXPm8KNMrBL79pxsG0J+G3ZNRJabFpC1QSexZS0r39T17Q/xR9wSb/3WBbaNoiIanlKO3oIU0DzMMhDnuSx6XY2QxyttxapHHwTACDO7KIj8iZxeBSgsHri8lEXBrfOC1cahRgJYKz2oT3xDwMsMxzpPjbRHpBWTF0JE5ZsxY8rUiv0LsDbM/w3KDBmtFHsSc/Xun6pp8xM2RAxyOOj/ZlT5b7di2zv3mpIfZlW6KmvS9gwXzXMJYO0o2+8qG1CjmzW3ihipTIbkDO80Vl7F5xUOiG2ZRx1T7GFIy7JgVOztDO4G+V4ua3Yug500FrZM+78bxFwshXvJWSCh+dbntEGsK
 S3jqhv+e
 jdRbuLTICdaLliKieUIB7c2f+GI68Fl1EOqnUrlsYIYsF2pBxipTPNkmt9P9vr1YKuwT+F5XTA0tTX/uv6cJpQOez7y6/sFpEPoqoU7ZcalRnRl6VCVlY5lFYlvzGcHe+tudYsvXx9Jg18/AdklUH/lhyjK7XQXPPD5ypSe3hNPffJzTEzFBaWkz6iBNETObKzP01MRXH0xaHLz2qSz0FRf4qFe8CXq7V9i5JFmJNXDtB9fMNUey5lLtrTnS4jqowvsPcqGGMO4mDEyCWBSKTXDmk31ZyPQN+5K/tw6hqwGGPMlep2432JyKMtNsAxlxy2okVqO6fU+bxfcukGN7GCgeJ9U3A0w+6TaVvyqZ7F78EN7qvuQ63Ig05jQQdUUh+fxY9EIglGROw+hWXjudlAMyrScpRhKlireauuQKAWz21qATLSs+sVTe0877u9pRi/x0Fjfvd2mAD+DdNaj7RIAgTx28aYYSx+S3xPgSIvQhpj4hc8i6Fv7bSd0iB4NPEUpAEINRndWoyq3u4mFeGw4VI7wu9iyBfs6hCqrl+EPWOlY91CkElOAPZx+hE4yPkb6Pj++xItHVkO7HKmvvOZUPB1k8btjSU0EJh73mJPeqOGYMkFXgqYzGcAkKvKUHxzrBAvdsRXQZudvS3CvcfVun0bMlaSJ3qz8OnYiLmVNxi3qDDd39uUhrDK+2uZdvIGDhY8vE9F/5GKVoIH6Dhvh88AzjTWmpy0936Bqv7wpExMYj8y8r6LXHZ6032qRy/Lopv/kQ2hoCvEWTmRrXkGZNLp5WeFOBOBxHMVoQDTwr1w1C1nzb3Yx3cLeIou6SuM+Wf7yrUnh53QNKf1Hx5nGhUorfrjL9lviuz1ggF4GKYAUcy2Lx9+qFPDlJjAX/wo7gK8fUA0CV4neUh/ifjKXcHz3nc2DXgUcHcqByD3zLeBYA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/compaction: race in compact_store() causes spurious
  -EOPNOTSUPP
--

commit eaf1b168eaec7298691eac5a0acdbd9f3ec630da
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/compaction: restrict compaction to N_MEMORY_COMPACTION

This commit updates compaction paths (compact_nodes(), proactive
compaction, kcompactd startup, and nodeN/compact) to check
N_MEMORY_COMPACTION instead of N_MEMORY_COMMON or N_MEMORY_PRIVATE.

> diff --git a/mm/compaction.c b/mm/compaction.c
> index d59e9aa831ee1..5bd2cc67555e7 100644
> --- a/mm/compaction.c
> +++ b/mm/compaction.c

[ ... ]

> @@ -3028,7 +3028,8 @@ static ssize_t compact_store(struct device *dev,
>  	int nid =3D dev->id;
> =20
>  	if (nid >=3D 0 && nid < nr_node_ids && node_online(nid)) {
> -		if (node_state(nid, N_MEMORY_PRIVATE))
> +		if (node_state(nid, N_MEMORY) &&
> +		    !node_state(nid, N_MEMORY_COMPACTION))
>  			return -EOPNOTSUPP;
> =20
>  		/* Flush pending updates to the LRU lists */

[Severity: Medium]
Can this two-bitmap check race with memory hotplug and return a spurious
-EOPNOTSUPP for a common memory node or a compaction-enabled private node?

compact_store() runs without mem_hotplug_lock, while
node_set_memory_state() sets N_MEMORY before N_MEMORY_COMPACTION in
preemptible context:

CPU0                              CPU1
online_pages()
  node_set_memory_state()
    node_set_state(..., N_MEMORY)
                                  compact_store()
                                    node_state(..., N_MEMORY) -> true
                                    node_state(..., N_MEMORY_COMPACTION)
                                      -> false
                                    return -EOPNOTSUPP  <-- spurious
    node_set_state(...,
      N_MEMORY_COMPACTION)

The same transient window occurs during offline_pages(), where
node_clear_memory_state() clears N_MEMORY_COMPACTION before N_MEMORY.

Taking get_online_mems() in compact_store() would ABBA deadlock with
try_remove_memory() -> try_offline_node() -> compaction_unregister_node(),
so checking a single consistently updated state such as
NODE_DATA(nid)->memory_features would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D47

