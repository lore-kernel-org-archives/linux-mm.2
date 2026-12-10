Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D48B6606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaPhWJAP
Received: by kanga.kvack.org (Postfix)
	id BD9AB6B06D0; Wed,  9 Dec 2026 23:48:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B89DA6B06D1; Wed,  9 Dec 2026 23:48:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA1366B06D2; Wed,  9 Dec 2026 23:48:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 29D516B06D0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:48:05 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A216D16012F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:48:04 +0000 (UTC)
X-FDA: 85526841288.13.3489144
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id F37C92000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:48:02 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iaPhWJAP;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796878083;
	b=KcyxeT3VcnxCzOJGq+A7WZ4SVbxHwRLJIROQ/B7cxctAsFsDrtlHUsJfubmKEDJGQH7NVn
	Htrb6sjiMcnkLKY7qKyaELKBaBVXQRUHHaL5TlUnNkx9evQ3tMoBEXUAqM9LJyL+z4ypqo
	FFzEYNgQrO+GhGIL2+4PHrosct6f2lQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796878083;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DFGRamHfATSGAkcDJwW/kQs2wOv+C6BZHTvKQVsm5fI=;
	b=TlUTG2Qk1BhtzsbtOMhXLNZr8kTx21mSGvCvoQ2iXwc5ILVT5QqaljVunJesUfktNs91YX
	te/w05AcWj+ZDRNMLvp1GKPtbAi8cCyOJiIWw5iJYDYkl1u/OMdPHNIRuFLpiUMWyLW+h3
	jtr8PIw1MA7Oaxqx4hbpzm7uipJxAoo=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iaPhWJAP;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 377DF40994;
	Thu, 10 Dec 2026 04:48:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6A21F0092B;
	Thu, 10 Dec 2026 04:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796878082;
	bh=DFGRamHfATSGAkcDJwW/kQs2wOv+C6BZHTvKQVsm5fI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iaPhWJAPp4nP//geXaYwO7JBsGuPmstw6C7gAvEnsd8j3nS4ucvb+IWRotSgIMIlt
	 IY8tzmG5VXFXbnishCiu34nKr4J2bsqzeGB9nyCrB1klKM25dKIW9KFFksslsUTi/t
	 I3zd0eacCObM4Y/7ug34Yh/o3VAQqQshaZFQT/oUd5895Mr0xxHF/RgFRJtHVQakOy
	 SZSn2zLs1xcx8eqMxNvbvA3W2I7iPK+ruHY2Uv7Wu7ZWrS/8hAcGVmzuYXNlM/iXcj
	 fN7DIWzoZfVDJXTAsW8KXgC0ewWT0pf5YNkTuFxGoEQC5jSjAWKOSwfvgZsOvgTWIX
	 P+ZgulejxOKsg==
Message-ID: <sashiko-outbox-260197@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] mm/mglru: rotate memcgs as soon as aging is
 observed
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Stevens" <stevensd@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, linux-mm@kvack.org
Cc: "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>
In-Reply-To: <20261208-mglru-aging-fixes-v1-1-7005cc8d3f9f@google.com>
References: <20261208-mglru-aging-fixes-v1-0-7005cc8d3f9f@google.com>
 <20261208-mglru-aging-fixes-v1-1-7005cc8d3f9f@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:48:01 +0000
X-Stat-Signature: 3nc9ozrcgdmuog4h1gebreehe6eth9g5
X-Rspam-User:
X-Rspamd-Queue-Id: F37C92000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796878082-58549
X-HE-Meta: U2FsdGVkX18V1vSc3gQBw/f/RhBVuRUddlJMiR9aNpQ/9yTzYL7atj8mBTf994TWLaENA3qZ2ZlKqoat6k8lP94WZiu95cECJn7wYrW3Jl1EThS5T2m2Q/mMitCxrsD5CrDwb5U7ItX0sxw7dYPsSt5bciY36/ugNmoxfsU7ijJxZdDSIFqKOKVUaHZ8cr5TdRpe3lipt1kyWNjO5QkKKCR0hkZ2jriGKBZytoJuyzEskMgSJOV4bRu2I5yWkJtuDmlx4pSMVrohAZypYuyu6ldb6pocRA8beeR1VWQQLZ4VxlZwaUpZRhqjbsQhI0D6EM9DnPORCJoQJ5m3iz2SsW874DZtQEn0s0OglPYamaTiZ3yoP+gPSFdPhF0JMUqoiHMhWQMh/R0G2V1JEjdHs6caYJxFfqKjimskk88uHm+dLrOVXsfA4QlaxjD54kNV5PdJfhwlfbiBIKvxAi+Y8O8x6RHfxmlDsR4R1Gid5sP4MInzflyhn0z65y1C7FsTFjcHfOjigjHcoseDuHYxUc7q7NDXkm5yWygh1o1egGom7oqwBc8kwjAL/rbhRGt3Wu4iFPMU/bCr3l7F66uVnJjWEiumGY+UXDXxdK1Hsc3nsNgQpwlFA8chmpQLq8OLJuXlvH1CiFRr1VILGSsE/cLk0kzMBtJXfXj9i+sM/2b4gMnU37vX8QU40AS9H1F+0yIr0W6kmMhX/URpl0gS7bX+MdxE+SzZr62DELfrUlaIMrodn4+sEgDqYoYeBPL7mBto0SDxQO5zJpE0TSfOHErs+Kvj7qDURakO1s+5/pJng+uacu3xwRJcpqwVTnrGByz9IxcfAbQkpUfkeL2Mg7ZbYKonH12+Xsh3HlF7edUzhRW4dlpVFQtQKOpE8xuER2TtbxDPNpfWwN9410hAxrfazftsIgv7jhk0Nclg3VOGsuZSHGdUgqGuymsUs73jr0chYN+tum9k7RxU5Kf
 3patgt8i
 3O4v+bQc4p114mDBCKwIoCENoo9TTAaHEwWCgHZPz5Vh4W0D0XH+D6LV5Q+qyPcUeZIC0Yau116zNA2gfeHxdkgVyE+MrqdgC1Lqmmy+EdFZfH73KfPCp3qxeOlIO5UkENg7NMhkojtbBscHEpdTqPC02OVGIdgkoSO6ee7Ilq/ya8Qrc/onVZBd3SE7y2XAJmtm2wNIBSDBkz4imF2/3cs3bunYGuEcuUi1Bvylf7pLeyyEMg0Us3iWWNatPXDN/FrCI0UXA90ps19oZKgkMyOUr0YQ+KgEMYgGnQdcg4kfaNycnQ9LTg5xEzn4Ax4IkpRvzCFzMsTtLIjTej9rIDwY0MvHbRDJRoIxGqqPC9pwHnLPjQpMKwwCRPAR3tyJuUHFL0JEXVIoV0WMpkn5yS/e8omJGTvH+KsXhVqd1luhY5aOnnnXasC9ZMzyI9QiT7ohV2nbEgXYu+Rhn/ln4GR7RF9DbwsfCjoBAVp3QS0qx7qars3beBySZN2PxptMZlTYZI6SDl+i7PPy4tTuD+NNYCJ9gpHspuCbQveyzoIfsWxg2a63uDgwZot7OIpqD/wFMn6XEGs9sPnBd2iGGqAB3IEF/IBRa1xoRMcpbkj/pnVvmxdvR3eNbicFoFkECLNgGD1wFyzgHFeXT2PRyWMRI3kfmH3u6T1uCetB3vEY/XncPakAaGNvebtw7ei9BQtsvt7VL6mRwmWZaVM04EDuC/bf6W0c0A4jnXKASR7+14/IxL55KwfYtw6IFoPQ+f/xVjh2IoAXUiitbF+saPSAUOQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: stale memcg_lru_seq in shrink_many() drops rotations
  after wraparound
- [Medium] mm: lru_gen_rotate_memcg() takes memcg_lru.lock without
  lockless pre-checks
--

commit 55aaa902b39a3a430ade58ca8006bc53549225ae
Author: David Stevens <stevensd@google.com>

mm/mglru: rotate memcgs as soon as aging is observed

This commit makes all threads that observe aging in try_to_shrink_lruvec()
attempt to rotate the memcg to the young generation, and passes a
snapshotted memcg_lru.seq to lru_gen_rotate_memcg() so rotations from
stale memcg LRU generations are skipped.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 3db55735b8628..a2b267f0c4a4d 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4757,7 +4757,7 @@ static void lru_gen_del_memcg(struct lru_gen_memcg =
*memcg_lru,
>  	hlist_nulls_del_init_rcu(&lrugen->list);
>  }
> =20
> -static void lru_gen_rotate_memcg(struct lruvec *lruvec, int op)
> +static void lru_gen_rotate_memcg(struct lruvec *lruvec, int op, unsigned=
 long src_seq)
>  {
>  	int seg;
>  	int old, new;
> @@ -4767,6 +4767,9 @@ static void lru_gen_rotate_memcg(struct lruvec *lru=
vec, int op)
> =20
>  	spin_lock_irqsave(&pgdat->memcg_lru.lock, flags);
> =20
> +	if (src_seq !=3D pgdat->memcg_lru.seq)
> +		goto unlock;
> +
>  	VM_WARN_ON_ONCE(hlist_nulls_unhashed(&lruvec->lrugen.list));
> =20
>  	seg =3D 0;

[Severity: Medium]
Can lru_gen_rotate_memcg() avoid taking pgdat->memcg_lru.lock when a
rotation is already a no-op?

Now that try_to_shrink_lruvec() returns should_age even when
try_to_inc_max_seq() returns false, every concurrent reclaimer observing
aging calls lru_gen_rotate_memcg() repeatedly while aging is in progress
or after the memcg is already in the young generation.

Each call runs get_random_u32_below() and takes the per-node
IRQ-disabling pgdat->memcg_lru.lock only to jump to unlock, increasing
lock contention across reclaim and memcg online/release paths on the
node.

Locklessly checking src_seq !=3D READ_ONCE(pgdat->memcg_lru.seq) and, for
MEMCG_LRU_YOUNG, whether READ_ONCE(lruvec->lrugen.gen) is already
get_memcg_gen(src_seq + 1) with READ_ONCE(lruvec->lrugen.seg) =3D=3D 0 befo=
re
taking the lock would skip those redundant acquisitions.

[ ... ]

> @@ -5687,8 +5687,9 @@ static void shrink_many(struct pglist_data *pgdat, =
struct scan_control *sc)
>  	struct lru_gen_folio *lrugen;
>  	struct mem_cgroup *memcg;
>  	struct hlist_nulls_node *pos;
> +	unsigned long memcg_lru_seq =3D READ_ONCE(pgdat->memcg_lru.seq);
> =20
> -	gen =3D get_memcg_gen(READ_ONCE(pgdat->memcg_lru.seq));
> +	gen =3D get_memcg_gen(memcg_lru_seq);
>  	bin =3D first_bin =3D get_random_u32_below(MEMCG_NR_BINS);
>  restart:
>  	/* Yield between bins/retries that contain only skipped entries. */
> @@ -5701,7 +5702,7 @@ static void shrink_many(struct pglist_data *pgdat, =
struct scan_control *sc)
> =20
>  	hlist_nulls_for_each_entry_rcu(lrugen, pos, &pgdat->memcg_lru.fifo[gen]=
[bin], list) {
>  		if (op) {
> -			lru_gen_rotate_memcg(lruvec, op);
> +			lru_gen_rotate_memcg(lruvec, op, memcg_lru_seq);
>  			op =3D 0;
>  		}
> =20
> @@ -5741,7 +5742,7 @@ static void shrink_many(struct pglist_data *pgdat, =
struct scan_control *sc)
>  	rcu_read_unlock();
> =20
>  	if (op)
> -		lru_gen_rotate_memcg(lruvec, op);
> +		lru_gen_rotate_memcg(lruvec, op, memcg_lru_seq);
> =20
>  	mem_cgroup_put(memcg);

[Severity: Medium]
Can shrink_many() keep scanning newer generations with a stale
memcg_lru_seq and drop all of their rotations?

memcg_lru_seq is read once at entry and never re-checked across loop
iterations, restarts, or remaining bins.  While a reclaimer is in
shrink_one() or cond_resched_tasks_rcu_qs(), other reclaimers can advance
pgdat->memcg_lru.seq enough to wrap modulo MEMCG_NR_GENS (3):

CPU0                                    CPU1
shrink_many()
  memcg_lru_seq =3D S
  gen =3D S % 3
  shrink_one(...)
                                        ... advances pgdat->memcg_lru.seq
                                            to S + 2 (young gen =3D=3D S % =
3)
                                            or S + 3 (old gen =3D=3D S % 3)
  gen =3D=3D READ_ONCE(lrugen->gen)
  shrink_one(newer_lruvec, sc)
  lru_gen_rotate_memcg(..., S)
    S !=3D pgdat->memcg_lru.seq           <-- rotation dropped

Because fifo[gen][*] is repopulated with newer-generation memcgs whose
lrugen->gen matches gen, shrink_many() shrinks them and then silently
drops every resulting rotation in lru_gen_rotate_memcg(), degrading memcg
LRU fairness and wasting scans and lock acquisitions on remaining bins.

Returning from shrink_many() once
memcg_lru_seq !=3D READ_ONCE(pgdat->memcg_lru.seq) would avoid scanning
newer generations after generation memcg_lru_seq has already emptied.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-mglru-agin=
g-fixes-v1-0-7005cc8d3f9f@google.com?part=3D1

