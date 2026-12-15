Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 28FBF606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wpf5kOWR
Received: by kanga.kvack.org (Postfix)
	id 36DF76B05B2; Mon, 14 Dec 2026 22:56:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 345BE6B05B3; Mon, 14 Dec 2026 22:56:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2824E6B05B4; Mon, 14 Dec 2026 22:56:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0579E6B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:56:16 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 87C5C1203E4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:56:16 +0000 (UTC)
X-FDA: 85544854752.13.DA98AF9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id A004320006
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:56:14 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wpf5kOWR;
	spf=pass (imf31.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797306974;
	b=4BkllF0Fm3OQ5L+ebeCRZRm7mq6YTBCjjz36T76Wxdu5RCxPhwoO5UIgJpJ79TV9QxBCOn
	0af80AXZd/ohyidXNHBaXsLAiBZ2JvPjP9zIlLUpwPAMEY3leuRdjRnrHFZPk0OVGa7w4P
	Bs4SXyihT6+/3Q5mWL7IeKAJ7RO5JUw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797306974;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4v1BK5XCLezn0XN/OC1uTFtP/zEYW9kEfsz1VEN2nEI=;
	b=BdVlTOMQJQCK9HjNX4tz/2qLoauYAbF66AHJKIuwq8V+VIAr7jC4V5qnWvZBM0rp3ypRzs
	TXgd9WFHI6VpdnVRkF2ybrBccKgnF9yH7HwnRPyA0pJejcTAgb2UTG8ETTTzYEiOgLiFkZ
	SlDPXSJ+nuOEwgjuv8ByGZrMUajKOfE=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Wpf5kOWR;
	spf=pass (imf31.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CEBB944442
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:56:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B211A1F0156A
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306973;
	bh=4v1BK5XCLezn0XN/OC1uTFtP/zEYW9kEfsz1VEN2nEI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Wpf5kOWRqiCElLwwAsSi+B9bd4+P1mui/OeVNW7L4Z2L+5sGKT7zFn2P28rYkTR1U
	 U/ry98EshEjjdPIeaNm0QbJ05keS1LP89OjBxNlUpJq2oLQAtxU5GbBcfDUOymFwFd
	 GMnLfo6AeGz4uUzk8Pgi4NMl8vl2qJHzsXTAcUtGTyXeF14HBiL/JJMTEre7r/PaJi
	 HCJ6GRnnhVBlKh3U3kFEKU+cCBTiRMwCY47kJQLGP1bwW0eCBM6M8/Ow3WAVWe58e/
	 IWoBEGYmj1BURbuDO3/hB23n9x+UCOw3QSpXllJrHHooo2gJj1NY5RSoWkE3GYp7yS
	 nk8Z31tkDoNaQ==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-949dcf80821so30856585a.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:56:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFn0xKj1G5wefc5lIIMgg/OwOUJtlGnAw0ylP7pVlgXxFfzgRWfC+KzAQEnl9foT1xsJFfvuKpBMQ==@kvack.org
X-Gm-Message-State: APuU4Z86uDk9mdILBI0XUQjmjUoKfWhFtOiQE6PRQjOX/FNbT7hnjA9C
	oIs981KYOMnK0ZWQuyAFqwe0/hRCaXVqe+MqLZG7cKvKVESPeksEhKe/teo6NjWeMJmI171TdJL
	cEvXySH/ASMWDjG+tDZzrNmk6rmTmQwE=
X-Received: by 2002:a05:620a:d8e:b0:93f:6c76:215 with SMTP id
 af79cd13be357-94b003e0b3emr1694531485a.50.1797306973128; Mon, 14 Dec 2026
 19:56:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797230276.git.zhuhui@kylinos.cn> <c047b200200f7ace9cb14d7cd45d4ed5b684edc4.1797230276.git.zhuhui@kylinos.cn>
 <CAGsJ_4wn-d_ZTcF6PMarz=pHypVdp9jMJO2X7TT_tGi4Mw_e2g@mail.gmail.com>
In-Reply-To: <CAGsJ_4wn-d_ZTcF6PMarz=pHypVdp9jMJO2X7TT_tGi4Mw_e2g@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 11:56:01 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xxWa0WHZ9H8EVo69hxb+6S4TSs6tf863yK_01vXZi2bw@mail.gmail.com>
X-Gm-Features: Aa3M54pt3fVn4Ag6ujDFUxDWaH20wgIdlFos_KPAe6aNKLQq5HP0sbJdj22svBM
Message-ID: <CAGsJ_4xxWa0WHZ9H8EVo69hxb+6S4TSs6tf863yK_01vXZi2bw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] mm: vmscan: honor the page budget in scan_folios()
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Down <chris@chrisdown.name>, 
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>, Steven Barrett <steven@liquorix.net>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	Hui Zhu <zhuhui@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A004320006
X-Rspam-User:
X-Stat-Signature: 3km4t1fogyp5um999xhqbupgo3n4xpz9
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797306974-886588
X-HE-Meta: U2FsdGVkX18kbb1oQ08OSGCY7EwFX2En/G30wPZiIdYwUSKD2Q1wsl7atup4nbZlbSXR6/l8qvLtMDndKNBPIWQPTo8cNa5ctFIHpYbVSzK3NQX0tNH4mKhnZybRGeaXK9l8Cg9XiIFGbDKKunSSYvfsU83xR+LmlqKdoVt9eVZ+sfE8gvpSI5Tyguzs6jhnyFRl/8Gh4EDB8hjOKeij1MAS1wS8kbK4rW0SXrbKeGQ7dQ736rd3RU4omNNrX1lK18HJU1S+cSnlWDK3zP6eglYr/XO9QLbpL90RNxvOEU0hAMRRal4rbIZ7b6D3uIcc0/pYBozCtH+LZ66ram2GD3CbKF6U8hikpocSOpwyvT4ecpUHU4uqAjx6nAyqdoWkQSqRnNOLbBoDROFLlKcbSPB+qzURvX8m+RCxEwK+nU89L7ERWcxVkAQXKLGpYook4KH/AE7pR2YpsMb46Oos7umnrbuHQMAR9fJZIOOuplLl+7kS0UtH0H00R4BBYNRd1Da6M0173JQJ1hEERz8Wk+3QgLib3E+RIoEUFRU5lvdSUeoz0Od6ByHfzp3Ec6L5LmdLDLYhQJ1zhOzGUGINvEHPIQCXaHyMR4hQa+EwLzV49rbVGkC3YKozX7dg/MuNpQBYMicmqiA9H6bEmThUwkhZCTlRvRDiLDqUUWCrzBKGibnUOyl01qo7RJWnUERC+HWVxi6mYMNIMGu+6KRz4U9F68SGgxQETZ/TLFPVD1HUblhzp2+SViXzUGerUJ0xK9pfgvnd589UXZOV8DKGR1VFlk8hfBwMwiMpG9Af6ib+TQAyGMgETEiHkWHmnCaPwSFUNL5Y6bTGAyUikCAO23HfR59N0MmMfgJsHTzB2iQUuEzlL6/ZPktA7B0mpexnHMONQOSsxkoQQWXEk7hHfR8Prg7R2UZlwx3AAXaocx3085KPewByyuXl42NwgP98A8przoyvo99htxaniws
 xxz3F7J4
 7yLMxuzCFlxoCNav9a4jeUHTnl2KXsXe7eDht5fcHXx9XM19BbEWNLeiXkA7E3qsXyPSiXiCXGEeYx6JMUq3FIiYz/Pl/+hTRsGHSwXvF2BjIu95rDRDnw0bdU8aN+o9iFAZ3X9+A7k7zE5nX21hHX46oNuDtBAr2JdThU3T/H84z38g3WdAXO9M2jAnjFzUWpL6zXrlC4x+D+xcE2v/lBGf1FBXRgHGgGA79whVaZl2M/GnW8DINYeKsfwVTT1+g/MyOH88QtvT/Kxish1IRTp5GfalDYrPMwPzxsOLoxd4/j49aXe/HVFbHJAh8YVzuF79YVPj9pwXguFW+p5+Ozt2/NLbn3DZI57c4EWSDGbnaHScTq+bDw/FmX5hprSmD7rt3d3EBIUrTPEA6bUexgC93svPYihgiCpE2+UN2SVH0vffsHqSAD+iGRS/iUSB9LAMXvQhmPtifUExo4TemvW+FKbKMk4uzYp7kN1DRZ/5kIp2loqmsWUnNBf/ufrgiqIf5OdvgGRlXw6bEiyexSs02ignbbjpwbp6ABfd6Lpo5E3I/1b3Yw9k1OhHT6r+nfAK38t1QfjvfBmb3geZbfAbQ4LPYBuuynBc0HyveQL5wQHU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:45=E2=80=AFAM Barry Song <baohua@kernel.org> wro=
te:
>
> On Mon, Dec 14, 2026 at 3:59=E2=80=AFPM Hui Zhu <hui.zhu@linux.dev> wrote=
:
> >
> > From: Hui Zhu <zhuhui@kylinos.cn>
> >
> > scan_folios() decrements remaining once per folio while isolated and
> > scanned count pages, so a batch can reclaim more pages than nr_to_scan
> > allows: with one page of budget left, isolating a 4-page folio still
> > reclaims all four, overshooting the debugfs lru_gen nr_to_reclaim limit=
.

BTW, regarding the debugfs lru_gen interface, I think the actual
problem is that it uses a very large batch size (MAX_LRU_BATCH).
You might want to look into that instead.

static int run_eviction(struct lruvec *lruvec, unsigned long seq,
struct scan_control *sc,
                        int swappiness, unsigned long nr_to_reclaim)
{
        ...
        while (!signal_pending(current)) {
                DEFINE_MIN_SEQ(lruvec);

                if (seq < evictable_min_seq(min_seq, swappiness))
                        return 0;

                if (sc->nr_reclaimed >=3D nr_to_reclaim)
                        return 0;
                ...
                if (!evict_folio_lists(nr_to_scan, lruvec, sc,
swappiness, MAX_LRU_BATCH, NULL))
                        return 0;

                cond_resched();
        }

        return -EINTR;
}

That said, I've always found the debugfs proactive reclaim interface
a bit odd. I'm not sure why we still need it given that we already
have memory.reclaim.

So I'm not really sure whether it's worth spending time on this.
Is there an actual use case for it?

[...]

> >
> > Fixes: af827e090489 ("mm: vmscan: apply proportional reclaim pressure f=
or memcg when MGLRU is enabled")
> > Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
>
> Hi Hui,
>
> I've looked into this before. Yes, remaining counts folios,
> while the other counters count pages.
>
[...]

Thanks,
Barry

