Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B25CC606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7M3YoTD
Received: by kanga.kvack.org (Postfix)
	id B61886B05E4; Thu, 10 Dec 2026 09:34:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B38C16B0790; Thu, 10 Dec 2026 09:34:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A4EA66B0794; Thu, 10 Dec 2026 09:34:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 811126B05E4
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:34:51 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 172C3A0779
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:34:51 +0000 (UTC)
X-FDA: 85528319982.26.8FE6BAA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 5D8811C001E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:34:49 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c7M3YoTD;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796913289;
	b=gmBXObWmxcZzsMTye7m9aOJ38gmhVN9CU5EsNMDEbgX1qHnuMvvGWZ2qeM4P7wXGbMuCNv
	qyIneW/8VDDlXpDqfuNr57r6908eJjY3cwtB47AtnO8vXzNHnY1nOwuDQHphrO1YCgkeX/
	plN6taPOJ7UN0mvDHTPSq4H2NUCEqtI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913289;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ayjW31zqTO8v0hKtZELY222Dw9/QQ7rK5nUDEZ3oWkY=;
	b=3nTxf+RSWzaDB4uhP7PCmNZg60olS7eGJWpLUBgW/6zrrAfMz6DYfJYo04OAUkLpRbxyVe
	jwyPoM7gGXYWjeKsFgMD3ZakNkBkOmNqdfvvjEU0Ds8YclguQS7w7sNLUYhRZ5OinWk4UK
	o9t7CpkHd/MXPO7Q1lnbgHp86qZmPUg=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c7M3YoTD;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9EFF662B43;
	Thu, 10 Dec 2026 14:34:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A75BA1F0092B;
	Thu, 10 Dec 2026 14:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913288;
	bh=ayjW31zqTO8v0hKtZELY222Dw9/QQ7rK5nUDEZ3oWkY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c7M3YoTDUAtwJEL9t1bVRmu2+mfIKEYs44wzKPbW0w68kIrSyb8V85jjdIaUu9tfo
	 1zMLzgNlkesF59gESw+tNqpenyrOEcz87Ga5tc2A4vs0tdrfmfOa8P2mC7E+iLrA2D
	 ETmDRrg4XeDGve3/C5xHGsei3VwiGk8kOfZ7dxbwYXh1PoPJIzp7zd66GS0kTWF0gO
	 adwUAAaUpcApAkqhlGN9EVa3+6y7x9D+PMbe62Mt04AOvN0eu6ETaiN898u4R4Q6sW
	 GHwS63y2d2xt4oXIXsjoBmOiNOp0/wcTh5Ezib+4Bm0qohfw4Sf2eUPcI+X1xRPt99
	 ttivsYPXWr6BA==
Message-ID: <sashiko-outbox-261306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] mm/mglru: decouple min_ttl OOM check from per-memcg
 size threshold
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xiang Liu" <liuxiang.277@bytedance.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Bo Zhang" <zhangbo56@xiaomi.com>
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Yu
 Zhao" <yuzhao@google.com>, linux-mm@kvack.org
In-Reply-To: <20261209143133.4163015-3-liuxiang.277@bytedance.com>
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
 <20261209143133.4163015-3-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:34:47 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5D8811C001E
X-Stat-Signature: rht4bcgj5ykxp3aggz1ro5nz116t15uw
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796913289-29402
X-HE-Meta: U2FsdGVkX1/7ZG6d5uHG3MQEuDeUG7T07BGZ8rwEh27bE4zcvKwFJI1I8IaE49s+R/aGBdam9j8ZaM6ET/LI/lQu+Q+GYCCQIEuV04E6CQglD5sCm+KzFEvhjP7wud08EvDrLyMUjTlZFpGQmpBMX3EIH6RV9y/ixZqOXML78VLzxBkZiqEXJzMaCVhiLe/dQU6DmCBZYd88pCWolZ2oXX4BGmeZrCI4qHelH2QXP8F5x90K4szUScDKn3JfKPgtkGhpunk7VlqhrYIsbvO2wBlhfrglGTbd2nXtePSZjdor/TtyMfKpRffCI6e003+SqlOEh7y2x65BN5JEMEoApFo1QDwcBvduXnXKb1kBgk+VlazL6g0qVPOBDN+gz6P2abjrOCrpP/s+T4XmagkDpzuWBRrJ8RWJPgkke8ESfx4OXzREm3P6F2mqzC0OFSGjDmQ/MUJV3lndfF9qPJLRAGQ4tp4npzehgjI9gROip5NveuzTzLpLBIps70s1BBG7zLQuuu+DaqsBFBoOceKAROOYONJFb2iqLfj2uL/P/8EBNJxsxdS/39uL/kyNnNe+YESakKld6jVC6OWLpVUnp6HQJg1hIS+ZSTr2n2AsUE5nKtxGAhHcO/pz81DQ1sVc+hYG15dTISGmTDKV4sJq7j+d3ZiMCrZ9dUBZZVcSAbUnfbIDZCo+mfDKSH2M50beXi/8E52JShgQR5pkHvPInyYmyuEmHjHJmUZiaXgmp4/FE3bDedYx8SRoEhUkeK2bBqfSUx+sa7Kv/5gr4vEqyQmwEonc99nnYKtWiikB+pRpPvdpeUgjsoSZt5gjJdMTgM/reMrQGntEcTo3NN3BOz866nB57piN0I+CJrAw4hMZFLveWc6JAl7gWRKvx/xM8hvUsrfxIFcybDcoIIgX824NyEl5TkhhuZKoVGe3fzUOrDKB9ND9wpAZ4R20X/OQhyWa7goQlkEMAzEQGHW
 T9KfZPqL
 uHjxFZtTSoatCvCaAz+OSB7WF+6ln5Ua1ZaCDeaULkYFCGoFTRsHTao5/M3TX99Gk6blY+a+Wtcp67w8XNW/7iKIsRlmLyMdinbKt2fkZucNOCRPsrtdtMweOk2aiAsFFQ7dctkA+pUOudgscI0qbHAVdLCJUOcsAMro8E20xFnuYf6kZXnrs7O6fEeuWeK/3ofsu0uXDtfDPgyoDX72JPCmcOA6m/tWuS1e8E5jqa5xwZIYWrilAuoZ8lBPBVaO6Orq2nj/OzV+sbxHNpjNf63St9/MMGSlOIfwGzOjQ56K5v8ytfLl8ir0Hk3s5JF87/mzim8PfUMqo9nEdYUsxFRkJS6/7wWOKm1iWiDSZH3VKhKsh0/pqWUy9MNnAPZYTMLy5WWm7xTb8IURzEsdykXlq2jfeoS3S4L8LkOvT+iaBiI4ibUBhof6lG7+vZ9FuKoW+FrhYVzJF6IaDW8nPmeNQfOPMXQHwa7xIpWuoMhR0yWPH5+7ZjRBeAoTirWbMAA2AfXrIa8CLaoAlhmfMP3RAMtYYFFqL3EHEETQyqngAfjYGL4SCNiQbPVyfHwimAdpJAciEudUAEfKW07jNiNTddQTx8JlzIamKMuwVVzYIs74m9H5GpqOx6iNyKH/Cbkdc+h6f6mpMn9abR+l6mcyiQEbpEYOWrM8lZ2Q7wuY0cu6NFUJL4nBVd9835q6jygIwXGwd5vJfU+OLj1/+SE94bj+qh3nyz3C9wHBqxJbHR9S191/68T+Z+S+WiVxYkx/RT0J7zftjRcvqFr5SkLJ1/iusLvT+k6qIkRJkEtvv5fHqukmH9W+kEn8NavjdWRaigc8oJHGplMpKqFMayhIS2Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm/mglru: small expired memcgs defeat min_ttl while kswapd
  evicts young sets
- [Medium] mm/mglru: 1-page expired memcgs permanently suppress min_ttl
  OOM
--

commit 93547413185daff74cd346cdb51e5d99d8f110e9
Author: Xiang Liu <liuxiang.277@bytedance.com>

mm/mglru: decouple min_ttl OOM check from per-memcg size threshold

This commit replaces lruvec_is_reclaimable() with lruvec_reclaimable_size()
so lru_gen_age_node() sums evictable pages across all expired, unprotected
memcgs and compares the node-wide total against MIN_LRU_BATCH instead of
requiring each memcg to pass lruvec_is_sizable().

Link: https://lore.kernel.org/linux-mm/20261203160122.1562883-1-liuxiang.27=
7@bytedance.com/

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index fc8153cadeec1..35fc2d5e05938 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4524,26 +4524,28 @@ static bool lruvec_is_sizable(struct lruvec *lruv=
ec, struct scan_control *sc,
>  	return total >> sc->priority;
>  }
> =20
> -static bool lruvec_is_reclaimable(struct lruvec *lruvec, struct scan_con=
trol *sc,
> -				  unsigned long min_ttl)
> +static unsigned long lruvec_reclaimable_size(struct lruvec *lruvec,
> +					     struct scan_control *sc,
> +					     unsigned long min_ttl)
>  {
>  	int gen;
>  	unsigned long birth;
> +	unsigned long sizes[ANON_AND_FILE];
>  	int swappiness =3D get_swappiness(lruvec, sc);
>  	struct mem_cgroup *memcg =3D lruvec_memcg(lruvec);
>  	DEFINE_MIN_SEQ(lruvec);
> =20
>  	if (mem_cgroup_below_min(NULL, memcg))
> -		return false;
> -
> -	/* counting all zones to avoid premature OOM */
> -	if (!lruvec_is_sizable(lruvec, sc, MAX_NR_ZONES))
> -		return false;
> +		return 0;
> =20
>  	gen =3D lru_gen_from_seq(evictable_min_seq(min_seq, swappiness));
>  	birth =3D READ_ONCE(lruvec->lrugen.timestamps[gen]);
> +	if (!time_is_before_jiffies(birth + min_ttl))
> +		return 0;
> =20
> -	return time_is_before_jiffies(birth + min_ttl);
> +	/* counting all zones to avoid premature OOM */
> +	lruvec_evictable_size(lruvec, sc, swappiness, sizes, MAX_NR_ZONES);
> +	return sizes[LRU_GEN_ANON] + sizes[LRU_GEN_FILE];
>  }

[Severity: Medium]
Can 1-page expired memcgs permanently suppress the min_ttl OOM check even
though kswapd can never scan them?

balance_pgdat() only loops while sc.priority >=3D 1, and in
lru_gen_prepare_scan() a 1-page memcg has total >>=3D sc->priority evaluate
to 0 at every kswapd priority.  try_to_shrink_lruvec() then skips its loop
without evicting the page or aging the lruvec.

Draining small order-0 memcgs at sc.priority =3D=3D 1 leaves 1 residual page
each because scan_folios() stops after 1 folio.  Once MIN_LRU_BATCH
expired memcgs hold 1 page each, reclaimable reaches MIN_LRU_BATCH and
suppresses out_of_memory() indefinitely while kswapd scans zero pages.

[ ... ]

> @@ -4572,16 +4574,16 @@ static void lru_gen_age_node(struct pglist_data *=
pgdat, struct scan_control *sc)
> =20
>  		mem_cgroup_calculate_protection(NULL, memcg);
> =20
> -		if (!reclaimable)
> -			reclaimable =3D lruvec_is_reclaimable(lruvec, sc, min_ttl);
> +		if (min_ttl && reclaimable < MIN_LRU_BATCH)
> +			reclaimable +=3D lruvec_reclaimable_size(lruvec, sc, min_ttl);
>  	} while ((memcg =3D mem_cgroup_iter(NULL, memcg, NULL)));
> =20
>  	/*
>  	 * The main goal is to OOM kill if every generation from all memcgs is
>  	 * younger than min_ttl. However, another possibility is all memcgs are
> -	 * either too small or below min.
> +	 * either below min or too small in total.
>  	 */
> -	if (!reclaimable && mutex_trylock(&oom_lock)) {
> +	if (min_ttl && reclaimable < MIN_LRU_BATCH && mutex_trylock(&oom_lock))=
 {

[Severity: High]
Does decoupling the OOM check from sc->priority allow small expired memcgs
to defeat min_ttl while kswapd keeps evicting a young working set?

If idle memcgs together hold at least MIN_LRU_BATCH expired pages in
per-memcg chunks smaller than 1UL << sc->priority (with initial priority
clamped to [DEF_PRIORITY / 2, DEF_PRIORITY] by set_initial_priority()),
lru_gen_age_node() suppresses OOM.

In shrink_one() -> try_to_shrink_lruvec(), lru_gen_prepare_scan() still
shifts each memcg's size by sc->priority, giving those small expired
memcgs a zero scan budget so they are neither evicted nor aged.  Instead,
shrink_one() evicts pages from a large active young memcg.

Reclaiming from the young memcg satisfies kswapd_shrink_node() and
restores watermarks, so balance_pgdat() exits without lowering
sc.priority.  On the next refault, the same untouched expired memcgs
suppress OOM again, causing perpetual thrashing of the young working set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143133.4163=
015-1-liuxiang.277@bytedance.com?part=3D2

