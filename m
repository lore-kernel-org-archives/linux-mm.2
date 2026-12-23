Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F38A0606A334
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ra7sXf1A
Received: by kanga.kvack.org (Postfix)
	id 9977D6B00EF; Wed, 23 Dec 2026 01:29:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9485E6B05B7; Wed, 23 Dec 2026 01:29:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 811E16B05BC; Wed, 23 Dec 2026 01:29:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4C2F06B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:29:23 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 97E1E1C41E3
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:29:22 +0000 (UTC)
X-FDA: 85574270964.11.746A8AB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id F224A120006
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:29:20 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ra7sXf1A;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798007361;
	b=uNWGh1ywOdRuzW0iEqz6gR5g69FjtIOLn2FkEQsBQuAubkHrXbBhp1VM6CfbXr7/RYVAj9
	kotZVxSnL7kA7HdMwY6aG6rYsg+zWJCD8GKVCDQFCeDI8Y1/9+1NTA/r3Ug2Y9oR74YiyT
	O7cCsGdcZCImXMBTGa2YODsRX0q6xoQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798007361;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vWh+FO5FOu2HgPLG4zZhsYug8A7rk0uOacOCCO8koRI=;
	b=vbwW06Tx4PXhs01HRJ71K1XvEsnmET5mNt0pH9GGqMuvcxpli3ouG/Hh8Xk0gR2rJWJXLo
	qCHMFNBiLqKOeTVnRYQLzCy3Ok2C+RC6BwHzHbTEoGnio9oR2DH/cII25QOmKGEsK5PCob
	V/rz6uwIetV6hRB3jAh41GcxN1bua9g=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ra7sXf1A;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 95C206111A;
	Wed, 23 Dec 2026 06:29:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAE581F000D9;
	Wed, 23 Dec 2026 06:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007360;
	bh=vWh+FO5FOu2HgPLG4zZhsYug8A7rk0uOacOCCO8koRI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ra7sXf1AkkSHHeclrarLEIiTmoGTEEsq8ioAESAWgnDkPIFJ6PjXypPIFsrJHWJje
	 Dyihu1u7CO+ESer8LXBm+8VSfxnnVWQmVw/EUrmNXgysXPQpJVMTeCSO1SG2IF0XS2
	 YQs+42zzCthDkiVeN3uhlNQQzpOZpGL0NEhzuDwTtTkuywtBRMjmPikSElYJQu0JWB
	 HtN7BYMVw7XhGVDRxeS742f/y//kksX6NEfA0O3cSe2+Dz3W+OXHpzikG/3EMpeq3o
	 cRiweBHxEoU2FHk1Dw0vm3XDPsTJmIBpmf+TZV7xcjs+Upn+MXRZP7Pj0RnidNKb8p
	 7tDRd0sNt5/Vg==
Message-ID: <sashiko-outbox-285645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/page_alloc: Fix PCP high calculation when a CPU goes
 online
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keisuke Nishimura" <keisuke.nishimura@inria.fr>, "Vlastimil Babka" <vbabka@kernel.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Mel
 Gorman" <mgorman@techsingularity.net>, "Dave Hansen" <dave.hansen@intel.com>
Cc: "Suren Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Harry Yoo" <harry@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261222062823.338501-1-keisuke.nishimura@inria.fr>
References: <20261222062823.338501-1-keisuke.nishimura@inria.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 06:29:19 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: crhhxmdo9coju6dp57ad9fna4hscu17n
X-Rspamd-Queue-Id: F224A120006
X-HE-Tag: 1798007360-440282
X-HE-Meta: U2FsdGVkX19m77YpAUMptRp7zL4+OoSSeAARU1LOxxoCwLJpKpeA3We47ItyAL38MsabA72ipWCmIOHOJOXjp+WKzRVKWYjeyZrIseWEsZF+p8WaoD408hjQsOupTBIJdeYRmvSf1X7FZsTtmVN8gT0LhkT0gK/KtMNc5vp6r9/6O0cIEZxvu4tTllV9/q5J/v/6omPKG9GLsMnj/tpYkhVNLCs9MTrNOZf7AZFdbdGe9DgMtfbKdNgdMCa/5crTnuBiccaF2u9w+lmKqwuHKtZyb1A53rfbfwcUoM1Ns4Mf92bzitUZbzZZd+SEvjJ4b0MlOoeOwB3vvibuFk1bDXOWSIrDWoUb+p25wET5RkXCAlPgyCNTvLPn4dmxQj6IPdC7EP86ATsZAk+yJp0WPvDLZgr5fWNE4vH5yHY7XJ9yS/LklYtF/h80FW4djT6k5CpKW0wIBM6nLh3gTWXGIMlmqOe+RCxQeax8KQkqJ9y3lKx/AsWxK4RcHXZmmqPOUx0q62BM/T0m6g2v1JBAEFS2wOCEQw9rQ1OBRxGFQ3m62a6jcHt7df69tjkt7iTo5W2D/2TstkKdnMajRG+hRJ/3vx1cZ0u+97tLkxGiGcAVyZITSRWT3MwpoZincY/3t+N8JtqHCDWnS+5gWaWAQF88zcTSz9skaaOdMQzR4HojZaj2gcS30rr+b2wfa7HpNmQMHmmtxMqS9OcrMDN4B/b51eMXyw9x5QL9yuvLGqJkUS55OVq7Z+TXUrAU8qdbi/R1+NVh+w0ram1Ho0dsTVPcNIyclOCMA9AlZ/H6fnP5xoqpmzQJ0q7iHAvH8FrPCmI8m+vnpUXaclj6PZEwbsGCfV9LZHfxPE4JJZZD8SJ2MryjIC6+5rOQoDHpCWKwwTgmmXq1u/IWkAVvBlYb6g4UtDGMBDCd0pJJA4/EXnFCISRTzn/BJE3HJGfwyBGOcx+6bvHbt58cFBRApKa
 cmdG3Ie2
 dzFXC5NC/WQtzBeYa0SqnqB9/mVbiSz3Eis9QoWvU8gve9zRPy2gyNOJmSRjlyYdl8BM8J3krovIX+6HzdF5rzJshaGScbb1WrPVP85PNzEyAbhfYAXFgyuRS46sHG+bqwXdUbzYk0ICGs8K7baBvV8Y4TTE4L1f7CPBiykBpKCXljwnZwcD4HRbuyVRjnyG3YKns/8ShFxjHmH3tLI5Qvzra32VhpOrUhSSdj2yzk0QX035EGJ3wTWHRVbODUQOdzSVLnFD8nDMICswxFy6wo8HFF54KzcO8kh5w6Rv6tm9zIa8PCogkNor0q/i6sgdPjdA0MbJZmdz1/u08vIQ0UTcnKXsz4D/bx//kds6OH1T5ulV+OF+XZYzvNGkkumGmOzbTMgABZYv/NLx5mU8pn32fvxpIKDX1snVnynBw/G3Qv8Glk4SnQp4mR+0cQrQiE97rkrzy/dzEcEtGTNVuzS80ecTi+y15j27KFP5qZe56Ig7M/+sVPFguPNcqXN1uCC6My2fyPQBztxnzZdFqqNrCU/foiFEa18xxUGMsButWbe+KTk2Hb1tyJmXwf4uTM+F6kEl4/jX2i4u+11fBvX73dzhRnm/vAftjsR3L8PWWKxyd83y3tMoXUmw7hJT8aYiJchGi18te4L21s3YyMFACFIQZRGz+hZDqax5RAwCVXOHjXu+EFtl0gqMw/2D57Jy1J/7wh2zXzejjt1fQX1S+sUa8qwpP95tPkG+8QVbsPZMItxFbmZiGcchnX2KNwjWx1dpemstz7vEm1JNf5OeuK33/qc+hZOki
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mm: zone_highsize() misses sibling emulated nodes under
  CONFIG_NUMA_EMU
- [Medium] mm: zone_highsize() reads stale cpu_to_node() on PowerPC CPU
  hot-add
- [Low] mm: move page_alloc_cpu_online() to CPUHP_AP_ONLINE_DYN instead
  of predicting
--

commit 8774a9fd41d2fa15f6ad1f32d24f53140797c60c
Author: Keisuke Nishimura <keisuke.nishimura@inria.fr>

mm/page_alloc: Fix PCP high calculation when a CPU goes online

This commit passes the ID of the CPU being onlined into zone_highsize() so
that nr_split_cpus is only incremented for zones on that CPU's NUMA node,
and accounts for the incoming CPU in the cpuless-node fallback.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6b..e7f65f39e3995 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c

[ ... ]

> @@ -6252,13 +6252,15 @@ static int zone_highsize(struct zone *zone, int b=
atch, int cpu_online,
>  	 * Split the high value across all online CPUs local to the zone. Note
>  	 * that early in boot that CPUs may not be online yet and that during
>  	 * CPU hotplug that the cpumask is not yet updated when a CPU is being
> -	 * onlined. For memory nodes that have no CPUs, split the high value
> -	 * across all online CPUs to mitigate the risk that reclaim is triggered
> -	 * prematurely due to pages stored on pcp lists.
> +	 * onlined: new_cpu is that CPU, or -1. For memory nodes that have no
> +	 * CPUs, split the high value across all online CPUs to mitigate the ri=
sk
> +	 * that reclaim is triggered prematurely due to pages stored on pcp lis=
ts.
>  	 */
> -	nr_split_cpus =3D cpumask_weight(cpumask_of_node(zone_to_nid(zone))) + =
cpu_online;
> +	nr_split_cpus =3D cpumask_weight(cpumask_of_node(zone_to_nid(zone)));
> +	if (new_cpu >=3D 0 && cpu_to_node(new_cpu) =3D=3D zone_to_nid(zone))
> +		nr_split_cpus++;
>  	if (!nr_split_cpus)
> -		nr_split_cpus =3D num_online_cpus();
> +		nr_split_cpus =3D num_online_cpus() + (new_cpu >=3D 0);
>  	high =3D total_pages / nr_split_cpus;
> =20
>  	/*

[Severity: Medium]
Does comparing cpu_to_node(new_cpu) =3D=3D zone_to_nid(zone) miss sibling
emulated nodes under CONFIG_NUMA_EMU?

numa_emu_update_cpu_to_node() maps a physical node's CPUs only to its first
emulated node, while numa_add_cpu() later adds new_cpu to cpumask_of_node()
for all sibling emulated nodes during CPUHP_BRINGUP_CPU.  Because
page_alloc_cpu_online() runs earlier, new_cpu is not yet in those masks.

On runtime CPU online, sibling emulated nodes miss the increment and keep
an inflated PCP high limit (regressing systems booted with numa=3Dfake=3D2).
If new_cpu is the first online CPU on its physical node, those sibling
nodes hit !nr_split_cpus and divide by num_online_cpus() + 1 instead of 1.

[Severity: Medium]
Can cpu_to_node(new_cpu) return a stale node ID here during PowerPC CPU
hot-add?

On PowerPC with CONFIG_NUMA, non-present CPUs default to first_online_node
in numa_setup_cpu(), and pseries_remove_processor() leaves
per_cpu(numa_node, cpu) holding the old node.  During cpu_up(),
page_alloc_cpu_online() runs at CPUHP_PAGE_ALLOC.

That is before ppc_numa_cpu_prepare() resolves the node and before
start_secondary() updates per_cpu(numa_node, cpu).  When VPHN does not
pre-update it (for example under QEMU/KVM or direct sysfs CPU online),
zone_highsize() updates the stale node and misses the actual one.

[ ... ]

> @@ -6563,7 +6565,7 @@ static int page_alloc_cpu_online(unsigned int cpu)
>  	struct zone *zone;
> =20
>  	for_each_populated_zone(zone)
> -		zone_pcp_update(zone, 1);
> +		zone_pcp_update(zone, cpu);
>  	return 0;
>  }

[Severity: Low]
Instead of threading new_cpu through zone_pcp_update() and predicting the
post-online cpumask, could page_alloc_cpu_online() move to
CPUHP_AP_ONLINE_DYN?

page_alloc_init_cpuhp() registers page_alloc_cpu_online() at
CPUHP_PAGE_ALLOC, before CPUHP_POWER_NUMA_PREPARE and CPUHP_BRINGUP_CPU.
Per-CPU pagesets are already allocated in setup_zone_pageset(), so this
callback only updates PCP limits under pcp_batch_high_lock.

Keeping page_alloc_cpu_dead() at CPUHP_PAGE_ALLOC with a NULL startup
callback and registering page_alloc_cpu_online() at CPUHP_AP_ONLINE_DYN
(as page_writeback_init() and init_mm_internals() do) lets it read the
finalized online and NUMA cpumasks and drops the new_cpu plumbing.

Using cpumask_weight_and(cpumask_of_node(zone_to_nid(zone)),
cpu_online_mask) as in drivers/base/node.c would also avoid counting
offline CPUs on architectures where cpumask_of_node() includes them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222062823.3385=
01-1-keisuke.nishimura@inria.fr?part=3D1

