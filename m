Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCEE4606A329
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 17:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gZuX5zj5
Received: by kanga.kvack.org (Postfix)
	id E227C6B05B3; Fri, 11 Dec 2026 12:29:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF92C6B05B4; Fri, 11 Dec 2026 12:29:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D36556B05B5; Fri, 11 Dec 2026 12:29:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B09FB6B05B3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:29:26 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 564131C450A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:29:26 +0000 (UTC)
X-FDA: 85532388732.09.9942D27
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 872CE16000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:29:24 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gZuX5zj5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797010164;
	b=zCbfbkjEg5fXwuh2ckpV7uwLdb6Mi5a5bjC//wt4ps40SQJDnyoDUsfxPR789PfjGl/tG5
	DuaFM5qP+XHXWuKfoXh5GsMCg2FbRNCCdoQcSdx++oGyifqxx5OJwKVUIG/FjeFbTAGN3B
	iCiUh4toyM/ViqLR7ftVWk5ND51jYhE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797010164;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9S2qLCmqf5Y7P9I8/vnKxE/S+FS5IP5PY2ogz5TTCLg=;
	b=N/JMYrknefc9po3nRwK+PirlnPitWWSX7OFRnzMzUQqjGAuILNV6aZKptpjyBJsLpMziXz
	Dw2g53SU8/3Q00tO1HHLUAmpL+YU3Xy3bXa6tBq83dv8fSH6ndNOsnJvRiJ0CYFay8FiH/
	EbCIPBaI/1C4tGU9KpT2DDNszOphGjg=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gZuX5zj5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F144863711;
	Fri, 11 Dec 2026 17:29:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 269041F01563;
	Fri, 11 Dec 2026 17:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797010163;
	bh=9S2qLCmqf5Y7P9I8/vnKxE/S+FS5IP5PY2ogz5TTCLg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gZuX5zj5eAhSMAFmYbMaaMQto71ATq9FE17aGa0VLPz+O6IMK4w4m8EQPoOo1upJI
	 b75gdZRQd8oiXuXdWvqk25TK0PrV2Ql5i4B/LrzcU2hd3GNfsbNozRyy+nAXcx/cv4
	 BqPppXO+MegIUP9qqXLyuUVxBXeySr9eHeRl7W/Fp1joZ81iKk9vFxWeGlCHR7JEVM
	 zRu6XySHT7jsTIlbmrFjHoLp25rS8paHTVLtoEPhcPOY+gx0Msv5mAYoqn+7jMRTul
	 M7wFmB//j/xhgxRgo46zvY8jzbZDokZEb/eXJlEbrsL7o7n7cZ7mAbOSvvc2r439YC
	 Xo4HBDi/n2eHg==
Message-ID: <sashiko-outbox-264126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 52/65] mm/page_alloc: give reclaim-capable private
 nodes watermarks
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
In-Reply-To: <20261211-private-numa-nodes-v7-52-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-52-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:29:19 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: rnt3y5nq41zjswjse1yct8dk3wswb8t5
X-Rspamd-Queue-Id: 872CE16000E
X-HE-Tag: 1797010164-593833
X-HE-Meta: U2FsdGVkX1/v446F6ywyN3C2nCjRRC6buLMO1wUQKUvN+q4+JE0OBD4G6jUmD5f35T4wAMfzx/5FKMq95JJB7UESivKVHTRXr2AhYCj8dzKK/qw+gWAoMhS/b+htXzgh8blCQq3soAg4vmS8cVoh+fpmWxztMGopu3pBx/CzPpI2+vAdyhxvR2BsW4n1X6jmyexJjerDlir3g1Pa1mqEKU2XUR/3YLEyE2l02vp5yrL9DFQdGeii8fRBpix1f+TE/1/wVCKXd3UcYkQIYSsARTobK0smxHotxKPWKwSjOqZACot+1CvGPRQ7uq1lIJDkm8t8IRBJWkjrzMVxJFXgZ7WKJJcMZeCj1JircpMOivxRfAAxMypchsmVuT2hRKgKbGNWYvLS1OcFwTdTww10j4ouYakqUgP5A2ZZwDi44JPHX5UfJ4vh5Ly1RFVwp3QQ4ZE5hZi9LrnlVLgKjyOixTG4KU+U/804rAL9aCPN7H4gG7Dt8r7kQifRoUzN1dBKnoZGJZeVoR48ZYATnno0ZMAtOa/9J6limTJiguU0+i1bTtoiWsCLIOGVSO4BEtHXqG9+XBsok6x4KmXusgyDDvdN7zAg2MsUqxaRxk+PiQ6RdJQqLaBsX8d0ZoPi/SPVd+tB55ebF7kZHi6X3ZKbOfoJXmcHeQogkBzTKdSSa8Pl7u7uN8NmL/dYQUtcWRfvcsrFAy9sBANGqREdHBpx78BDp/lLGhE/cl4GqzEnxFvbsm+itUNjjOIdlFT2T26/bWqWg2QgjULxCWNmbfJ4jIH6NrH7Oy1zI3EAVk/GJrL/GswCylKcPwueLJO87xGFfHqXwdxNelzrcrU15vA3qJlLp1ah+A8AWHVWMe2KTShlYOkX+Ti8HweCbh99etOcof3fp87jAf5qiJTDm4nneOnKmsSGF7rjmGZA26Vv1UCwZAEDmtM3mxshCny2jyGoyv3DH41HoaY2KVf0+Tt
 eLvziY0Z
 +UbYH8OxAcnDQDV3e+XMsjULOCNagDuss11sdpff1Oq+l42WoDyP78fDC0t0+fLVKMdZD2ThG/5thkcF7sTjYLNG9kfuROWAogb3/7WnH6CTXnnLVL+5XD38eeoBYEg+VL5LTwm7kCwWCC/qN2yb7IOdkkHW+lXjnQKSoDYihS3T60BJcGKjAhlHL3BhzUCxJeoN2wF66ubEZ8Ncd6L9i1W+e/m6/5FCBnp7sKXCMAWGvU230IUG4iayLx0ZyOFFfAgPR8CGClNcZvR4t0WG9x0BL8Cr5bOCU1U4e4fO7lKww1KYlHCnLbhCuMyDATTvMasxpPU1PTqZnUI8IQU66jZcgsyp/KBKD5fMx8XY/TRQcv3GL9Q+Hp9Cpk46f1YqP5RHZ0W6cJXcMsM+dY/W6gOki3tlXfOkUbGFFm4koPxZQn2hAqhqedIy4ozu108+ysodjHsZRv3dq2g+2K0b5Ix3R3VLMmg5iq8fRiYocR++LSHbfd7vaZ10bES/aD9NyNYanF3EWYIcdqzSJ1tzu9vPUyIHnNn7gw8M7kJrrj1wzIsf60smosmit5f/PMN0XEdx7ZvCZxUsGm82UTKPRD2hQzMLVO81qCKzwLfOS7TrnhPJQ2SPIs0Qttl9HYw2jUM1XW9JYqnLcqEC3ocgc9sxywBiPeaqimVu3f8qXYsDjJwkuK5j63eV7K4Ieol1fEH6uMOrPFRm2w55GdAvuo8A/gINQlFRsxB+bpcYusfrw8EwJ9eNPtd23fe3Le6HHbmAWOk6wOUCjw1dbKvswNv1pVfffPUPWURZcyOYs3E2ef7qT9FYB7lX2d5PJ/NiNAQLFXADJdVJ8xV9Rzcm3/4S7ZxPNbzOf3CDgVn4R1miJ68Z0PQS4RMtB5xpL4vwNdEhGaIXDo/OxsO1Jgll5XW5ydkrT72BqxxdlSW6uV/WJwWM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/page_alloc: private reclaim nodes get stuck in hopeless
  kswapd state
--

commit db4d383e0fbbd8c381931a6c06e084b92ac16a4b
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/page_alloc: give reclaim-capable private nodes watermarks

This commit restores non-zero low and high watermarks for reclaim-capable
private memory nodes while keeping their minimum watermark at zero, and
excludes private zones from si_mem_available()'s low watermark sum.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index a70fe2961d211..a092b719bb705 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> @@ -6817,8 +6817,8 @@ static void __setup_per_zone_wmarks(void)
>  		u64 tmp;
> =20
>  		spin_lock_irqsave(&zone->lock, flags);
> -		/* No kswapd runs for a private node to restore watermarks. */
> -		if (node_state(zone_to_nid(zone), N_MEMORY_PRIVATE)) {
> +		/* Nodes that reclaim does not serve carry no watermarks. */
> +		if (!node_state(zone_to_nid(zone), N_MEMORY_RECLAIM)) {
>  			zone->_watermark[WMARK_MIN] =3D 0;
>  			zone->_watermark[WMARK_LOW] =3D 0;
>  			zone->_watermark[WMARK_HIGH] =3D 0;
> @@ -6829,7 +6829,14 @@ static void __setup_per_zone_wmarks(void)
>  		}
>  		tmp =3D (u64)pages_min * zone_managed_pages(zone);
>  		tmp =3D div64_ul(tmp, lowmem_pages);
> -		if (is_highmem(zone) || zone_idx(zone) =3D=3D ZONE_MOVABLE) {
> +		if (!node_state(zone_to_nid(zone), N_MEMORY_COMMON)) {
> +			/*
> +			 * Private memory holds no emergency reserve: only
> +			 * private requests reach it, and they are denied
> +			 * reserves. LOW and HIGH remain as kswapd thresholds.
> +			 */
> +			zone->_watermark[WMARK_MIN] =3D 0;
> +		} else if (is_highmem(zone) || zone_idx(zone) =3D=3D ZONE_MOVABLE) {

[Severity: Medium]
Can a reclaim-capable private node get stuck in the hopeless kswapd state on
a host with only one common memory node?

With non-zero low and high watermarks, a private N_MEMORY_RECLAIM zone now
tracks ZONE_BELOW_HIGH and hopeless-node state.  If unreclaimable pages fill
the node until kswapd hits MAX_RECLAIM_RETRIES, it becomes hopeless, and
__alloc_pages_may_oom() skips OOM kill until the workload frees its pages.

When freed pages bring the private zone back above high_wmark_pages(zone),
free_frozen_page_commit() skips kswapd_clear_hopeless() whenever
num_node_state(N_MEMORY_COMMON) is 1:

mm/page_alloc.c:free_frozen_page_commit() {
    ...
	if (kswapd_test_hopeless(pgdat) &&
	    num_node_state(N_MEMORY_COMMON) > 1)
		kswapd_clear_hopeless(pgdat, KSWAPD_CLEAR_HOPELESS_PCP);
}

After that, wakeup_kswapd() skips the hopeless node, and direct reclaim at
WMARK_MIN =3D=3D 0 does not reclaim enough to satisfy pgdat_balanced() in
kswapd_try_clear_hopeless().  Background kswapd reclaim stays disabled on
that private node, forcing later workloads to drain to zero and stall in
direct reclaim.

Should free_frozen_page_commit() also clear the hopeless state for private
nodes (for example, when num_node_state(N_MEMORY_COMMON) > 1 ||
node_state(pgdat->node_id, N_MEMORY_PRIVATE))?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D52

