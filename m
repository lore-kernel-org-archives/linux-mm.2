Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35F8A606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 04:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkWl+JOq
Received: by kanga.kvack.org (Postfix)
	id 352CA6B00EF; Wed,  2 Dec 2026 23:38:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 302A96B05B1; Wed,  2 Dec 2026 23:38:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F1F36B05B2; Wed,  2 Dec 2026 23:38:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DF6036B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 23:38:06 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 4A4481A0571
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:38:06 +0000 (UTC)
X-FDA: 85501414572.11.7F2FA92
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 59E4D4000F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:38:04 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YkWl+JOq;
	spf=pass (imf27.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796272684;
	b=IFpdgmREgjUssZFxzX7LZhYtVpZ8dyQUGUlydtaqMKp9lMZiqqW2udsilbUGa6e00QnUWZ
	0luMQltkZJDDXOvZjUQIK7Cw9DarFGvjZ2kbbaVRKIey7eiYR99K+aMg9qc277MBUsJB+y
	051lm49FpbUavd4jBoOZQM48ojhunw4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796272684;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VpOC0NDDv0+xxYb0i9hbwBNCAjmj6oZN/HC5Csxh7yg=;
	b=IUcETl1xMKGq0Yedo1xea23fQBLgOZUI4y+6OND59yWh3QJOxbHwHqb6qdLXcZLc1UDppI
	rDvVnQKz7pwuUXLCOS+wzeWDpcUmMsPJsoQQBmbtDSwHO8mWj+/fKywPZal9uoxIRWE9Lu
	bQ4c2211b58vEtK0Qb5zMVvXhlxLU0A=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YkWl+JOq;
	spf=pass (imf27.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 53B9343AB7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:38:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 367891F00896
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796272683;
	bh=VpOC0NDDv0+xxYb0i9hbwBNCAjmj6oZN/HC5Csxh7yg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YkWl+JOqClI+dAK2bBUJNavQoez85O/4jbYcVeUNJEmkWuvrf7l15GRqAW1/Ysdli
	 dExbgrRU1kBcvHu712xUTBR63atEO8EvkMqP/3TB40yTW7AM6D96CU/ADj+mXPMq8z
	 OF3q97kZQnJQ4oPD3wSR018EUPB3JF9XuBkDWhUYiHujBpfp/WE21WU/AaKK1RnSNu
	 iWuAeAIHkNaOIXJACj0n0Jne1tWhMq5nAk0XzB+h1GYjPg2nNsKcIPkuDqjILRVMLU
	 ON7emgmggvNTi+dMFYsc7h7rZt8LsUlrxZALf8Xcq0Ez++DEV8xyy0S0M3wuD3ZtLt
	 hFqgjPgqWfOig==
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-91c1f548f87so170842276d6.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 20:38:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHbME6lJm8ZTQYiv3UWpljxzaEPBq7vpUYvGse87FWyzghLawmyEcQjme7kUWjdP7vculM7hCvRYQ==@kvack.org
X-Gm-Message-State: APuU4Z+Cte8AG5ey1jY5Vzm2EZ4CEONzCKULMFS1RqP8XoZ3G9fXQUec
	LLlFcmZvoRPYOf6BZas8fwIDeirfnNDX1hCmsMe84r+tehndrI8MzNhQqtJPTnkX2A+4W9flk2H
	Dn4QzOvzvBLqVTnbuZF0Yrhfw2jYocus=
X-Received: by 2002:a05:6214:2682:b0:91c:67a7:1373 with SMTP id
 6a1803df08f44-92134b89818mr819596166d6.54.1796272682566; Wed, 02 Dec 2026
 20:38:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-fix-mglru-kswapd-age-v2-1-4cc37437af9b@tencent.com>
 <CAGsJ_4z-UdXQg0LYqymEZdoHALPmAZC7eGcXbGad6f0sdjmkcw@mail.gmail.com> <axCkraL5KIE_1bl0@chrisdown.name>
In-Reply-To: <axCkraL5KIE_1bl0@chrisdown.name>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 12:37:51 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4w9-YnL0kMg+6KitrpDyoeJxGeY9Yg5CmrAiEeWqah-cg@mail.gmail.com>
X-Gm-Features: Aa3M54oZ-NvhoHA2OGGdnc7Y1MNVprBI5uANVAuuv2HgyLuO_TLERL8SyF8GVmE
Message-ID: <CAGsJ_4w9-YnL0kMg+6KitrpDyoeJxGeY9Yg5CmrAiEeWqah-cg@mail.gmail.com>
Subject: Re: [PATCH v2] mm/mglru: skip oom killing for order != 0 allocs in kswapd
To: Chris Down <chris@chrisdown.name>
Cc: bingfangguo@tencent.com, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>, 
	Bingfang Guo <bfguo@icloud.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: c7rjkqcy6cyxboqotk961j1t4h9ywk7c
X-Rspamd-Queue-Id: 59E4D4000F
X-HE-Tag: 1796272684-921701
X-HE-Meta: U2FsdGVkX19hK1LnSJHy2Wthlh3NJ1Os96kB1CxkfaSNj3SUPdT3EQ3KScXMKcCQDOkgqKr5QDeAez7js0DXmDc8E0p9r6lCrozht7AdZ9Yra8I/OSO5J7+ma6P9Z5QqmGnfsb+qODqlzW8am1gtfXs1elx7wD21RpSI8dBTNDrit3osy9Gdbe8B2QJ5T2m4DRS3xmjPKIBHqp7gddTcdAYt9yqyNDCABN5x5yifel7jVzMqtPcy8Wp0WCI1kIXNAPqdS1Ps8rDlmlPVN2ivSywP5uW4MLzgBQz3Ll5UMHpWXbV+HZYUtDrjvRB0d7C6/lrkbuqYcUIX+gwMNdh8pOXNOnowsXSyaCqcI4vDZqIghrM85nfbNBG5/hWNbfzdXlaFkaIq5kIHl0Qyy3mbeqrrhlrHfXj481SashUtxr/bNn4DTM+gr2qcTBsaNQGNQPKtpu0mU77ZAagMOjKUSdFPuGorZgL3Ml0kMXVWIymnNYe6eF8T4Pv5AZWSgGZj4rY1Bmi6CxabVFU/3muxpdiKDeiHWINH6piaU/e5shf5XMK4NxHpTKxkvWIFzioPsbx0XqoBF02cZ4R4OROeo4gcCCR/b0UnKQb8VJc1sbFIDswqwKoVDf19xJfZGHjNYSmjCfxR8RspT3e/29KBjZMbg/nKYP873IcNNES7BRueAJplFlhzCv0fc6I4BEHcjH2ys4ELEmDtmebWokmwNPB13pPFGRtpm+Jh6pdXhiHxSR4vpy+V5izT+KhkS08BXlHtLUp53Lj8OX3f8awwga1tX5r61sOPfvoZybhQt0X8hC/9Js5BWwXOvINw7bdx3WtEhqcgb655erIuvtG51k1ZRxRb7Cqj28VnS1culIktx4cIM7vCKfPfnSdF/yyUv/bQZmQlRP+OyKn2R+17VMsS4HkIOE9issR3S80jtrGNVA56qfkn8eH4JZb2X7wpMzng/Dww+51xq8mYBYU
 l3yXeKTN
 nOiHZurE5Hrcf2dOzPR3NjxREISzlwKJSZLQkZtx2+TVYCbjnVnuo8NQfVQs7TGX5SCJC4M9GoxHLL9TbpufXIwgF9FHc+vBwP+xogI6a2RONXL8/I6CH6WM3LLDk6XGaihlZ/ZtE1lBsZjX7Qjxenznlf3j6WUlEfJ65r5MAi/UurqxDclOUjvU6LMFOrLJn3RTrx00Hii/M9LMKe1gGRaldi5wAhoUp1w5PkXCpKpjV51d7Mk8TYQNXrUNRojpOGPy3lOYLnqPb4XDSBwCFgxhLLklft1wzG8WvsnzxqwGB+gB8R7BQkFoPd9nThfFuNrlq5c9S/jRjFLaHsqaYVeOynZsorRaDLUwH3bXJ67RckQ99Ki7Cmzv3WXsx1oEvLtCRoe/g9vg1gM+gZzQArvWNHY6vvWtLcrjNrEX2eV/JyUFiZNPg6IzUk/HFtuoMVqhoqHgikqBMACBc+Eb/5X9XOLD5uePYshyzp4mlYDLtv9oyGB6p4Rb881DO5oOZiE/YsSkzEPSGj/no1NZU4PTueje3jI/7/wCmMNWDHNNizdM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 7:07=E2=80=AFAM Chris Down <chris@chrisdown.name> wr=
ote:
>
> Hi Barry, Bingfang,
>
> Barry Song writes:
> >I'm not really convinced this is the correct fix. It seems to work
> >around an issue with min_ttl for higher-order allocations, but it
> >doesn't appear to address the root cause.
>
> Hmm... the over-reclaim for high-order wakeups does need fixing, but I
> think the OOM kills are a separate regression and should be fixed on thei=
r
> own. Before 30d77b7eef01 ("mm/mglru: fix ineffective protection
> calculation"), lru_gen_age_node() returned early for any non-zero
> sc->order, with a comment saying that this was to exclude
> compaction-induced reclaim.

Hi Chris,

Thanks for your comments. My point is that rapid aging is driven by
over-reclaim when we already have plenty of free memory but still
cannot satisfy an order-9 allocation.

Once we fix the over-reclaim issue, we should no longer see such
aggressive aging that leaves all generations across all memcgs
extremely young, which in turn leads to the reported OOM.

>
> That commit needed the memcg walk to always run for
> mem_cgroup_calculate_protection(), so the early return was dropped and th=
e
> order check went with it. Its changelog only talks about the DEF_PRIORITY
> part, so it looks like the order check was lost by accident.
> should_abort_scan() still has the same check with the same comment.

Meanwhile, if fixing over-reclaim takes longer, I'm perfectly fine
with addressing the OOM issue first if it is more urgent.

Perhaps we could use the following patch as an interim fix?

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 91b301c9e6fe..5d325c20e9e1 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4569,6 +4569,15 @@ static void lru_gen_age_node(struct pglist_data
*pgdat, struct scan_control *sc)
                        reclaimable =3D lruvec_is_reclaimable(lruvec,
sc, min_ttl);
        } while ((memcg =3D mem_cgroup_iter(NULL, memcg, NULL)));

+       /*
+        * Higher-order allocations can cause excessive reclaim and rapid
+        * aging when memory is fragmented, leaving all generations younger
+        * than min_ttl despite having plenty of free memory. Avoid
+        * premature OOM kills in this case.
+        */
+       if (sc->order >=3D PAGE_ALLOC_COSTLY_ORDER)
+               return;
+
        /*
         * The main goal is to OOM kill if every generation from all memcgs=
 is
         * younger than min_ttl. However, another possibility is all memcgs=
 are

Thanks,
Barry

