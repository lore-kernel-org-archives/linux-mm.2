Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D350606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bEra9FqL
Received: by kanga.kvack.org (Postfix)
	id 74E306B05C1; Fri,  4 Dec 2026 17:09:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6D9456B05C2; Fri,  4 Dec 2026 17:09:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5EDCC6B05C3; Fri,  4 Dec 2026 17:09:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1B5CD6B05C1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:09:30 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 971D11C3DD8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:09:29 +0000 (UTC)
X-FDA: 85507692858.28.307D742
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id E863E40009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:09:27 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bEra9FqL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796422168;
	b=YpVx8yXJ/YbTxiOodNzmbnOSCwpzbgExyBnE9N4c6SljZ39joPjfQxvSeoWYlgJ+yWabGr
	7sRG6j2kGsdfkEg8SoMJaJQz5aRoUo9fZuq+z3/giBJRuRQ7+Cj5IYCheirnswx1P4MqwF
	bIKXOdHX4nayvCZqV75XT8HOfrygWoE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796422168;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kGxU0sJ/hhTt1HuzN0F7SIgQt02p5VMMSCB01sO5CgQ=;
	b=Sl5acuqm7BXNidWVO9UNWD1o1f1emFJ/G2NG/RIP13yPuDnIV+VKiKjNudFwpLfdMixb1q
	tAZaTy+39XKQlc4sxN3mUxnCPoFBofTfS5Si+47XOVbPU5bDjC9zcMYKOiYN2Y5IgrOvW2
	u8+WvW4hS2DnPnRB877jVinxFRBqe58=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bEra9FqL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E22D406C5;
	Fri,  4 Dec 2026 22:09:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C5E1F00A06;
	Fri,  4 Dec 2026 22:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422167;
	bh=kGxU0sJ/hhTt1HuzN0F7SIgQt02p5VMMSCB01sO5CgQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bEra9FqLxFUVyA7rXITlbdhgnBLmoJPaHxoLwR3hpEqM6mlgaggs1f6TJy4H+A1ve
	 7HKoUBR+r5vqv4AZDa/HG28HXb9qzsMRmKaLnTJ3oMAp8iMuVxCtyI4Du9WzQgGLdv
	 ELCYb/hWibNHAYfGH6WPxx2TGaGhO6ms1yexLTeQnQgpWg6BhqLwPlNXHL14k9p7OV
	 UoAkrjC7KpGC446cPw7rnETXh46Y97RUAa2OyPCghsMN5B6a8mCtcuhlRERJO5WOPG
	 I+SZbafUwhHh9ahzZWYPxEZg7lY20/CVZ1aPxHuuYBDsinK780YaZi158a4199Ttt2
	 C3uF66DklZLog==
Message-ID: <sashiko-outbox-250728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/20] mm, swap: write back vswap zswap entries to
 physical swap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nhat Pham" <nphamcs@gmail.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Chris Li" <chrisl@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Kemeng Shi" <shikemeng@huaweicloud.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Michal
 Hocko" <mhocko@kernel.org>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Hugh Dickins" <hughd@google.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Muchun
 Song" <muchun.song@linux.dev>, "Arnd Bergmann" <arnd@arndb.de>, "Karl
 Mehltretter" <kmehltretter@gmail.com>, "Dapeng Mi" <dapeng1.mi@linux.intel.com>, "Marco
 Elver" <elver@google.com>, "Ethan Nelson-Moore" <enelsonmoore@gmail.com>,
 =?utf-8?b?Qm9yaXNsYXYgUGV0a292IChBTUQp?= <bp@alien8.de>, "Jeff Layton" <jlayton@kernel.org>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>
In-Reply-To: <20261203220010.1302207-11-nphamcs@gmail.com>
References: <20261203220010.1302207-1-nphamcs@gmail.com>
 <20261203220010.1302207-11-nphamcs@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 22:09:24 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: sp1qcwywmi471ux1rbqr6j3jhasnn5jn
X-Rspamd-Queue-Id: E863E40009
X-HE-Tag: 1796422167-902160
X-HE-Meta: U2FsdGVkX189SUameZAxuOm1awC7Jr/mGM3InntwfhuT3A3T/JJmCnEMqCFgvpmNlJIwulim8j03L24/exXn3eKRG5QgAXt/jqq+/399+7yS8Q6zEBJM0ygsJtSifm4zUatRDiXl7xTlSK7s6zNCYueX6IPkvavVinldjb5SRU0mlkth0vFaZnF92tFuKU1lKUUpqvg/hQKLpeCXpLSZeCarbI0oEn+RRhr4khdtlV+31FH0Kuqv5WzrOuzUb+RcoDpYLJa0449CwKPKxjTCc+SeQ01xntqZE10pAyPTXaxe8LrBIhtztVBACi4w9KUhfk2rgcdpPtUqKhQ4n+nXQEiyJl2+9lkCldJbErqg/algCcdOnezlM4evLyNwMrMYpAv52bnjwypioGhu3Uj+iI4rwvhBXEQQIEE+fdeUXRQqFtT259P1HhjGOkgRnoK7bDIDtfjxWbBSYrzW7HQjnjbBYedTacbEqo6lJEzyipTjdddrbi8NgrUJ+YKraDIf3v7DiJQ2fKWF29PFi+/oi/OxR5Hg58sQ+I2qHZwwCNTR+4HhOXCHP/sWJILsXwERvfjUbkuq3292ZmwwK4Qut1hYWUd2ar0t/uB7tPOmayO1H5UY1o64FcL5j68QFdHo9A+yoVZLLqTktFFe5O/ZH1/nXVGGjh8IrN87qYZHxWDeybpj4bB8X8P47QCNrlstOm+yp4DWlGuu0qJdI6ulHRKH5XDP117KLfJG0ZXpFl8kY9aEHgIgTtNNrjWMUzwOlmSm8UTs3SWeyGU+LYNtZ3X93k8tJhjp/aEqTSkh3SjnRxI4vlDRkP50xSsh2/qUacq4ngyn7AR49wBmsDpfsyKIpaieUlRYm0OYhsTx2dolysBJt/SEzCmG9BVPh1RuasD7+uhfV7vZ6sWlBFCO+D1VxtASMN8L0cx5BAIk8F2FE6Cxuom3Pg4Nd2j+ttVbFY18e7Auc5GGbtsiBx6
 g8Y2eTX4
 +IzXnAuFcHNAe3KS88ydOgacwon65EYaHYTsm1Z/YH2YjutIxANPvyjgXBJ+SmZs4hleov2rHBznExaM+JcIklKM7nXvK/+KJI12HSA+1EboP7roh5axZv8JDyMiLI8aPM03I1PU1FefxcR9LQIp98OFgF4wfSwq+IUNb1kzxFiLHZQN9TGai5PpPL7O3F+3RqSKulNB/hvX2dLtkNHtyd3X7+TJ2ocq3diCpB3MqayWuKqQTdpe+1D0H4lCY+1WhZaTJn5MERWqpwyI67wTMMVIf2Y07nH+qixi0+s0wzNdfnFYtFP7fu+lmNjmW1hVzYMsyAyi+4TX7RYznkFlCnG4ElYWWxniBjGFsxgezMgGy/Om/VxvbOGDm4X2BxbW3jgvdgzcBg2+ZMwMaXABFJmJmjOipgEzurSef15YYg5r6HQyiCEZWzM/vklMeptNG8TI6rzwpXzqFEIoMAMqVYOvw8+Ny88Lyri3zceP+iDdT0Dl9D4UJ+ic7P4Ta/cuGfwesEKn34Jev3dhT9r4ZPNKZtLRh1cF9N9hTsAeS1QeqmdBsGHYoXqnZxXWhIkLdGGWo5ktqGur0kFCECYTh5qUpb8Gj63pUo4xScn8h6JUIU5200Bq0HbG4McxkJI5vLYJ8Rp1XSRg4M0YHk81BayaZYtDMOrBMY7nYf9O+nrXXhDhIrjkDcjTqtnka5e1ByzyjEwRrH7RA1LEgJEmdiM7lFFlhpqi41cj2jDeXzLfN0SYik0cu/ogL2UwVPQoqWG2b8TKMJIAerj6EuIFpKYELuXVD7LwUUIldboNB1MgaPAnqF0Ypntz6a0Y6pepKS3gCtlqPh0Vg/llFUv+UBI68cA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: zswap: GFP_NOFS reclaim enters FS swapfile via
  shrink_memcg()
- [Medium] mm: zswap: shrinker fails to stop scanning on physical swap
  exhaustion
- [Medium] mm: zswap: swap_cache_del_folio_rollback() erases workingset
  shadows
--

commit e4671ceb7b90c4ba65b27c95c8ebe7436fb2e260
Author: Nhat Pham <nphamcs@gmail.com>

mm, swap: write back vswap zswap entries to physical swap

This commit adds support for writing back zswap-backed vswap entries to
physical swap by allocating physical backing on demand in
zswap_writeback_entry(), updating the zswap shrinkers to run when
physical swap is available, and adding swap_cache_del_folio_rollback()
to restore cgroup v1 swap accounting on writeback failure.

Link: https://lore.kernel.org/all/sashiko-outbox-181080@kernel.org/

[ ... ]

> diff --git a/mm/swap_state.c b/mm/swap_state.c
> index ee3d8fa5c1f3c..f7df517cf66a0 100644
> --- a/mm/swap_state.c
> +++ b/mm/swap_state.c
> @@ -374,6 +374,20 @@ void __swap_cache_del_folio(struct swap_cluster_info=
 *ci, struct folio *folio,
>  	__swap_cache_do_del_folio(ci, folio, entry, shadow);
>  }
> =20
> +static void swap_cache_del_folio_common(struct folio *folio, bool rollba=
ck)
> +{
> +	struct swap_cluster_info *ci;
> +	swp_entry_t entry =3D folio->swap;
> +
> +	ci =3D swap_cluster_lock(__swap_entry_to_info(entry), swp_offset(entry)=
);
> +	if (rollback)
> +		memcg1_swapin_abort(folio, ci);
> +	__swap_cache_del_folio(ci, folio, entry, NULL, false);
> +	swap_cluster_unlock(ci);
> +
> +	folio_ref_sub(folio, folio_nr_pages(folio));
> +}

[Severity: Medium]
Does swap_cache_del_folio_rollback() permanently erase the workingset
eviction shadow for entries whose writeback aborts?

zswap_writeback_entry() calls __swap_cache_alloc_folio() before
folio_realloc_swap(), so __swap_cache_alloc() replaces the swap table
shadow with the temporary folio and runs workingset_refault().  When
folio_realloc_swap() then fails, passing NULL as the shadow to
__swap_cache_del_folio() discards the eviction shadow for the entry that
remains in zswap while leaving behind spurious refault accounting, which
degrades thrashing detection and reclaim balance under tight swap.

[ ... ]

> diff --git a/mm/zswap.c b/mm/zswap.c
> index 25d4c3f7785ac..54b4ddcf7d733 100644
> --- a/mm/zswap.c
> +++ b/mm/zswap.c

[ ... ]

> @@ -1342,7 +1372,7 @@ static unsigned long zswap_shrinker_count(struct sh=
rinker *shrinker,
>  	if (!zswap_shrinker_enabled || !mem_cgroup_zswap_writeback_enabled(memc=
g))
>  		return 0;
> =20
> -	if (vswap_is_enabled())
> +	if (!zswap_writeback_possible())
>  		return 0;

[Severity: Medium]
Should zswap_shrinker_scan() also check zswap_writeback_possible() and
return SHRINK_STOP when physical swap is exhausted?

do_shrink_slab() calls count_objects() once and then invokes
scan_objects() in repeated batches, so running out of physical swap
partway through a batch still enters another full scan batch before
returning SHRINK_STOP.

Two related gaps keep the LRU walk running after swap is exhausted:
zswap_writeback_entry() returns -ENOMEM when folio_realloc_swap() fails,
which shrink_memcg_cb() treats as LRU_RETRY rather than stopping the
walk, so remaining entries allocate and roll back swapcache folios,
contend on swap locks in swap_sync_discard(), and rotate cold entries to
the LRU tail.  shrink_memcg() also checks zswap_writeback_possible()
only once before its for_each_node_state() loop, continuing to scan
remaining NUMA nodes after swap runs out on an earlier node.

[ ... ]

> @@ -1439,7 +1470,7 @@ static int shrink_memcg(struct mem_cgroup *memcg)
>  	if (!mem_cgroup_zswap_writeback_enabled(memcg))
>  		return -ENOENT;
> =20
> -	if (vswap_is_enabled())
> +	if (!zswap_writeback_possible())
>  		return -ENOENT;

[Severity: High]
Can GFP_NOFS direct reclaim now re-enter a filesystem swapfile through
shrink_memcg() and deadlock?

During GFP_NOFS reclaim, may_enter_fs() allows unbacked vswap folios
into swap_writeout(), relying on swap_writeout() to reject
SWAP_OPS_F_REQUIRE_NOFS devices (such as NFS or SMB swapfiles) when
ctx->nofs is set.  However, swap_writeout() calls zswap_store() before
that check without propagating ctx->nofs:

  shrink_folio_list() [ctx.nofs =3D true]
    -> swap_writeout()
      -> zswap_store() [!obj_cgroup_may_zswap()]
        -> shrink_memcg() [ctl.io_ctx.nofs =3D false]
          -> zswap_writeback_entry()
            -> folio_realloc_swap()
            -> __swap_writeout()

Now that shrink_memcg() runs whenever get_nr_swap_pages() > 0, hitting
memory.zswap.max during GFP_NOFS reclaim can allocate a slot on a
SWAP_OPS_F_REQUIRE_NOFS swapfile and submit writeback while the caller
holds filesystem locks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203220010.1302=
207-1-nphamcs@gmail.com?part=3D10

