Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 180D8606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 22:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIYRtvZ4
Received: by kanga.kvack.org (Postfix)
	id 2F68B6B05B2; Fri,  4 Dec 2026 17:53:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A66E6B05B3; Fri,  4 Dec 2026 17:53:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 195516B05B4; Fri,  4 Dec 2026 17:53:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CFE206B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:53:18 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 5BB461C3F1F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:53:18 +0000 (UTC)
X-FDA: 85507803276.29.2B22856
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 78A484000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:53:16 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dIYRtvZ4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796424796;
	b=CBYxVA1dQUwCtStbl/8Vrxs8+zo8Q5fbpht9aN+vObcbrF1lJ1rsyviYyt28rn6ZXH+UWZ
	SBDNmxovfs05DeXXBPi/ZHaCyktLl+CCcxYyRUUHNSroDXneal46I4BnUO/LHDwYSt9bJE
	JOHPGXBtJ0jFoOIqq20xKfvoefiRYN4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796424796;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qPHZXbJmFWL/pV35CfAja0iGUosxroi71ghuE7lR1gM=;
	b=0BIy6Fi20yCvm4vcXxE1fy0uldIXouUh/TQHDK6abOYUcPtcOVVwcSmsxC+AxrFYsCOava
	Yf9TKd9rr8ACFK2qzOVZGd318meswG/Il+TPfxV7tAEHaEw6E1UVM0qYlLE2fFfgzWqR/x
	7q7/ZVFhgnRYzsk5DKTXRFwgD6v6P3M=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dIYRtvZ4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E8D8661268
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:53:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDA581F00A24
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796424795;
	bh=qPHZXbJmFWL/pV35CfAja0iGUosxroi71ghuE7lR1gM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dIYRtvZ49w69uCvllxA1T/AcYgsgszCzRQqV0R3XOFtE5NsmtPiYPiAh4Odd9Q6lO
	 j0ePNxJP5aAiC2oIJov9Hv8VwI73q/qKPNuKOAPKkZWzT5CsLivz4xjtWVi8jkGYor
	 i2zeFqTwIzd/ejIJYxNl5JShVACqmeszOupY7XhNNeJxh2YWGEboXyWMnH7Hvg9t5C
	 m/BGUC7fO2GTDHH7u2hKb6ECLUN+Fg/IUPL1d6rHhQpfHEM23YoCq+1h7rk6ulMJYS
	 l52uSpImMBtdeuvlocjU5OKElhFq662UWyQWc/a9Jl5+bON7fn3b4DFWdHTD5/nioE
	 GCvfUxByHQpTQ==
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d97dcfddso13107816d6.2
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 14:53:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFiCRVV1qc7B/phjVZx/RzXHNwSopCqH939KQY9xZ1slX5CveO0OHXJSunW6XPKEbo607pEI2+iKg==@kvack.org
X-Gm-Message-State: AB4q+uFtmxaIygw2HVYou4m9ziWB5Tc/J4T4fUEg/D5vg7Fy1qbDNkru
	CYJDVoU2YHWVjMEpk+IDiBzaDotseZIE7CJPAB7Pv8x4uN9dciF3VBhjZHJzTCzcs//4N0AEq4g
	sQb7NXsywL6nYuR5SShmLjl77lKLTrHU=
X-Received: by 2002:a05:6214:3d9b:b0:921:3a0b:673f with SMTP id
 6a1803df08f44-921e23b0874mr53884406d6.7.1796424794491; Fri, 04 Dec 2026
 14:53:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-mglru-fg-v8-0-64f81c876c15@tencent.com>
 <20261204-mglru-fg-v8-1-64f81c876c15@tencent.com> <sashiko-outbox-248361@kernel.org>
 <axIMH9p09G3jZPSr@KASONG-MC4>
In-Reply-To: <axIMH9p09G3jZPSr@KASONG-MC4>
From: Barry Song <baohua@kernel.org>
Date: Sat, 5 Dec 2026 06:53:02 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xn1kB8K72VNsNjVuXpLWLU1oucS=A2-n2zKawgjN=ZrA@mail.gmail.com>
X-Gm-Features: Aa3M54obX_VUjX18pY9jAxWofk8jFuZwxhqlbQbbnHFaS7UET2-SXl2CqHzysdc
Message-ID: <CAGsJ_4xn1kB8K72VNsNjVuXpLWLU1oucS=A2-n2zKawgjN=ZrA@mail.gmail.com>
Subject: Re: [PATCH v8 01/19] mm/memcontrol: allow update of LRU statistic
 without holding LRU lock
To: Kairui Song <ryncsn@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, Kairui Song <kasong@tencent.com>, linux-mm@kvack.org, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Nico Pache <nico.pache@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Zi Yan <ziy@nvidia.com>, 
	Gregory Price <gourry@gourry.net>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, Hugh Dickins <hughd@google.com>, 
	SJ Park <sj@kernel.org>, David Rientjes <rientjes@google.com>, Yu Zhao <yuzhao@google.com>, 
	Vernon Yang <vernon2gm@gmail.com>, Zicheng Wang <wangzicheng@honor.com>, 
	Tal Zussman <tz2294@columbia.edu>, Xiang Liu <liuxiang.277@bytedance.com>, 
	Ehab Ababneh <ehab.ababneh@intel.com>, Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, 
	Lian Wang <lianux.mm@gmail.com>, Joanne Koong <joannelkoong@gmail.com>, 
	Kunwu Chan <kunwu.chan@gmail.com>, Hui Zhu <hui.zhu@linux.dev>, 
	Maxim Muzafarov <maxmuzaf@gmail.com>, Tianyi Chen <hi@tychen.cc>, Aveline Noir <jm5905938@gmail.com>, 
	damon@lists.linux.dev, Ridong Chen <ridong.chen@linux.dev>, tj@kernel.org, 
	mkoutny@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: gi37nxb4z358p18a1fswzm96gy1r97da
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 78A484000E
X-HE-Tag: 1796424796-313264
X-HE-Meta: U2FsdGVkX1+isNfuTqUZZqgCc8ikkFDLfVCWgjbWAJNFsEKxFZp0Bso1wREAZAcYOnqNOa1ISuJcD91jdqYmq77FOc90TZXNPuS3SVopTyfx2En70R0c0AuxOv/HWu2YIUpfFlT9kF477cqBMjRzFLNFMPN/98KTKPpl8nq4CoCmGsiF6gBG2IKUMXTsvCYM7wm3XPZex2J05h3XeT2iaXpo70t0+y2UEKQUjaM7WAF845uKnxCqWiptp4xxoBMF//JNaRo466nwzEMQOfWxxExuIk778TbiJd1pdecqQeHqrtWqWqn2V/EeRWIpKDnEyGrxXqQuCf+OVkyUlMBpQhDztl8QtOlpil0ptPy7rHFglXQW0Jjj2FGRIZ1TAz7RP14WEi19mpwgILrHxkpgkaCuVlyZigmj4Queq9QkSWuf+WG+pB/MS/H9q/6crsjS9Isf3/AgoVWEOZTbyT1R9oMabH12hzr0qx+RItNXXDf7t10I+rz76HqYtRbg8YZFl8LRYUDJwJuh9x9F8jUbyot7WaxScUckvH6GYn4sVYwbAMGAHYItAPY3ll0nhDspyIm0UaUIFdqiKPkRYnyt6vV1Jkdyqq5cD5ZPG/63xdSL8zflC9f5C4TlIycOCllc8SGmihdgxgzFV6EpDebrbEMtrS3zmX4B5AAVapRPPjhLdSWI9MOq4aLnh597oeMooqet2xsdv9yMQbtUnKQXXqZtAMNEdR+ssykrr7Y5ue27YECFRlsXXvwpzPYwvj0w2tBIWSXmkH64YWuj0PrKogW5m/vNusAJrqFqdgiuW/ov6evD3IwDSXaaQkZp+/Xmr2oSjkEu9T947SzhB/ogT0+9GXQ/Ld+DUCPj2c/5DrFvTjoMePqNulgrfEy61WMa/6nVoJxHMV5mA18h9cLRFl5UEzGbMAU81xpoT8vFEuwBouo8ffL7F8MOkHSQ7qbpAZUErcfCov/4rMwsGP+
 xH6NQ135
 kPSdYAvfWfEOC8Axa8IHjbkbr5LJL4/7TVRo//o2ckOS1Kg+XtSTG1wpN9zerWS4+d2EWyPbBn75aDSx2hS7NyhWYEwz4Al76Cc/IUwoLenW2U9TTwDxbmUviav8B1/PCzwoWSVKsU3NhujM2nduQ5FxHubqtjn0LQR12m+HhFjAZM4Tbpdjxg0WTKU53H5SuUy4kbXiWtyLcbQkBkjLxn0hwiQ8v5jxKWM3bMeM8PMNQM6QHL0BSF+Eu3g74mJLxV3uhH8IgGDH41d5nUgABmbtIrSytjANbf0xWTb4mu5670QRu/5Q2PZcaiJvoZBlYj8mh1w0wxcuFG/HtC3/OxHILhqxeHfv5/0Y3VbJ1TYDp+kLcDza9+XAqmwHbvI/aumyyi6iO8XopAuImmL8dEU0xIsFbF739tho5zG+MD9cSbIg4YuQDJZVqScduesuwx42oiB8KMx8ad24mnTl3kuY986wd4anLrN8WhgJdT1pTXb8QEg/JKCNTfpD35hDFpBK9mAoiwR/mHSZyLipffGVxXGpM48isNIr79+RkcrodJKpVKG7Pu+P0o6BO3WqBn2EgjUZJG9r83Wgy3pLro/LgeIzOiFzD3g7EkkrSGJQEaBhA7791EpJvCGtugDdlUk9Jc34hC7GXHSS56nJ23OFYtw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 2:27=E2=80=AFPM Kairui Song <ryncsn@gmail.com> wrote=
:
>
> On Thu, Dec 03, 2026 at 06:16:32PM +0800, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 3 potential
> > issues to consider:
> > - [Medium] mm: lockless LRU counter underflow wraps to ULONG_MAX on
> >   !CONFIG_SMP
> > - [Low] mm/vmstat: vmstat_refresh() warns on transient negative LRU
> >   stats
> > - [Low] mm: commit subject prefix mm/memcontrol: mismatches mm_inline.h
> >   diff
> > --
> >
> > commit a24f6a4c56faf2531e82abb1319104f85ad71220
> > Author: Kairui Song <kasong@tencent.com>
> >
> > mm/memcontrol: allow update of LRU statistic without holding LRU lock
> >
> > This commit adds __update_lru_size_lockless() in include/linux/mm_inlin=
e.h
> > so callers that do not hold lruvec->lru_lock can update LRU statistics
> > without relying on the lock disabling IRQs.
> >
> > Link: https://lore.kernel.org/20261029204157.117879-1-joannelkoong@gmai=
l.com [1]
> > Link: https://lore.kernel.org/linux-mm/387237c3-c2f8-4782-9ba6-481f459c=
f7f2@linux.dev/
> >
> > > mm/memcontrol: allow update of LRU statistic without holding LRU lock
> >
> > [Severity: Low]
> > Should the subject use an mm: or mm/mglru: prefix instead of
> > mm/memcontrol:?  This patch only adds __update_lru_size_lockless() in
> > include/linux/mm_inline.h and does not touch memcontrol or make
> > mem_cgroup_update_lru_size() lockless.
>
> It's not touching MGLRU code yet, and I think this is really trivial.

I guess we can ignore these kinds of annoying comments that are
driving people crazy :-)

>
> > > diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> > > index 27c7bba542bce..02a09a2aaf6cd 100644
> > > --- a/include/linux/mm_inline.h
> > > +++ b/include/linux/mm_inline.h
> > > @@ -55,6 +55,23 @@ static __always_inline void __update_lru_size(stru=
ct lruvec *lruvec,
> > >                             NR_ZONE_LRU_BASE + lru, nr_pages);
> > >  }
> > >
> > > +/*
> > > + * __update_lru_size() for callers that don't hold lru_lock, so can'=
t rely
> > > + * on it disabling IRQs.
> > > + */
> > > +static __always_inline void __update_lru_size_lockless(struct lruvec=
 *lruvec,
> > > +                           enum lru_list lru, enum zone_type zid,
> > > +                           long nr_pages)
> > > +{
> > > +   struct pglist_data *pgdat =3D lruvec_pgdat(lruvec);
> > > +
> > > +   WARN_ON_ONCE(nr_pages !=3D (int)nr_pages);
> > > +
> > > +   mod_lruvec_state(lruvec, NR_LRU_BASE + lru, nr_pages);
> > > +   mod_zone_page_state(&pgdat->node_zones[zid],
> > > +                       NR_ZONE_LRU_BASE + lru, nr_pages);
> > > +}
> >
> > [Severity: Medium]
> > Can temporary LRU counter underflow wrap to values near ULONG_MAX on
> > !CONFIG_SMP kernels?
> >
> > CONFIG_LRU_GEN does not depend on CONFIG_SMP.  On a preemptible UP kern=
el,
> > a task preempted between updating folio flags and calling
> > __update_lru_size_lockless() can race with lru_gen_del_folio() and leav=
e an
> > LRU counter transiently negative.
> >
> > The vmstat and memcg stat readers only clamp negative values under
> > CONFIG_SMP:
> >
> > include/linux/vmstat.h:global_node_page_state_pages() {
> >       long x =3D atomic_long_read(&vm_node_stat[item]);
> > #ifdef CONFIG_SMP
> >       if (x < 0)
> >               x =3D 0;
> > #endif
> >       return x;
> > }
> >
> > zone_page_state(), node_page_state_pages(), and lruvec_page_state() hav=
e
> > the same CONFIG_SMP guard.  Besides corrupting reclaim heuristics and
> > /proc/meminfo, an unclamped negative file LRU count in
> > global_dirtyable_memory() can make x equal ULONG_MAX so x + 1 wraps to =
0.
> >
> > That triggers a divide-by-zero in node_dirty_limit() or
> > domain_dirty_limits() when vm.dirty_bytes or vm.dirty_background_bytes =
is
> > non-zero.  Should the negative-to-zero clamps in these readers be made
> > unconditional?
>
> Actually, look at it again, this is a pre-existing problem: MGLRU's
> walk_update_folio() already defers __update_lru_size() until
> reset_batch_size(), which is a much wider window than folio_inc_lru_refs(=
).
> Reparenting may also cause temporary underflow.

That's true. These days, UP systems are hard to come by. On arm64,
for example, you can't even disable CONFIG_SMP.

I suspect that even if there is a race between walk_update_folio()
and reset_batch_size() involving lru_gen_del_folio(), an actual
negative counter would still be very difficult to observe in
practice. It would typically take a large number of
lru_gen_del_folio() calls within that window to drive the counter
below zero, which seems highly unlikely.

I tried disabling CONFIG_SMP on my x86_64 machine to reproduce
the issue, but unfortunately, my desktop fails to boot and gets
stuck at:

"clocksource: Switched to clocksource tsc"

>
> I'll post a separate fix for this, as it's orthogonal to this series.

A separate fix seems sensible to me, but I don't think there's
any urgency at the moment.

Thanks,
Barry

