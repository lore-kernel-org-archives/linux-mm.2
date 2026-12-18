Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3AA7B606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 17:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cbpkrgXg
Received: by kanga.kvack.org (Postfix)
	id 1857B6B05BA; Fri, 18 Dec 2026 12:09:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E52A6B05BC; Fri, 18 Dec 2026 12:09:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E552B6B05BD; Fri, 18 Dec 2026 12:09:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C1AAD6B05BA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 12:09:07 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1631F16080A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:09:07 +0000 (UTC)
X-FDA: 85557739134.19.6D693FE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 5AFA11C0017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:09:05 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cbpkrgXg;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797613745;
	b=n9c5IU/xK70pgraGIsUMIzRlfDteN33yePj1/0cIiHRccXPVXi+V2nMuy0hpcxxmfPz2nS
	yDIsadIZ7HTlvSqlm4o1dEyG/3zxDcJzndmB9FjmrcwGOqvDdpLcHZ2Wy4mJRB32C52ahU
	SUdYVmQIFPtqBRqoVhLsKAe9qeaB7Y4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797613745;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aPVzSfROR5R8KSjhWDzJiYTNaRQbSki7crW9R+Hni5A=;
	b=xh441scXqBq89gmH2IrmJpRCudm23D9iBwUOXeqkrTyRiDQ3W+ta2DsMlT6VN0TCc4B0sD
	ytgA/oLY6jQT8pv0cfjBYS8EOd7qlXn93Vu50/49U1QrNpp9s0m3xkKDgDyFZ+VBVtTInC
	p+FR+e2WjphGbglY0pwBrsxuMYa8kQI=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cbpkrgXg;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8111D454E0;
	Fri, 18 Dec 2026 17:09:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91EFF1F000DD;
	Fri, 18 Dec 2026 17:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613744;
	bh=aPVzSfROR5R8KSjhWDzJiYTNaRQbSki7crW9R+Hni5A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cbpkrgXg4t9AnlgfMT3vETlguBzEKzB8g83UKulDFJmWwU8q/wLOwtQRwzENhhBAb
	 VTZRFcqGh6phykSweklfshlg1oFPN688R3aNsUT7hMHcPe4wo9WfGJdNTUznZKGsWQ
	 UypgcIuOupcYtLCRc04w4vLFcCxBzRykxeLoS1DJXLcSv4Lakv8GBO4zWYo1si7krr
	 5URJFIuBP1sj27r9DRy7bT+hhXT5851FDtt9guHY3wrbq6PnTZ31EeJbpFFKGyji10
	 C11x5zyDg5FQMl2jjnStPzuKJNRTKDKk62nZoK+BVb6harpZ+e2GfQZKgEE02jLrMv
	 1WvuSZYNAABWA==
Message-ID: <sashiko-outbox-278267@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 3/6] locking/rwsem: Publish the top waiter
 priority
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peng Huang" <penghuang@google.com>, "Peter Zijlstra" <peterz@infradead.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Will Deacon" <will@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>
Cc: "Waiman Long" <longman@redhat.com>, "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Ben Segall" <bsegall@google.com>, "Mel
 Gorman" <mgorman@suse.de>, "Valentin Schneider" <vschneid@redhat.com>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, "John Stultz" <jstultz@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Christoph Hellwig" <hch@infradead.org>, linux-mm@kvack.org, dsterba@suse.cz
In-Reply-To: <20261217170850.3003141-4-penghuang@google.com>
References: <20261217170850.3003141-1-penghuang@google.com>
 <20261217170850.3003141-4-penghuang@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 17:09:03 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5AFA11C0017
X-Stat-Signature: 5675gipentybkrdycie6jch9k6tobxa9
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797613745-565370
X-HE-Meta: U2FsdGVkX18bywdSY4ls+7NkX1HCG1ITCFYMAXjbRJusljDf/l/ZOlI8qFv3FowRteSajSeuifVvSNeyX/AJXcve3H+X9yLB5Th0OQGBE2njqnCLrFP3foR+UqOexQ5M0xIR/imIMk9S0S7H/cl0MOP6PGlxaS2Nt3fyKnaWUnsCqPOJslebCsd/lwFXwVDxLlUm2aFzrUn9v/AdjsFDzlkR0093HK5j0x5Yn0AxwRCQ53ILmBWL+4CnkxP1V3uTNxcdw5q87BDUaUijM0LNtMY+O5XFjeI7S4+IisTnXtR1Ce2OZPxx39zKUALaoJL4Z8KrQN6vViyY5EekOz3FPAJ3EhfSKPcTShSpJJHCBp0+5PTyQH9O/U5JE2Om4KGQJAe7VO8i8EF+L1+iwQAv44rniPaMl5ZC3Z9UgxzpINgB2JhMhAxCCgJHKqof7GowfYKNvShiBI+4noBVsD3rusNTXGHraf6ZkqE9ZTwAR3aVAqhxeEZyrB//qAHeqLq4NFnpxUjQUkc6cM6DiVXItfJZTw2WQPUIlBc7yCt31O/SeJ/Mh3963XiTzhf9pl3LN3KClIZ0h4ospi+KBUFlY/hyhy8xIcW/YtCmxmlhZ1xqm8I7hweCH4YDmgfZJrRYqlwfWOWnrDOdbnjUelAVNEOCwny6zWBvbM3t+dHn+PdZw+eFENr5RSbK4qlA/ePIfmWR5x/56bPJxXS/JLcHYvFRZjsHNyO0Diom0tDPWVsHIQRAvTsShTlU0FtamHnAH77/GIOYDqN2QhWiD6FaTaiQ0z8MWdqFpa0ZqbKoMkZSaSucbPm/lTTVlxXPdbVjyL/AJIYP9AhaQEkJk91icVq52h3dH+XJ/3L+WAkCDx6wsNhRW+w8tI9zjFf0sW8yIGO6yMJFTttyUL1u/QVosSr3z3D9j0AFRyyDgoLi3d7yT1jRlS8+dUbHG8remYkL37G1IcecEXOkgw4Eb7b
 ikWB7P7Z
 5hL9gp3TmBL1QXVuSBRl6HIiNnT1PMd544Ud8xjbu9ZeXFbgxJJMGM5EkIuXs15Hl2ybMGu3mGXLuvubNZg09OPlvGurpDziMcgzKa4m34fBUQL0dLAT70g8KKE227c0V5BRg0AXCKCSLJqYlLrLwvPsSMj2Rz7GuaZ5klN8DxKNmZmpk0McUsySJ1bmcSklAdtgWrGmMWJyDfbqylIm1OqTJ3UL/ObIs+8nBpwldkV0eNeGiZcK4d6YWHDroBEkkzx5a/TemMZwIyHlCQGZKeau55ZGwXWk0C3LXRR2eJxAU2iooF8vU+7nAhWqlQxdHluk4WNZFMqj4SWy2SY+WQCGbPjgiftgC6F1oMebHB6HXLCLPTcg5YsFL3PfG2UMpyHYiVpugRsk8tz56NP5cG7piE4yGYd6eCisaOGHfUCRuiGJT0ytYg7vfSPJj3/+q1FQcgiNbcFyH5y9snp68yfFGU/C8O0B7Cn+UH7o5/w+HZkYs6f+TA6YjAYAxXBb2ZgtNN5lFFPtWTnK6OoeswQoqFiypcOSwn7tB7qcLvK1rRoXYp9h2FPnKyP4HmVTH4kiM9h/At7PvobpN/Pg8MAEXtEPfECljTL5PXSsNOKE1DDdiNeJJJJYPECHaZxe5jprn7J/i5aqPx52qaAuTCUPERawK6zfjrVrZOIQDK69CKWTIc9ioeI5TmJiijsWqERxpoDasnx2KjRI6/oqxL+afuU9uT4upM3LCm4HzEzgVvkpivfqJ5e+97OGleLQBSzh61JBPgCfVZTSPR6uaPtaRBA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] locking/rwsem: extra wait-list scans and sem->count RMWs
  under wait_lock
--

commit 0650a59a5832c1cc82454a3b39c3009ad6638677
Author: Peng Huang <penghuang@google.com>

locking/rwsem: Publish the top waiter priority

This commit packs the highest waiter priority into sem->count bits 3..8,
shifts the reader count up by one bit, and exposes rwsem_top_waiter_prio()
for lockless snapshots under CONFIG_RWSEM_SCHED_BOOST.

> diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
> index dbad91bb6f477..15275a0822edc 100644
> --- a/kernel/locking/rwsem.c
> +++ b/kernel/locking/rwsem.c

[ ... ]

> @@ -855,13 +1055,19 @@ static inline bool rwsem_try_write_lock(struct rw_=
semaphore *sem,
>  		return false;
>  	}
> =20
> +	/*
> +	 * Publish ownership before __rwsem_del_waiter() so optimistic
> +	 * spinners do not observe OWNER_NULL while wait-list priority
> +	 * recalculation runs.
> +	 */
> +	rwsem_set_owner(sem);
> +
>  	/*
>  	 * Have rwsem_try_write_lock() fully imply rwsem_del_waiter() on
>  	 * success.
>  	 */
>  	__rwsem_del_waiter(sem, waiter);
> =20
> -	rwsem_set_owner(sem);
>  	return true;
>  }

[Severity: Medium]
Can the priority recalculation in __rwsem_del_waiter() add noticeable
IRQ-off wait_lock and write-lock hold latency to rwsem_try_write_lock()?

When a uniquely higher-priority writer acquires a contended rwsem ahead of
normal-priority waiters, rwsem_waiter_prio_recalc_delta() walks up to 64
remote-stack rwsem_waiter nodes under both IRQ-off sem->wait_lock and the
write lock, then does a second atomic_long_add() on sem->count.

In rwsem_down_write_slowpath(), rwsem_waiter_prio_add() issues a separate
atomic_long_add() when a higher-priority writer joins a non-empty queue.
If rwsem_try_write_lock() then succeeds before dropping wait_lock, that
path does three sem->count RMWs plus the scan.

In rwsem_mark_wake(), waking a top-priority reader with lower-priority
waiters left can append 64 waiter walks past MAX_READERS_WAKEUP and add a
second atomic_long_add() on a single-reader wakeup.  These separate RMWs
also contradict the commit message claim of piggybacking on existing ones.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217170850.3003=
141-1-penghuang@google.com?part=3D3

