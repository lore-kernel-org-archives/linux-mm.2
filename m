Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 630DA606A68C
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 10:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jUTfIx9m
Received: by kanga.kvack.org (Postfix)
	id 85CB56B06BC; Fri, 11 Dec 2026 05:17:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 834766B06BD; Fri, 11 Dec 2026 05:17:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 749F56B06BE; Fri, 11 Dec 2026 05:17:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0A4A56B06BC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:17:00 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 918D91A095E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:16:59 +0000 (UTC)
X-FDA: 85531298958.21.6837072
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id A40B94000C
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:16:57 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jUTfIx9m;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796984218;
	b=Fr6bJvtYV8QoqkqIKq1jVdpcnmX3MtsLypc0INJzyaha/Qjpk4E6bbqFw6PN43EGGb7wty
	73/4dVdg2o41JGq8psjmL2LGNee/pVXhB0jQdiNlg1qEMCnfr3VKLoEI6I/iOXynMYszbZ
	6qJgiKQZUK65FyVqLkeOBJGXQ2WY+O0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796984218;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cuXMKG/2F5wtRsw+zm3V7NOuLYIeHNNH0T+2CiLRuKg=;
	b=4r9XQeAFqrUoF3suEc05dk+66Rc+I4hm0Iz5JE06A4F2FHOzA67tZfAOFNACnZaOmxlQzo
	mDFQ8OZu4HyeLa/gBMFWERB/eqzQhSV2oYuSI6qCtAcj9gXBQ+D+t/FT7MErcB436z9i1T
	96UgxZVCY2s12lMRA8poqEPJh0xi8cM=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jUTfIx9m;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AD35E456AF;
	Fri, 11 Dec 2026 10:16:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2148A1F0092B;
	Fri, 11 Dec 2026 10:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984216;
	bh=cuXMKG/2F5wtRsw+zm3V7NOuLYIeHNNH0T+2CiLRuKg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jUTfIx9mSDs/BH5cqleyU8IifNjQw21auH8lsqaPRTjexxf0ui76SHQ6EoN8Dh1DQ
	 0e4T4cqmxUWbRiUIVuZ+ubj1ynjnyecWOKO5WDR5FXYjdHuoX7fHhoQBd1lyVVYI6p
	 LRZ64IvjQR0pwxwNvsNR3zWH11zVAgJl9LJre9yAechPKfsXqTkSRb5VrC5GagU73f
	 je5+XQax7I5GsBMQLxCvrOsWTz3XN2lqMML0MBjPQPkLlsna7L2o9ndATjXoqUN7I1
	 jzAbtHqh3IKfM0I6cjUybj+vAgSz47GTJKA03OicFoyG1qPAAegXK5+K4QiJfuttNb
	 3bCY8jw/KFZqg==
Message-ID: <sashiko-outbox-263071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 17/65] PM: hibernate: size the image from common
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
In-Reply-To: <20261211-private-numa-nodes-v7-17-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-17-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 10:16:52 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A40B94000C
X-Rspam-User:
X-Stat-Signature: e6jj6xngz6ykox7qwp4qbqpsqcsb5471
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796984217-151254
X-HE-Meta: U2FsdGVkX1+FLQc9FpJyFH/MTrsFR83+E+oD9o5iUpiRjnaqqVOaM93BsA1IGyC5vcXM0AIYDDaRu6oOIqni7BmkdOjjWzrp6jOHFOIeeyFII+CQ3qab9wfPPaLNdjQCNydHDRLGx4X1jpwRIyk4dmrJnYTmVkVU+9/TXRjICPCTykRQ3+5MHWCRBdTeegXqt7BX3ROpb6cOtHLjyI/xM8JDMUOhTwih/65MutOtK7EHEXbNDlJlxsRieuwPtB2wEYtuHIlPespapNX1H1k8+E9uD7u+vDoVdVoMgFmgi/PzoTOOlbZBz1uVlnwKGlSuITVZnC2NUe6zTzJSw/JQDjIfFqFkZ9S1mVUPNw5BqhRcz9lyd0QrVgy7yib4ldReAMJt+Rdh3QCEs2btKJWAmf2229extIXO3InW4r4+e0a9995hsDBX9JKdBxXUei+uFK8uRdoHVGDk4ISaCg/PTS563igtcRYwAvycRmZaXTeYJWR2xAEA2A/odOPi9Uf9EPIqrOtJ0qRgHtohrLbUZIq+Nnah+8EUvmTrZLKWi6ej/Q9tYn5o/iKHIGIvmTLluRzALjaElXhu3fjIlaZZwrTbeiQq2LSVXmn2crCtldRFgE4s2sqpvvdkTC0BnhhURXuPTFRXLc3knwY7fRF262ZeOVhlcRbM3p90P6fFJlcqvq5zsXNy9Pv2lCscte93zARcXExLtzzPAlGoJTm1MSEyUsRlxzDx82m2D4Xfli3iKCLndllXZZpC1Mt9PgVQ1p90rWTJcptDqf2gLEqrYOHTG0920FAxhnr/fQ6fpEmVgSl+dBouL2+OatbaVDuclJIxcimCT2jdWa9FUPu4enAz8zBbrq7yBLQIlIq7p+HM4eOpaderZyJDk+SZO1ABXvQJkzPw6AxEqoftU5z8PFy+SjUiFtTLr70vA9XGYFAkVFJ0oTly62R76yAWZsSudPx7fu8sI4e0nOLFZp1
 BvQ5kVWR
 hxY86bYmD+Nbh/z15kkOQRdOe4NmOQoakk73krbX/7NlDIMPWcMUien6DGyBQylJyrFJl7kbH7Ot4NBr708Y7yj2No6VND0Wg0m9hLlFMV2C+i8SKaTTMJuU40qW50O1WYlgbbkLoQo3INSrB78wPK4vYEaAqMMwbLd77eRj2h2RpGojxVwpCQiBxJqxwIMGM08Pc9V6wGnv1TDRYpXsh67o38Adi3VXT86VNxMGZy/1exTdcIqjRpwo6Y/rI1pNlKlOo69jrZEmIOvJNWaf5IjuKTO9w1GHenA0+ChD1+KXZTOu7KA0pBQKdjGq8ob6zVChAXRWVIjYsqKUAZZ3owlj3zuRT0HvTGJQFrnltuniI1mxDS4KdQQGZ3UUcWrixqI7rbX+jKvIRRSoxMQRYbLop2jxU9stxDMBABTnShBze7hdE+ncxveRMhpzCRGlBwY88FSKGjbxSL76iPQEF+chVv7XZZDqCXck5mzPuz0yAzE0xrw4wgOfxnBgGxqPovOj7UJM8mJ63VfS26H/hvXJXCB3c/Jq8RYLFVzycFBpGgPCfQ23c1Jz+po+Dmcta1RMFsrXgqMIMUiofzh2AuKXjmn5uK4/MdvITVU5G/bYtYggt/eF4GhkE5MnuJe55aXwtY36topCF6rm+jTcGCdOl2NzcjX86JdOooT2naS7swaopwKgM1KDy/Pan025uGURplPRVIvaZGuoKpcXBfF/6sp7mr3C/a7hvDkQiH+DHgAQsfrawKumH0FaanF6K7ePSefR/DT2vYSpJ9zb73u7zE4IH0V8dI2arYLt6K8CoL7Q5dPi92nOIrv+B6IZqOPlBcsHU6hzAZ1VExRRfzArKxKWVe7WZFpbiF2KS0uULOcT2CJWpKqMigYCuZ85tYrg6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] PM: hibernate: minimum_image_size() counts unreclaimable
  non-common LRU pages
--

commit 5ffaa8f69c2f3da78df08b0add0659def51e5a41
Author: Gregory Price (Meta) <gourry@gourry.net>

PM: hibernate: size the image from common memory

This commit restricts free page counting in count_free_highmem_pages(),
hibernate_preallocate_memory(), and enough_free_mem() to zones on
N_MEMORY_COMMON nodes while still summing metadata pages across all
populated zones.

> diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
> index d5dba0e50b2eb..912804bee361c 100644
> --- a/kernel/power/snapshot.c
> +++ b/kernel/power/snapshot.c

[ ... ]

> @@ -1868,6 +1871,9 @@ int hibernate_preallocate_memory(void)
>  	size =3D 0;
>  	for_each_populated_zone(zone) {
>  		size +=3D snapshot_additional_pages(zone);
> +		/* Image pages come from ordinary allocations. */
> +		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON))
> +			continue;
>  		if (is_highmem(zone))
>  			highmem +=3D zone_page_state(zone, NR_FREE_PAGES);
>  		else

[Severity: Medium]
Should minimum_image_size() also restrict its reclaimable page counts to
N_MEMORY_COMMON nodes?

Later in hibernate_preallocate_memory(), minimum_image_size() subtracts
global reclaimable slab and anon/file LRU counts from saveable.  However,
shrink_all_memory() only scans ZONELIST_FALLBACK (built from
N_MEMORY_COMMON), so pages on non-common nodes cannot be reclaimed.

When non-common nodes hold LRU or reclaimable slab pages and saveable
exceeds the target size, minimum_image_size() underestimates the floor.
That drives shrink_all_memory() to over-reclaim common memory and leaves
avail_normal inflated above actual common normal capacity.

Summing node_page_state_pages() and node_page_state() over
for_each_node_state(nid, N_MEMORY_COMMON) would match the nodes
shrink_all_memory() can reclaim.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D17

