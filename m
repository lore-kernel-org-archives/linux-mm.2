Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53D9B606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 12:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lxg1xvlx
Received: by kanga.kvack.org (Postfix)
	id 64DC76B00EF; Tue, 15 Dec 2026 07:36:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FECF6B05B1; Tue, 15 Dec 2026 07:36:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5142A6B05B2; Tue, 15 Dec 2026 07:36:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1D7CE6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:36:37 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 7335E1606D2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:36:36 +0000 (UTC)
X-FDA: 85546165992.01.C3C4810
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 664D718000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:36:34 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lxg1xvlx;
	spf=pass (imf06.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797338194;
	b=lBFckbQiALwgULY5nh34+lf+DeRdL2G0mMjfgp5JeIltZSSz/HxjCLU2QT88U8YXZGjh08
	sk+6XZznTuNzReirmjaqiAdYbrd4wBLyFu80amj8g+X6YQ9TfN070+o6WguzDAapEvDp+o
	gI90nqf/Pwd7grkNfhthpJjxCvOrbKQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797338194;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IHxcGzsVyDKTPiNOluQlDsLtpvYdo3vhiaR4Cy/0qk4=;
	b=dBMoJ6rt88vFjAyqWY8SrijEd24Ortbmc1yYRyJ6KeXqzLoMayouRDYf3sNht5Ik47aQfO
	0vY2IMmVakI3ohr/vbQuce8JYlfHBlR8oQsU5UXlbMgczaAISuPCmNGtPw+4mornFRew2/
	zZi51lvAdyGRf6F4+UKEN8hLdP0/lrk=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lxg1xvlx;
	spf=pass (imf06.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9035345439
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:36:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76B701F0156F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338193;
	bh=IHxcGzsVyDKTPiNOluQlDsLtpvYdo3vhiaR4Cy/0qk4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Lxg1xvlxPTzu4Fj7jiKO2pZQ8BIi5c9abWdw/6OixCzGGXQucbtmnozKOmZYxnZHv
	 o9iWGapcTwxBAfopsthqKUxpLLxLtOInAiGu64f9dfdrmpQIz+10dKywO8n/hEJSYy
	 i29CXWH7M/ydWCwCbHjM9hHBOOj5qONhaW1rYSaQ7vESEhY6dKf25JDtF1TvAERzwD
	 uIXnKG6mZ8Ecr+EnO8x5vbmklde8yMI/ndv4Uw2330zdr7J4bxrwpapOuCjJoI8d2u
	 uTTyZe29UuCc1mQsYptgDqxeuiotuFqXVr+7TowEX/OL/s188FpNzSeXBs6ULP8B4M
	 u8HJoHvLwRBUQ==
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94b0803169eso78399385a.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:36:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFsv0z32ktAkSimLC8uD0aeExqYRI3L0y0h6Scy4iQ26VfGEiCBI9dqP7qQQvy6M0uJ1RVekmvxdw==@kvack.org
X-Gm-Message-State: AB4q+uF7wEomMvuW4oJd5iOlBF+m40HCd4mTF5UmxWISQPY7jFnlJxcl
	wPNhOeIVZfO1vTDzB1N/5G0/2mGFUC2HqpWDEoZ8zGH7xeTEN/nRot8Oo/hMs1v/csI+/OOsD70
	/k9AkxMbcYU/TulknH6CrqGatLQSG6ss=
X-Received: by 2002:a05:620a:7081:b0:94c:985f:d64b with SMTP id
 af79cd13be357-94c985fe92cmr955151085a.62.1797338192827; Tue, 15 Dec 2026
 04:36:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <sashiko-outbox-267925@kernel.org> <20261214073223.78788-1-baohua@kernel.org>
 <sashiko-outbox-270131@kernel.org>
In-Reply-To: <sashiko-outbox-270131@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 20:36:21 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zsa-scPKCOSabgA6AXwu2nJHChdnozN+R+GOEbMp70gw@mail.gmail.com>
X-Gm-Features: Aa3M54rPidj2Tkwek66cjxUWBNR7gso_co1r48FUf_r24ossE_EJZEKZf89vmJg
Message-ID: <CAGsJ_4zsa-scPKCOSabgA6AXwu2nJHChdnozN+R+GOEbMp70gw@mail.gmail.com>
Subject: Re: [PATCH v2] mm/mglru: reparent without aging the parent memcg
To: sashiko-reviews@lists.linux.dev
Cc: akpm@linux-foundation.org, axelrasmussen@google.com, 
	baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, david@kernel.org, 
	hannes@cmpxchg.org, harry@kernel.org, kasong@tencent.com, 
	kunwu.chan@gmail.com, liam@infradead.org, linux-mm@kvack.org, 
	mason@kernel.org, mhocko@suse.com, mkoutny@suse.com, muchun.song@linux.dev, 
	qi.zheng@linux.dev, ridong.chen@linux.dev, roman.gushchin@linux.dev, 
	rppt@kernel.org, shakeel.butt@linux.dev, tj@kernel.org, vbabka@kernel.org, 
	weixugc@google.com, yuanchu@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 664D718000B
X-Rspam-User:
X-Stat-Signature: 65wu4hxwh88jr7fpfg7hb69uw56zephj
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797338194-920426
X-HE-Meta: U2FsdGVkX1/GrEKu1SnuoTRPsE7GaLiSmnCUuDhKGHpE+nq1jQQTDSJ6EFR3AKUDF89QSKijsGjKHMw/MXIG00KIl/Yx5zo9Ky5Mna0ilk9l9pZgTq/dIEths5yPCo3a4PTTL/oA9FEthaKPDC28xTv4bAV5LPZqmUL9zpwOU9lt6603vcZEebWZoqtN1le3rGsF0P/qzZrsf/NLTzQeao15KdZByeXZEUHEiYXqD84/JLLfldxMHvgmNQsJEZonsYmHzHImlDfSeKrXA+0cQ0IknW6/luoYWUvkoFA6yC8MoVsaKr5ZeYydZS7lps8vX/Y7J58zQ4+pxUWfEFXuNVTMx6nAgU2G+gj1eRVJEi+N3JERwkprRYiGwWnTXjZHL8lO6s7/vvXcgIT/SVkSbgoORuqXucd0FE3yZQQhPFXDLOvKO73WI8nCNmPtv5HByYRzoqxDFEshdBcZU5xqthna/2YKrXJR7xt/CsnnzEZDdGQw/NuDboodC/a+hgis40FbVH7os7UIhkKQFjs2pVkyrlTC+u/0F2m1arxl0gzzpuGOT+7JFNn7aJ5XuflzQ0krrjUvbAdyFvpelThLeiarQqGVVshvRXmv/0dOE1InBvlyj78p9VKlCKXBPRTiX4qVdGUFBGXY6lPnk3FnsLAGg3TbkNBLDoz5aLefSp/LEAQVK3VRzUELgrX7StZGpbraQBILpoPuAG1YG3JVkVdksFBDN/7+oixgKpmJaRXuxL7F2ygkN7+Kp/v370YLXnwg6QPC0l/l5WwXULfJ+ZZI5A92E1MMU+t/XeOqxVepHAwtZ4xISIvX103My2aF0xN6YTqoJPfbrAPDZyIh/XGY2C5Rkj4ewJa8/oC+HvrT6M3MKJw7Xe3miVtSgVAexZ5QldfKI8etra5cloSScHGngYYwQaLCdmJm3dzW003E2LEWNfkVqPAqOGWCsYxuUqS8rZk9PXjgaK1PxZB
 HmvcAM5b
 2AyfGTbp3OYrfd8DleLJRSo/3YuzWsorX1hf+5Iwvoj2JWytnOyD3eOAaoD/HKfnFkBwP2YWQ/+a67IT4cEJ4uQ+XM69R633p6oj2RF3MD6KtqqTAj4ythJPbnJpD9DdiEhBtCpGojyvv06bQpQgrcMoNBXoH8817pzZfFPRMOKvRmaYth+Wh/4QJnJLrPTOp0Cl59QkvK7NuGMcZBAu9F4MhAheyYdAy1bncws/M5Yp48oAs5pp2WvxQJPJ1iHp9JG3SdWix8TH3n78zNCPDa+M3vJ3Nq7a4jl/XjVBueLzNLE2B3TaPOfDp2JMscpNXf4qA3JUxkZYk/E9kMSWYqsRWjvbmqKgANDJPMGxRrMqdVR/PVTaOvWsuH/ptavv3inFcrv64YOdohwaVM85xEkCeQg9q3B6AX6hbUjp9C/TSonZNxFQqtaCT7SB2geAbfC0bPiXBm30NRaqmq9db/SKdeI3fre/mdCGio5dMGtIZfke0uH8/x5kW0DJ8jlmY8rvZQjfP/0wUzEDUohvwtmICWAAtf5iYwjP4qwIUf32MJ+Q+ewVTVn6pX21I9XuleOmrH7rU5QGb9StcoIJM9QRa53GO4RwtY4KUDa96V+gQu/fVeFLxmh4RX6gXVYKnlUbuwcITS8mY/IrbnGOqpb1ruB1R/3pdmewp
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 3:32=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] mm: drained aging in try_to_shrink_lruvec() leaves reparented
>   folios stranded
> - [Low] mm: commit message misstates swappiness and AGING_PRIORITY
>   threshold
> --
>
> commit 3e66c99ac6700117537ca2cea37a9cab5e0090d7
> Author: Barry Song (Xiaomi) <baohua@kernel.org>
>
> mm/mglru: reparent without aging the parent memcg
>
> This change allows drained aging in try_to_shrink_lruvec() at extreme
> swappiness values once sc->priority reaches AGING_PRIORITY or lower.
>
> > - At swappiness=3D0, a parent memcg with no file folios may receive fil=
e
> >   folios through reparenting.
> > - At swappiness=3D200, GFP_NOIO reclaim may still have a scan budget fo=
r
> >   file folios, but drained aging remains disabled.
> >
> > Allow drained aging at extreme swappiness once reclaim priority drops
> > below AGING_PRIORITY.
>
> [Severity: Low]
> Should this say swappiness=3D1 rather than swappiness=3D0, and "reaches
> AGING_PRIORITY or below" rather than "drops below AGING_PRIORITY"?

Oops, fat finger. Yep, it should be swappiness=3D1. But since this
is an incremental fix, I guess its commit message won't end up
in the final changelog, so it should be fine?

>
> At swappiness=3D0, evictable_min_seq() equals min_seq[LRU_GEN_FILE], so
> should_run_aging() already runs whenever fewer than MAX_NR_GENS file
> generations exist.  The case that misses aging is swappiness=3D1, where
> min_seq[LRU_GEN_ANON] holds evictable_min_seq() back.
>
> The diff also checks sc->priority <=3D AGING_PRIORITY rather than strictl=
y
> below AGING_PRIORITY, which matters because set_initial_priority() can
> start reclaim directly at AGING_PRIORITY (DEF_PRIORITY / 2).
>
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index e504acfed3f68..5d8f661fae31d 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -5560,12 +5560,12 @@ static bool try_to_shrink_lruvec(struct lruvec =
*lruvec, struct scan_control *sc)
> >       bool need_rotate =3D false, should_age =3D false, retried =3D fal=
se;
> >       int swappiness =3D get_swappiness(lruvec, sc);
> >       struct mem_cgroup *memcg =3D lruvec_memcg(lruvec);
> > -     /*
> > -      * Avoid aging the lagging, unpreferred type at extreme swappines=
s;
> > -      * rely on imbalanced aging once priority reaches AGING_PRIORITY
> > -      */
> > +     bool extreme_swappiness =3D swappiness <=3D MIN_SWAPPINESS + 1 ||
> > +                               swappiness >=3D MAX_SWAPPINESS;
> > +
> > +     /* Defer drained aging at extreme swappiness until pressure incre=
ases */
> >       bool allow_drained_age =3D sc->priority < DEF_PRIORITY &&
> > -             swappiness > MIN_SWAPPINESS + 1 && swappiness < MAX_SWAPP=
INESS;
> > +             (!extreme_swappiness || sc->priority <=3D AGING_PRIORITY)=
;
>
> [Severity: Medium]
> Can clean reparented folios beyond max_seq still stay stranded even with
> allow_drained_age enabled?
>
> Drained aging only runs when evict_folio_lists() sets *drained =3D true,
> which requires evict_folios() to return scanned =3D=3D 0.
>
> Consider swappiness=3D200 under GFP_NOIO reclaim with swap available:
> get_swappiness() returns MAX_SWAPPINESS while can_reclaim_anon_pages() is
> false.  Suppose anon is balanced, clean reparented file folios sit beyond
> max_seq, and one dirty file folio sits in [min_seq[LRU_GEN_FILE], max_seq=
].
>
> Each evict_folios() pass isolates that dirty folio and returns
> scanned >=3D 1.  shrink_folio_list() skips writeback, and
> move_folios_to_lru() -> lru_gen_add_folio() clamps its putback generation
> to lrugen->max_seq, so *drained is never set down to sc->priority =3D=3D =
0.
>
> Meanwhile, lru_gen_imbalanced() maps MAX_SWAPPINESS to MAX_SWAPPINESS + 1
> and ignores LRU_GEN_FILE, returning false because anon is balanced.  The
> same stranding occurs at swappiness=3D1 for reparented anon folios when a=
n
> unreclaimable anon folio sits in [min_seq[LRU_GEN_ANON], max_seq].
>
> Reclaim then repeatedly rescans the unreclaimable folio without aging in
> the clean reparented folios, risking premature OOM or allocation failure
> despite available clean cache.

It seems you're describing a rather extreme case where:

* swappiness is set to 200;
* direct reclaim targets only the parent memcg;
* all file folios within the only remained generation range of the
  parent memcg are dirty;
* the anon generations in the parent memcg are balanced;
* direct reclaim is performed under GFP_NOIO;
* no prior reclaim outside the GFP_NOIO context has triggered aging;
* anon still has MAX_NR_GENS generations, preventing the
  following condition from triggering aging, while file has
  only one generation left, containing exclusively dirty folios:

    if (evictable_min_seq(min_seq, swappiness) + MIN_NR_GENS =3D=3D max_seq=
)
        return true;

* no other memcgs in the system have reclaimable memory, and
  since all folios in the only remaining file generation of
  the parent memcg are dirty, reclaim makes no progress,
  eventually resulting in a "premature" OOM.

I really don't think it's worth adding another branch to
handle such an extreme corner case for this moment. In practice, we
use these extreme swappiness values for proactive reclaim,
and we don't use GFP_NOIO for proactive reclaim.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214073223.78=
788-1-baohua@kernel.org?part=3D1

