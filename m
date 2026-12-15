Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2590606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLfRuEkI
Received: by kanga.kvack.org (Postfix)
	id 9C94E6B05C2; Tue, 15 Dec 2026 09:17:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A1C16B05C3; Tue, 15 Dec 2026 09:17:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E0E46B05C4; Tue, 15 Dec 2026 09:17:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 669686B05C2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:17:44 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6BAFE1606FD
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:17:43 +0000 (UTC)
X-FDA: 85546420806.28.4C2F956
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id A250D1C0011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:17:41 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LLfRuEkI;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797344261;
	b=gzEfxnmmVwV4dfKIN7+z9DjUDy2zeFnfS7zkfc6lIoRWDCoQwKyK240MR7Rzwpilv9jVnM
	YjZRIu8p8eGBE+z09iY6VTscOy+2o9xxUXCWv6gK1d732yirccOCkO0khXUG5LkNpYzT+N
	ELaBYTKwMdJXarN2IeS3TkaGwMq+ndI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797344261;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iEIpjm1ae+gfud7IKyOwbAtuTGP+2qKk7WM+fssGCLo=;
	b=h61eywQqtW7U2J5e9M5nAc205HX02oVHH0B0mAPxg9rof+4mdbt8geqrN3MLLEUu72xoDj
	o/3X8LRSAL5dm9Hg2m+37JzOWEKaZ43PyyTo6MoA/s7gqKe9BJcmo16FfDEtYoPqj77RdB
	wBIpao7NhhFShAy6bAVqrpLTXM0jehg=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LLfRuEkI;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDE3743C45;
	Tue, 15 Dec 2026 14:17:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565E11F01564;
	Tue, 15 Dec 2026 14:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344260;
	bh=iEIpjm1ae+gfud7IKyOwbAtuTGP+2qKk7WM+fssGCLo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LLfRuEkIiyz0hy117qU/RUJW1isnRbvmJoooJaTEQv9OYQCky7Y8OzPxWOUQpCnvU
	 BOaibGDC9tbuC9pgNoAc+sjAanSgCmxPDrARZEY2LG5Vg7xTUA0fi4i6vWXORjakx3
	 dHFhBjCPSk7+JejwT0KTpWXRNj42ghkEA824AHeZ2tUizH3WnLEQDsJdyFvkFuxBQv
	 ilubeZUfXdiHDmlZ6y7qgdi97Com3xCpw/ZGiMVkb4h4PeLx8J7O6VjKmLNwtNWQYG
	 DKr4xluSczPUXnUM/XTbnuixoZfFg0L0vq6ckJWKuNOwEwN7XLAt+SsIgDThfrh4z3
	 fo5cOV6eoq7xg==
Message-ID: <sashiko-outbox-270785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm, swap: don't retry swap table allocation from
 reclaim context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Chris Li" <chrisl@kernel.org>, "Kairui Song" <kasong@tencent.com>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>, "Nhat Pham" <nphamcs@gmail.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Barry Song" <baohua@kernel.org>, "Youngjun
 Park" <youngjun.park@lge.com>, linux-mm@kvack.org, kernel-team@meta.com
In-Reply-To: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
References: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:17:39 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A250D1C0011
X-Rspam-User:
X-Stat-Signature: 4i45r8tuc7y9skdqi53w91zkskrrxw6h
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797344261-465254
X-HE-Meta: U2FsdGVkX1+s5nqqELnGIjFAyhFGLh7o0IDPRNH9auYehzcvcN928yZs67dJ8becM1DizvPeJZhQlz8Y/RjQC9/83yVU0qg8J3cQzrundulE0EuEJZCwEXiKCl9sDN4XgUipHIu5rG2CGLrXZvJYtgnmywBiiurEo4wT+xAIylXc+M9Z7Nw1MJf5117R32IJ1iiUP6xIBtZIxov3p53HeP3jZH17xiQaCzIZ6IwWcaLO1uc7MSoGUI1aLcp2cFOvF4h0nq67RlynGH86XYpARmyHXTa5H1G/f1GA8bUL3lu8Nl8WpUwMHKVwE8l+dnbAvRPKuNOhZNn16KcYyTmPi+lqO7LA64E8/Qm2W+eST/P8/RL1JZeLhCFNtN96wY671xkA1YpRCwtGYyg1/J71bRj4F4vXtinkRgBhpjKfHPG4j3b+8xvZbXe81qjtQR+McBCLv4bmSwgbfgONRf3HA2AwhkOKolEoUbM/xRTRnCyYj3eDt5pIVUfAygDA5Kyzjg5Kq9qnaayKj2E/DoUEaoii64/pugCvtx8uNebt/IbSFQpIquu6THWb/xcdbcd+wma8UzRpoRLkRAtWCpMogaDL5pY4ZjnqMvxulDSkoPPoPw9COiHQ5DClPaiMWAjiKiKAY7n0kpeNmNkIQn5z+1CB5MNM2RLKmLtnSJuzE1ChseDsFgibfOHGazZWfYDinK8rOC9Aftg2NcxoqCPFNSQRQq48c4bN6U+M6DOez2fuegKeDiGfp9OObNbEdeR8uDkNpJSdXK3rtXlNMEc9G0nRAnKgDiHR2Jb4z1X1Cz8m99ebWMhD0P4NW9WJ9nV9UVisrsIA4HPnkGUF0ctIG2sTodi/cCHVoK9q9B+B66eA2BFuFcDfAC3SYXUBDknCSFHLI9ABdqBrAU7ou6KA0hBD1Y9XztAbZL03qEvKQbCATbk+YmlgyEMyorJyL+mTbi6/ZC4eS1ATCWv5Tiv
 lUZXz8WH
 UAuelJz1iEs8KSyAyA9NGLAhlK6FGWFaUUgAntbkM3QUTZii7m/MzVr/jp8/45JbJK6g3ZW/CwMQz6R2KWKL4GTNyh1FEDFa/vdCatrs2BICCLxtVUDda+cub6h36gyxAt4uVbsYPEyuynf9TQjZgC3PxPXh59dTOWOH/Cl8t5J4SYrE3vqnpX2ly/QFyq4JFo8I5WJuV8Kp+zBhK56N5WkKBLa4C8QZ6tJ+P+j2RORpG7xH3abdmK9KT2jlxLWtXjXOhyRtv+x7IoYxAhbAN9bWK7MJy9ktvpvv8kXfw34aDH9YxAuIVcjdE3JQSaGn3z8MNgJzekPWxtJAtbR6nKar26vbkCFC2Ob+Krjp5xB3CN29KVrnx7bVRPUOU/SE74q7e7pf7Q9kPs3VCFaiAGj10mU3TaOR0WkX8bcwggkNLkuRlPaeiFosTd2usJLggSyQkButnOvWCVIwBc+sWHvAmWfqbXnHxkrYOLX6X5QXUyic1YfAgdVl+23w2qt5C0vk0VWkG9BYeBo/A7De0NXqJO4mbF8I+Wv94i2q+Zt2Uc6g1i5vMdyhJMEPD169OLfV2Uh1vwcftmlTPlPgS1HAC9iOnRrwfiERJHQlHxJ2qxdIG3BZpv/+67wyOOH2epfyFNT/x3Onx/2z7lOBQ4CtO5Cgb4GbGtuYTNzEDlJK5pQI0+1VrHOMRG7NxvXcGgOCxguf+vSeAcmCkicG1nHC8EIYKMaDFxLaUO5EjxFvjIAz9vgbqERvNHJlgKQIxc4kJzjNrYAtieKn1AAW4JcdKS/4A71uB1oLKc6ILtD8NUIMgTeU6r3Vm3XBF6wLr1maEqXV7ayaoe7xQ5Ieb23SS0wB5G6nwHJJE
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm: swap_cluster_populate() drops kswapd wakeups under
  PF_MEMALLOC
- [Low] mm: swap: missing Fixes trailer for swap_cluster_populate() bug
  fix
--

commit 0b9629062542401e122a1ce0703d3cc1eddb60e1
Author: Joshua Hahn <joshua.hahnjy@gmail.com>

> mm, swap: don't retry swap table allocation from reclaim context
>
> When swap_cluster_populate() can't allocate a swap table atomically, it
> drops the cluster locks and retries with GFP_KERNEL. Every caller of
> shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> apart from waking kswapd, the retry can't do better than the atomic
> attempt:
> - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
>   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> - __alloc_pages_slowpath() gives up before direct reclaim and compaction
>   when PF_MEMALLOC is set, to avoid reclaim recursion.
>
> In theory, another task (e.g. kswapd) can free pages in the meantime,
> which would let the second attempt succeed. But in a VM with
> vm.defrag_mode=3D1, none of the ~160k fallback attempts under PF_MEMALLOC
> succeeded.
>
> Skip the retry under PF_MEMALLOC and put the cluster back on the free
> list, as the existing failure path does. Callers outside of reclaim are
> left unchanged and keep the fallback.
>
> Previously, the futile second attempt was made without __GFP_NOWARN,
> and at Meta this led to O(100k) warnings per day across the fleet.
>
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>

[Severity: Low]
This fixes spurious page allocation failure warnings introduced when
dynamic swap table allocation was added.  Should this include:

  Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap tabl=
e")

> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index bad1e45878cc6..759bb5746aa11 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c

[ ... ]

> @@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
>  					      __GFP_NOWARN, true))
>  		return ci;
> =20
> +	/*
> +	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
> +	 * watermark as the atomic attempt, so it is unlikely to do better.
> +	 */
> +	if (current->flags & PF_MEMALLOC) {
> +		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
> +		spin_unlock(&ci->lock);
> +		return NULL;
> +	}

[Severity: Medium]
Does skipping the GFP_KERNEL retry under PF_MEMALLOC drop kswapd wakeups
during reclaim?

The atomic swap_cluster_alloc_table() call omits __GFP_KSWAPD_RECLAIM, so
previously the GFP_KERNEL fallback was what called wake_all_kswapds() in
__alloc_pages_slowpath() before bailing out on PF_MEMALLOC.

Reclaim paths such as try_to_free_mem_cgroup_pages() enter
shrink_folio_list() with PF_MEMALLOC set without waking kswapd themselves.
Under vm.defrag_mode=3D1, when free movable base pages stay above WMARK_HIGH
but whole free pageblocks are exhausted, kswapd and kcompactd stay asleep.

Repeated swap_cluster_populate() failures in folio_alloc_swap() then force
THP splits (-E2BIG) or fail order-0 swapout (-ENOMEM), which can cause
premature cgroup OOM kills despite free swap space.

Passing __GFP_KSWAPD_RECLAIM (for example GFP_ATOMIC | __GFP_NOMEMALLOC |
__GFP_NOWARN) in the atomic attempt would preserve kswapd wakeups under
the held cluster locks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214141729.2689=
622-1-joshua.hahnjy@gmail.com?part=3D1

