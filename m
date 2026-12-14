Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 641FF606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 06:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cb0BB31e
Received: by kanga.kvack.org (Postfix)
	id 8736E6B05B5; Mon, 14 Dec 2026 01:44:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84B956B05BB; Mon, 14 Dec 2026 01:44:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 785FF6B05BC; Mon, 14 Dec 2026 01:44:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4989F6B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:44:19 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 8735C140277
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:44:18 +0000 (UTC)
X-FDA: 85541649396.18.7D71383
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id D59202000D
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:44:16 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Cb0BB31e;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797230657;
	b=kcOWvCP/dlD5A4hZKzOYmKtWdGxqEY0MkqNQwBJ1QNJwMTcVxevVGMcAwAh+irlOs+vPLz
	ScDe5HRJmIXnImfIZejAjtEFceQgbLSOuVib39jmV94RuMKmGGdrZTd93/c/81XV2DesWT
	MgbNK+LUZdAOGu0fBEnBkllaVSI1P3w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797230657;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iqcfHgRNI+WSp18b52OYD7hP03w8T39F/r0uB7xe+xw=;
	b=FHRC/X9Uz6N2cENFQLji69+EoS4X7kDfP5aNi3zCxhdfch0LBfdyvpRBUe1Ry4PS/X6g2k
	5twV8VEU+ajzY7D8bWJJCotg8JBIy5Sb/5LFxwluwhxYqE/xNsMoU13ZFR6ol2fX5j0L1Y
	GnVepl0qflMSkBwTHIRJ24186iB2ukY=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Cb0BB31e;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4AC5A61597;
	Mon, 14 Dec 2026 06:44:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEDAB1F00936;
	Mon, 14 Dec 2026 06:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230656;
	bh=iqcfHgRNI+WSp18b52OYD7hP03w8T39F/r0uB7xe+xw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cb0BB31et0QWCrSRlOzXBez7OTc7Mb7KTIge3JFl6ReYoKA1SDhD16Ssb/m9xgvL3
	 juD34YbyS8OCITUJQLWRb+MvekIncmY6MFlnm7mgCEjIR7AZvxFBIYD4I+ZapqGpkX
	 u5nQDcBxwxkrz9TiAblJGm6rWs5cnAqtpwnKBq7brPdUuORnKhYz1LVmI9hOyvC7UK
	 jGBQaunVwnaJaDxaRPacCBTR/7c3NyTsc9j7ruRwAxkfm7BFxnoE9rp4jT/jirD35K
	 RNggjo89pBTfl6VdQTxUS6tIcIXlGbROtIAU3OqWtv/JfD0wwcu6SgNdRHROtaq8xl
	 W0r4D9xcYXZmQ==
Message-ID: <sashiko-outbox-267925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/mglru: reparent without aging the parent memcg
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmFycnkgU29uZyAoWGlhb21pKQ==?= <baohua@kernel.org>, akpm@linux-foundation.org, david@kernel.org, kasong@tencent.com
Cc: axelrasmussen@google.com, baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, hannes@cmpxchg.org, harry@kernel.org, liam@infradead.org, linux-mm@kvack.org, mason@kernel.org, mhocko@suse.com, mkoutny@suse.com, muchun.song@linux.dev, qi.zheng@linux.dev, roman.gushchin@linux.dev, rppt@kernel.org, shakeel.butt@linux.dev, tj@kernel.org, vbabka@kernel.org, weixugc@google.com, yuanchu@google.com, ridong.chen@linux.dev, kunwu.chan@gmail.com
In-Reply-To: <20261213223658.36553-1-baohua@kernel.org>
References: <20261213223658.36553-1-baohua@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 06:44:14 +0000
X-Stat-Signature: 5dag6s578c5kpork1qebtf1w5kt1eg6o
X-Rspam-User:
X-Rspamd-Queue-Id: D59202000D
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797230656-616255
X-HE-Meta: U2FsdGVkX18SABctyee8gfO6M16OjKHHB3GNLOq+vt9hmgJzIE+KO0radQM/G5wrWdTb1Fakm7KGQojF7bfGKOcPS2YtbrTpPOT6OK68TJjX0bw9DWf/KGj6852qsvHJBtB/SOfxrsouRCtsy3vAmhXH4V+jBmqKd5W4mBZi5U/8BR5FrOupRoPjs2ys+kO8mTJNUcnt3Lsaw16jpuYk9N3PuNkMzjM/GjsZrbG4/jrBvoyfaTwoacPAjRFLV7h3sQqjFF9z41vEM3U/ODvh18k+yO9l4Pq4ESX2e4aCWINR43/rLTT75ewu/8PEcZ+tychevPTjlMMnyKK5uYMMnX4Izgy8hwuiJbRDM4Jkz2mOjpU13qCpHs5YOHrADpuh4yZyfVfGSluN/7BAuDCOc96FjwpvboN/MQGfxEBZ3YOUbaDafo28uQrSKsCebJHg4DdvgJkEwoJgk1CQxvDT6eq22sVYZaiVrk1m2G6wfafm3dMPnqMJJ4NUHqOMhFT6R5TP2XyHijMO2IBv4twRfMu1+eijBwm2JmsxfQJCsXiPbFejYsbCTYNw9Rrabek1lLeyS6OsbLiPPrJg2H+Zp1tu2g++mD4HeyKi85x6Ay/VtyYT8MEwjsNDWJ+xBoSvCgU2S4+hYAETK1MDYiwmiF/lwQviOJRvTqKGdnnIvRcIc+XnKmEIA5MuCLCx31TSQZYlqCfYyQIH30NKMFCQsJVTfxonTeUxcDT/x1y2JfEGPsAsLuQCfVUThzI/lDpOOsFXqfwCQhe3XAB2V5fhtnASeT73vCWBNNMKseWEsLL7Gic7qnkkWPI97zhDdUpRf6oxJYA2JfWZRwLQD95ck8lD1ZZtMpGOZKu1wBnGTHQGVgytCRhxaTG4BflwN1kLPTPjEkwuH0qPRriVpMId45DtGJwNUuCi3iwUAO1wB1dZMoURaWBYOdhy4OZKIq7TObjWq1yHXil8M96y/Ba
 wrVgNtOZ
 JYrLTBOuI/pRca5wlsgykPDae/ecLnwS2WYzV2v+SS1UyBi0+vPnmH90RnNRLDlkXcppR/PXQIXyfLY/B5qD/D/ejuh5+kTB5uovsjVmTsi7usGnGmR1F3OlgIFnKUgCVumWr+mkeP1MYHWW0t/ZelmvXIuLYsnYsm/Ee4Lv5+OWTWLmCJAfNVRDJqEKjudJ0h64Q7BkI+a4rDcKf8x14Goj8XpnafTme33Pf6l8tL2bt8rimjmmL7ZiBc1793IkE8010y+6gLNvfWZpBRebag9cTcii5ZzIyhLkRj+4AUgTN+S2jymlGizJ3h8J36ObKw8YnK/iXy22fZPL4bQfQMsExT3h9U7+XEqA2ipx1B6SdYbp/jPQCG0geCEHFUKumbAShW7lCAV+FHtCnf5peqI/rI4aegPPWdX2jnCJRr+NeMF1XE+Vtfa7noJ/kw0J/2v1CWafcERXO/ZZfRWIq7j+fYm21jEMdLG+B4SSQU20M0axsB3y3hdczOIBQ5tIVbL0HfLBKAP319DqALE+LwlerfN/Rfx9SWxf+ZIm84F/M9vB4agEqT0QSta06FFbKoceBgbfWvS/U9eGfMA+OC8FoyLiYqyIsy6UK5pur+Mn2MWMjtAtg0Hf/q3dRihHImY8MAC9FksvxDfXXnAeWfS3G+WZOr1ftyj5MChVXAFcPSYYoHaJ/yD/WSj83yI7cqxLRPl4LzGBuzLYowrF0hw06j36yBK5h541tXMvH2WK/hcTEhbJPv6bijLToYOQJMt1hDIMY2/EZdtk5XZT1oQ+OD7wnrg0zQ/uurAZ2VRIqfBsJGQgcoCru01wUzKn+GspFvr5DlvGR/nmDlDzcyYs71J63W5rF1uecRjYovqNGaZmOKdCzCGj55Hd+r37dk+aI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: lru_gen_imbalanced() misses reparented folios at extreme
  swappiness
- [Medium] mm/mglru: reparented file folios beyond max_seq stranded in
  GFP_NOIO reclaim
- [Medium] mm/mglru: inc_max_seq() resets reparented gen timestamps,
  risking min_ttl OOM
--

commit ed8bb7a2dd2ac4bf93c1d0bbd7cdf7483b3fbd0e
Author: Chris Mason <mason@kernel.org>

mm/mglru: reparent without aging the parent memcg

This commit removes the forced parent aging and retry loop in
memcg_reparent_objcgs() so reparenting splices all child generations
directly into the parent regardless of [min_seq, max_seq], and updates
lru_gen_imbalanced() to include generations beyond max_seq.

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

[Severity: Medium]
Can deferring parent aging until reclaim time cause inc_max_seq() to reset
timestamps[] on old reparented folios and trigger a premature OOM when
lru_gen_min_ttl is set?

Previously max_lru_gen_memcg() stamped lrugen->timestamps[next] at cgroup
offline time.  Now a child's folios can be spliced into parent slot
(max_seq + 1) % MAX_NR_GENS while max_seq stays unchanged, and sit there
until memory pressure wakes kswapd much later.

When kswapd ages the parent, inc_max_seq() unconditionally overwrites
lrugen->timestamps[next] with current jiffies before advancing max_seq.  On
the next kswapd pass, once min_seq advances to that reparented generation,
lruvec_is_reclaimable() sees a freshly stamped birth time younger than
min_ttl and returns false.

If no other memcg on the node is sizable and older than min_ttl,
lru_gen_age_node() invokes out_of_memory() despite gigabytes of old
reparented page cache.  Preserving an existing older timestamp in
inc_max_seq() when the next slot already holds folios (or recording the
child's timestamp during reparenting) would avoid resetting their age.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index e504acfed3f68..f86a66cb89bfc 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c

[ ... ]

> @@ -5444,13 +5376,18 @@ static bool lru_gen_imbalanced(struct lruvec *lru=
vec, struct scan_control *sc,
>  		swappiness =3D MAX_SWAPPINESS + 1;
> =20
>  	for_each_evictable_type(type, swappiness) {
> -		unsigned long seq;
> +		unsigned long seq =3D min_seq[type], end =3D seq + MAX_NR_GENS;
> +
> +		/* Reparenting may leave folios in generations beyond max_seq */
> +		for (; seq < end; seq++) {
> +			long size =3D lruvec_gen_size(lrugen, type, seq,
> +					sc->reclaim_idx + 1);
> =20
> -		youngest +=3D lruvec_gen_size(lrugen, type, max_seq,
> -					    sc->reclaim_idx + 1);
> -		for (seq =3D min_seq[type]; seq < max_seq; seq++)
> -			old +=3D lruvec_gen_size(lrugen, type, seq,
> -					       sc->reclaim_idx + 1);
> +			if (seq < max_seq)
> +				old +=3D size;
> +			else
> +				youngest +=3D size;
> +		}
>  	}
> =20
>  	/* the vast majority of pages sit in the youngest gen */

[Severity: High]
At swappiness =3D=3D 1 or 200, can this loop still miss reparented folios
beyond max_seq and leave them permanently unreachable to reclaim?

Just above the loop, lru_gen_imbalanced() rounds swappiness 1 down to
MIN_SWAPPINESS (file only) and 200 up to MAX_SWAPPINESS + 1 (anon only), so
the non-preferred type is skipped.  At those same swappiness values,
try_to_shrink_lruvec() disables allow_drained_age.

For example, with swappiness =3D=3D 1, suppose the parent has max_seq =3D=
=3D 3,
min_seq[LRU_GEN_FILE] =3D=3D 0 pinned by a file folio in ZONE_MOVABLE, and
min_seq[LRU_GEN_ANON] =3D=3D 1 clamped by try_to_inc_min_seq().  If a child=
's
anon folios from gen 0 in ZONE_NORMAL are reparented into parent slot 0
(seq =3D=3D max_seq + 1), a zone-constrained GFP_KERNEL reclaim only scans
[min_seq, max_seq] in scan_folios(), returning 0 scanned.

Because evictable_min_seq() stays at 0 (pinned by the ZONE_MOVABLE file
folio), should_run_aging() falls through to lru_gen_imbalanced(), which
ignores LRU_GEN_ANON and returns false.  Reclaim then fails across all
priorities down to 0 and can trigger premature OOM kills despite abundant
reclaimable reparented memory (and symmetrically for file folios at
swappiness =3D=3D 200).

[Severity: Medium]
Even without a zone constraint, can GFP_NOIO reclaim at swappiness =3D=3D 2=
00
strand reparented file folios beyond max_seq?

When swap space is available and swapcache is low, get_swappiness() still
returns MAX_SWAPPINESS (200) under GFP_NOIO because it does not check
can_reclaim_anon_pages().  In lru_gen_prepare_scan(), lruvec_evictable_size=
()
then zeroes nr[LRU_GEN_ANON] because reclaimable_anon_is_low() is true, so
anon is never scanned and min_seq[LRU_GEN_ANON] stays pinned.

Meanwhile, scan_folios() only scans file generations up to max_seq,
allow_drained_age is disabled at MAX_SWAPPINESS, and lru_gen_imbalanced()
rounds swappiness to MAX_SWAPPINESS + 1 and inspects only LRU_GEN_ANON.
As a result, clean reparented file folios beyond max_seq are never aged
into [min_seq, max_seq], causing GFP_NOIO allocation failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223658.3655=
3-1-baohua@kernel.org?part=3D1

