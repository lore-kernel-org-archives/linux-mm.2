Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC60E606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 06:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EV0mvdlH
Received: by kanga.kvack.org (Postfix)
	id A2AFF6B0719; Thu, 10 Dec 2026 01:46:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B93E6B071B; Thu, 10 Dec 2026 01:46:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 87A9E6B071C; Thu, 10 Dec 2026 01:46:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F04446B0719
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:46:52 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 448FB140622
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:46:47 +0000 (UTC)
X-FDA: 85527140454.26.17BF127
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 8C05E120011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:46:45 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EV0mvdlH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796885205;
	b=gRdOXto9lC0/Joje7Q7PwDsYAUE4uYz0GtrZo3+FhHp+tas4Q+LRnOQRAiT/obo7pFFfIi
	Ar96q1MoSmHOyUhIdKRfYcmpja3IocXE/WdEPSviqJuO3ED0NgSg8/8n2ENdNXYFFFHLDj
	o3DRjCwSoIs7+lrBCw9PnvNG6yPZtYk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796885205;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hfbJMqFO9m1TxMRr5rlHeyUdN7Lkn1QzGG3XokeCUjQ=;
	b=K0OwGTFzrKpMmNhQ+py5jY9zrV0t6jo0BmYje7bRID/FWgdObLJCHEDMTDKQUouZOHiewm
	OPCRX/1RsJNGjSgBZH1iAdLV3EvuetncvUhjP+DSIZ4YNidD/McASzolSL1lUI36aoZQYe
	O6f2FzxgpRjlBf76GzoRDPjLpttiFuE=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EV0mvdlH;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B063F42DAF;
	Thu, 10 Dec 2026 06:46:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFC6E1F00936;
	Thu, 10 Dec 2026 06:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885204;
	bh=hfbJMqFO9m1TxMRr5rlHeyUdN7Lkn1QzGG3XokeCUjQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EV0mvdlHiy7FL8KhfvO/vOTbwsTY9EqtJrxvc9lp4wO1Jp9RuIqYDfL+OHMZekIhI
	 fHG5Dmu0GeUs1BuVbDA/MsoPSH0GnfsF94tB//4A/mI30DHlEAB/0mEgA3dxVhWvDv
	 mCzhHmS1ugUGdbAbvI8dX94i22ha11b3eeru/4JHpCoxWcy5oBEum+HH4d4F9vadNB
	 1u1hdRR4lxuxWR5g2qEUHMMU0liSrEoIiAJ3GatQHie5Mou+8aAAVmqtg+DSxnxBZy
	 Le4N5nM7+Zox4nmlLGlqU4jGf2SQkc4sOKuLfuB8dEiUYlORTIMZ5Rj3322Q54xWmR
	 Jkvwqg29rSiSw==
Message-ID: <sashiko-outbox-260337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 3/5] zsmalloc: add deferred threshold compaction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sergey Senozhatsky" <senozhatsky@chromium.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Yosry
 Ahmed" <yosry@kernel.org>, "Nhat Pham" <nphamcs@gmail.com>, "Barry Song" <baohua@kernel.org>
Cc: "Brian Geffon" <bgeffon@google.com>, "Minchan Kim" <minchan@kernel.org>, "Richard
 Chang" <richardycc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "Chengming
 Zhou" <chengming.zhou@linux.dev>, "Xueyuan Chen" <xueyuan.chen21@gmail.com>, "Xueyuan
 Chen" <xueyuan.chen@vivo.com>, "Nanzhe Zhao" <nzzhao@126.com>, "Chris
 Wiseman" <chriswiseman@google.com>, linux-mm@kvack.org
In-Reply-To: <20261209064551.1637354-4-senozhatsky@chromium.org>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
 <20261209064551.1637354-4-senozhatsky@chromium.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 06:46:43 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: djospqyqt19i3nt6s44x4gbq7ojzsic8
X-Rspamd-Queue-Id: 8C05E120011
X-HE-Tag: 1796885205-646741
X-HE-Meta: U2FsdGVkX1/Dspop/XyQqNhNIvNKDGzmwV9Cws6tFEOgG9/44/wIt3tKJtlweh0Cg7IlGhQaB/aJxe5GHfW2gdeslvJWjTb5NBIK3hTz+bjpHA7mMj/3f45vLSCfmuuAs3MsG78qAMdUpz/9tAZLsZsStlPP021B8ZPG/Nx+pGswvBsekPze+xoDmpCaRpvVQCUjF493IQcYyZOCnUZoEiFJ7INaWjkWkBHgGfTmLUltpEMkBUJB5+Znp04ZJFs62tyJ+MOJcPzXQIrFOpVrfevRJzxXKGPNGB7R0Da82mu2qz8dUuk8avkHoS2KcjZqy9wKm9feGO/+EUodYK1MAmT8aZu1w/vvGZ9oiAJ1IB9SA3Gs7jg+oy34Q+q5WxH1ocb/v5A0cXJb7u3glHUy6Dlap9L9us5OeMgr6P/aqCgSCjFktomfSfTPK1Bvza+Da9GvQIS7eJw/LYi3qHAoSMdpUpj76k05ZqOk0t9YukVVVImWs8xLXwjuz/sKmY2A6+nAlVhAPkbj9SQ1Wn7CO1rOPafGOe3O6KhAaI+LMv9j2pCizmYk/xca1p0UV/3b0cklqOp5CH08Xn/xuHRwtuCRwo5usoaif2lqEMOzI1oZmO5L4qTGfR1Mu+J2TNl4Alf5JX/W2Lx4kMOVQmgGP/6s0XEoP+owhzDLqsBBcCDMEyBw4Ef+pFoNrcdLLY8q5AhZIkWs2evpivJ3kRXQBsQidrs1DTIXMUKcVme4s4OTCMpahpuj3qbbrH3C+48HG5tfWhDGJ1q7ILYaaF9d9hzeByibywnR3c4KT9AlZ8sOZedwpzOH+hF5CZ2J2mcmUwmYwhqOlPD4j9w5B59PjLzcfmOVuo1H5vcJ1ofcN3Yn4kLIA8uxjFavijcEUTQr7FEGn5iKwBaoVdQCvzDrGeHzNN9dv8meqPmaQTjCz6uMEi+butoOA5dLEvFmEyjX3LpJduiZZEgGWzVCJCo
 WD9Yi8Kc
 MUcdoYJRtUgDb0C0+CS5YoqZhWuNVTy7fS8nuWAw8O9iKO6HpIXMWUiLX0A/wycaQJsifWdWKxRj13fql6gaWRjSq5FcKWQXgFelW8Dp5ipyCH6v3+GXKI34yo/nIhBkkKWxKY64CWZubISC1WZ63cEcEvrEJHZRW17PrBHhwoT4B8DDJX6xGU+99dvfACVhh9G56JGxNGJgN/D4lUK3U1XLRySKYo4fE+JBoScg8VJWmb/DldRCaIt+GirOFjX7tXlIQJoMFBJnyFhNoX8KcMy78YbGNNeWzp+Bhy/MpXyhsoJlSni6ZZZ+I9efn7w77F9/VcUoSPYCGFSb9+c+Jhnzq98GeREI+JUXRL6AmDuS4sqSZsAIjAcOJiyMhczPNX4JQQDjWNGHYoaBBv9Dftgin66l7q6XUNgeHAVoyQzZm1S90Oa5DfQM6WsuuZ9WQ04cmWZvT5tfjag8gODymGXlO0DAGaS50wVB0k/2AoyfHSYXY90tt4kMyBCVPKWiaWwuwfJpDHk9XhJC4FFBQDAt837yClON9LVYDZ1w9G2jaU6bqOd6sMOvE0zzMQ6TyWztXdqPL0ZaY33WJKqFwXbe1yL4zZGJt11jpljHkdFfJX/VTINqHeeV5ANrylFZqeLrISLrmvEQ5WNWrcaqdi7d5IwwRmmfiiv8Lm1Jo/CSJpw428DeAWnc3UfSK0A14lgufN5++imXLy8KYLOO1iUKc9nACeoAcEFZE9Pyu7lRrjH+jJcN9V3yLTco7Px5hqmh5o4+kkToqmfvjnpTDzBGTP7C4LoHI8YthyV9P4B7SJf2IfBl0vr/kZQwREb2ep1n+Yj+j/n5uDot1XDoKLOpDdr5jsmdZko4q1jIRy98NOcadUHx1H+yxNNjCy3S5ZJ7fZQSzSYnEqHQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/zsmalloc: zs_free() skips compaction trigger when freeing
  whole zspages
--

commit f235650e2edc6bc20e6082d0c2fbce97de9e35c5
Author: Sergey Senozhatsky <senozhatsky@chromium.org>

zsmalloc: add deferred threshold compaction

This commit adds per-pool deferred compaction scheduled on a 5s delayed
work item from zs_free() when reclaimable pages reach a configurable
percentage of pool pages, along with zs_set_compact_threshold() to adjust
or disable it.

Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6Ok=
fEfsmJHzDHLPS3FCUQg@mail.gmail.com

> diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> index c0bad8214853f..301dfd04a2505 100644
> --- a/mm/zsmalloc.c
> +++ b/mm/zsmalloc.c

[ ... ]

> @@ -1498,6 +1505,10 @@ void zs_free(struct zs_pool *pool, struct zs_handl=
e *handle)
>  		__free_zspage_lockless(zspage_to_free);
>  		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
>  	}
> +
> +	/* Created a hole in a partial zspage, check if compaction is needed */
> +	if (fullness !=3D ZS_INUSE_RATIO_0)
> +		maybe_schedule_compact(pool, class);
>  }
>  EXPORT_SYMBOL_GPL(zs_free);

[ ... ]

> +	pages_to_free =3D zs_pool_can_compact(pool);
> +	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
> +		return;
> +
> +	zs_compact(pool);
> +}
> +
> +static void maybe_schedule_compact(struct zs_pool *pool,
> +				   struct size_class *class)
> +{
> +	if (!READ_ONCE(pool->compact_threshold))
> +		return;
> +	if (delayed_work_pending(&pool->compact_work))
> +		return;
> +	if (!zs_class_can_compact(class))
> +		return;
> +
> +	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
> +			   ZS_COMPACT_DELAY);
> +}

[Severity: Medium]
Can freeing whole zspages leave pool-wide fragmentation above
compact_threshold without ever scheduling compact_work?

async_compact_pool() compares pages_to_free against total_pages, so the
ratio rises whenever pool->pages_allocated shrinks.  Yet zs_free() skips
maybe_schedule_compact() on fullness =3D=3D ZS_INUSE_RATIO_0, and
maybe_schedule_compact() only checks the freed object's own size class.

If a pool holds sub-threshold reclaimable pages in compactable classes
(say 4% under the 5% default) and then frees huge-class objects, every
huge-class free hits ZS_INUSE_RATIO_0 and shrinks total_pages without
queuing compact_work.

Pool fragmentation can then climb well past compact_threshold and stay
uncompacted indefinitely until an unrelated partial free lands in a
compactable class.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209064551.1637=
354-1-senozhatsky@chromium.org?part=3D3

