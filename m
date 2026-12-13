Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65A69606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 00:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BE9muQoI
Received: by kanga.kvack.org (Postfix)
	id 4EDE56B05B1; Sat, 12 Dec 2026 19:56:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49ED16B05B2; Sat, 12 Dec 2026 19:56:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 38E346B05B3; Sat, 12 Dec 2026 19:56:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 045056B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:56:15 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 80696C0D6E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:56:15 +0000 (UTC)
X-FDA: 85537143510.08.4B2874B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id CABD420004
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:56:13 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BE9muQoI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797123374;
	b=Vvrq0zaeK8s+UAuX1l6/QceaYgJDoWgCWd7hMIsjdzLQstpDhscejs0gCGcsc5+jfYGQB4
	Pc/NXHdALcI/N49KKkaFP50C80vJpbU6rh0ZRIyfoFBVIYGwtDm/A7HK6XnDua9OBtJCdP
	FqTOlkOy5QzqrvnZ9xstuQbyHFQP758=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797123374;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dvMZ+Wj6oIYH9nidakwIIjwKyAFSjMAOkNkdx73e6es=;
	b=If01eT5oWZoNimbZ3aLwhObdWCa5Eon8dSQIeEKVbVesSVsxXMkd/OuBQMJrop8P1+zN09
	ZdBArg7FInQ7WRjNVIsHzo+jwDAxFVwnpmwwM7qVGaT8DwAYX8FAIMXRavk6/mbQfLkhmU
	rb1/8he3YTNAe+TUXEVdf/w82Gum3QI=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BE9muQoI;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE19042443;
	Sun, 13 Dec 2026 00:56:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B283D1F00936;
	Sun, 13 Dec 2026 00:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797123372;
	bh=dvMZ+Wj6oIYH9nidakwIIjwKyAFSjMAOkNkdx73e6es=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BE9muQoI3rgPiR92vj4/gmKNHo//b+L9MvujNk6cACiCVuE4xStYbr6hsdeyxo01T
	 skCLGjKvhyufkyc09rTISt23jCSX60nd545Bs5NfeobURlqmbqiFmeqjZKCCQ0DmmV
	 M2++S4PGDzJXtq8snbTa6u+MNdrEmsnbP5s9wAmrnXRQrYXbD0j3GVtYiyXVZgHTnV
	 pEl1vIqg5zO1essOLFxZ149Lz1o0d+qq7nJlCpWcwAyDNoN1EEnqdQgd7Dr7UUEO13
	 yiQ5vrwS4HUxRebZDYIf795AJ8srkgkfpXhBLx30eR/ON+qZEd0p/fLQSkEgc3Hy1+
	 V2pvw4ZogPWLQ==
Message-ID: <sashiko-outbox-266146@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/mglru: reparent without aging the parent memcg
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmFycnkgU29uZyAoWGlhb21pKQ==?= <baohua@kernel.org>, akpm@linux-foundation.org, kasong@tencent.com, david@kernel.org, hannes@cmpxchg.org, roman.gushchin@linux.dev
Cc: mason@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, muchun.song@linux.dev, harry@kernel.org, linux-mm@kvack.org, tj@kernel.org, mkoutny@suse.com
In-Reply-To: <20261213002133.71858-1-baohua@kernel.org>
References: <20261213002133.71858-1-baohua@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 00:56:11 +0000
X-Stat-Signature: iuqpwyftf64ykfs7qhs9p9m8ie9e66gf
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: CABD420004
X-Rspamd-Server: rspam07
X-HE-Tag: 1797123373-203816
X-HE-Meta: U2FsdGVkX1/9ykdjyIDus5MukcGOZG5xNMGdJIVTJsYEK9K4UxDY9+40xgrmBpFoN0UssY8Fv5OHEsv40j1atNgYy/9Ymft/I3gXVLESTM6RXK1muz0J5f4XI47R0my6DWjCjHBAiIBaDNDhgETVCtiprL73HuyPMEn7Jg+RMSyGGUaC6pp+gPOn1xudEVH7hoBxKzWVMpZd6dYObmKdUXOyAZpsYqBdaOPDhuDhiKHqP8Ztov4j56nQb0pAEVaHBDbvZfDexnAB2HqPJkkhlyPif4jZH0vISrZafd0o5L9DOxY6ddwnWi0la4G+0TxDnDWi9IUx+cWD6K9ewac1BcWwBbqEDQE8mWEQYFQ+xooh2KWEESH5eIGHO9j1Nc58ijy2XUKkS5Q2iJ3tP1J06EHDOwPvPPN+R0DcVbGH0in3KCe23venspG8dfyLFISpwaa/MDl/o1GHIk/lL/Q2T+DaPrx7/mr4kg23pEgAAIIv20WBUPxxDvoWlSsbfdUi8d2F5vZWQL53rUwuSI6oIbFRszCK9FmnjLBRKp5sEbmzujbd2IDvuqxuNDRFso+3SjWMqihzD1zAuM5yt8+IUGnJA4byLhu4mBmcMb6FzuIjOgLnBPtVEOUxe9nFY6di7HGeR5LpG6E4ozmydJc9XUYTPQ5fS6SQWU/e067eyIBxH6CzFlIt12j2kPQ+gtKwFms/zvRJowfyKrbsFd5/67Jydz9C40NXLviaI2cvFoqWS8kBkVjv84FirR6IyGgC1zbKx5p9IslUAseeHzt0UHdIiTYimmWcKe1JhxPbYn6zqppGFbAfd8gh5cwPp7++qjapEEqrmGCTgKVkgnX8piTlmQcyGvzYIp0rqRBf4hYd13gQxy3zO4IvChUqm1FAcQy6dDzAOwkaqSrvg5t2Zb4RtHTC3aq8QiNOwltr/ydxvKgnqlSCzhJcwjAdWghhInPpMp91nge40pe0PkU
 7k6gkW8M
 y5+X2kd2KVTqw8hzIus9qy6haGIJbeNKmtKAWtS8annOKb9kFEzjPjeZueQ1AXlPz5wZv/XPEeNFlcIm+TG2Cgub6TY+3Gt+q1e3kxRlOXB87aW3Fj956SwknHA9xhI8DZEj/mWYgPZdQP4potC+mcLiieOzVYQemEd4VGiU3pss4YcpIF3cV77nAtmJoviWmjXYXb0XiRs8G0cCBdmMZDFcEvpTzixtE9YuTCDS29lWshneuSfMJiMNQ3ChGMdrRKGOSi/wED0xd2svI1NwcPUyFjDz69EI9kXJ0TQ1MHN7/h8uSFH6iE6HgZ0XQDfVR2tPSagEQCjPVQOMjX9WSoP39cAjxhRWY361lByFgMbhKWAEWtpsQIRmh0SSOdzgLQCv1fm8PtlBha1afLjU+y3vD0CPV+NOcO6tK5h1UGiN8ZM3EG3BnvFpQP8mvv0dPUQh9ZsJjxs8X9ZiCRTx9Usgwo7yYlyISCXX0OpOXMdcSaRLI3FskiaLEocO9ZqTLcUpaxDTFYW6jdhT2yNqzleNWeb8QifsfN5AiEagbXW7A3R7yLDfgViCRKjUF4hdVsdgkDXyoaXvEj4BsdYUbmHcJ9I3i+lYSdaZIDurwaUrH3KLUnxMKeIcLgwxM4PASyrppKG9c9vIn+ajnRFDi6T/JlgY8hDFmRYIP9iqcBRdU2WdCiHjo/yQ8kZsbafn0FTVGEYGaeBXdoUUZHuvX4oReYvGPhO5IsmTodX6gBKVY8WoFG5s2AMNZVvWpbi3X2+jy1e/xeCo3p7CSNN0WCe9KWLWViNPFbwOzXPDJG2xMt38MS5jqJqsG1A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mm/mglru: reparented folios stall reclaim under swappiness 1 or
  200
- [Medium] mm/mglru: inc_max_seq() resets reparented gen timestamps,
  risking OOM
- [Low] mm: stale MAX_NR_GENS parent comment above
  __lru_gen_reparent_memcg()
- [Low] mm: lru_gen_seq_show() hides reparented folios outside [min_seq,
  max_seq]
--

commit f9588881e71228b0df8c94ddec850a75b8979fe6
Author: Chris Mason <mason@kernel.org>

mm/mglru: reparent without aging the parent memcg

This patch removes max_lru_gen_memcg(), recheck_lru_gen_max_memcg(), and
the retry loop in memcg_reparent_objcgs() so child folios are spliced into
the parent without first aging the parent to MAX_NR_GENS generations.

> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index bb6d5e27d0e6d..f077e59a339fb 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -297,18 +297,9 @@ static void memcg_reparent_objcgs(struct mem_cgroup =
*memcg)
>  	int nid;
> =20
>  	for_each_node(nid) {
> -retry:
> -		if (lru_gen_enabled())
> -			max_lru_gen_memcg(parent, nid);
> -
>  		reparent_locks(memcg, parent, nid);
> =20
>  		if (lru_gen_enabled()) {
> -			if (!recheck_lru_gen_max_memcg(parent, nid)) {
> -				reparent_unlocks(memcg, parent, nid);
> -				cond_resched();
> -				goto retry;
> -			}
>  			lru_gen_reparent_memcg(memcg, parent, nid);
>  		} else {
>  			lru_reparent_memcg(memcg, parent, nid);

[Severity: High]
Can skipping parent aging stall reclaim or cause premature OOM when
swappiness is 1 or 200?

Under swappiness 1, steady file reclaim leaves the parent with 4 anon
generations and 3 file generations (min_seq[ANON] =3D max_seq - 3,
min_seq[FILE] =3D max_seq - 2).  Reparenting a child then splices file
folios into the max_seq + 1 slot, outside [min_seq[FILE], max_seq].

In try_to_shrink_lruvec(), allow_drained_age is false for swappiness 1
and 200.  Once the in-range file generations drain, should_run_aging()
sees evictable_min_seq() pinned at max_seq - 3 by anon and calls
lru_gen_imbalanced(), which only checks [min_seq[type], max_seq].

Because youngest and old are both 0, max_seq never advances.  Reclaim
stalls down to AGING_PRIORITY while running shrink_slab() and then swaps
anon pages despite clean reparented file cache.

Under GFP_NOIO with low swapcache, can_reclaim_anon_pages() is false so
the lagging anon generation is never drained even at priority 0, risking
reclaim failure or premature OOM.  Swappiness 200 hits the symmetric
problem for anon folios.

[Severity: Medium]
When min_ttl_ms is enabled, can deferring parent aging reset the
timestamp of old reparented folios and trigger premature OOM?

Previously, max_lru_gen_memcg() stamped lrugen->timestamps[next] at
cgroup offline time.  Without it, reparented folios sit in the
max_seq + 1 slot until later reclaim calls inc_max_seq(), which
unconditionally overwrites timestamps[next] with current jiffies.

Once kswapd advances min_seq to that generation, lruvec_is_reclaimable()
reads the freshly reset timestamp and treats old reparented cache as
younger than min_ttl.  If no other memcg on the node passes the min_ttl
check, lru_gen_age_node() calls out_of_memory() despite old clean
reparented cache being available.

[Severity: Low]
Does lru_gen_seq_show() now hide or mislabel reparented folios that land
outside [min_seq, max_seq]?

For /sys/kernel/debug/lru_gen, lru_gen_seq_show() only iterates from
evictable_min_seq() to max_seq, omitting reparented pages in other slots
until aging catches up.  For /sys/kernel/debug/lru_gen_full, those live
generations have seq < min_seq[type] and are marked with the 'x' suffix.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index e504acfed3f68..490d11418098b 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4852,68 +4852,6 @@ void lru_gen_release_memcg(struct mem_cgroup *memc=
g)
>  	}
>  }
> =20
[ ... ]
> -void max_lru_gen_memcg(struct mem_cgroup *memcg, int nid)
> -{
> -	struct lruvec *lruvec =3D mem_cgroup_lruvec(memcg, NODE_DATA(nid));
> -	int type;
> -
> -	for (type =3D 0; type < ANON_AND_FILE; type++) {
> -		while (get_nr_gens(lruvec, type) < MAX_NR_GENS) {
> -			try_to_inc_max_seq_nowalk(memcg, lruvec);
> -			cond_resched();
> -		}
> -	}
> -}
> -
>  /*
>   * Compared to traditional LRU, MGLRU faces the following challenges:
>   *

[Severity: Low]
The comment above __lru_gen_reparent_memcg() still says "The parent has
MAX_NR_GENS gens here, so every index is valid in it."  Should it be
updated now that the parent is no longer forced to MAX_NR_GENS?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213002133.7185=
8-1-baohua@kernel.org?part=3D1

