Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D856C606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhfgOCJl
Received: by kanga.kvack.org (Postfix)
	id 066F06B05B7; Fri, 11 Dec 2026 11:54:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 03EE76B05BF; Fri, 11 Dec 2026 11:54:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E96366B05C2; Fri, 11 Dec 2026 11:54:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6BD516B05B7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:54:42 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 0498CA88B5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:54:41 +0000 (UTC)
X-FDA: 85532301204.10.32EAFDF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 43FDF40014
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:54:40 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HhfgOCJl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797008080;
	b=J+DdzRsvwstsjcH0cIAeFkEXo1nbEg6iyokytwvZFmBN5OxiJaAHNznTblr+gEKmkYc5TU
	KKmM6+LNM/7T94zZqB+IyAfS276WdtkMNaO6AwuaULb6v2j6LF88gvgfGq8mBbPSoEE6iO
	//3tKLaQBzy95CCB0qoT/rQENbYN6uc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797008080;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R6hhYE3eYP7drLsEo93njebR+fSehGcUXouRrw36seU=;
	b=WnzhZ9G9TffzRz87FRTU7aLQtq/9DHHH3cEmPw7FqDvOvYP3db2KWMAxTqoEFMh26GDioT
	xGCnQqKv3jcEZIw0+WG7q75qOBItjI+dgN6C5UqjqwrB5tRFD5SohBpfJl6gHg1IqoGBi1
	VZiPovLQWBYdsW7WRc5oi4PoLWm3sT8=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HhfgOCJl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5ED9243D45;
	Fri, 11 Dec 2026 16:54:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3A2D1F01562;
	Fri, 11 Dec 2026 16:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008079;
	bh=R6hhYE3eYP7drLsEo93njebR+fSehGcUXouRrw36seU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HhfgOCJloqwamfviJH3RvF8At9xF9OWHwnoTejoSZ6wYbIuUpI48B3c7rOYmgh2cg
	 WuLX4DuY0MeNLFAl503urPd0QcBHr04d8ZgDdNcA6p1jMwPEC5sErwj3htJvGtYuRu
	 wxOsXuyPZi6+llqGN/GJGShCs+w0CypKUedZLuOXN6WPnH1cnvvfkxeehuBTzm1arj
	 q6SVbYC0hKFNZ0RgPUt5L8DlxfuyJT6pf4dM6HUEvF60u4yPfWfIF8YLes+xysHDwr
	 oUzrDaqqvbXfD6KZLHEReG7JLjPSgZDQc08e5dRvxL+aMPB2zvcz61E4wozUySh2Zh
	 zATt3LTaOD5yg==
Message-ID: <sashiko-outbox-264019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 49/65] mm/vmscan: keep kswapd's MGLRU OOM kill on
 common nodes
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
In-Reply-To: <20261211-private-numa-nodes-v7-49-1be29f58c80f@gourry.net>
References: <20261211-private-numa-nodes-v7-0-1be29f58c80f@gourry.net>
 <20261211-private-numa-nodes-v7-49-1be29f58c80f@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:54:35 +0000
X-Stat-Signature: 4x4k8r361uh8bz1hysiyk4uoeyucucmp
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 43FDF40014
X-Rspamd-Server: rspam07
X-HE-Tag: 1797008080-340116
X-HE-Meta: U2FsdGVkX1/f/aHB+ZyMsiBytOhE8P9IXWb224G5bpEVJAUbA2GSS20q+0FRSzMINhVOIAch3BK56HnuzH3GdlYyrZ7aoUq4miqhcgzFcSbLAHg/JYce7ueZNs9rr82niCYc0CzYBNXwT5Be8tNH2sxPysNkFfOG1lXoRxE21BMlhjhdlJQWglqp74PqlPEZvZ9foS366YAH2hAgsKTVfBzUVPx0DIhRI297STrqIE8Vrl/BYFF8mTqI5E2/9y5I4z2VouRpW+UflRLRNcRWPWgsp8Wa1EKsiVRafyHIktgOWiWW0bDSVeD7u/CjYqMyr2U9v9KT74OHKR0LwnvKh9uNrpghiCGrg+fMnzzjzFWBMltJFWvTcbK9c+wh0fSBkN/gcVoQV/VaUkUDIsbZIpiwtbXK7vPQ5Y/kkWP9ZVUzg+uIEdggsQI4F7gCHqVWYULqUwKFGpfZlyh70GWA4BGeEXDJb5MYjoTuj7gGFugEiOLDUP2nyaprd/TWCnB/U7Log1x+3fzMEE+y2c9mT+pKKb2vWcWHomG4P88/M4XYp3prEArJ+A27PBXISWgUo+QvxGqocXOBdDk0XjDH3pMnS0ryXtUSxirfRJzW9nLL3slhCT2ViLMhcIr55CeB+ys4JZnAsq0Mn43XauhKiJBD2H5JR8UsnwWDdI9jJvw/KSOqISKilZKvhKbzOxAczrUfeXZYbYC6qIf1sp4KpkFk3i9nRN+nFXe2j8Xf1KE+xMZjKu+LwpjT6j7e2dO1Lmq2yuDG+6yss2XzVYxsoFC3aDJezLPDWm0HwdbZFsuEuWvY9XSb8hJ8/t3liw5sjZ3zZdsjOS4raDHKNwQUFev3yRyfAtcwtR57v/UMw5eiEusRQbVLPBHPv0uZNAqhRCsamDQ3JGPi1Fvr2FmDo6/v8goeQfAX3VKBLaP4zOmLRWfDCpgUSBDs+KYDHwiqMkIwd+FsMDNBDHNKcwK
 NxmnkysZ
 /vNJtdtAngmP+bN/dW+glKJxNHBDRkReJElqx7gibsA03EJGvFCRzDbDrfxCnlZQ1VlVPNGS1BrC4+m3y1ewrv5qrHx7mi3fs2PTB90oUSynD9DBm6Wlf1QceVfQQTPoxU+ZCmObYEyq8zT2UXTMtzfp1sCN0mk3mqwWFtS+B/4l7yYHToR30nsrtxqm2IWRVsVUusGF0l0dRkYjnAAF56/Wc1ljJxkYjYg52Q4OWk/4iy1XJ8goECE7vt7wzXXkZyB92UNQsq6dxpsJUXPvsMgKNNTz5aPDAT1rDQIqzJh3Cc7j0/2CaDBADE9rvK/TVwZE74cUmj5NAs3e2WQJVOklWEFaZ/QpZQz4hu1EYiF8Kudgm6ge3QLoirS2yxmEsCLw49mIzcqEVbVK9uh4qNKPsaTHT1t8Ine9VQK1eoFbcsPSGFEDlY4UhsX2WbNYLYomJQ4/cV4NQwPNwIMDuaYInvXiZO8ugk7tJuJWO4t7LR7Dv+IaRV3tGAy7jSYozYvqqCRCBoBFwxQKaotsYQd7g6+Vv7dDqia2ELCmy4oDHNd0UGKJicYRXWwwLkOfeeXONkgLGSDFk35QT2PuKZfSslVvqh/wxmNKfcLQobbhbt6MOz/N4AzWXD0sj/Op39ttct89lW1PN+eaL0C/Mu9PmTwEYRCaWwgha9nDutotcYvJwpFGN2NRKOawi3LE3lomBx/BqHtn+AfPp1WA9BOtGNbsEuNJdgN2l/wN0Hep8cHILY9mnnlJMaAs4sTnZ9sACBBL7ObgJ/Cuov7la/Xaz3SY8C1rX86zpo2fjn8L/HVIze/1FYNh30GB54GzZKd7CMfEa2prdENIGS0HfFsPLQ/x/Z/NTZAr2mxdTRl+HEUYY0wiv9b9It+wX/9fWp7wp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/vmscan: dead per-memcg reclaimability scan in
  lru_gen_age_node()
--

commit 9dedcabb0f4a7a793181bbf4c55fcb5cbe9c0072
Author: Gregory Price (Meta) <gourry@gourry.net>

mm/vmscan: keep kswapd's MGLRU OOM kill on common nodes

This patch restricts kswapd's MGLRU min_ttl OOM kill in
lru_gen_age_node() to nodes in N_MEMORY_COMMON so private memory nodes do
not trigger global OOM kills.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 16e09b04e34f5..86c9589fa08f4 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4578,8 +4578,13 @@ static void lru_gen_age_node(struct pglist_data *p=
gdat, struct scan_control *sc)
>  	 * The main goal is to OOM kill if every generation from all memcgs is
>  	 * younger than min_ttl. However, another possibility is all memcgs are
>  	 * either too small or below min.
> +	 *
> +	 * The kill is global: the victim need not have any memory on this node.
> +	 * A private node is a fixed pool whose exhaustion fails its own
> +	 * allocations instead, so only a common node may OOM kill here.
>  	 */
> -	if (!reclaimable && mutex_trylock(&oom_lock)) {
> +	if (!reclaimable && node_state(pgdat->node_id, N_MEMORY_COMMON) &&
> +	    mutex_trylock(&oom_lock)) {

[Severity: Low]
Should the N_MEMORY_COMMON check also be folded into the initialization of
reclaimable before the mem_cgroup_iter() loop?

Right now reclaimable starts as !min_ttl, so on a private node with
min_ttl_ms set, the loop still calls lruvec_is_reclaimable() on every
memcg while reclaimable stays false, only to discard the result here.

lruvec_is_reclaimable() has no side effects and walks memcg swap margins
and lrugen->nr_pages via lruvec_evictable_size() -> lruvec_gen_size() on
each balance_pgdat() priority pass.  Initializing reclaimable =3D !min_ttl =
||
!node_state(pgdat->node_id, N_MEMORY_COMMON) skips those dead scans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-private-nu=
ma-nodes-v7-0-1be29f58c80f@gourry.net?part=3D49

