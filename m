Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC2D8606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Un+f61T2
Received: by kanga.kvack.org (Postfix)
	id C09136B05B6; Wed, 16 Dec 2026 11:49:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBA166B05B7; Wed, 16 Dec 2026 11:49:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ACFD16B05B8; Wed, 16 Dec 2026 11:49:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8068E6B05B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:49:38 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 63D50120A58
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:49:36 +0000 (UTC)
X-FDA: 85550432352.14.3572278
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 619E220009
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:49:34 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Un+f61T2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797439774;
	b=PLrB5b4Y/qzcxFS0Pw5LCulHXnmiHfcNMnzf99jevEJpLuB2Bfh+JGm7Vinr7uFqtqWBIp
	gIg9e7+vMZXjJT3MliVdtos/NUZmOchFYlIOckJC8FTXgdj9pJfGU2cqMghpXbjlO5AVuo
	VE8VgS2tAE18X6dcaEs39cax0nFw7hw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797439774;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gZj4L1384Qp4EeQIMWnw3zqAdsvZq2FYbZ5V0W6y0co=;
	b=4qlvPrs8iCl+Amex50qR6Edg53Np2w0I/eGIJhmOo5Hs8ibTBzDkPGPFXzm7QfIBE9LXMX
	fyGuHLgGtXe0RaOKOYWzmrB/W9TmPUlZzW6dDwl3hmzEZdGOdAOy/bBFt6qfW7/bU4MsF9
	7V1/K2IrpGleT1ahDCAHDPrPbAcyuLI=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Un+f61T2;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of yosry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8FD4D467CC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:49:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68D3B1F01572
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439773;
	bh=gZj4L1384Qp4EeQIMWnw3zqAdsvZq2FYbZ5V0W6y0co=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Un+f61T2Pl92k0evB/Tg1V4RtT1D4mDoWdIfUcJbZfxa2/q9RtPSj3HUjCN50rFvs
	 xiU7ZEDVw7guAoCM0YW9mjA6Sri3Kc8irwejAC6vIZ1FDpkRF2k8vOKyl4YyREu2WC
	 rMSLwU8/OATMqU1YKQl0nMJoJDEjV631/pfYmlvh6CfpWBLo4eXFrfLbpy3n+8g2eU
	 QDGibTYbM+l2UkuO9HCZZ+WT+QPX1w1maaWeyamLNHym2Tq4b6yjLRcK+duXiKQG3w
	 mpuAK/K2zS3qeGwq3MUP5wd2DCzTcj3pQ5nr07ilR/bwxPGY66gLnOvyEPtvuZGXrv
	 vHT7k2KM/RRug==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55ee895fc8so340333066b.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:49:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGxnG1tdwNvKmNAeK+TUnay9OuRH8lVrC0e+TmlYDwG5TK1lbYz3hWlOiMbGHIQMGSGh8ALncV7jw==@kvack.org
X-Gm-Message-State: AB4q+uE9vHbenUyX8Knb4R2VFY0bwtA02OyRcbR0dPXu1RLEepTGzfXf
	RofxDqhD/xzAQzJ1P/CiU0WTO8AIaUWA28iEp/pxKIk0IrFvo5G09Pc9Xm1rnWCClKkXP9bGCYY
	ghmZ6kgYoq6QY4RefyK5537z95rwioNU=
X-Received: by 2002:a17:907:94c5:b0:c55:8652:d132 with SMTP id
 a640c23a62f3a-c5675015584mr228416266b.28.1797439772315; Wed, 16 Dec 2026
 08:49:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120041906.5785-1-kanchanapsridhar2026@gmail.com>
 <CAKEwX=MLrDn55wmVKKba5=PcU+qFpkEbMmN2SjGTfTBiFKX8cw@mail.gmail.com>
 <awXr6iHBR54wBB05@google.com> <179732683649.64448.17440753114125554794@gmail.com>
 <CAO9r8zPz8oWBusGcEoKLNRDjYYxUV3RetrxgFXWtaTp1__i94w@mail.gmail.com> <20261216025221.14837-1-lianux.mm@gmail.com>
In-Reply-To: <20261216025221.14837-1-lianux.mm@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 08:49:19 -0800
X-Gmail-Original-Message-ID: <CAO9r8zP7eMZVELAKiywPchMApeUocZoDgNRy=d8XY=gHBEVUUg@mail.gmail.com>
X-Gm-Features: Aa3M54obkeWE-qOLMX4umlt437pcJmhMFYjUwSMHM2EXUYp-r3HChL7C9vd5OK4
Message-ID: <CAO9r8zP7eMZVELAKiywPchMApeUocZoDgNRy=d8XY=gHBEVUUg@mail.gmail.com>
Subject: Re: [PATCH v4 0/8] Batched zswap_store() framework with compression batching
To: Lian Wang <lianux.mm@gmail.com>
Cc: Nhat Pham <nphamcs@gmail.com>, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: sxoz8gs1sw9ymsarppdaoa3b7hfbk161
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 619E220009
X-Rspamd-Server: rspam07
X-HE-Tag: 1797439774-224433
X-HE-Meta: U2FsdGVkX1+9xIbIsTWA4oA5wJjH1K6OBA+vx66cP+XwoRRwdOXC85lkB9MP/Es5CrgpWHUL9QjtqRMgV3B1kLoQswR4zP+CVPcyNwPJ8zcTFCSSwM8uw9oPQnYMQgMfigTbO5lZoBw4scVbS6cZIqcdzI0XOuEUevcuZbHhNI3o+qf5iIXptoieXo8iVAHf0f5I1zUX2iISpqBjqmv3fQhbl0PGw//Cv1Bs1Pq7zGqRCNxx8t3UfIYSUWBdQ/FZosM8SAkEktqjR5RiTjCOo3fJG9mEZo0W/T1VFmSirvFe2ENHOlNrUxLn/MF7pp9c2cIhTEM9vYdfGg30vHANnW9yeuybXmpU7/TaU7lelLF2GxVvjiWQgJspS26tnnj6RfPHzWSGlQcjUPvDEl75Dj3lnza26fjLP6ZrDj1jy5HKriIH14u/MxPswysDs5qLqpWpIiBVVkrgwwweOk8IMqIvd9Nrg79gpZwtkcMo9rliNFoZhQb3JumZjXtKwK11HL9Pszktgdk2ibr6unZSUMpmlJ8nhSxAQIAUmIS8eWwYjDBVguzF2xVXKCPD0o0KglY6XnER/Sbg5zD1COq3afdQvv3boEYfEep/+TE7KmEg20mEE+g8v9+ZwXXlcrbTtyblqE8AWkDkfId96i+JoD0LtWKTOVXvz+R4yA5BmxQPgtE2ZhUrMcwvawo8OMlja7/J4AXP3V4iMGykqQOZXXCDRuYoYnhESasd3SCT29brASv6zXlZ4YFUhXp1bEV1dCyBeuGTlettqOqpd8vBOLvDVFiA+SHDSD70yLGO/Qn9NjfFlmoelygZMazjQo/e/EAoGjXe+KWkyPchhVJV9ySmiOEJWN1QXl5pM66DmW34jZg7pc80eyv0N3TYfUg3CM/Flf68T/cJuwiL4QAt3G0qwUWpMGReKhUvOTjBJuKLW3Gr4BO42SHpjQTryXA6ssT+gaY4Vv8n8qGXktN
 qI6MtklR
 ITBYsRgPakbMmZPxosngBFWbgpA0/ARdOYWWx+TgJau+ijv6xceQs+SUv+YDLkGXJBpfkd7LVtIfjrMSexpxpgdNoaiaryFkTD54CdGg8yrXI0E/KhUUfUtZiQu9rS/ppduWO3TwDchIkzpy7iMbmuxQqTQTl1bWrcDLwagGXFLUcWegJss9U+hEJAwczn1ouJNWpUuHrLdcjIYVPJvzRl4+7+Vw2/V5/jLII+UbGwkXwRJneINs246jH9Audno3zg57cPP9nEyfJK+3CYgEJTjtdU5xZ1PjMgB19OO5iJvQdqM6ukpeHjaJhQKS1iWctp37gQIKmqoMJvV8fzjD2SzSCrs5M9GY8FDMwpVjz6ytMqf0Lp8Q5s7rw3YCdI+K1LO+fw0ZPzxuorg3XDGdL56zisPpCF/PqueOuc7K5Vzj0V04p161qEnTCQPiLEBEzd/9NWsq3CFPlnhcv3TiOQxxe8MA/46YurCbNO3kpLvk6sqWR4Y8ibz5UH6z3BFyeOZoF5qPMhOyFldOx1Ey2Mgrp8E90WwARXkxGQzP6Bn5EPVqno1bh46Z9NtInF1/HAXEldL/0zj8hswz+Kwy4TtydyapuuwKfk0J7KCvid0t7ZGawQD7xE10fZ+FTr0R1RjXnyrj03tOdGwp0H2K7FD2/JuLaidcvsHe8Bm7nx7SG8pM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 6:52=E2=80=AFPM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> Hi Yosry,
>
> On Tue, Dec 15, 2026 at 11:24:29AM -0800, Yosry Ahmed wrote:
> > It would be interesting to see how real data from production workloads
> > is disturbed across classes.
>
> I suspect sandboxes running similar workloads often have anonymous
> pages with similar data layouts. With zstd, those pages can compress
> to similar sizes and put a lot of pressure on one class->lock.
>
> I'll work with our sandbox teams to test this on production workloads
> and compare the distribution of objects with contention per class.
>
> > Do you mean collect the data statically, or dynamically shard classes
> > at runtime?
>
> I initially thought picking one class to shard at pool creation would
> be enough. That's what my prototype does today.
>
> What changed my mind was a test where four classes each held about a
> quarter of the objects. The 1568-byte class accounted for 42% of the
> sampled lock acquisition time during reclaim. During refaults, the
> 816-byte class took the largest share at 50%.
>
> So yes, I'd like to explore adjusting the number of shards at runtime
> based on sustained contention on each class.

That makes sense, it surely depends on the workload.

>
> > [...] However, sharding classes like that will often come
> > with fragmentation so we need to take that into consideration.
>
> I did see extra fragmentation. For the 288-byte class I mentioned
> earlier, four shards used 40 KiB more than the minimum needed to pack
> the same objects into one unsharded class. That's just after the
> initial fill.
>
> In a separate test with the 32-byte class, I started with 131,072
> objects and repeatedly faulted half of them back in and swapped them
> out again. On the 12th pass, with 65,536 objects still in zram, I got
> these counts of 4 KiB pages (median of three runs).
>
>                              1 shard   4 shards   Difference
> Before compaction                822        953     +524 KiB
> After explicit compaction        512        514       +8 KiB
>
> The gap varied with the access pattern. Across all 12 passes, the
> median at half occupancy was 1,024 pages in both cases. I haven't
> measured the latency cost of compaction yet.
>
> > [...] I would honestly
> > start by looking into the current locking schemes and if they can be
> > changed or optimized to get similar results without sharding.
>
> That makes sense. I'll look at the critical sections in zs_store()
> and zs_free() first and see how much we can gain without sharding.
>
> I'll share what I find as I go, including any early results from the
> sandbox tests. I'd be happy to compare notes with you and Sergey
> anytime.

I have an RFC out that batches class->lock in zs_free(), maybe check
it out, we are looking for extra data about how often a batch would
have objects in the same class in production workloads:
https://lore.kernel.org/linux-mm/20261211163954.2782889-1-yosry@kernel.org/

While looking into this I vaguely remember checking what operations we
do under class->lock, and I think perhaps some things can be moved out
of the lock, but I don't remember and I didn't look too closely.

