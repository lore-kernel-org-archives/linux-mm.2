Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08844606A681
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 12:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OB+V6Idj
Received: by kanga.kvack.org (Postfix)
	id 317866B05DE; Fri, 11 Dec 2026 07:26:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2EADF6B05E7; Fri, 11 Dec 2026 07:26:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1D9C46B05E8; Fri, 11 Dec 2026 07:26:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DE8426B05DE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:26:32 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D4F08A8666
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:26:31 +0000 (UTC)
X-FDA: 85531625382.20.CD1AD18
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 146FD1C0004
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:26:29 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OB+V6Idj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796991990;
	b=wltKaTPc+MWMVEnSnySE8ohSJfwWB/9AvPCbe9tsrCfkyspXs7JT8W2nIq2+CKkBRuHTNh
	zvvVm68eAxKlpkOLGPHEN451kh2dcCiTFRd4bRaIEnD9w4L9CekGsG8k/WgYhtzjHa1O+t
	MLJiXhgzx8IgVESnyr2eHmkK4StCGk4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796991990;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c0kwZyiZo33EvbsakJFa1CZzu7UseXeWwohsGqHhvFY=;
	b=V7QDlxzg05hRiPUWNY1WIbDmDFHUa6HiP9uD+W8xnC3mXYJfk4LrAo6pbNmKBb5E4lYMYC
	fkSMxzpi23OLorvvS5Z7Dt9A8h/uKv5ru02oY7UfgKISBG3CcQAaLvUrzfJdNMS/GHM81x
	XclwF1617cadST9G0APc8aaCkAmbAWo=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OB+V6Idj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 47FAE414EF;
	Fri, 11 Dec 2026 12:26:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F02E1F0092B;
	Fri, 11 Dec 2026 12:26:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991989;
	bh=c0kwZyiZo33EvbsakJFa1CZzu7UseXeWwohsGqHhvFY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OB+V6IdjMrEyLiKUGP3a3MCz7vyAtxib38cjAMRRBBbE3C96F6wG4Azo24OnJK1e9
	 qopV4aYkUKqpN6DEmjJ3qJedly6EJCJX2YuFBEZxGy0ttL+BMY7ZSRbIgQjNbzPOc/
	 RJhyfnVYWe5WeyxhjDfTAcghjiY2kqU1WvmgRSXSn9Z1UBXF4aAaWy90/K6nYqF5HC
	 eyrFJ+ivqNfio9Uh6ogYtZ2li4KGcDEEn17rdT9+3ieOl4VQq0DU/oMGsO0SafBijb
	 EW6oE6wMnDq7o8ugcKqxYt4cblF+VNfFXFBjrUUfBevMw75AaQH++32c7Qk9De0lve
	 Xi/1+D/usEdhg==
Message-ID: <sashiko-outbox-263383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 30/65] mm: keep private memory out of the system
 memory totals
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
In-Reply-To: <20261211-private-numa-nodes-v7-30-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-30-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 12:26:23 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: xdowrcgxcg6pbs84k13ebt37emqfrubb
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 146FD1C0004
X-HE-Tag: 1796991989-252640
X-HE-Meta: U2FsdGVkX19y2xPRnWsDh5KoPqDN3up9qwUZKkMZa9EwXZk7LLzO+wMtNyr4u3KW4H0T1aKlZiztNnyubeUel3sNHL9bANKHZjJ7w64M2ghBTUO5k8sm4BiWvhUtkYFvQQueRHCL1fMT5Gm1wnzs3lMHZvpZU2QJjqD3Lx1acCAFs+5zWIXI/1ueWBPW/dPg45bxeCXC27qLR4Wi24J8qakF1lqAkaT1km2VKXypU/AVIYjH4ARAPzQOauiXd88ZX+3g8UumIADqU5Vt1I69LxZOkXlLKcsR97SyTI2cyDOEXwiRurREzP898lTRVtIBQ/fo9vvKVSUdQ9YzDzTAwUaa7sQeJDg84c3jwM7Uwee9Qgi8vR6+8PCJDV7l19+F24+uCvtvZ6BR52yhwSVHDpHYYxfqxTvaDma5G+nmcLZvQmquBXeLLxAL0aCH82J4Ey08A2C8WiiLrdn7brecgRGrqlqL0Sq96G6YqPevoJQvuNyVHNukrPUV/f0ZmOQoEZL92SU/JwkXbAGOho0ns7b0Ei4VzMc5vtQDX9pCc/8J0Xk7a5ZoKguzPJYE65mZCnAP4zsu8Y2rGevnbbPeawzdR+g6WUMjWreIxsdzsSwtBUoSYkHp+7SAQ93bjZCMrQzsBVbqCbcQ/jqFfxaUIiJw6sGhn8cDW/IX847MqJn4eV2DBAKHDsYJaLejbsGasovbqUtNQ+J790D4U+oBJd0R4zLPE+LE19tBQO8RA5k7UYni08+wOmXItXUlVU53Oi8eVjNelcwBV5aZy2/TZ8YnoS5pWH6ciJYmPpdCRf6VQVve2g3+2EKzSA+U1Q5aMOb4Bo5ZVj+131E6XT1EjkWy96X6Pu1/XvH/slwouY9dCKyIMb4D82rgVDm1F49G26gksGi5EZts13F8yeHLmzU/SUc9jV3v0Ki31Gg6P6xweFnHotVTj26nkVsWn/tk0mnDOH8DS4GcMpAwVQw
 rqCMvACh
 Ovj3jLoYTWBekG22CFuLm09F/Oo/FY31cxiEBEsaA/F1WMlnFTR41UugjcBDXIK0w8e5TmXjx/LIlejQ+20qNWEyQKfBrP2NDYpUUUiOWNCpbud6KWrre81ORz1RrPV6IdfKb+DsbQLkUpyKnOskv8qHvCzK953XpXvKPU55hzUXW+j3YXSa9ePc7FTfzbY2CraDrUP+YasabKGBX2tH/nDjFJuqbiR2zlB4q1KmBikf6aBf/EQjkIAC0gEfW5HcrMJHEzXzPnUWdxFn2DcD/e3DGHWFKAqGyrpldezAO4RTrDvsCKscBijqwHCHRxVBJj7wrWB9oTwHekji7pfGx0ZFRKA02MhjwKz5GGxvd5dHcM8dzEV5ZYL9ULShr7bK8vHxvVy/sMqIA5LsAHWxYm5zu4zcSeS2xkroqpjumITMboc2tY5TJ79GROOOuR1c/VY4GZmzTVxRF5dFI8EdHZjHVhEgdU7XWnuskG/2/tp4nYFjVmmwVHsLfb+/iaw+iM/gNHEhqhIib2F/c4wKlxilFPOpwa/j4/fHVJQ9dBFYLoUUp27OmKDyaK/iFSocjTlIV795qKuUezObJ0VS85VURrziIPFeJXgOPUc2k5A5C4DvHkEQnhlOMdynXoKIBy20ZFxehPryWACVVHjaN79DEIAMmXNs82me5cPyryCrJtgJ67eDi9frym2aAJR3WC3EcpXCc5FMJH/lgRfwji2NEwbfleRkMTBmzPwsRMAFSg2NAH4kA1tN5x15a2IlJPtJNuId61idB08ty9/RXtvUXGHhWk1Un9CFh/ah+bB76LyIRQH0+7Y1+n5KpYw1wgz0UsnEJ5HAF4jtb3pBP/4KGfJrq0sD0jyopG9mJXx7Y4WY7oQXW7P0ieiz4OF9snwIl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: nr_free_pages() and common_file_pages() scan all NUMA
  zones unconditionally
--

commit 5db96cc3ccf78fa939fe69cd1a75ad9ecd26b4c7
Author: Gregory Price (Meta) <gourry@gourry.net>

mm: keep private memory out of the system memory totals

This commit excludes private memory nodes from totalram_pages(),
nr_free_pages(), and MemAvailable's file pagecache count, and switches
several direct NR_FREE_PAGES readers over to nr_free_pages().

> diff --git a/mm/show_mem.c b/mm/show_mem.c
> index b938cbcd774a1..1ff750df3df35 100644
> --- a/mm/show_mem.c
> +++ b/mm/show_mem.c
> @@ -30,6 +30,24 @@ static inline void show_node(struct zone *zone)
>  		printk("Node %d ", zone_to_nid(zone));
>  }
> =20
> +/* File LRU pages on common nodes, whose reclaim frees common memory. */
> +static unsigned long common_file_pages(void)
> +{
> +	unsigned long nr =3D 0;
> +	int nid;
> +
> +	if (!IS_ENABLED(CONFIG_NUMA))
> +		return global_node_page_state(NR_ACTIVE_FILE) +
> +		       global_node_page_state(NR_INACTIVE_FILE);
> +
> +	for_each_online_node(nid) {
> +		if (!node_memory_is_private(nid))
> +			nr +=3D node_page_state(NODE_DATA(nid), NR_ACTIVE_FILE) +
> +			      node_page_state(NODE_DATA(nid), NR_INACTIVE_FILE);
> +	}
> +	return nr;
> +}
> +

[ ... ]

> @@ -73,11 +90,27 @@ long si_mem_available(void)
>  }
>  EXPORT_SYMBOL_GPL(si_mem_available);
> =20
> +/* Free pages of common memory, the memory totalram_pages() counts. */
> +unsigned long nr_free_pages(void)
> +{
> +	unsigned long nr =3D 0;
> +	int nid;
> +
> +	if (!IS_ENABLED(CONFIG_NUMA))
> +		return global_zone_page_state(NR_FREE_PAGES);
> +
> +	for_each_online_node(nid) {
> +		if (!node_memory_is_private(nid))
> +			nr +=3D sum_zone_node_page_state(nid, NR_FREE_PAGES);
> +	}
> +	return nr;
> +}

[Severity: Medium]
Can nr_free_pages() and common_file_pages() keep an O(1) fast path when no
private memory nodes exist?

Previously, nr_free_pages() was an inline read of
global_zone_page_state(NR_FREE_PAGES), and si_mem_available() read the glob=
al
file LRU counters directly.  On every CONFIG_NUMA kernel, nr_free_pages() n=
ow
walks all online nodes and MAX_NR_ZONES zones via sum_zone_node_page_state(=
).

Because global_dirtyable_memory() now calls nr_free_pages(), buffered-write
dirty throttling hits this O(nodes * MAX_NR_ZONES) scan via
balance_dirty_pages() -> balance_domain_limits() -> domain_dirty_avail() ->
global_dirtyable_memory(), adding cross-node overhead on large NUMA systems.

common_file_pages() similarly walks all online nodes in si_mem_available().
A static branch enabled only when a private memory node is online would keep
the O(1) global vmstat reads in the common case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D30

