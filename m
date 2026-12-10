Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5CF86606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 22:02:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P097bY7O
Received: by kanga.kvack.org (Postfix)
	id 6F27A6B099F; Thu, 10 Dec 2026 17:02:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A27C6B09A1; Thu, 10 Dec 2026 17:02:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B8976B09A2; Thu, 10 Dec 2026 17:02:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 304886B099F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 17:02:41 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id ADD6912085F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:02:40 +0000 (UTC)
X-FDA: 85529448480.10.894A937
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id A0B9614000F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:02:38 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P097bY7O;
	spf=pass (imf23.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796940158;
	b=k7LZPFS6Utgec2NjbntheKRO9AmQOwykii7s4etGtDuj3RQkJNT+F/eTTqFwDTZwE/KKiU
	5in18TNvsbDjfXeg9DQw6FFyBjmmZCTWcWlt0RkYwBxCIGBVew275rzxkIockdjoCy1jpy
	5PpaDRM1H+af/dmWPw5sQ5Tkr3SZWLM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796940158;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pq3ac6hQPt5MV4uWGpnz2eA3iV8gi/wj8TBnHKSZat4=;
	b=X2yiAh3++Px9eYVvLm+NUO/OKxPxMWR7YwR8HehLiwm3ExNUrvyp+/7V4syEG+3ZrFMH39
	mdmXoWeoDTYjI3q8YP3rfmi3g+FbV1Fjq/4BAJzJJIjexyPJO4EJjbIfqnEBk1po0sLuCM
	IKAaDrCPs7sWsbEhryFX1q3XGbaR7oo=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P097bY7O;
	spf=pass (imf23.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 85E97457BB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:02:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57F081F00A1B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796940157;
	bh=pq3ac6hQPt5MV4uWGpnz2eA3iV8gi/wj8TBnHKSZat4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=P097bY7O7eQOkEzxCHX8UXG0KueKm27LD8ebhn/Jd4bT2LLwUMP+mL3Soj82YpaE0
	 cayteB4UKPUo8MM14lOd0XhxDNNMWjlFliv0OtnqN+UonAUBlDYptsf5PF62JUqXWS
	 A9MmGlP/Y4rB/aCuflbrBpgIBKQr5kJEun7wX8jtChMz4KjIKziOh4A11GrMS5Vbxf
	 Q5Yj+H9QwK+OIAvyaBa7CoDGCqBBhtb7ZHa8B8429K461JUH2wwFY9xmNBGQx7kRnZ
	 U8EDmH7VJd4AiD4K0FwYe70itGemYFp2f7Vuop0kX4nHcouSgh0vyxkmW+HNGMMOk4
	 uFdxBqBMYAIFA==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94999a08973so28230385a.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:02:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGPBtuaUxIBeGueEatDZn4D0rjsyZCGgTdn8t3QuQoLdwOD24rtRoPReFDOxKGaeeV6ePf8+63P+A==@kvack.org
X-Gm-Message-State: APuU4Z9mh21SGaUI7I44QG0qd5S09ZcisPNLxC51hdlWC5bDMtqDc42N
	CJzVgZuxxd05foXOslY+jNpGtp6amC4bw/Af95tBfcfeVqAfipgax/6k57+UZeHtc+KRYNRyZzN
	FGtBslKhSPc4FgjcTOC/JLzMjhmjqqG8=
X-Received: by 2002:a05:620a:170e:b0:939:6dea:4f1b with SMTP id
 af79cd13be357-94ae6dad8damr64507885a.49.1796940156589; Thu, 10 Dec 2026
 14:02:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
 <20261209143133.4163015-3-liuxiang.277@bytedance.com> <sashiko-outbox-261306@kernel.org>
In-Reply-To: <sashiko-outbox-261306@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Fri, 11 Dec 2026 06:02:25 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wO6MeMSabn83jbZb25Wbc2jiCNo8Qo25AfvUfMTsBh1Q@mail.gmail.com>
X-Gm-Features: Aa3M54r4M7F4DFaeqpuyFZ-g90MCOj5xHqhtfiULF1cfmoFKLOE4ejbaJLvmwT4
Message-ID: <CAGsJ_4wO6MeMSabn83jbZb25Wbc2jiCNo8Qo25AfvUfMTsBh1Q@mail.gmail.com>
Subject: Re: [PATCH 2/3] mm/mglru: decouple min_ttl OOM check from per-memcg
 size threshold
To: sashiko-reviews@lists.linux.dev
Cc: Xiang Liu <liuxiang.277@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Kairui Song <kasong@tencent.com>, Bo Zhang <zhangbo56@xiaomi.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Yu Zhao <yuzhao@google.com>, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A0B9614000F
X-Stat-Signature: 175dr64hd1uf5ipe7hg1gtfnwod13exc
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796940158-57762
X-HE-Meta: U2FsdGVkX1/vdQ9FE/WgWnwfVZ815/kuL6pN21/ezIB/Sigj65aEjjUE2bwKRpYfnc0jcBzyuQjJHiQrG0Yz1ejUfkYiJgMztKmV8LH823wAweFz8pP1mssGQkCyZDCqD8yFRJRyFTrKWuGpbV4M+l5RESfA5NGljaciUd7GtSCGwF9inWcPc24BClO6Rwn82CjcMVOVwDtcol/mHaf1KU0+dO5IT+zERtbNnLXvF/9u/1HPKJ8SDfMWwXShCMYs0lI519SZQvHE3YTP/Rsq+oOsWsf0f4wRx6dF/3sRQKYK0x8bSaOmAJFNTxysJ/J68xrCou98u0H0/6n7i6m3Y7PVJhlYQrkZ8cIUhi/bbosvzuoWEAlxmDTZtWADSWGhBLZkbCkTKbAKqT+BIeWBLKdJwR0s8UV0buGPg9lfa9B9jiH22sx2mdvQy3iEOvEDH2VJSPchuZAOL/Ru3wrFwDd4/QyYiZ6CxS78dhbho6dxwBdLOvn0NYJc6BksO5LAuCJlsP9Yl5hwEe3Wm7ODMNcrZ9NUqqKfZC5hhPU8XF9hw/R3enVHlxb/UOY9pTdhcvVu8g14RvRwtNOuMAOJ2PxkQjg4NO8OfPI+PFj9RYHXjocIgS6o6g4wKk6jpjgf3dCps70uPUVyhlowSnBYM3gVQONNSDNzRryxckg/DYjlvMFGPgKq4FxM5U7vR+D5REjsnF7IKh4XKlgcwoQAQIj+h4niY/Enz3FdmVYJuk9+RzJrOx7SThW78cgjJ267EwwuS/3X3Sbtso7fhpkfmPESZbKA9qysahQv8DcPqxsnTB1ANZh3VHuPHwidtLbBeeHTTcYrztZBRVLTP98yYta07QrkZfu+kk0KbZkvbRUASD9Bs1t16M679Y+dK00rmRfqbDr0cwlQCOanGpbPO/PZBDycAaJp1m1dFYN++Sb2yqWDLlMkf9SR7vwj5zoWL1v9v0apkJcGVt+pVw9
 CBh1h6SF
 YvFJAnJDPZYZd46pCeEXoGXpyxKRGtiKNImDapFQalh1qc12UzNJxoxAcTg8eDmJ2Fxt/be+46EEOTi8xke+pMpeXW7m9ALtDSmZr9D54VYh91eCkiI4SiTBoVqenmhTYwlsjN795UxHhP8Uws/9W6siXhy3bbE7ju1YT0z2KtGM2qR7ceGt5KJTAnw7LekV2R+uNyqUA08z0oztz3si8mz9TU/djSADtOcZRbUSkRDyS7Nq8Y8j0VE1U/fB3rCxK30hhJ2smi/ATI5Eek2GcZG78A+kU6LdyJRGS56ZRYUdxtJnQCoaNol2SeHSc+vz/3PtijdpmHBBIUbNJtgqIzxHd9krkyaoqT3L07J99RDqJLvvfNxOEs6RQWDEps1D6F9XrnTqaq1vxXOXF3aVdKdLnLp3WGKt4zCjXnxsrexCMT7TGcKT+ite1FaH5nV+Z/LbkMKBrLUDxzGwKUvkejroP3WY7hxi1/3qLcPg08aHqCYHMpNXuDopiGDctn/WJZpG294FTsVHQz0jIBvTb7/5trmfx6mV7HSOwNMkwbIWqwOGLf0GiW1Cv6ANkCET5JhG3EkwmQBhC9aD62Q1o06qRabeETlmjPqmmhxf2/Yh0pxdsb2pA9wUEKM7MzvpRZaZYl5Y08fsAsgbv2N3H7Dez8VAUVH/bHRI5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 10:34=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] mm/mglru: small expired memcgs defeat min_ttl while kswapd
>   evicts young sets
> - [Medium] mm/mglru: 1-page expired memcgs permanently suppress min_ttl
>   OOM
> --
>
> commit 93547413185daff74cd346cdb51e5d99d8f110e9
> Author: Xiang Liu <liuxiang.277@bytedance.com>
>
> mm/mglru: decouple min_ttl OOM check from per-memcg size threshold
>
> This commit replaces lruvec_is_reclaimable() with lruvec_reclaimable_size=
()
> so lru_gen_age_node() sums evictable pages across all expired, unprotecte=
d
> memcgs and compares the node-wide total against MIN_LRU_BATCH instead of
> requiring each memcg to pass lruvec_is_sizable().
>
> Link: https://lore.kernel.org/linux-mm/20261203160122.1562883-1-liuxiang.=
277@bytedance.com/
>
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index fc8153cadeec1..35fc2d5e05938 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -4524,26 +4524,28 @@ static bool lruvec_is_sizable(struct lruvec *lr=
uvec, struct scan_control *sc,
> >       return total >> sc->priority;
> >  }
> >
> > -static bool lruvec_is_reclaimable(struct lruvec *lruvec, struct scan_c=
ontrol *sc,
> > -                               unsigned long min_ttl)
> > +static unsigned long lruvec_reclaimable_size(struct lruvec *lruvec,
> > +                                          struct scan_control *sc,
> > +                                          unsigned long min_ttl)
> >  {
> >       int gen;
> >       unsigned long birth;
> > +     unsigned long sizes[ANON_AND_FILE];
> >       int swappiness =3D get_swappiness(lruvec, sc);
> >       struct mem_cgroup *memcg =3D lruvec_memcg(lruvec);
> >       DEFINE_MIN_SEQ(lruvec);
> >
> >       if (mem_cgroup_below_min(NULL, memcg))
> > -             return false;
> > -
> > -     /* counting all zones to avoid premature OOM */
> > -     if (!lruvec_is_sizable(lruvec, sc, MAX_NR_ZONES))
> > -             return false;
> > +             return 0;
> >
> >       gen =3D lru_gen_from_seq(evictable_min_seq(min_seq, swappiness));
> >       birth =3D READ_ONCE(lruvec->lrugen.timestamps[gen]);
> > +     if (!time_is_before_jiffies(birth + min_ttl))
> > +             return 0;
> >
> > -     return time_is_before_jiffies(birth + min_ttl);
> > +     /* counting all zones to avoid premature OOM */
> > +     lruvec_evictable_size(lruvec, sc, swappiness, sizes, MAX_NR_ZONES=
);
> > +     return sizes[LRU_GEN_ANON] + sizes[LRU_GEN_FILE];
> >  }
>
> [Severity: Medium]
> Can 1-page expired memcgs permanently suppress the min_ttl OOM check even
> though kswapd can never scan them?
>
> balance_pgdat() only loops while sc.priority >=3D 1, and in
> lru_gen_prepare_scan() a 1-page memcg has total >>=3D sc->priority evalua=
te
> to 0 at every kswapd priority.  try_to_shrink_lruvec() then skips its loo=
p
> without evicting the page or aging the lruvec.
>
> Draining small order-0 memcgs at sc.priority =3D=3D 1 leaves 1 residual p=
age
> each because scan_folios() stops after 1 folio.  Once MIN_LRU_BATCH
> expired memcgs hold 1 page each, reclaimable reaches MIN_LRU_BATCH and
> suppresses out_of_memory() indefinitely while kswapd scans zero pages.
>
> [ ... ]
>
> > @@ -4572,16 +4574,16 @@ static void lru_gen_age_node(struct pglist_data=
 *pgdat, struct scan_control *sc)
> >
> >               mem_cgroup_calculate_protection(NULL, memcg);
> >
> > -             if (!reclaimable)
> > -                     reclaimable =3D lruvec_is_reclaimable(lruvec, sc,=
 min_ttl);
> > +             if (min_ttl && reclaimable < MIN_LRU_BATCH)
> > +                     reclaimable +=3D lruvec_reclaimable_size(lruvec, =
sc, min_ttl);
> >       } while ((memcg =3D mem_cgroup_iter(NULL, memcg, NULL)));
> >
> >       /*
> >        * The main goal is to OOM kill if every generation from all memc=
gs is
> >        * younger than min_ttl. However, another possibility is all memc=
gs are
> > -      * either too small or below min.
> > +      * either below min or too small in total.
> >        */
> > -     if (!reclaimable && mutex_trylock(&oom_lock)) {
> > +     if (min_ttl && reclaimable < MIN_LRU_BATCH && mutex_trylock(&oom_=
lock)) {
>
> [Severity: High]
> Does decoupling the OOM check from sc->priority allow small expired memcg=
s
> to defeat min_ttl while kswapd keeps evicting a young working set?
>
> If idle memcgs together hold at least MIN_LRU_BATCH expired pages in
> per-memcg chunks smaller than 1UL << sc->priority (with initial priority
> clamped to [DEF_PRIORITY / 2, DEF_PRIORITY] by set_initial_priority()),
> lru_gen_age_node() suppresses OOM.
>
> In shrink_one() -> try_to_shrink_lruvec(), lru_gen_prepare_scan() still
> shifts each memcg's size by sc->priority, giving those small expired
> memcgs a zero scan budget so they are neither evicted nor aged.  Instead,
> shrink_one() evicts pages from a large active young memcg.
>
> Reclaiming from the young memcg satisfies kswapd_shrink_node() and
> restores watermarks, so balance_pgdat() exits without lowering
> sc.priority.  On the next refault, the same untouched expired memcgs
> suppress OOM again, causing perpetual thrashing of the young working set.

This seems to be a pre-existing issue. We don't check min_ttl
for the memcg being reclaimed. It sounds like you're suggesting
something along these lines:

@@ -5660,6 +5660,12 @@ static int shrink_one(struct lruvec *lruvec,
struct scan_control *sc)
        if (mem_cgroup_below_min(NULL, memcg))
                return MEMCG_LRU_YOUNG;

+       gen =3D lru_gen_from_seq(evictable_min_seq(min_seq, swappiness));
+       birth =3D READ_ONCE(lruvec->lrugen.timestamps[gen]);
+
+       if (time_is_after_jiffies(birth + min_ttl))
+               return MEMCG_LRU_YOUNG;
+
        if (mem_cgroup_below_low(NULL, memcg)) {
                /* see the comment on MEMCG_NR_GENS */
                if (READ_ONCE(lruvec->lrugen.seg) !=3D MEMCG_LRU_TAIL)

I'm really not sure we want to give it these semantics. The current
min_ttl protection has rather weak semantics: it provides a coarse
heuristic for triggering OOM killing rather than strictly enforcing
TTL protection for each individual memcg.
Strengthening these semantics could have far-reaching implications.

So I'd really suggest keeping the existing loose semantics while
addressing our problem (many memcgs have reclaimable pages, yet
size >> sc->priority (12) evaluates to 0, leading to premature OOM).

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 5f95176f7969..dcfc88934876 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4517,7 +4517,7 @@ static void lruvec_evictable_size(struct lruvec
*lruvec, struct scan_control *sc
 }

 static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control *=
sc,
-               int max_zone)
+               int max_zone, int priority)
 {
        unsigned long total, sizes[ANON_AND_FILE];
        int swappiness =3D get_swappiness(lruvec, sc);
@@ -4526,13 +4526,13 @@ static bool lruvec_is_sizable(struct lruvec
*lruvec, struct scan_control *sc,
        total =3D sizes[LRU_GEN_ANON] + sizes[LRU_GEN_FILE];

        /* whether the size is big enough to be helpful */
-       return total >> sc->priority;
+       return total >> priority;
 }

 static bool lruvec_is_reclaimable(struct lruvec *lruvec, struct
scan_control *sc,
                                  unsigned long min_ttl)
 {
-       int gen;
+       int gen, priority;
        unsigned long birth;
        int swappiness =3D get_swappiness(lruvec, sc);
        struct mem_cgroup *memcg =3D lruvec_memcg(lruvec);
@@ -4541,8 +4541,12 @@ static bool lruvec_is_reclaimable(struct lruvec
*lruvec, struct scan_control *sc
        if (mem_cgroup_below_min(NULL, memcg))
                return false;

-       /* counting all zones to avoid premature OOM */
-       if (!lruvec_is_sizable(lruvec, sc, MAX_NR_ZONES))
+       /*
+        * Count all zones and cap the priority to avoid premature OOM
+        * when small memcgs have a zero scan budget at high priorities.
+        */
+       priority =3D min(sc->priority, DEF_PRIORITY / 2);
+       if (!lruvec_is_sizable(lruvec, sc, MAX_NR_ZONES, priority))
                return false;

        gen =3D lru_gen_from_seq(evictable_min_seq(min_seq, swappiness));
@@ -5681,7 +5685,7 @@ static int shrink_one(struct lruvec *lruvec,
struct scan_control *sc)
        if (need_rotate)
                return MEMCG_LRU_YOUNG;

-       if (lruvec_is_sizable(lruvec, sc, sc->reclaim_idx + 1))
+       if (lruvec_is_sizable(lruvec, sc, sc->reclaim_idx + 1, sc->priority=
))
                return 0;

        /* one retry if too small */


DEF_PRIORITY / 2 is also the lower bound for sc->priority in
set_initial_priority(),
assuming the following clamping is intended to work as expected:

sc->priority =3D clamp(priority, DEF_PRIORITY / 2, DEF_PRIORITY);

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143133.41=
63015-1-liuxiang.277@bytedance.com?part=3D2

Thanks,
Barry

