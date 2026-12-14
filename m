Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85B0C606A331
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Joxg0Nhn
Received: by kanga.kvack.org (Postfix)
	id AE30A6B05BB; Mon, 14 Dec 2026 03:12:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A92226B05BC; Mon, 14 Dec 2026 03:12:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 980C66B05BD; Mon, 14 Dec 2026 03:12:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 747086B05BB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:12:07 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 10E411C4128
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:12:07 +0000 (UTC)
X-FDA: 85541870694.05.43181AF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 5752B1C0004
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:12:05 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Joxg0Nhn;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797235925;
	b=b60+NxSbe80r3ARG2866q9f64jP616gB9NKgaKrwctJqrpos5Doi+qWhwekkmPKq8cFwjT
	1kpd4PKtSx+pPjM9Tuv2bGrngzOTnq+Xc27SE//zJ8z36UtGgFkpDEiU2nZSS8Vjxo+sVO
	rr/2wasUKs40z+JvGX/QiimHskm6UHQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797235925;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YJKepfyBWViWeZwsSgpLt4f5eQXDnIKO6jNFyQfUlX4=;
	b=i23xjuTD6soU0VflIEV9Fn/fOcMzgoP3raTY7TN8g7BREgT0E+FlyLl38KWtui7hwfLFKE
	dkrgzepbmpfDUV+z9lSHCANYALoOTl9TIGfiIdZCYh8u1gLWkD6gavUrY5ZoErpAoYeEpN
	Uwj9yZ6ep9LDRRysSPz+er5RoET9T6U=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Joxg0Nhn;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8037540AEC;
	Mon, 14 Dec 2026 08:12:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9850D1F0156C;
	Mon, 14 Dec 2026 08:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235924;
	bh=YJKepfyBWViWeZwsSgpLt4f5eQXDnIKO6jNFyQfUlX4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Joxg0NhnimyK817OZE7LzuiiL7vXY97PKsLZoDzQooW9f6+CTlBmwzbjjJ31u3xWL
	 qLNMtD7KZz7mNpkMrnSewJAywGJj6frkwi5s/fCSwkowTYkygEQ74yjYTuO4rJWIsE
	 nsVGTs+bkwt8XH4E/p7DP5ITE1krkB5lHgA/6eGXpMliXY+/HhhFmFo6kcGGkZKJcq
	 +zCqZeEfC2amGsVjHJ0lYQ+V5NjvMvP3TiUEUdRt/yHm+hPVTnDM1DLtx2AllPlUzO
	 Mnd6o9kTU92u8WW670J+3d2yg+8EbYWohJdoAoIZgPpGfzQsz3cj1xUD7I2lcrAPUN
	 mz/8fRZOyXTrw==
Message-ID: <sashiko-outbox-268065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] inet: frags: charge reassembly queues to the
 netns memory cgroup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yingjie Wang" <flashhhhha@gmail.com>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "David S.
 Miller" <davem@davemloft.net>
Cc: "David Ahern" <dsahern@kernel.org>, "Ido Schimmel" <idosch@nvidia.com>, "Willem
 de Bruijn" <willemb@google.com>, "Simon Horman" <horms@kernel.org>, "Florian
 Westphal" <fw@strlen.de>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, linux-mm@kvack.org, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261213081138.2237272-1-flashhhhha@gmail.com>
References: <20261213081138.2237272-1-flashhhhha@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:12:03 +0000
X-Stat-Signature: efi4rsn4mpef3yx84x6hjj7xmbdjhxrz
X-Rspam-User:
X-Rspamd-Queue-Id: 5752B1C0004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797235925-909395
X-HE-Meta: U2FsdGVkX18beAJwnhl3uIcAhzZ2AStdlCh/0kyQWwfDXUYhIFF7gptLCTmxIaSkgH5Sw3x94GoJ/qgLyo6p6dY1gBR/Ih0PHjRdgk8GYJ8ewXSQ3KUrqS0nOhr3FjVuvaz/nXbrG6/zL+p+31g3atYkXPaBpAktBjb/d54bl0qVNoRF4DN5UF8SH+hukLPrss4hkkSjTkPW00im7+sHYXb/u2iRXnSQVfPwheK2+02mMMS3BI2x4nnDJ+6ri6810TZPW7XojUPRzToWu1SA0QAt2ZYsKwIHgscBgX/5CghtuDhGoHfZFC93XS6UVfEaZLqKhXfG8ozO8+YSNAe6cfiFmipk5dGJdrjijg6ujZYB8pcv5mc/w8iwg999ED9R0hOgQFaVY8yv5FGzVvsBD2LdcsqfsfHwUmNEp037W0awiYYQcgoWHjPmjKInJl5sGn9OOFRwxM4dkNJkMuEjYoF6HifYgDwggXrZK2rVIUrOzFbGmoQsPET8obpHuh/JhxxQwF0gSMDtfCbRKSzyX4VgWLNinKVZS21njH2uWSwUGp8tLO3stvV/jVWzhbytMkibt/StZWQca0dPH5cAxqGxWNKNAdVYcyHGaWbMo0gDVr2UZD5oRrevMUMqfbWBlgU2LLyGd9sQemdqt/bUu8U8lQwx6Tz8ZEfiZbZoMTPF31AG6TJj4HwE3+GgGGCsRw+NPympbtzGFEhFNpVrIT1Cxc+51N2aAPK0iSmyOdFZT3bWHq39MbgtYfLhAufyCdCiWgrEpC+kma5Xik8OjgG3REUA3N+DmYM4C0qUOxoBuEBar3YehZMb/Gb/uQbI2vPHOQ5yHzsiTH7+rMu+/zo2YXufpKcF8rm+FgrIfByAeS9GTk+OGWHiCFI/lzzzH2QOjsCMpeWI9qevBYpjeMwUwoRPEBVwSt5ozQtLC0y9qKcHmubXaI5fjgCzmPMunWyyNE+jIa/KI4w/WUv
 NaT3XCvM
 n2CLcd/P5M8N/kESlv3DBGdyXjezucZhtov6J7fH6neC/yWyX1HqHGujhYCMZgoZjJ2XK1qG5Asj0ASfto7SFTECD+y+BbOpqpQH2Zy6CPI8Hzc5bfBVXEpEU48eHRL+0mBrWogaLsyKM8fzi/Q2i0/80dkrjh75nFv+PlKWaCH0tcIYlCbah1Gje2W66A87plvJk69wyokf8lvdunV+MAlySZNHrysRgEZzYBb62ZSzhXM3mxQ2hzUsNta+KkXPZ8LgBuNAATY3HVF9cBVTigjk/wplkOGZClZmNItnH37QQ3Py3m0k5O3iEHFdlOjrkiZIMTMGQ8HyPX7SblMkeRZIVAxoppXGzsCrGEFTJzlkVK7VsYuoVSv1fZ9M1KvDFr3Lo3VDXt0EFW8TFLnQvW7CinCIBaTQzB+Fy2KvRWtUhXhFkAEoKtQu4QsRJhmNwm7aykGf7N1HZ7HLJ5jZp5jnTy4+2xO0EnXMMHc2FNwHwrUwHU/NCa2S9A0wKR6GVW+xJQDCUK73MV+UWhpjsfrRml7QSP/yrOreh7Ol+pYlL3mjGKO9ZOO769cROr99gEJ4ba5XUswhrtPEv7tc0+xm5gf+JsCJYZuIGgYYhRSfWcAZU02c89N0yrqie6y3T1gxZBAkcgE+Y51IoHrmUKj0PGJK0LilpaHNUiswE9VaFWFPW4CkehoOqmC+eArWvHQSgaNUO3ful9JJ9tJFTRL/ewrSc8QZ8Ry5Fc4ncQcaYsaU0e9QwNEBSowmAQcbTREfRDB+nmonYG3Zacb5WiC53mg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] inet: frags: fqdir_memcg_init() silently skips accounting on
  KFENCE/obj_exts fail
- [Medium] inet: frags: hierarchical atomic RMW storm on memory.max
  drops in frag_memcg_charge()
- [Medium] inet: frags: per-fragment obj_cgroup_charge() thrashes
  obj_stock on RX CPUs
--

commit 8096fabc69ff64f068363c110dd0a9b454389470
Author: Yingjie Wang <flashhhhha@gmail.com>

inet: frags: charge reassembly queues to the netns memory cgroup

This commit charges IP fragment reassembly queue memory to the memory
cgroup associated with each network namespace's struct net.

> diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
> index f809ba8b5f7d2..cd1a25abcd4fc 100644
> --- a/net/ipv4/inet_fragment.c
> +++ b/net/ipv4/inet_fragment.c

[ ... ]

> +static void fqdir_memcg_init(struct fqdir *fqdir)
> +{
> +	struct obj_cgroup *objcg =3D NULL;
> +	struct mem_cgroup *memcg, *old;
> +
> +	if (!memcg_kmem_online() || net_eq(fqdir->net, &init_net))
> +		return;
> +
> +	rcu_read_lock();
> +	memcg =3D mem_cgroup_from_virt(fqdir->net);
> +	for (; memcg && !mem_cgroup_is_root(memcg);
> +	     memcg =3D parent_mem_cgroup(memcg)) {

[Severity: Medium]
Can fqdir_memcg_init() silently leave fqdir->objcg NULL and bypass the
cgroup limit for a netns?

net_cachep in net_ns_init() omits SLAB_SKIP_KFENCE, so on kernels where
sizeof(struct net) <=3D PAGE_SIZE (e.g. 16K or 64K pages), net_alloc() can
get a KFENCE page with no slab_obj_exts.  __memcg_slab_post_alloc_hook()
then skips obj_exts, so mem_cgroup_from_virt() returns NULL.

An unprivileged user in a limited cgroup can loop creating user+net
namespaces until one is unaccounted, raise ipfrag_high_thresh, and pin
unreclaimable fragment queues past memory.max.  Storing an obj_cgroup
reference on struct net at net_alloc() time would avoid this.

[ ... ]

> +static bool frag_memcg_charge(struct fqdir *fqdir, unsigned int size,
> +			      gfp_t gfp)
> +{
> +	return !fqdir->objcg || !obj_cgroup_charge(fqdir->objcg, gfp, size);
> +}

[Severity: Medium]
Will calling obj_cgroup_charge() on every fragment when a cgroup is at
memory.max cause cross-CPU contention on shared ancestor cgroups?

When fqdir->high_thresh is above memory.max, inet_frag_find() does not
short-circuit the drop.  Once the per-CPU stock is empty, each fragment
runs try_charge_memcg() with GFP_NOWAIT, attempting two hierarchical
page_counter_try_charge() calls (64 pages, then nr_pages).

Each failed charge then calls __memcg_memory_event() for MEMCG_MAX,
atomically incrementing memory_events on every ancestor up to root.
High-rate fragmented RX across CPUs to a container at memory.max will
bounce those ancestor cachelines and degrade sibling container scaling.

[ ... ]

> +static bool frag_memcg_charge_skb(struct inet_frag_queue *q,
> +				  struct sk_buff *skb)
> +{
> +	return frag_memcg_charge(q->fqdir, skb->truesize, GFP_NOWAIT);
> +}

[Severity: Medium]
Does per-fragment obj_cgroup_charge() thrash obj_stock on RX softirq
CPUs?

When inet_frag_reasm_finish() uncharges sum_truesize > PAGE_SIZE,
__refill_obj_stock() trims stock_nr_bytes below PAGE_SIZE.  For 4 KiB
page-pool or order-0 RX buffers (skb->truesize >=3D PAGE_SIZE),
consume_obj_stock() then misses after every reassembly.

On multi-tenant hosts where one RX NAPI CPU handles fragmented traffic
for more than NR_OBJ_STOCK (5) containers, each container switch evicts
a slot via drain_obj_stock_slot(), hitting shared objcg->nr_charged_bytes
atomics, hierarchical memcg_uncharge_kmem(), and slab vmstat flushes.

In addition, when sum_truesize exceeds 256 KiB (MEMCG_CHARGE_BATCH
pages), refill_stock() bypasses memcg_stock and runs a hierarchical
page_counter_uncharge() directly on every reassembled datagram.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213081138.2237=
272-1-flashhhhha@gmail.com?part=3D1

