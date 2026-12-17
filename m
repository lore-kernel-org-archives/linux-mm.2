Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 968FD606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 22:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQCCznk+
Received: by kanga.kvack.org (Postfix)
	id 46F5E6B05DD; Thu, 17 Dec 2026 17:18:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 447616B05E8; Thu, 17 Dec 2026 17:18:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 384596B05EB; Thu, 17 Dec 2026 17:18:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DE1206B05DD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 17:18:41 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 36E3D804C9
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:18:41 +0000 (UTC)
X-FDA: 85554890442.26.7D2CF65
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 7667410000C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 22:18:39 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RQCCznk+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797545919;
	b=aR5uvCzwpgzdRMmQW+18lVkr2DBX1otKPoqVh/yPYo9yaE1+UJ8lbJdIRVbFxzJ/BSyRt0
	6y0AzJQzx/er+75s9xxahME3PPcQkzGMWc975bZR1UM76+FprLp7l0KJJSVkGSgMDwZago
	sC10dO9SfTG8hc0JsyQNxJyB9gYYRFM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797545919;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oT+/hfzykaRRg00I0hiJCXP3oK+unIve6PPXgrmAoeQ=;
	b=a9I2CUnX0zW75NtpaOh7VSiIhBMqqGLOtQIzynCDipvGRDYYzBbd5XwgYVEB7v8BrWmGna
	l5V1ov2jQP33jFbYpvVG4Gh8dubcU5s255MXbDmzclVHzwG3rcJESABKbg051FcsUILrfk
	O1/wLCpzU9KvPZ3vZrgEz7PjJvU8CbU=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RQCCznk+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 52548405D2;
	Thu, 17 Dec 2026 22:18:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FEE81F000D9;
	Thu, 17 Dec 2026 22:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797545918;
	bh=oT+/hfzykaRRg00I0hiJCXP3oK+unIve6PPXgrmAoeQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RQCCznk++N7cEXNUGzZF9LILf7Kea7UA+9mAqqxYsoqHNg5QLO+teVXc7SqAVYEQX
	 Hjo/BnoBD5+QpizXsT9IIKTLfyS0RKbFKv4AwqvfxHsfjYoD00KmUWDD8xLAEhi2eJ
	 zV8mWjtLJ7SikPclSFPUvoVfKrNUp3jNfyTnw+Z7de+pvDSLhCxyTWe+BIHGCmTJjt
	 J4EdjkkjGwD6P+kVMBX7VfFOscuSSW9FIuHkmgSG6gXIb984EE5DFTh4KqkKjswsmU
	 0FCF9EPC4aTODMZvh4a4cmxWr1QQR6gAajpb5YEDij++utNT53EmR8AsMytSLCjprr
	 D3qQqsm20LzZg==
Message-ID: <sashiko-outbox-276319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mm/mglru: fix memory.low under MGLRU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Down" <chris@chrisdown.name>, "Andrew Morton" <akpm@linux-foundation.org>,
 =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Kairui
 Song" <kasong@tencent.com>, "Johannes Weiner" <hannes@cmpxchg.org>
Cc: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>,
 =?utf-8?b?Vmxhc3RpbWlsIEJhYmthIChTVVNFKQ==?= <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Barry Song" <baohua@kernel.org>, "Qi
 Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Axel
 Rasmussen" <axelrasmussen@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Michal Hocko" <mhocko@kernel.org>, linux-mm@kvack.org, "David
 Stevens" <stevensd@google.com>, "Ridong Chen" <ridong.chen@linux.dev>, "Thomas
 Andersson" <thomas.andersson@gmail.com>, "Yuanchu Xie" <yuanchu@google.com>, kernel-team@meta.com
In-Reply-To: <325c292375541c019afee13668cac90529c5cc1c.1797540904.git.chris@chrisdown.name>
References: <cover.1797540904.git.chris@chrisdown.name>
 <325c292375541c019afee13668cac90529c5cc1c.1797540904.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 22:18:36 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7667410000C
X-Stat-Signature: j9y33udyhs8e9xi19exbmw6r1hggebuk
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797545919-10101
X-HE-Meta: U2FsdGVkX1/X6y5382Bi/oXerlgwq2JA+spmOI6TiNyl+MzC1T/SatPXPYxvYO6dP5xJ18+CakRVFY7qFaNVPUL9LoI5JaH1gG/to39+WVszmbqW0wH+/8W5WrSAI6FRY4Y3jP2PeqstnLGq6qW6u6VuKmD6D94rGNDb1boG12y71ciJYH0NVL3kW8lILERZWuMU0eyqgY/vknt6pkvwlmKSruE8Qpk+sCb3akHOgMF8o34xMs2JzQYds/L6hnsx3kw1QwEVGlGGGlt32S3kUpWbOFDztwygvrpvjHAWLq7peVe7WygVjDvYhuPaSlaodKQcnx9UexL6V7YCXAvTsiCv0BhEP0elCZNGewFp7sbBZA7anOQp7N+vo9PvPf8B5oniLAdovPI1HMj1o2Q6OclCv+4IrjVJgaWE3iRn2yg1otux/BpXoRX7uIoqvmVlMOgU9j20sy5kFQfsNtwo2HLRAGUftjQmrM8Pn5G3/wvYJFM6HUXzYQqN/T/p+9/NSMSwoPh0sLLmbvMzFujaMKsugjfS4xfO+ulCoim0x//1kbfdch8m/JS3PVhgw/a2IwZxpuFnNpntR06m3KiUSbSWx5spj7erCNAMqBBEFhgiV2qNkdzCANvD6/KvP/P8qvpFvjRqk17awMYR01LMDLSW1HhvOvbA3fmmJrvtCVAm9FL2BaEmhJuPWsZoiFF3CvHHUd8C2XU4g44W182WiIeAHFUHiaPkj5NcCIXdOgLarZ5SY3pX9hKgjduL3c6u+iDd+WzTzq1CydRHdkYHfIm3BFGX1kEvEsg/HVgVmO+xliuDzjOwva9bsGIVZD3rH6hQFKKS0uDjQ2rozkRUzJ5qwYXE/mDk0PU1RsfIGemPin5Jxn56TxsaMmX6Tvk94s2dOYFpSQ1CQIqkUpKN3lL9yQJYiw4CIqFvTeIA9IBGRaQnl2UNTTaZH+E3SjKdSQRu+oVxFYW361D7wQy
 TW7W3rHX
 mPDe24/PdTSRoWs8s/Be0HzTh6KGI/gvgDkhKlIduytPzDEtSp/b059dGmqgOYWfMIBHhxTqzgrI/Y84cmFYyzHZVzLT6fG+UR3Ihl7ojEX5rEUyed+ASvlmKMxI9i4Zz9K6ECE8IEJAk2lq4pRNs7tqvYXc06Wzhmrf7SAbQ7xcw+zWew+BHdkAFeR2KSXOYuwUHRp1m0CVmEbpY8b4aGXD4iPfNRk8PoIQrTMlTexoNk7GsjvHmFxsIN4/B7qiPjzbY77x3fs8u9H3Xn/lQDQlFHpCz/h5Eo1EHqqZd4mzQ317UffIszy/ImWklgzMnCtjgIpSNw4kvGwtAtDl+W3JgAUG2llqqISifh0Q8W/iUAr1s6j7vDXwVh48ING5+H7HS7qYS1QvIzVFvoWWM3aR5TZ+Pw0hmIgm23JWIWjPP04qD7D+r5gYI2Df766fJ6P9qVHK5f0l946tuhDbYmBG/yVa/pY5okys0138GkznhiU6VJj66U3fYO7g9J0ZjnNHeZvfpMMY0OPPQVlHyEFRq9eFBu2Iaonr5A+PuXMkDgZxl7UfGc3x3uivnMiGGR1hNNPSzzjsXP6zKYdOyW7HdgceK4Ucyk6aA1DrZjwX99rsMKTsHJCwnjtPkPsmsS07H3mlnDA2ErODk9cUgEbXeJn7ajNqRR8lwr7xw43fiK4xOQpTOjB58o1jg7MZtbNlqukZdL/RWOSUbrRK497f84eC2KGbnBQ9V1Z/2N07PNgoULCdjf3stXADHXggqSDkAd7SUDRweb7B3MNb0dOPVNenRMEEwiLYiR4mNkshGRX1ZPGONMD0os10lyQ5CYkCnBeA9kG1zcmCa3iCGeeIrMLoBjTVZz3KAR28ASylVg+C9UIQzpSCTFtLaUKd6Dg1bCc4KIO8Fn2c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: memcg_lru.lock contention and wasted sweeps in
  shrink_one() below low
--

commit 66abf047ec944c3b90d23ffbb58841f397785a74
Author: Chris Down <chris@chrisdown.name>

mm/mglru: fix memory.low under MGLRU

This commit changes shrink_one() to skip memcgs below memory.low when
sc->memcg_low_reclaim is not set, recording sc->memcg_low_skipped and
returning MEMCG_LRU_YOUNG instead of reclaiming on the second visit.

> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5bf826741bde8..3804cbd37b0e8 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -5590,8 +5590,10 @@ static int shrink_one(struct lruvec *lruvec, struc=
t scan_control *sc)
> =20
>  	if (mem_cgroup_below_low(NULL, memcg)) {
>  		/* see the comment on MEMCG_NR_GENS */
> -		if (READ_ONCE(lruvec->lrugen.seg) !=3D MEMCG_LRU_TAIL)
> -			return MEMCG_LRU_TAIL;
> +		if (!sc->memcg_low_reclaim) {
> +			sc->memcg_low_skipped =3D 1;
> +			return MEMCG_LRU_YOUNG;
> +		}
> =20
>  		memcg_memory_event(memcg, MEMCG_LOW);
>  	}

[Severity: Medium]
Can returning MEMCG_LRU_YOUNG here cause severe contention on
pgdat->memcg_lru.lock and wasted reclaim sweeps when all reclaimable
cgroups on a node are below memory.low?

In that regime, balance_pgdat() never sets sc->memcg_low_reclaim, so
kswapd hits MAX_RECLAIM_RETRIES and becomes hopeless, shifting steady-state
reclaim to concurrent direct reclaimers in do_try_to_free_pages().

Because try_to_free_pages() sets nr_to_reclaim to SWAP_CLUSTER_MAX (32),
which is below MIN_LRU_BATCH (64 on 64-bit), set_initial_priority() leaves
sc->priority at DEF_PRIORITY (12).  Direct reclaim then runs 13 priority
sweeps in shrink_many() before falling back to shrink_all().

On every protected memcg, shrink_many() calls lru_gen_rotate_memcg(),
which takes pgdat->memcg_lru.lock with interrupts disabled even if the
memcg is already young.  Once the old generation empties, memcg_lru.seq
advances and the next priority sweep rotates every memcg again.

Rotating memcgs across generations also changes the hlist_nulls sentinel
for concurrent reclaimers paused on those memcgs, causing them to see
gen !=3D get_nulls_value(pos) and jump to restart to rescan the bin.

do_try_to_free_pages() then sets sc->memcg_full_walk and runs 13 more
full-tree sweeps in shrink_all() at DEF_PRIORITY, calling
mem_cgroup_calculate_protection_path() on every memcg and dirtying shared
ancestor page_counter cachelines before Pass 3 sets sc->memcg_low_reclaim.

Unlike classic LRU, where shrink_node_memcgs() skips protected memcgs
locklessly, allocating CPUs on multi-core hosts with many cgroups will
serialize on pgdat->memcg_lru.lock across 26 wasted priority sweeps on
every 32-page direct reclaim stall before reclaiming any memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797540904.gi=
t.chris@chrisdown.name?part=3D2

