Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 03CBC606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hP+EkSyG
Received: by kanga.kvack.org (Postfix)
	id EA7656B06BB; Wed,  9 Dec 2026 23:03:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E7F436B06BD; Wed,  9 Dec 2026 23:03:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DBB1B6B06BE; Wed,  9 Dec 2026 23:03:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B75BF6B06BB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:03:21 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 44EF2A811A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:03:21 +0000 (UTC)
X-FDA: 85526728602.04.55E08C6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 592EF140006
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:03:19 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hP+EkSyG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796875399;
	b=to4mk49gUL0lMH/ztGHEFRpoOkw7szMhB6eI3zxjUZ8DaMBrYYxco5NgQDjJ+slItC7byZ
	xEhvxCuY1//XV5MpLKrgDzuwovKPPosmfLzmijX3EKJYLLfq6bbvPokfgTTlU3UVLLhsZL
	n7gGrHgJPjvofCQwqoUO1Rlnj37Sj+o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796875399;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=c0gh3EQEWEw6nX2SIB1bbHQb5kmVSdqyIy/eStgwvAc=;
	b=2tG9Kxq8vvJbmd0cFZ9YzLa2pkExfNASg3BT4k/WhvJvlAxXScZNU0AzCb5ad7j80I2Kmw
	Lp6HXL4p2VqDOoEhRI6Xco9fJRAEnd+2OcSbxAdVqEHnunu5X2nM/3T+L2uASKaUmBSb1f
	ih6JB5K/SaYN8ab9R7YG5TqusdgHlfY=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hP+EkSyG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8120C450E9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:03:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 646361F00A07
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875398;
	bh=c0gh3EQEWEw6nX2SIB1bbHQb5kmVSdqyIy/eStgwvAc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hP+EkSyG4ddMoR37ryL+IuXoFF+zCAQ8zTGzPVFJfy8rD+HLZD/v3vi+vT68dVun5
	 oCw4s0WoXtpoU0Jax6+rg4hDjaJO3p0i23E/S9j1UvyjP5yCb/CLy2YBsAr40U8LKW
	 RJ8OJO/+cWGRu9mZlnFruJyiWDPnpZY4vJeGKW7Uk0YLejWVl5jxvkyNDPqkNqEujl
	 dlbLKp/Q2LEp5QLuJr0p8aKZYnCduoq9dNRtf57XwIgVmT1OPhp2JYVi8CWi2aySkm
	 aIFT/xoKUAPC1MxoPGg2t6apzx/yI7SC7+iqGWHTm1qQnoBO2avbCi2bvJEdknmlKw
	 cTGRogkRB1YFg==
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-921d4d38913so1748476d6.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 20:03:18 -0800 (PST)
X-Gm-Message-State: AB4q+uEYV6kXL2wnnLPYtvtL2tH5EiOpFvmbRcU5fpcxtFmHVFEiH3qa
	byo2I9n6hkhauoSDl/+k1n4L8Iijl4Ccly6c1ujnJwfjpBV65C0cSwezoMej15LvjyiaFqN5GI4
	qOEdc8dXePEldxaTbgs2zjcD8gsr+v8Q=
X-Received: by 2002:a05:6214:2484:b0:921:8129:4368 with SMTP id
 6a1803df08f44-923c3710368mr67296726d6.42.1796875397756; Wed, 09 Dec 2026
 20:03:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127061630.11290-1-baoquan.he@linux.dev> <20261127061630.11290-3-baoquan.he@linux.dev>
 <CAGsJ_4y1QkHph7MqgDLbfrrdkZkNiC79_U0hc8W8qMZABuCLTw@mail.gmail.com> <axoIR6qmK_2id9J1@fedora>
In-Reply-To: <axoIR6qmK_2id9J1@fedora>
From: Barry Song <baohua@kernel.org>
Date: Thu, 10 Dec 2026 12:03:06 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zXADN8h36DUeXt0VLh_X1DhYUAXMcN-oPquiaEfYQcQw@mail.gmail.com>
X-Gm-Features: Aa3M54p2l_nJd5vgvaVH9SgnMQJu93yLsCMYi-u4Ah1FWOjg5kmNVReeQG887Jw
Message-ID: <CAGsJ_4zXADN8h36DUeXt0VLh_X1DhYUAXMcN-oPquiaEfYQcQw@mail.gmail.com>
Subject: Re: [PATCH v6 2/4] mm/mglru: add PUD-level Bloom filter state and
 generic helpers
To: Baoquan He <baoquan.he@linux.dev>
Cc: linux-mm@kvack.org, akpm@linux-foundation.org, david@kernel.org, 
	kasong@tencent.com, ljs@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com, 
	weixugc@google.com, baolin.wang@linux.alibaba.com, liam@infradead.org, 
	vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, riel@surriel.com, 
	harry@kernel.org, jannh@google.com, lance.yang@linux.dev, hannes@cmpxchg.org, 
	Baoquan He <hebaoquan@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: um9aawog7fmxje5xbjtttqbb3jjbbc47
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 592EF140006
X-HE-Tag: 1796875399-87306
X-HE-Meta: U2FsdGVkX1/yDIB+5I6bYdoKSdyY/rW8sX4ghbn7Ods7rgU8+YWFDvGqRoZP9VxKiPs01MRPo0LcVz53cw8ynxuvXcBrthLPM12hOwG7XOwpSzQUNdYOF3sObZH641BrGtrtXZ4gPLwvuadwRYMLg0fR/eaqi6kKdJAtzL6oxJ3n4Kwsw9i3glUtemBoCehpGK8UxxrVJa2up6/gYS+Mx+1d6dZHAjXwc1RhaisutOqMqExmb/YaopdufcFkwCsdiy0OanohYRGk35H4XbmGUetWw9Re2JTXKeNB+gsRLbITIlo+77w/3lyrL90l/dKq+KTZCL7DQ7+WaouSSs5+NwlmPFJjyqiuyJHySwZvbUgMi+5C9rnLcdesBX8XVTPGHhrITiYRv19v42XPUzqy44zsHhtlT4SEXgJXquwM9RclgHQ4n2u8R08xo25wqTeJg4sqG7JF3SG3XRwNe1aTz53v3e4qUbzfepYL9GKwLTxvVyOFsWBfH9c5vJBcOnQedGCSLrNb/6HAChGuVMEKfyxOWlzZpXs4rzdT8DJnu2+DKwM8Ry5LXjboghQAXu/nBkXlGKrc/YQdn/tMvbXcw8znX8zxy+KgaLwI16y1MNIr5HwEKFSBqdeMLm75i62AqHIZpeVfGo7D+ckEtym9y7IrBswqi7+5nYVLQ/uJePQXrVSt3tWfaTiz7OMwsztE4zcGOCFcLTB1RQ5C/1S+vZ4TuO81oUA7ZbRSMTYAGheyEhvf5kKB7xGHXqMdVlIV5EApxgv5Zo5r+hQ1sEZmY12T7EzQehAiBYyKBQkwRz7tRq+YdLzbIPt7j9VXoTaeHRDWu4HiXhJnlMe29WUh1EkS2Mf/nbn2rb8I6qJlJie2jf7QM3KG3T3xWVmhorX2qZf6XxCk6L0yi8arvhbw+4ZKsjyMnnbd5jOn2dl3hfRVooRP/T+e2uQhp9wA7FiygYxBHthtwAtTvhZo2Vr
 OIhNl/PF
 cR2snHXYwpilWfleSO36dazWoHiBSWnDuS+TzlcDIl+iHJ8nxJ569LvWTvrSYncpVFP3s9r+tNqpCWUy9Bby2IAAwYXc/CdznU/QIwLMYAtRdM4onhf9AuU1/JsXSJBd+emH0i1aHuK+9YiZboyKWDfPwaSrJ9LPpKDeqYIsquER6dKEIE1Ww8biN45lh6bqU1Bvm5f3Y3RpokAbzyjU7VBELOw9Zk+ZF785L3LpNX2d08cFqcMZzzUOuG18F1AER2ISLvnJ+0FtQ6G6STG8bRssREZ6ZAXZsIAF/PiRKeTyW0mJd/aJ/6SVHAay4wJ8J2rpGYBGoapnfR9pwVEgNR6C+9truOm6U0OM5xkrkBcaPGThr+kUeK7unjxslVkkfvsPji4+krzg6tiByQQV+oN5b8vBFEdK9Dr380PgLtlhSwqYEV6lkEoqyWj9nNO8fpVuNHPYN3RH0TKzGoB02mgLpH+puWU0irVg42JozJTfScyWg+hZFjJoaSQBAEo0yJiPh
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 10:02=E2=80=AFAM Baoquan He <baoquan.he@linux.dev> =
wrote:
>
> On 12/10/26 at 07:22am, Barry Song wrote:
> > On Fri, Nov 27, 2026 at 2:17=E2=80=AFPM Baoquan He <baoquan.he@linux.de=
v> wrote:
> > >
> > > From: Baoquan He <hebaoquan@kylinos.cn>
> >
> > [...]
> >
> > >
> > > -static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, un=
signed long seq)
> > > +static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, in=
t level,
> > > +                              unsigned long seq)
> > >  {
> > >         unsigned long *filter;
> > >         int gen =3D filter_gen_from_seq(seq);
> > >
> > > -       filter =3D mm_state->filters[gen];
> > > +       filter =3D mm_state->filters[level][gen];
> > >         if (filter) {
> > >                 bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
> > >                 return;
> > > @@ -3116,7 +3117,7 @@ static void reset_bloom_filter(struct lru_gen_m=
m_state *mm_state, unsigned long
> > >
> > >         filter =3D bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
> > >                                __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_=
NOWARN);
> >
> > Hi Baoquan,
> >
> > Would it be possible to use different Bloom filter shifts for PUD
> > and PMD?
> >
> > Memory is quite expensive these days, and Android is moving towards
> > per-PID memcgs. This means we could easily have 1,000 memcgs on a
> > phone with only 4, 6, or 8GB of RAM. With double buffering, the PUD
> > Bloom filters alone could add roughly 8MB of memory overhead.
> >
> > Given that the number of distinct PUD keys is likely to be much
> > smaller than that of PMD keys, I wonder if we could use a much
> > smaller bitmap for PUD, say 256 bytes instead of 4KB.
> >
> > For example:
> >
> > #define PMD_BLOOM_FILTER_SHIFT 15
> > #define PUD_BLOOM_FILTER_SHIFT 11
> >
> > This would reduce the additional memory overhead to roughly 500KB
> > for 1,000 memcgs.
>
> Thanks for careful checking and reviewing.
>
> Yes. This is what the follow-up series I sent separately does,
>
> [RFC PATCH 0/2] mm: multi-gen LRU: fix the Bloom filter size and keys
>
> That patchset lets each level pick its own m from its own insertion count=
,
> so no separate constant is needed for PUD. Please see below stat from my
> earlier testing:
>
>    hot anon   PMD shift  PMD bitmap   PUD shift  PUD bitmap
>    --------   ---------  ----------   ---------  ----------
>      2 GiB       12         512 B         12        512 B
>    9.5 GiB       15          4 KB         12        512 B
>     19 GiB       16          8 KB         12        512 B
>     38 GiB       17         16 KB         12        512 B
>
> The PUD level never goes above shift 12, because it only ever holds 2 to =
42
> keys. n counts dense hot regions, and 1 GiB regions are far fewer than
> 2 MiB ones, so the PUD level always lands on the smallest rung.
>
> For your 1000 memcg case that is 1000 x 2 x 512 B =3D 1 MB for the PUD le=
vel,
> instead of 8 MB.
>
> 512 B is still twice the 256 B you suggested. If that matters, a shift 11
> rung (256 B) is a one line change to the tier table. But I would suggest
> keeping it as is because PUD false positive is more expensive then PMD,
> it will cost 512 PMD walks.

Sounds good to me. Perhaps we could start by hardcoding the PUD
Bloom filter shift to 12 in this patchset and revisit your
follow-up proposal once this series has landed?

Thanks,
Barry

