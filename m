Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47479606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxrqAVQM
Received: by kanga.kvack.org (Postfix)
	id 1804E6B05B9; Fri, 11 Dec 2026 14:17:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 130236B05C4; Fri, 11 Dec 2026 14:17:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 045F06B05C8; Fri, 11 Dec 2026 14:17:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D36366B05B9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:17:32 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A6C38A872E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:17:31 +0000 (UTC)
X-FDA: 85532661102.28.546317F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id E58BF1C0015
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:17:29 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fxrqAVQM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016650;
	b=U3b7Gz6elNoyaUPUWmk6v8HusdqSnc4nRqjhDR22awtcu4AyGH90FUTnmaM+ixBXqUahd9
	D6i3+KiH8riYXMn3TQ4iQvAm9ODwhsmZNYCh773Zpk17pXl1JBQDTvp8q/U8Avha9qFRnL
	cuJG8VQZyI9c+c98ATw9KoYsVcyOTwY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016650;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IS29dEaSXnsXJoYY92bgbrO64siPy5WJFOmFkcNPpgU=;
	b=PRBAM9teS0Uj88Fj60iX9xpsA/dMi1g2rCIfNZwaCku/EvKJqrx28yv/pgTYoPojA1aYeD
	eVq5iKtc+oPqrdknE/i7AoM+AaKXmpzBSVQ4Jc5zHU6IKaLKSr0ukv1kPiWnrSgRianh14
	AYxs/DQ4uT4tMGUxehHipO25FbA3aFE=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fxrqAVQM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0ACA9455A9;
	Fri, 11 Dec 2026 19:17:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 612701F01562;
	Fri, 11 Dec 2026 19:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797016648;
	bh=IS29dEaSXnsXJoYY92bgbrO64siPy5WJFOmFkcNPpgU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fxrqAVQM+zooQ2yqSiYNSqIs0lGbt0WgKlOxCEA2cSrL41adlpCn64/2fpa0a7mBO
	 7gAfl5mEu8qT84u6/GhM5YUAouoSbyyCrbLb99nBQoKlmdsTpS8Es+nLGzNxkFLnEu
	 EqRcv3FVkM1hXFWpIoJtu3IqmCtakISUtZnoRRN0R3uiElk+M3WZU7p6JXh+Gv/PYc
	 QV8Nan4xcTppYdqvMSnsxUUfNXrqgVnealANx8+YdK0nu84Oy3ta5vJa2YQOA+UL9X
	 air2sEdl+CDo+ueUdG6KaghU+/KR7+DtckJe1iqyH19e6ip/civjuKr2wX71H4Z19l
	 Aj6xtCxYy19Tg==
Message-ID: <sashiko-outbox-264388@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 60/65] mm/memory_hotplug: online and offline private
 memory nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-60-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-60-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 19:17:24 +0000
X-Stat-Signature: dgos39hifify48btwkhquhh9e8rigs87
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E58BF1C0015
X-Rspamd-Server: rspam07
X-HE-Tag: 1797016649-23846
X-HE-Meta: U2FsdGVkX19LPgOjf8Kw89UVdKMOr11MSxb3THlytAjBYOQhmrGS3KzcfPJ23dZz10c/KTurvuYJSqI0I2dKUV6dpfc0j7YyqYQq7dhhO2f9tTbUImIDGQogjyLWp4HTPDdFF/FiHMqUfr3Cp/7GsyKG/dGZ5akY22jzSEAwfm04QKpvfsHQgrr7JM0kczTIGDagmQBHtbMuV1h+jQM5VcLDbrVq78lAFpv6ubH5yZbC5CGVYqGkMbzUl4xYgz4ynWfLrnW6eI5PDqRDTiKr3R/L1mkwLetbelRKSsHkKcQ3994Fb/2mgxUCFwyhNzw6YZACa3pIZBJA0kqTuSkgNXSjc1CPcX6KNaPOgOTTaZt9SKWAAS5skHZ8Vh7mo195FVjb5FrloNwxb1mqKKePfYENXxVywrGxraODet/oF6tz44axCvCwuuMmJqJzT14u9YlfJeX1Zo/xKwquZm95IREFDV2BBl1Oz6PnK0zlhRHIyfmPSXi3ThPH+IS9wsS56+OncNXixcqDsEkuwdVRi35tc0YyShP/9yMAATlumqRxwHuaFXXA1zJMGOweqjMFlG8vY81S4iygxGO7eUpsz07lf8kk9mJ7/MWqWEQ1fDefgN6bMNZOI+yCrdjPe38PHCn05gHJppi/kp8ALr5jGjbIMZIw6ITxQaNTYZHXnEi6U19CiKpOwlXIe2vLtmfBSl5ZJAhsiT6S4KZMvlwmk49FRbqYYjYf60eVXtPWQwiYSZJDxMRRE8ohDE4y5pByS58s3o2pJ1861ctJGyCrUxt8wd2t/X9Y/qsnsd2XcgGwoSyBIwDexYeOU/D/X7Hzdwz7W1Wuoim6OQZJ7eEnsUOe3iDP1uHiZIk4OSLcRIAy1H7zUjJuD4wiCKoXe9ZYiorDL3TuDTfYsrwp98cGBlK9cFBeAP+Q3Gjhl2d8IpBh7hyiDCgiZTHIHPHq+SMJR5Wjdg64NgjxlglB5Ge
 ElpTObdt
 eslOLbgvVHcnL7AAdbISpEbqSYvdzLrxSTN/F6PXCiXOfw07Tqoksur8b/Tn/wHtgybAeRAWUegAlK5Ckq7Vh6O+3GeaYpmJsNprvsTwQFTCvAhpX/FwUHHyo1Bk0acGYCTkdVMMYLnOSRuNZigFcJTlDHLPfvjn06EGzwMXVO72q9xdmitbssgDbXE/1UC4L9otc1mFIq5kAdbWqnZxSVaTi7+D9Eb1a1rbTLh76OwvyQIFBkeltBPpfoD4UycdXFpR+VgS/ssiPV94raULmZ4hzrdNicWL1T9bBWbNE5weeD0UGq8MeWUY4MQPYVsyFh9DfMvy9Yood5sf3D13h0HRrmB77EA8nnDFhHXPEw5wyN1LHRw+54yeJtGaOHYLuS/mzwG0dNwi+WpwBrA1rT9LoeWzAtNcM2pcxvc4+f6EmDH0HD+hpBgNbnuPnLpE7ujfKcCpbXbX9x4JFpcW1qv4OPY4WDcu+DVdL0Rpg+ip3+YxoB8k7IyFLs4uEf4bx7CJw9SXYO7tWt4RojbayrZM/pLTpnkz7dAhKDPLbgOM53QghqUsRhsiUPbVxPOjVzbQksReauqwsDj5z2TQZ2xuIqAbVsMo8yjMVP8vAM87EP1FbgRUaaOQxTcZIZHeVSTHVwYDSau5H/HGgDywciIuBYV/fiNrV/iKZ1yOG7Eh2/k25q0gtP1PxLEuBSU3PdUwIUemep8OcBOOeryhud54En10t4RVjPmYvHOPsN321n7whpS50YgJFkqIAVdBQB7QZs2Un/ymA+oqZqJtcr0TsRmmBNDjBr+86hOqF9zaIRB9ERNxTJGg/cAaxeWEIKJj7lBwJvVX27XKWI//VXNUdLi4inCQnYpPjp8ca1An/mhTrd9w4bIMF5z8HGVEfitMZavFL7Y8ywu4uHgJqyeBQl0vp8T2arrZ/Lg3tA4kFGGE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: redundant memory_subsys bus scan in try_remove_memory()
--

commit 5db72c3e9cb614bda9ca45f533f9b330fd215807
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/memory_hotplug: online and offline private memory nodes

This commit adds a node memory feature mask to driver-managed memory
hotplug so drivers can hotplug memory onto private nodes and resets a
node's features back to NODE_MEMORY_FEAT_ALL once its last System RAM
block is removed.

> diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
> index 3bed04b5f1de0..ba6ad6ff3d923 100644
> --- a/mm/memory_hotplug.c
> +++ b/mm/memory_hotplug.c

[ ... ]

> @@ -2352,8 +2391,13 @@ static int try_remove_memory(u64 start, u64 size)
> =20
>  	release_mem_region_adjustable(start, size);
> =20
> -	if (nid !=3D NUMA_NO_NODE)
> +	if (nid !=3D NUMA_NO_NODE) {
> +		/* No System RAM left: reset the node's features. */
> +		if (!node_has_system_ram(nid))
> +			WRITE_ONCE(NODE_DATA(nid)->memory_features,
> +				   NODE_MEMORY_FEAT_ALL);
>  		try_offline_node(nid);
> +	}
> =20
>  	mem_hotplug_done();
>  	return 0;

[Severity: Low]
Does try_remove_memory() scan memory_subsys unnecessarily here when
N_MEMORY is already clear on the node?

node_has_system_ram() calls for_each_memory_block() under mem_hotplug_lock
even when NODE_DATA(nid)->memory_features is already NODE_MEMORY_FEAT_ALL.
When node_spanned_pages(nid) is zero, try_offline_node() ->
node_is_memoryless() immediately runs the same bus walk a second time.

In offline_and_remove_memory_ranges(), all ranges are offlined first
(clearing N_MEMORY) before try_remove_memory() runs in a loop, repeating
the extra scan on every range.  On common-memory nodes that still span
ZONE_DEVICE pages, this also turns a previously O(1) check into a bus scan.

Checking memory_features !=3D NODE_MEMORY_FEAT_ALL avoids the scan on
common-memory nodes, and sharing the node_has_memory_blocks() result with
try_offline_node() avoids walking memory_subsys twice on private nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D60

