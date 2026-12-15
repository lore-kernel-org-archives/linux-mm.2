Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6744606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 07:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFLuFA7h
Received: by kanga.kvack.org (Postfix)
	id C80B36B00EF; Tue, 15 Dec 2026 02:32:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C0B1E6B05B1; Tue, 15 Dec 2026 02:32:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD4706B05B2; Tue, 15 Dec 2026 02:32:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 348426B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:32:56 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id BBC3BA04C1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:32:54 +0000 (UTC)
X-FDA: 85545400668.28.C80BF9D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 1106310000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:32:52 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dFLuFA7h;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797319973;
	b=U3ZsPpPag0gIIYO9OsJXGJPCjKTM1bzR0UD43bQ8WGXmMegIV47ozE8ik4rre/Yt3GPoi2
	sLykTa7jA7PKNHUJf/jkp1/cOnCPs+fDilsfCTEBPhghvN3DCrQ+N+fnomGO3GdCTI/VQI
	KhiQeHkZFHeArD3gUGbpBv/R0SV5+Ro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797319973;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u8d8n9gzLVbCGa0BJ+nvrL/1/t9HPNhlHgVT5DLW8jQ=;
	b=XiVFQz/bP3OO2YCXSn4+74+LtciXaNCBf57ku853paDiVchFT8FHgUdQkzufnTfT9aXtQ+
	NybyOHNaE9Bs6lqM4Mgx9ZdB/xhOrUgh53XfbdYjMK+jl8xq6z+bJ1pLaNh5TREGmb7tvQ
	mjlLx3JftwUJJG8mQjqTRQxqCxWqbGM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dFLuFA7h;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D085343B01;
	Tue, 15 Dec 2026 07:32:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B66771F00936;
	Tue, 15 Dec 2026 07:32:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797319971;
	bh=u8d8n9gzLVbCGa0BJ+nvrL/1/t9HPNhlHgVT5DLW8jQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dFLuFA7hN+If+LgNiVCdp8mW2P89H25RJmkpCpiPVqT4zF0OeXQDTX37Rbxr8YWt/
	 YszJBIsjH/j6IAB682RZWcPZRZ8K3LkK/jq+e290DKyzd8RnENx833WCeAqfyoGAsr
	 jbYPELM9fUf1kM0KWkPZJz9bFspWzBf3P2T7gIQfqqmwnS08PQmuqENPE0/WiEFbSC
	 gn6GoSlFTks4/26JEqyr4NjEXxNKEsSYpTkgmplITRKlEJ9YNEq53XW1iMePC+LiVg
	 fhOh9ufVEvvMD5XXYp91rpTKap2W7283Gk8rXvxNW8KaN6edsCdXn5w7dMuT73J1WP
	 BZx2l2WLoIYGg==
Message-ID: <sashiko-outbox-270131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/mglru: reparent without aging the parent memcg
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmFycnkgU29uZyAoWGlhb21pKQ==?= <baohua@kernel.org>
Cc: akpm@linux-foundation.org, axelrasmussen@google.com, baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, david@kernel.org, hannes@cmpxchg.org, harry@kernel.org, kasong@tencent.com, kunwu.chan@gmail.com, liam@infradead.org, linux-mm@kvack.org, mason@kernel.org, mhocko@suse.com, mkoutny@suse.com, muchun.song@linux.dev, qi.zheng@linux.dev, ridong.chen@linux.dev, roman.gushchin@linux.dev, rppt@kernel.org, shakeel.butt@linux.dev, tj@kernel.org, vbabka@kernel.org, weixugc@google.com, yuanchu@google.com
In-Reply-To: <20261214073223.78788-1-baohua@kernel.org>
References: <sashiko-outbox-267925@kernel.org>
 <20261214073223.78788-1-baohua@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 07:32:50 +0000
X-Stat-Signature: m1u9orxpg7x4ajhaw3zpc3zpfuc4pdjy
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1106310000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797319972-535586
X-HE-Meta: U2FsdGVkX1/do99ZD3Q+oU56Fno62IvSNoZJKHK9cwqKIf+WAQyQq7NpiqN5UTA7tmzAHnVPqpEE8VgicTCmbj8m/Sol764RMrqLxpw1HgdFSuEzdHs9uuq2qL9V0EXsEMoj7INGcuBrc2ep3nppVgND83Y4AiLIMy/Sy5xBQfO/BQ8T5VcCoCV/07QTRIgnij1Kk0YuFVxVPCDeSKtlPsdFPTrK7Qy+qzaMKEH1ootU/TJPlMxC4yRrgsMTfMYCtNY0uEcGOoXqN99LOSMDTzibZQ2vmJiTOWo98dAQGGsD/jWs7Pc5ePMKOq/+HYzKe0qFqNppe2Nt1Pfry0BLFzr6JGoK8mHclCPoJsbFRT08RL11G8hotbjqHo+mSMGn12JoP5xTOSt6zTJjnHfDR5npyfYYlEbYLL0fvApD1chOCBqW214MTDDIKwSr7AOnlcnGFyMjMpJPKL72fCSbg8JtOZd7aBoX3+8Bz8s+sMmxu1dMjdlv3CNLBdnoV+O7ayTWlKZpbyPXWD8inedYzS1IdeXj2ImilnB7heaZLRNmKGdhZ5uzls/u330j8GByIrJvTKLsNv61JdNy4mn3GWL+1UsT2rBB5VVobLusNezFkBvMPo8WweBHFG/yuufEIcKmyls6+jpVuF0vCJKzs38VdAusMrWY1qLsq5Ej1us8JV8t5whemgnTL/ihW/+JNkTgANc5Bq7cV0mouP5VBZ5cq8xr5/+VTbFXVp3f2CvSy0e/dAZSlWsvvgd6rMSp8fzOJlfXw4yL7q9mEqeFWh/2lSnuJPWO77DhFyeVmqHAq/nc1OM0ulw2GKgiPhgEHhzKVpYsalYwnK4ICHAkO4u764VRWVTsgRz6BwAv8YzRRqUF8FEKBpUZN710U3WQ0/XvGEYUqURtuVhoGze/0qODPMTA4r2nLaAX1dbZAo4lQa5yIC9/fY4FisFk1mSXF5lveZXQmBxVIdJgNm+
 RYv/aykT
 bc4N3mqJdDJ9gwl2jFj/iWnup5gF7+/calBsN2CmSkcrHO8IcHcOTRZjLIaJmI0kzrM1SYQqYIlUEE9s93sAlmyC3b6FpimXxma5q6pGpSe3U7o0DblcNqHhvwc3Hn7q0UwMrdoO9pJ4rYQ0CGqsWZZiuFOYfZ0OC0l8/+4yORbUI0wRlQxdgZl7u3F1Mqi+DYJa/yNI1cZqlrnoTK0/9DJc4LR1+Ll9JwL2bH7Cf2ua3BMC+9ReI07lfYUvSfYTcBtSWpiWZ8rqQPXIdo7EavY9CutcsO9xGQRIRu5GGQndFAYkdCsTv0XXjwjufFh/e49VVUoPg4bAMowU9ol+j4UBbIcLGHfZsmrA7hysn7G+5koCX/j536ugVc3PcStU81N/3y1fovE8NpTkmdU3q+Uc4KsVom7GSwjwo+JH9EFo1O3tX3pM+n0/FW5T4CM+lQ3kcJk8TLL1U0cWBWi/3PtegwFlihSpb/2wbQyxvsjHwrYTr/y88qnjzCv79oEZKqunAwaZwGambDn3heYgyxI65nqtV9c5Bv5lS29pb1HnPo6VCy4Ien/95dDw2+5usVdGUvepqjyLMWzGCwytvjySJ7nU6fKTXq8yd4F2wLHSrMQfEi0Ut4U6Gl8LZOHjefxjIibvxFMqXesfw1o0PHxRxfI1+zpO4h0lspW7qMJN7VY1TkQW8lKdtsLAdCEtg3NLXxUjDCRi0fZQYn/trs03CgGPYKQc0qKK7+jlvIR3m+HS6Tg1OegTgV4ntmX9ZKtG5urGDp5fxVhZcCknUld8vU2dk3LdSKTD42ETYK/pbClwlXMM3lYCaWM3mq2feK9+Or4MCnWjKRcQ2LY/UNeVJZcVv0dfnzWwI4Ox0U6jzVq6LMSAdG73/83y4FpAasRxm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: drained aging in try_to_shrink_lruvec() leaves reparented
  folios stranded
- [Low] mm: commit message misstates swappiness and AGING_PRIORITY
  threshold
--

commit 3e66c99ac6700117537ca2cea37a9cab5e0090d7
Author: Barry Song (Xiaomi) <baohua@kernel.org>

mm/mglru: reparent without aging the parent memcg

This change allows drained aging in try_to_shrink_lruvec() at extreme
swappiness values once sc->priority reaches AGING_PRIORITY or lower.

> - At swappiness=3D0, a parent memcg with no file folios may receive file
>   folios through reparenting.
> - At swappiness=3D200, GFP_NOIO reclaim may still have a scan budget for
>   file folios, but drained aging remains disabled.
>
> Allow drained aging at extreme swappiness once reclaim priority drops
> below AGING_PRIORITY.

[Severity: Low]
Should this say swappiness=3D1 rather than swappiness=3D0, and "reaches
AGING_PRIORITY or below" rather than "drops below AGING_PRIORITY"?

At swappiness=3D0, evictable_min_seq() equals min_seq[LRU_GEN_FILE], so
should_run_aging() already runs whenever fewer than MAX_NR_GENS file
generations exist.  The case that misses aging is swappiness=3D1, where
min_seq[LRU_GEN_ANON] holds evictable_min_seq() back.

The diff also checks sc->priority <=3D AGING_PRIORITY rather than strictly
below AGING_PRIORITY, which matters because set_initial_priority() can
start reclaim directly at AGING_PRIORITY (DEF_PRIORITY / 2).

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index e504acfed3f68..5d8f661fae31d 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -5560,12 +5560,12 @@ static bool try_to_shrink_lruvec(struct lruvec *l=
ruvec, struct scan_control *sc)
>  	bool need_rotate =3D false, should_age =3D false, retried =3D false;
>  	int swappiness =3D get_swappiness(lruvec, sc);
>  	struct mem_cgroup *memcg =3D lruvec_memcg(lruvec);
> -	/*
> -	 * Avoid aging the lagging, unpreferred type at extreme swappiness;
> -	 * rely on imbalanced aging once priority reaches AGING_PRIORITY
> -	 */
> +	bool extreme_swappiness =3D swappiness <=3D MIN_SWAPPINESS + 1 ||
> +				  swappiness >=3D MAX_SWAPPINESS;
> +
> +	/* Defer drained aging at extreme swappiness until pressure increases */
>  	bool allow_drained_age =3D sc->priority < DEF_PRIORITY &&
> -		swappiness > MIN_SWAPPINESS + 1 && swappiness < MAX_SWAPPINESS;
> +		(!extreme_swappiness || sc->priority <=3D AGING_PRIORITY);

[Severity: Medium]
Can clean reparented folios beyond max_seq still stay stranded even with
allow_drained_age enabled?

Drained aging only runs when evict_folio_lists() sets *drained =3D true,
which requires evict_folios() to return scanned =3D=3D 0.

Consider swappiness=3D200 under GFP_NOIO reclaim with swap available:
get_swappiness() returns MAX_SWAPPINESS while can_reclaim_anon_pages() is
false.  Suppose anon is balanced, clean reparented file folios sit beyond
max_seq, and one dirty file folio sits in [min_seq[LRU_GEN_FILE], max_seq].

Each evict_folios() pass isolates that dirty folio and returns
scanned >=3D 1.  shrink_folio_list() skips writeback, and
move_folios_to_lru() -> lru_gen_add_folio() clamps its putback generation
to lrugen->max_seq, so *drained is never set down to sc->priority =3D=3D 0.

Meanwhile, lru_gen_imbalanced() maps MAX_SWAPPINESS to MAX_SWAPPINESS + 1
and ignores LRU_GEN_FILE, returning false because anon is balanced.  The
same stranding occurs at swappiness=3D1 for reparented anon folios when an
unreclaimable anon folio sits in [min_seq[LRU_GEN_ANON], max_seq].

Reclaim then repeatedly rescans the unreclaimable folio without aging in
the clean reparented folios, risking premature OOM or allocation failure
despite available clean cache.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214073223.7878=
8-1-baohua@kernel.org?part=3D1

