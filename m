Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91CF3606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 09:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRWWA5/1
Received: by kanga.kvack.org (Postfix)
	id 7F1226B00EF; Wed, 23 Dec 2026 04:28:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A20F6B05B0; Wed, 23 Dec 2026 04:28:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6B7226B05B2; Wed, 23 Dec 2026 04:28:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 077C86B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 04:28:14 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6D196A843B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:28:13 +0000 (UTC)
X-FDA: 85574721666.26.6CA976B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 4E241A0003
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:28:11 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BRWWA5/1";
	spf=pass (imf15.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798018091;
	b=jWnRweBT3TzN673Y9Q88jD+ZF6ajTo+HZFtCDdRE24wFWg+ZmM7bqXHaCgJ3IFahTbryOK
	G592kn/pKm1fsD8YrW6Wza8FYUeqkO8QV7Jx9z8+DuvHQd9CEVnAfAoKk3z1+Qq2UIaxvw
	entIpIuoi987Scwr++OwnhFLsRdRkjg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798018091;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F8UCLM4eiNxQiCjz5nSOy1wqCCnKu719SqOLNdcpyuo=;
	b=Il1koRcx3q76qAKWVuyQRiSO1WSCs6BAC8Wp4z3tNVmdkImZgsmlJx9Q08dUn6DpjIZjQC
	T8ts3/ZGWOoUHjJdksCNujWzPm5D3w/BcUGYjVHlf2+Qpp1+FA2HK+bKm8HNGbT0M81RkC
	5qepVRAeh1uqKQ25DD4/r/JoInqxLDU=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BRWWA5/1";
	spf=pass (imf15.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B4123436C6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:28:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93BFA1F000DC
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 09:28:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798018089;
	bh=F8UCLM4eiNxQiCjz5nSOy1wqCCnKu719SqOLNdcpyuo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BRWWA5/11ysCd8R/JEyWvhVgt/QNMvfSeeLxPwJShs5f6XhsBQcdD6ctBaV4AxzMs
	 iKLjEfdEQTFSfEKKw/e0XyL9ytFMWHsRkc6KcX6l7XKnk0mqJgJF/s69zYVbVCidLw
	 5ftpfcgsJ2ansdrS1p/Wewu4B5/VWXU3PGsvPSeS28BTFHozvHhWBppoWaexfke3az
	 IacHMgyTRztw9eduPg33LCCJFsdLwdiqEfVePm5QAY6iwqY48M7jG4EAeTCBSd8+W4
	 6YVWBorVQaldH1R1OrtXQ0T6fCRliNV5Dy3bsm2jpPTDvWJgo1/7cDfbZ/hWi6NE2A
	 g5h47hum7+ecw==
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-9545d18b1bdso181129685a.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:28:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErET0L3zwnBrvw+JtdrVeR7vPsa4pkMprlk6CRfpQR4u0RQUBW80fG9N5AlFsXCtae3gag1lxvKF1g==@kvack.org
X-Gm-Message-State: AB4q+uH6jNheVlmeECDdmc4R8ggrAqQUIThRTOoLnR32jx391X2ExlCd
	kNlkwBYS8iwqUd4YTCnWo9vr0rv33ie/76kEJYJwoUcO3tI+at1g3/yAFXe0A0nsII5oY0H8zVr
	iWyeiPm5NtfCS8Ho+GxwlkWb3VLyRfzM=
X-Received: by 2002:a05:620a:440c:b0:93f:5ac:14a0 with SMTP id
 af79cd13be357-9562b93e0edmr854390385a.67.1798018088922; Wed, 23 Dec 2026
 01:28:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223090325.2137720-1-ruanjinjie@huawei.com>
In-Reply-To: <20261223090325.2137720-1-ruanjinjie@huawei.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 23 Dec 2026 17:27:57 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yKexhDoDSULjFYFRqngV8zr_PNnT3R7LfUYm2N_2AoNQ@mail.gmail.com>
X-Gm-Features: Aa3M54rUsWLlRyeLbgHkiyY2megvlH8HyM7zV6090F-gTYZ9aM0__s45kC-ahaQ
Message-ID: <CAGsJ_4yKexhDoDSULjFYFRqngV8zr_PNnT3R7LfUYm2N_2AoNQ@mail.gmail.com>
Subject: Re: [PATCH -next] mm: name the recurring memcg reclaim decision helpers
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: akpm@linux-foundation.org, kasong@tencent.com, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, baoquan.he@linux.dev, 
	baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, mhocko@kernel.org, 
	linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: ipk5aeexrreiccsd5htgxc564w9cosym
X-Rspam-User:
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4E241A0003
X-Rspamd-Server: rspam01
X-HE-Tag: 1798018091-507424
X-HE-Meta: U2FsdGVkX19K2gtD889ZD7jYeTE20KBPgHWncU6R4M9LCpEUw6Nancz9nzzgWD90XPJEjbyNZEaykqkkeWqgBfJPlxtRSttU/vDeRGDHBvUjnp+RHG12PlywurCLawm1W23awjeDtYQJxX9Xn8vfddTOZOlobPLD2Y69aKWmyfd9fqeoNF9HvYX6b6x8LMAvfBMxwUn1JFGjTDmwV1cJQMLKZOjlGGXJj+zKD8fGPcdMxMftQ1Rt9s6IKqZC+WlPGQjbTzvISlPVqFHoBMZ/Guv1w0Vs/lC/47IOyChu/FQw7WOnGY86gdepHl6ORdSyc3gbalo9w2Hp07ePSY80cBtsxpdLGSHMC96vktdKLfrwZ/Q4QiMpO7t597nVz5gsfppMMVPJUkEj0mn+rHodhKIcXSqa5eSyQnBWLgr1RoILJ361PEW1Z3kUNqqovbLLs3eT+DWsMnjns7gJptE64ENOBIKyWWN7+RROhjM9rFOvPQ9EuBhZsCi8b5Vo/3PxF2lzzsUi3FtewLYLhotDhRbk0zp3n5BM9b8WN2bxQC8L0NJT/0S2ddhR5Kk3Kw3AX4l5E84IDfGsWvtde8yhWz6z6gJvqXRzvckAH2GHEg1HWCoghoPFVb6Fg0tK69/8StbtXvpJY+Hlujdeb6qX8fsRvsJvwX4pDwuiJpm2eN/dIpVW8qBFhVexlVqJ7omC8/bhFB2SgHlRSv1TLt/QVlCTPqceCNWprXGLfYMG61BR7APryUDuxGPDZX8MhNpbpv0cILNyULZ0cXI4jOjTJcbfjE45I7MK8I+oLLkmI1Y/nN1cClh4m8/0Jjyr7R07qi+qia/yhCBvuKf7VNoFJL2/Jq/pnmCxRKGLMnz7YZN0V+FmSZitOYj9ufFQe9bsiyb4d6SMqdU1hQoqc2cSeV8GbBFKbL2iq6P16rUqUsPyyKhnJYGZdW9qFMAaFNc0p62SQob1s8f2uKrGF2f
 Kjy3jfqz
 sRyemNWdeyZsMpVbb4jVsqrHcDVzm3gwAJ83bg6OdT0Djd/XiPuFDJVs2XJ4Sd6GNolHFFiA12q8d31jsdrXdPUURsfPq2S9So9Jbz0Kymo34hxSzSxeGzoMLfYZdawAPX5aRwHhR+EDNXpPE5rWLcq9slqG6FzXNdXHFOyh0OPnztMZ2SgLXS4SeNwnSamWUoHsS1/9mauQ2Y1IPne6ykSOAiLNN44Xo6uu4Ibx8KEuo4XumMv1eRZFnEVkRFo+xNW97f9vUIisEctdSTsiRZISXptC6KNiaH8TgtcL6V7o4mNdcQ2Xjl22fb3sD4jabZ7wmKn7u0fOMZrV7w45ixuY2BENcRHnm1T1syuonVDcZp1su8DL1NmePYXshyUrrzXetlo0P25Q8IRUO4x7TKVZ+5wUgnxb8Qz7qfGicLxtd/dOlVeEHaTZRTI0hJr189SvhRkJwfi3wFzqNCT9JhFkDGr1t699851RIiv6wWDyV20DeptSxyEzlY8JGu5e/vrSy/2M1S8mrEUmZ92FZ1QjmvQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 5:03=E2=80=AFPM Jinjie Ruan <ruanjinjie@huawei.com>=
 wrote:
>
> The reclaim code open-codes the same memcg vs global choices in
> several places: whether to read lruvec or node statistics, whether to
> use the memcg swap limit or the global swap pool, and whether to read
> per-memcg zone LRU sizes or zone state.
>
> Pull these into named helpers declared in mm/vmscan.h
> (reclaim_lruvec_page_state(), reclaim_nr_swap_pages() and
> lruvec_zone_lru_size()) so the callers state the policy and the
> mem_cgroup_disabled()/memcg branches live in one place.
>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  mm/vmscan.c | 50 ++++++++++++++------------------------------------
>  mm/vmscan.h | 29 +++++++++++++++++++++++++++++
>  2 files changed, 43 insertions(+), 36 deletions(-)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index bd966d911f04..8b7d1ad687ae 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -272,17 +272,9 @@ static inline bool reclaimable_anon_is_low(struct me=
m_cgroup *memcg,
>         if (!sc || (sc->gfp_mask & __GFP_IO))
>                 return false;
>
> -       if (memcg) {
> -               struct lruvec *lruvec =3D mem_cgroup_lruvec(memcg, pgdat)=
;
> -
> -               anon_pages =3D lruvec_page_state(lruvec, NR_INACTIVE_ANON=
) +
> -                            lruvec_page_state(lruvec, NR_ACTIVE_ANON);
> -               swapcache =3D lruvec_page_state(lruvec, NR_SWAPCACHE);
> -       } else {
> -               anon_pages =3D node_page_state(pgdat, NR_INACTIVE_ANON) +
> -                            node_page_state(pgdat, NR_ACTIVE_ANON);
> -               swapcache =3D node_page_state(pgdat, NR_SWAPCACHE);
> -       }
> +       anon_pages =3D reclaim_lruvec_page_state(memcg, pgdat, NR_INACTIV=
E_ANON) +
> +                    reclaim_lruvec_page_state(memcg, pgdat, NR_ACTIVE_AN=
ON);
> +       swapcache =3D reclaim_lruvec_page_state(memcg, pgdat, NR_SWAPCACH=
E);
>
>         return swapcache < (anon_pages >> 6);
>  }
> @@ -298,24 +290,14 @@ static inline bool can_reclaim_anon_pages(struct me=
m_cgroup *memcg,
>                                           int nid,
>                                           struct scan_control *sc)
>  {
> -       if (memcg =3D=3D NULL) {
> -               /*
> -                * For non-memcg reclaim, is there space in any swap devi=
ce?
> -                * And under GFP_NOIO, is there enough swapcached anon to=
 make
> -                * scanning anon worthwhile?
> -                */
> -               if (get_nr_swap_pages() > 0 &&
> -                   !reclaimable_anon_is_low(memcg, nid, sc))
> -                       return true;
> -       } else {
> -               /*
> -                * Is the memcg below its swap limit, and under GFP_NOIO =
does
> -                * it have enough swapcached anon to make scanning worthw=
hile?
> -                */
> -               if (mem_cgroup_get_nr_swap_pages(memcg) > 0 &&
> -                   !reclaimable_anon_is_low(memcg, nid, sc))
> -                       return true;
> -       }
> +       /*
> +        * Is there space in any swap device (or, for memcg reclaim, belo=
w the
> +        * memcg's swap limit), and under GFP_NOIO does it have enough
> +        * swapcached anon to make scanning worthwhile?
> +        */
> +       if (reclaim_nr_swap_pages(memcg) > 0 &&
> +           !reclaimable_anon_is_low(memcg, nid, sc))
> +               return true;


Maybe we can simply do the below, then we can always use
mem_cgroup_get_nr_swap_pages().

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 1ebc9330aeae..58df35c92a08 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6092,6 +6092,9 @@ long mem_cgroup_get_nr_swap_pages(const struct
mem_cgroup *memcg)
 {
        long nr_swap_pages =3D get_nr_swap_pages();

+       if (!memcg)
+               return nr_swap_pages;
+
        if (!mem_cgroup_disabled() && !do_memsw_account())
                nr_swap_pages =3D min(nr_swap_pages,
page_counter_margin(&memcg->swap));

Or Perhaps we could simplify this one as follows:

diff --git a/mm/vmscan.c b/mm/vmscan.c
index fa0245a07caa..db7ff87a5dec 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -298,24 +298,18 @@ static inline bool can_reclaim_anon_pages(struct
mem_cgroup *memcg,
                                          int nid,
                                          struct scan_control *sc)
 {
-       if (memcg =3D=3D NULL) {
-               /*
-                * For non-memcg reclaim, is there space in any swap device=
?
-                * And under GFP_NOIO, is there enough swapcached anon to m=
ake
-                * scanning anon worthwhile?
-                */
-               if (get_nr_swap_pages() > 0 &&
-                   !reclaimable_anon_is_low(memcg, nid, sc))
-                       return true;
-       } else {
-               /*
-                * Is the memcg below its swap limit, and under GFP_NOIO do=
es
-                * it have enough swapcached anon to make scanning worthwhi=
le?
-                */
-               if (mem_cgroup_get_nr_swap_pages(memcg) > 0 &&
-                   !reclaimable_anon_is_low(memcg, nid, sc))
-                       return true;
-       }
+       long nr_swap_pages;
+
+       /*
+        * Check whether swap space is available and, under GFP_NOIO,
+        * whether there is enough swapcached anon to make scanning
+        * anon worthwhile.
+        */
+       nr_swap_pages =3D memcg ? mem_cgroup_get_nr_swap_pages(memcg) :
+                               get_nr_swap_pages();
+
+       if (nr_swap_pages > 0 && !reclaimable_anon_is_low(memcg, nid, sc))
+               return true;

        /*
         * The page can not be swapped.

>
>         /*
>          * The page can not be swapped.
> @@ -355,12 +337,8 @@ unsigned long lruvec_lru_size(struct lruvec *lruvec,=
 enum lru_list lru, int zone
>         int zid;
>         struct zone *zone;
>
> -       for_each_managed_zone_pgdat(zone, lruvec_pgdat(lruvec), zid, zone=
_idx) {
> -               if (!mem_cgroup_disabled())
> -                       size +=3D mem_cgroup_get_zone_lru_size(lruvec, lr=
u, zid);
> -               else
> -                       size +=3D zone_page_state(zone, NR_ZONE_LRU_BASE =
+ lru);
> -       }
> +       for_each_managed_zone_pgdat(zone, lruvec_pgdat(lruvec), zid, zone=
_idx)
> +               size +=3D lruvec_zone_lru_size(lruvec, zone, lru, zid);
>         return size;
>  }
>
> @@ -3218,7 +3196,7 @@ static int get_swappiness(struct lruvec *lruvec, st=
ruct scan_control *sc)
>                 return 0;
>
>         if (!can_demote(pgdat->node_id, sc, memcg) &&
> -           mem_cgroup_get_nr_swap_pages(memcg) < MIN_LRU_BATCH)
> +           reclaim_nr_swap_pages(memcg) < MIN_LRU_BATCH)
>                 return 0;
>
>         return swappiness;
> diff --git a/mm/vmscan.h b/mm/vmscan.h
> index a2c7e5446f97..aa0ad2c9ebcd 100644
> --- a/mm/vmscan.h
> +++ b/mm/vmscan.h
> @@ -3,6 +3,7 @@
>  #define _MM_VMSCAN_H
>
>  #include <linux/gfp_types.h>
> +#include <linux/memcontrol.h>
>  #include <linux/mm_inline.h>
>  #include <linux/nodemask.h>
>  #include <linux/swap.h>
> @@ -119,6 +120,34 @@ struct scan_control {
>         struct reclaim_state reclaim_state;
>  };
>
> +/*
> + * Named helpers for the recurring "is this a memcg reclaim or a global =
one"
> + * decisions, so callers do not have to open-code the mem_cgroup_disable=
d()
> + * and !memcg branches.
> + */
> +static inline unsigned long reclaim_lruvec_page_state(const struct mem_c=
group *memcg,
> +               struct pglist_data *pgdat, enum node_stat_item item)
> +{
> +       if (memcg)
> +               return lruvec_page_state(mem_cgroup_lruvec(memcg, pgdat),=
 item);
> +       return node_page_state(pgdat, item);
> +}
> +
> +static inline long reclaim_nr_swap_pages(const struct mem_cgroup *memcg)
> +{
> +       if (memcg)
> +               return mem_cgroup_get_nr_swap_pages(memcg);
> +       return get_nr_swap_pages();
> +}

I find this even less readable than the original code. I don't think
we need this extra layer of abstraction.

> +
> +static inline unsigned long lruvec_zone_lru_size(const struct lruvec *lr=
uvec,
> +               struct zone *zone, enum lru_list lru, int zone_idx)
> +{
> +       if (!mem_cgroup_disabled())
> +               return mem_cgroup_get_zone_lru_size(lruvec, lru, zone_idx=
);
> +       return zone_page_state(zone, NR_ZONE_LRU_BASE + lru);
> +}

I'm not convinced that introducing lruvec_zone_lru_size() makes
the code more readable. The open-coded version is already readable,
and there is only one caller.

I'd prefer to defer this until we have another user.

> +
>  #ifdef CONFIG_LRU_GEN
>  /* Number of pages of @type in generation @seq below @max_zone */
>  static inline unsigned long lruvec_gen_size(struct lru_gen_folio *lrugen=
,
> --
> 2.34.1
>

Thanks,
Barry

