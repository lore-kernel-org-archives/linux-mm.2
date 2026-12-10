Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8589D606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 20:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeARLVsy
Received: by kanga.kvack.org (Postfix)
	id 8A7916B0963; Thu, 10 Dec 2026 15:41:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 87F176B0965; Thu, 10 Dec 2026 15:41:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 795756B0966; Thu, 10 Dec 2026 15:41:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 4DF546B0963
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:41:12 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 81BC812083E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:41:11 +0000 (UTC)
X-FDA: 85529243142.11.9CFE975
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 97DFE40006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:41:09 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QeARLVsy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796935269;
	b=wrlDituyfe/iyTmQyAXhBFWsAKVmlp6iqTgQVyEoMR7Om8KcGsLYcRJyVaA77Yg0iMhjz9
	M4EluQGGeh78I4g3E39DOrUf/M5TSj2zbVru7TLLf5+YofVap/dOOpcbQfklN9+FSyGtW9
	sQvnelItghlEhhx2h+iLCs18KNiBS6c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796935269;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Q/is3b7Ma/q1VdcB6H1MdPzkl/Zs5Dco7IRTQnlcbn4=;
	b=z3Y6W5uJi+RCdxHQyfO+LWiCTdVF1iawnXa2ZxgjGrIY/BfGktqAPklQLVeWIzxZtSJkhg
	DFj7afeySW78kr6eSIT8VyRJcQC1k3jLzVGpanox7EslA8Ybu8FIFnYUpuEPomDD+rK0xt
	mP3NxA4jRrumJPTIUaSgzquxM71e6LA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QeARLVsy;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CC27345EB3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:41:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A45571F00A2E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935268;
	bh=Q/is3b7Ma/q1VdcB6H1MdPzkl/Zs5Dco7IRTQnlcbn4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QeARLVsyX0L6DNV6PUCo+phU4m7MpIxFkKNeUYqWkHLNTrKJ9SeptzaFWXSApXzCC
	 L0TmJqnctYrj2mPSdo7NBhue2VWJGaKx/GdFG++mhTY8IUwcE4Mj9ouTZWUddHSzx3
	 s0Gw7wqKzC4hcfXePR+KfzWLZr/Gbu01kVwIrlLqiUZlg4VzbqasLzHU1Nfu+1fKUb
	 fJSn+b+ozOC3FxHlR7clKb5hSuMbDpbvPAA7nwAI07jo5xcS0zg9UO2ViyyKkv2/K5
	 c4qVUGejqn8tnfmF68BpoYeNOayFMRLF9r7atxGvhmwENykJTOz1zjYUD1hMvBBquI
	 p00mAUtwnusyg==
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-949680e6d82so20055885a.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:41:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHQQhNyaaXy0WcEEtU609ALoLEPh/xvZNKisP+lWwR740SCU3w+gVeoKQa+vKsYdP6R0v8ADhz6eg==@kvack.org
X-Gm-Message-State: APuU4Z+LCrpe4vg4GYJSZ07whAl4WvDsX1OLmxhY018/W4tTTB71DiVN
	EAxYVCIeTUe+1EhV8rw6ZKODxpwwUz16bxDLhtNbwsaLnFC9ZTG2eoAzNMi2hu8sCYh+Ga0xI7F
	CW+lP/U509CuD1mVhloBE4Uv+LMdC2uU=
X-Received: by 2002:a05:620a:2550:b0:947:7f5e:2b63 with SMTP id
 af79cd13be357-94ae6dd5223mr33014585a.34.1796935268018; Thu, 10 Dec 2026
 12:41:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com> <20261209143133.4163015-2-liuxiang.277@bytedance.com>
In-Reply-To: <20261209143133.4163015-2-liuxiang.277@bytedance.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 11 Dec 2026 04:40:55 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zZYJExE34fn=EDtxg2A7CWNyOJ9GxEm+psHeCVc8Rbew@mail.gmail.com>
X-Gm-Features: Aa3M54r4oigvgjYBFJ1PV7OBv6NaUJHReytJcN-g-fN6Z3gibDqNulGqJycGLAU
Message-ID: <CAGsJ_4zZYJExE34fn=EDtxg2A7CWNyOJ9GxEm+psHeCVc8Rbew@mail.gmail.com>
Subject: Re: [PATCH 1/3] mm/mglru: skip lru_gen_age_node() during boosted reclaim
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Bo Zhang <zhangbo56@xiaomi.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Yu Zhao <yuzhao@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: jqidm3tmta6kn8t4gp389yzrwbgbgras
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 97DFE40006
X-Rspamd-Server: rspam07
X-HE-Tag: 1796935269-175073
X-HE-Meta: U2FsdGVkX18rbasSFyRmpvfQFYQkXA8gDQAJZYYVu09Lt7s/ZjJJot6a0jfpKQgE6OMFwcKukjSs3xWTnO2d9syIeikTN2C5nsvhySA2Ez2n8IvvOzBRIM7cGJNA3OcO/NBAZNjmNnQopljE000g1+1cPSvff1/bn5J13+iODwcviZFrgKxh5sAbmKgJsg648Offv50AvDrXQ8UNwaAag2R9yJ2TcMSb5sKkYIAeqSwL5M1lIZx5flzaLgLvY2adsygaxF7sqm3A64rUvoMNZPmBflSIt91jw6abjvX2ZtCa2UsDjznbkgT7v/kCBEyP705Vzn2nWPtaq3pEdH62M1u3NT8sOQm6svG7varq/VP++2casZ/cmrEjFHkucDxRnkPzN8U+1HWuTZIuEGA25eDGGA3gi6ZkJYEsxNhzNrp7cyBjXde7nHQU4PuYFwHkt7GSRJYnKov/h5GBv5iJduZ2iBhFJ0k3NCDZ/d7ilk5xUWPXWgM7e5IzlbSY8lBM4Nygn0JsZDssxW8Ah0st6bJ01fuVmW3kJBqCkQQ0jnxExvGd8e2x97jTA1P9AqSTJbHEzG06d6fyW+YKxOMwJq50kUL4RsdpAEpGZRao4wuGIG2FsBlavJzGvCmsdW/EAm1uRY80x/95Vz0hJllohs/v4jZ1KhP1euUupqsmX74uCKaZig3mwst3Wfbj971y6LYcAmtrQhoOIgDwhhYiCgNfZyqLVpkzfCZdUzEeixGivQtMBfy2JZFJml6CkXjuiezy9Vu5VCFQNA/6Qmyj6imLN5c+AlM/L2/32JPGw6vLYmBfLh0aBoEmSmXNkVQKel1pMyeH0DS9SuV2/wmcq9wqdvA8qFova67qtlhbGEP4KFLNVKnZxSIuwcIuL+XXEGr7FgJX7Fz7qoQXsyCcBdT7+fPKUXs2yxbr7Gr8djYaDXPVeukUYcOefWKJZBM+TDxKUQDEpqwgj0nN/Te
 xvkd7Qfo
 G7jXky/TANqXz7wUL2fGphm3WhIfabcywZ17TsJVEbwkBMNeavAtVFFAbCT17Y9EDFh3f/AoXuOc0NtdRTvbBK6xtwuLlMUx1mg9qoKZSL3ZsvHBqLdNnv3r6gorvTFOFn+qPShknJ40y52SvZLOnNa0ZZK2fPfF9MUF+atKWMVVqJwYUuYJP2CSjgdl4Wll32K/5dP5kLZ4rsKGh+mi6gQgLC3vHNrVFyAkjcvfU/G6vLCuuc36QnDPlQdwFkCFJzszA2JLEt5FVS7SfwBc4nPuRrxLOd+Ls+lary0i4i5lmU5TW8UILvb5kEj17gaoMLWow20aIis5lqEaMtkhXT6xhA3wIBnqWlBTaFFHnvMHsV26LPcrP/Ql/MzKe7iwrT36fXnpPw5fdMSfz7S6cFG02Yul6MNfTwN02cPc7NINtU+DvZbWX4JshfYJ0OTmmdaLS9gzDacxBUp3eYCohvAaVEzJkcuI3jAua55UysdiokswMUy+D50WbiUcv3+mWVC3WclxWbeY53j6DqHy5ELJQ0PbzXgmnogsQBb1VCI0nBEuGKJjEkwawxNdpFSuHmXFKmgHYF934BKptIVor+AQc+FlYIjbnidrV1jYQJ3brTArXBKXgMOP5srkqEQ9bdunDi4JoWYy05Z3gSAs8YgEbLc31X5dErURt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 10:32=E2=80=AFPM Xiang Liu <liuxiang.277@bytedance.c=
om> wrote:
>
> Before commit 30d77b7eef01 ("mm/mglru: fix ineffective protection
> calculation"), lru_gen_age_node() returned early when
> sc->priority =3D=3D DEF_PRIORITY.  Because boosted reclaim exits after th=
e
> first pass (at DEF_PRIORITY) when no pages are reclaimed,
> lru_gen_age_node() never ran its min_ttl OOM check during boosted
> reclaim.  That commit removed the early return so that protection is
> always calculated on the first pass, inadvertently exposing boosted
> reclaim to the min_ttl OOM check.
>
> In balance_pgdat(), boosted reclaim (nr_boost_reclaim > 0) stays active
> only when pgdat_balanced() is already true (if the node is actually
> imbalanced, balance_pgdat() clears nr_boost_reclaim and restarts normal
> reclaim).  For boosted reclaim, balance_pgdat() clears both
> sc->may_writepage and sc->may_swap before calling kswapd_age_node().
> Immediately afterward, lru_gen_shrink_node() bails out via:
>
>         if (!sc->may_writepage || !sc->may_unmap)
>                 goto done;
>

Yep. This differs from CLRU, which can still reclaim clean page
cache, whereas MGLRU bails out entirely based on the following
check:

static void lru_gen_shrink_node(struct pglist_data *pgdat, struct
scan_control *sc)
{
        ...
        /*
         * Unmapped clean folios are already prioritized. Scanning for more=
 of
         * them is likely futile and can cause high reclaim latency when th=
ere
         * is a large number of memcgs.
         */
        if (!sc->may_writepage || !sc->may_unmap)
                goto done;

}

We could look into whether this still holds and whether it was
the right approach in the first place, but that's a separate
discussion.

> without scanning any memcg, and balance_pgdat() breaks out of the loop
> because no pages were reclaimed for the boost.
>
> However, because lru_gen_age_node() still runs with sc->may_swap =3D=3D 0=
,
> get_swappiness() returns 0 and all anonymous folios are ignored.  When

This is yet another indication that we should get rid of all the
hacks in get_swappiness() and eventually remove MGLRU's own
get_swappiness() altogether.

Swappiness and what can actually be reclaimed are two orthogonal
concepts and should be treated separately, as we've already done
for the GFP_NOIO case.

We shouldn't let a temporarily full swap force swappiness to 0,
nor should temporarily clearing may_swap force swappiness to 0.

> min_ttl_ms is enabled on an anon-heavy workload with very few evictable
> file folios, kswapd can trigger a false OOM even though the node is
> already above WMARK_HIGH, swap space is available, and no shrinking will
> take place.  Note that decoupling the min_ttl size check to
> MIN_LRU_BATCH alone does not prevent this when evictable file folios are
> below MIN_LRU_BATCH.
>
> In a 512 MiB QEMU VM with 512 MiB swap, ~270 MiB of expired anon pages,
> < 64 file pages, ~174 MiB free (well above the ~10 MiB high watermark),
> and a ~6 MiB watermark boost, kswapd invoked the OOM killer during
> boosted reclaim even with the MIN_LRU_BATCH change applied.  With this
> patch, 14 boosted rounds returned early without walking memcgs or
> invoking OOM.
>
> Mirror lru_gen_shrink_node() by returning early from lru_gen_age_node()
> when !sc->may_writepage || !sc->may_unmap.  This prevents the false OOM
> and avoids a wasted cgroup traversal.  Skipping
> mem_cgroup_calculate_protection() here is safe because
> lru_gen_age_node() is kswapd-only, lru_gen_shrink_node() will not call
> shrink_one() under these flags, and non-kswapd reclaimers calculate
> protection themselves in shrink_one().

The Sashiko bug report[1] also describes this exact issue:

"
Furthermore, during watermark-boosted reclaim (nr_boost_reclaim > 0) on an
already-balanced node, balance_pgdat() clears sc.may_writepage and
sc.may_swap. Unlike lru_gen_shrink_node(), which skips reclaim when
!sc->may_writepage || !sc->may_unmap, lru_gen_age_node() still runs with
sc->may_swap =3D=3D 0 (forcing swappiness to 0 and ignoring anonymous pages=
)
and sc->priority =3D=3D DEF_PRIORITY. In both cases, lruvec_is_reclaimable(=
)
returns false across all memcgs when none has at least 4096 eligible
evictable pages, causing lru_gen_age_node() to invoke out_of_memory() on
the first pass before any reclaim is attempted or when the node is already
balanced.
"

[1] https://sashiko.dev/#/bug/linux-bb7f3c07-5870-4b5b-b75a-4316b8d441a0

Perhaps we could quote it here and add a Reported-by tag as well?

>
> Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>

Reviewed-by: Barry Song <baohua@kernel.org>

