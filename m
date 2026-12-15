Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B628C606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLDZ/hGt
Received: by kanga.kvack.org (Postfix)
	id C79D66B05BC; Tue, 15 Dec 2026 14:22:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C51486B05BD; Tue, 15 Dec 2026 14:22:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B8E626B05BE; Tue, 15 Dec 2026 14:22:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 960026B05BC
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:22:43 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 297BF1207BF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:22:43 +0000 (UTC)
X-FDA: 85547189406.26.C04CEC8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 6937640012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:22:41 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="TLDZ/hGt";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797362561;
	b=B/0aK28tL+cNkfopNTnFPDvp/DAe/PPVEZtHO7jefWpm65+guuHzC8sEqNqX6MHXbUJqzM
	3GcQRgZO/ufD/AIu6BRd9fCfIw3A1B+Ho7rn9tv3NYuxzOqOIjRIXBuxJTVI0ZdNeD5Ha8
	WL0hkBMNgsRwB1Px+eswyNSvby/8FxA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797362561;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=voyETV8XAsYoh2RWuvJZRbWPex1UMn5o84seu8RZ+a0=;
	b=OxEFN+H2YeC15OMn+rn4e+MZMt0IMoPqvA17yk5LlTX80jhuM+e2y86Mvqsi/Y04HAu4gi
	wr0VpNmVTylT2D3XYxSSzFJYM71J2mIoo3CAmsmEupq9rYXuMic861yy1kMerHKayL98ek
	tvbzbwr9/1ek/kPDx/2JU3EiTrkIk+0=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="TLDZ/hGt";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6BCE661342;
	Tue, 15 Dec 2026 19:22:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 625CC1F00936;
	Tue, 15 Dec 2026 19:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362560;
	bh=voyETV8XAsYoh2RWuvJZRbWPex1UMn5o84seu8RZ+a0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TLDZ/hGtEYC0I97DLeH5fLW2GmkXgx0+B4gOCQULLI5enfDVGhNVPia/QO+9TAX5h
	 2xFM/RZlAK2EHp6lyTrss6srAQP0zAbMsugqMzPgjLu5+9waSgzu4PWoZ0ngnUyvW0
	 Pps5mBiXt+kOEn1bArvkTvd+4OR5AKzfPqqbZ8vFSVxRnnoYXrsFGeEi/IPq5XX/+V
	 V0FaXABDEpWPdPUYiNLEyCnr1jx8s2YqohmRblJQsqyDZlpgfbwNx6sb5ur6GMtUZP
	 KKEW8FgjyN0cj9xqWgtr6Le//ru9rILx5aEMs5mWju4l8vbYJDFV/qQXWfzoDcfZja
	 MuaLtnbIj60ZA==
Message-ID: <sashiko-outbox-271323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] mm/mglru: drop set_initial_priority() from
 lru_gen_age_node()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xiang Liu" <liuxiang.277@bytedance.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, "Bo Zhang" <zhangbo56@xiaomi.com>
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei
 Xu" <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Yu
 Zhao" <yuzhao@google.com>, "wang lian" <lianux.mm@gmail.com>, linux-mm@kvack.org
In-Reply-To: <20261215131554.799168-3-liuxiang.277@bytedance.com>
References: <20261215131554.799168-1-liuxiang.277@bytedance.com>
 <20261215131554.799168-3-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:22:38 +0000
X-Stat-Signature: j9wh3yuuxhgpfsjhbij8jksdck9rs966
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6937640012
X-HE-Tag: 1797362561-327606
X-HE-Meta: U2FsdGVkX18XLNkqGDgdFB5EpB4Kz5OrlB4tl37uBq3gfKXDV/5g/S+LZZxtYYc85MfwPHWWai7EKzj9bB0vTQKtLootUIOwoM5hEndayeF9xwoZ//DuZ3dfkHIRMLgmcahqVvJodWS+SrrzHSLoIKv9RNeFV4eDMNY3zEDAee4bSl/Fu2cvRhnQ+FXDGXjkKongwk0Ox6nZiQdUFac6+ljCtKe6Ru6NGMkh2qG2n1wQScqOTIZoozawxS/O7YrFjVeA5noGQjue4A4rsswJuGYFrc8bGxqbiWydBZ/GWU6T+/mhnGy4kQtFzfzTR87CM9V2U/w2+VQ/xAHQ4fSzsvoPVSq75DwGTkQ7Zr1q/qKe9U+3DYHFdmtFG1QtrXUWgGXmbT31xNw2I67A8myOfiMKXw+coxIsGONWvRQuUFZuxa63b7BAqWvtUaTOTz0SqlpIMYL0KJvo1bpJw0ILTgc8w7D/DdTRB8uQpgW7i/GtNy7JC5G+8/g5FSaDprzVuj67W7B0joC6qyvYxxx5+BWf5Fp070MYiHCt4D/cQaEN6yPeUSwsKk3bBocSQEUUmT48aPcR1VJzUUNJm1pc3rIeSGankp9TQSYYS6/hKNED7LZ5OK1NQKQa13RmUQVXLN01zdxjh42xfzzOLsnlpVtYBipJCNCZaO68l4/vuvSoLL2TGLgQQdCehI9NSXT8mUimd140edZdLBpKobbHkucAQAukwHzPt0DOdgpY96BKnIsCR+h4CnVeWRBcrfG5v36nNJ7ApQp4n3Uc95+4DsDBnXQ1R0od/qZgFj3MSdP0YVJGcK7KXSlTXY3yKXnzETOfngpuaLwH1vYvfVOy9LOc1u0pzNbLLsKdkt8bWG5zRVWBK0f+mFgTkBUXTngSriSbfCKRP97ww+1YME9gscmlJLAPluBMroF6gEVIyplE6dgTxEbOea6V1zBGKbA07zM3mcd/09ozIiVUiSj
 wC1OzWzj
 qhmPpgRclIYeYJ7nhgvyfL8HVO7genKTbFznbXNb77o7OcUCLsrcF3VFfNvus6vO+HGSksO5AI9aJnTYBPrfRVIvPGa3MpJuGHUdF5+Mbw5z33VCS+pzlHY3fa618ro8wveYWsTkfnjr7Oh5j9Gd7iapBnXS4H50g1KFPe1s9LS+ZQuqRckuEQ1EK3hVtrirxBZcvi8osfO7MXpGIzqaYRHn5Cbysi1dSR6NjWQuqua46eEeXTlqzpFHoMUNpO2RAZeoSmE/i+yINl07n7g8Im2kLnfZvWPj1CHOKajfqypPXqHa0y2Txh8IQy0UAQcvrE8mNHpo36PjjpWijuVDB0DKuo0eGRn57BYMJP5s2bmYmzsOfVTmkpPBP21mU91eomeje6+c5w5uhlLnKKa8hp0iE7Munaj2yuvU4BZSUE7a3Y1/GLUiYFPvKwQYCmT22rsmjX76VOFtS2qrvGilONy/k5SWIwM9On5od0tnc8r6wOtOeWucauuCTYiZhxcHmEWV95ggXMiQsqEr8F5KenKCeH7ZfHTX0fww0K2a4TFmhSg96hJ7w7xEyGNMWtECmeELpDB5p7090hx+IiHFu8KSH1dAU8nPTadKOkpOx5alDv2N3KVQkX3nomCts76ZIdgN9Uc7dlOygTPEPq5Q2lQ25DvaiCZ0d9GRC1QE2jFerw19Sy8cTkKFGKNzQBrdWKOx2QgCCkquStGu4b56WP4EA3FK/qUxrB7quuvr8jTTxc8J8WNrsRXDQmPTNo/3EDgNmsH4ogtstekiemNJi+yqM+in74awj5FWa5iqbm/Z+cUOs5s6Xj7h0vRiUDa1f6wHu9V8uTtC/YMdUG210J2W/HeJANUSOCKXX7HanknCf8jQXB1aeZatU1r1BOiimy1uSZl2GFBXFRjU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/mglru: premature OOM regression before priority cap in
  lru_gen_age_node()
- [Low] mm/mglru: inaccurate commit message and misleading Fixes tag
--

commit 0497f29c034677a0a2ef79d3a74f07dc58717096
Author: Xiang Liu <liuxiang.277@bytedance.com>

> mm/mglru: drop set_initial_priority() from lru_gen_age_node()
>
> Commit 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
> added set_initial_priority(pgdat, sc) to lru_gen_age_node() to lower
> sc->priority on the first pass and avoid premature OOM when min_ttl_ms
> is enabled.
>
> However, balance_pgdat() calls kswapd_age_node() before
> kswapd_shrink_node(), which is the only place that initializes
> sc->nr_to_reclaim.  On the first pass, sc->nr_to_reclaim is still 0
> (< MIN_LRU_BATCH), so set_initial_priority() in lru_gen_age_node()
> always returns early as a no-op.  On subsequent passes,
> lru_gen_shrink_node() already calls set_initial_priority() before
> shrinking.
>
> Furthermore, the next patch caps the priority used by
> lruvec_is_reclaimable() at DEF_PRIORITY / 2, which is also the lower
> bound of set_initial_priority()'s [DEF_PRIORITY / 2, DEF_PRIORITY]
> clamping range, making set_initial_priority() in lru_gen_age_node()
> completely redundant.
>
> Remove the ineffective set_initial_priority() call from
> lru_gen_age_node().
>
> Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
> Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>

[Severity: Low]
Is the Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection
calculation") tag accurate on this patch?

This deletion does not fix the pass-1 premature out-of-memory bug, and as
noted below, set_initial_priority() in lru_gen_age_node() is not always a
no-op on later passes.

Tagging this removal alone invites stable backports to pick it without
commit "mm/mglru: cap priority in lruvec_is_reclaimable()", regressing
30d77b7eef01 ("mm/mglru: fix ineffective protection calculation").  Moving
this after that commit without a Fixes tag, or folding them, would avoid it.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index fc8153cadeec1..79cd1f5ab7236 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4564,8 +4564,6 @@ static void lru_gen_age_node(struct pglist_data *pg=
dat, struct scan_control *sc)
>  	if (!sc->may_writepage || !sc->may_unmap)
>  		return;
> =20
> -	set_initial_priority(pgdat, sc);
> -
>  	memcg =3D mem_cgroup_iter(NULL, NULL, NULL);
>  	do {
>  		struct lruvec *lruvec =3D mem_cgroup_lruvec(memcg, pgdat);

[Severity: Medium]
Can removing set_initial_priority() here cause premature out_of_memory()
kills before the priority cap is added?

After pass 1 in balance_pgdat(), kswapd_shrink_node() leaves
sc->nr_to_reclaim >=3D MIN_LRU_BATCH.  If it reclaims pages while sc->prior=
ity
stays at DEF_PRIORITY, raise_priority is cleared and pass 2 re-enters
lru_gen_age_node() at DEF_PRIORITY with sc->nr_to_reclaim already set.

Without set_initial_priority(), lruvec_is_reclaimable() checks
total >> DEF_PRIORITY instead of lowering sc->priority toward
DEF_PRIORITY / 2.  With min_ttl_ms enabled, if unprotected memcgs hold 64 to
4095 expired pages each, lru_gen_age_node() calls out_of_memory() early.

Commit "mm/mglru: cap priority in lruvec_is_reclaimable()" later in this
series fixes this regression, so ordering that patch before this one (or
squashing them) would preserve bisectability.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215131554.7991=
68-1-liuxiang.277@bytedance.com?part=3D2

