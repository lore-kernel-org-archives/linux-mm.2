Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D538606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 23:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEncaUbd
Received: by kanga.kvack.org (Postfix)
	id 6F6C76B00EF; Mon, 28 Dec 2026 18:32:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A7406B05B0; Mon, 28 Dec 2026 18:32:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E5036B05B3; Mon, 28 Dec 2026 18:32:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3DC856B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 18:32:58 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 92ADB1A0778
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:32:57 +0000 (UTC)
X-FDA: 85594994394.24.4BFDE77
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id E35731C000C
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 23:32:55 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UEncaUbd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of roman@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=roman@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798500776;
	b=jEtQP+GI+rjiZL+fVCHhgdzKD7n9qTO7ic8FHXLVsvOmtbszmiVqN4SmmKbaJEMOxIctHV
	DbEwJnTHUkC2ZId1HY5P/lQNmfWaCwwuMpwdG/NpgJFrBE1E0meRUu3sFJz90jVM0Tu2BB
	oDiCQJfb/V31oEQO8JnLZSiUC90ODuo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798500776;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ti9VQdxr/BfOSQiWcwBzsDVvlHmng1co0/tYFnAcv3A=;
	b=4qoX4fZwMW8XMs9d9+HthY+MDWYiCzLRO2x+jYtA3qOCk0A6BG8JfWXxSjjg1IIxJqmvQ8
	KacpUtMoTmh+WNqQ+SFlXuQ3Bv1DR9eZ+V8tDQr45TNXv5Snsdb4bP9b3lXlVzKP9kcnDb
	uIpGQZeufNyev5ZkxTd8covVqsyTKAM=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=UEncaUbd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of roman@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=roman@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 774BC60E88;
	Mon, 28 Dec 2026 23:32:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134931F000D9;
	Mon, 28 Dec 2026 23:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500775;
	bh=Ti9VQdxr/BfOSQiWcwBzsDVvlHmng1co0/tYFnAcv3A=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=UEncaUbd+LyVU39+xJ0CiMc5DOeL3ibwbw8ynmPAlrbky+wgvfbvST8rACPHcfeoc
	 59MC1Vi0XOPxFrc9PrZ0ebmKqUTihJI0x8/ebfJSmRDnGAgWie8ofmzr2TMaOuNZUQ
	 QgMhY2iZky1B4+CknZmG2sws4xlZq5aKXn+5HZtu93vz6P/s87Dy5x8e1+vixYSpTv
	 bfCAB8ZdIxP9yHG5Pkyiw0sF44fSmY5iLDvWu1UHT2HN+K3kjTN36LGsbZWtFLhMpa
	 kMSsYwmw64bxoa/xaLm5Wd9EtqRXkwSgBRqZqG3/R6E2MzyFQs4aUCAqTVbfo8nEcq
	 xCJmYTZs7YHFg==
From: Roman Gushchin <roman@kernel.org>
To: sashiko-bot@kernel.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>,  "Michal Hocko"
 <mhocko@suse.com>,  sashiko-reviews@lists.linux.dev,  "David Hildenbrand"
 <david@kernel.org>,  "David Rientjes" <rientjes@google.com>,  "Shakeel
 Butt" <shakeel.butt@linux.dev>,  linux-mm@kvack.org
Subject: Re: [PATCH] mm/oom_kill: avoid truncating oom_score_adj to zero in
 small memcgs
In-Reply-To: <sashiko-outbox-290723@kernel.org> (sashiko-bot@kernel.org's
	message of "Mon, 28 Dec 2026 18:59:40 +0000")
References: <20261227185917.2872668-1-roman@kernel.org>
	<sashiko-outbox-290723@kernel.org>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Mon, 28 Dec 2026 23:32:54 +0000
Message-ID: <7ia45wwd3rrt.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E35731C000C
X-Stat-Signature: 6t77m9j7ot4iq4bcphhz9ko98669g5i5
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798500775-409159
X-HE-Meta: U2FsdGVkX19acDl70pWeUq+B1gaWOu4KghVX17qaEELt74SrG84bY/+AtSUq4KAvxJEQwcPAsOlOeKiPJ4tWA1wVoZ5bpW7Ts9Na03nQlcd10d60SgpMhLQsVQrOkSw+bQYw0d4pfQcSFOKT2ZpQ3TGYvmHg7GVezHwPnH4VGirjJt916osdOfByH/FMI32ettchx8C4Itcicwlq7IA4K0jtdqMKvYDIQJ9Kj3B8mbrA7VIdK3cgqMS9pDZlJyYzsdYIlbzhBn7SxOcxzGeUStvtTvM25oi11w6tC7acOR0F/Z9C3wG0gVvMpmLCmpXd5n62RXWI/2sgtnio6GkS3lw9x0i1c2QFDrL+yPdM8twefLb7mHdalR4jdRTG/NhnwwU9vf377IroLrhYthZXMyp9nVpJlSJrI3Vdtpi4o8I3JLHwzjuRg2gop3QJQ3XNrVGWdxECXzwyofd1AFSxJ9SUj/rtAhr5jeWTthi/ulUmg4LArL5bpyymVOq56gkDdM9TaZ2s2EaCGAPewCssgSsAMEtmo59Y/4m7zw+IF/C+mHOvD8ziVl93LaEoZ1738xi5auDOV4NBzJSU/EeIqtowK82LFpSonQVcCzPE5/gr6UbrBNIBMBA2M9UdAsDEy/PX2fEqaC2aK8+dPIoJzJdOAbsRSb4MTCJEE4KO4qiDlQzzcAWjcS230yEdUPhQGniefXv3a15sUMoJC/ikI44QxVESF1EjjQJFV3rWhDRfjF52qePepcu8GOlJkhHezVYRrVD7vAvyfvldJOX1FXYi1Go9gWZOkazMR90Wtftu1McFCyPQJ0aVHTl8Ko84VqqjnskLvGpFIIokSfg/xta11wOXYz9+3cYtLIfMOYbIOFxm1WudqpRhuqIXuR34cJFAaWUaOpjKvbEgS1MzSn2gByvtrhi1puzBHnVcwzMSbffS2fagowfGVGHLc52sSzyyRpYc6mmA482JrKH
 OA3ya8J3
 J9aUovYWYl8qZBtRM2kpcnpPkuW0C/BYh//EH32A3Miwna6y6Ce3aB4uh83DXGq/SfeD6MvdHGW8R1sOHK0A/uuch6BzGDyr8PADbU9yzAWiFCXR4OabKvQ3wOVthBRdTFn0Zu10SpiOt8wRdocvCqua6tSC7GM5PA3OYUAFlPZ7moux1O5WsmjD7Z7XHvQg8BUbTW8Ro1BSHbd6gW06FglERFBUXpnkPf6HLgKn0tG7caeUAMrVtvjWcEoF/B4iMaLmRY1JlB+eemuTouTBzGIfE5MNUYDOn0qJNAlLtXOGbfBRK0zlD7Y0lUId16l8gye8XH6hrQkv7kB7nQiQSzoQJDd9r096ea6r4Yqme9tce++a/EQIwMlESyXGL6sGHhDB06N7sLMVTI+Ez8CB4x+6tSbc5rch+/WgDF1c8CtBdA91Cy4VmbtJPy+d7Pp2+oTDKBhRVxEJL8t8TM4hxmXNBlQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: signed wrap and overflow for large totalpages in
>   oom_badness()
> --
>
> commit 607cda0760ddbbdfd49bc5a6cfcdad6bccd6d7a6
> Author: Roman Gushchin <roman@kernel.org>
>
> mm/oom_kill: avoid truncating oom_score_adj to zero in small memcgs
>
> This commit switches oom_badness() from dividing totalpages by
> OOM_SCORE_ADJ_MAX before multiplying by adj to using mult_frac(),
> preserving oom_score_adj precision when totalpages is small.
>
>> diff --git a/mm/oom_kill.c b/mm/oom_kill.c
>> index e025efb35e5f8..0f17153a5b1f2 100644
>> --- a/mm/oom_kill.c
>> +++ b/mm/oom_kill.c
>> @@ -246,7 +246,7 @@ long oom_badness(struct task_struct *p, unsigned long totalpages)
>>  	task_unlock(p);
>>  
>>  	/* Normalize to oom_score_adj units */
>> -	adj *= totalpages / OOM_SCORE_ADJ_MAX;
>> +	adj = mult_frac((long)totalpages, adj, OOM_SCORE_ADJ_MAX);
>>  	points += adj;
>>  
>>  	return points;
>
> [Severity: Medium]
> Can casting totalpages to signed long wrap negative here and invert
> oom_score_adj?
>
> On 32-bit kernels, PAGE_COUNTER_MAX is LONG_MAX, and mem_cgroup_get_max()
> adds swap capacity to memcg->memory.max without clamping to LONG_MAX.
> Because memory_max_write() updates memory.max without oom_lock, a
> concurrent write during a memcg OOM can pass totalpages > LONG_MAX:
>
> CPU0                                CPU1
> mem_cgroup_out_of_memory()
>   mem_cgroup_margin()
>                                     memory_max_write()
>                                       xchg(&memcg->memory.max,
>                                            PAGE_COUNTER_MAX)
>   constrained_alloc()
>     oc->totalpages =
>       mem_cgroup_get_max(oc->memcg)
>   oom_badness(..., oc->totalpages)  <-- (long)totalpages < 0
>
> When (long)totalpages wraps negative, mult_frac() flips the sign of adj
> for every non-zero oom_score_adj.  Protected tasks with negative
> oom_score_adj get large positive scores and are killed first, while
> preferred victims with positive oom_score_adj are protected.
>
> Even when totalpages equals LONG_MAX with no swap, mult_frac() with
> adj == OOM_SCORE_ADJ_MAX returns LONG_MAX, so points += adj overflows
> signed long for any task with points >= 1.  When points is 1, wrapping
> to LONG_MIN makes oom_evaluate_task() skip the task as unkillable.

Sashiko is right, but it's a tiny race on 32 bit systems. Anyway, I just
sent a standalone patch closing this race.

Thanks

