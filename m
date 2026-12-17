Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 021BC606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aV54bP+w
Received: by kanga.kvack.org (Postfix)
	id 6DFC16B0648; Thu, 17 Dec 2026 16:09:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6B69E6B064A; Thu, 17 Dec 2026 16:09:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F5F66B064B; Thu, 17 Dec 2026 16:09:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 27E646B0648
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:09:06 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id AAEB71A049A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:09:05 +0000 (UTC)
X-FDA: 85554715050.13.B41B137
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id EA90A180008
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:09:03 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aV54bP+w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541744;
	b=g5aZ9Z8sqonIHBxgUsTAwUHkEF/PjgSYOd7BGue8NjM6G+r6pnWCDkfaI1iaTwxJbWgNJS
	xjsYEj4lsGGUOoJY9hsAyCpFcJ2oUI2qHVd1OdvSRAu0v7j+fYMZJAD/D2uN/QEm3nxAdS
	BvBRG4keEKLGnUx9Xr81ufvl60LEFOg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541744;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tZWo1f2q3W4Z+avzuFSxZtdF+Fl727XbUgcvHcuI3Lw=;
	b=Gl3s1GIACfrY3Us0tQzL+FOfYG2P5sXdVsBVHeQ53vlUPSN3S6VO7eF5/hbBcLBQDjS5w1
	a+WKfTb3sRA3zhw7K2jUEEAJH8GBp5xUad4oCMwhh/grEt+XAdUEl7eOxCsYQq7bq09u0V
	Ul7Sia4DpjcY/5tDhz+Mdtv0aAYXirc=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aV54bP+w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0AB2D433DD;
	Thu, 17 Dec 2026 21:09:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1C251F000D9;
	Thu, 17 Dec 2026 21:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541742;
	bh=tZWo1f2q3W4Z+avzuFSxZtdF+Fl727XbUgcvHcuI3Lw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aV54bP+wQAqPUs6F6rjo7TnziUYpp3vSD1xtjIZGACafUnqo+jMBMublX3cuy7a1H
	 nGhKwF2TynSqM1wj8AWjSSYd3Fq62yBcVv7H9bGZecPYwWsN7n/qZluxEm7ewQGAob
	 RgKZ0uzkacgJ7dLXrcyf8rHBpokbG4vZKFsXoqbXMj+eJaRLlSSSQOIR27DCeXybrT
	 wN2skW6HQ23nTCG/y1GW6dwU6tYIsO4kH/vj1zcmKXyje6D12t2nZSz1Ny9R3L+5qs
	 Wt0oRkVxx/0JqvoToxBrnd8AtT90SMfmjk/fYAKi80J+aKEsiK8ytdhwWpgYhdECdj
	 KHAGKAWlFuXeg==
Message-ID: <sashiko-outbox-276224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 5/6] mm/damon/sysfs: expose perf_event config and
 stats under producers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org, dave@stgolabs.net
Cc: damon@lists.linux.dev, linux-mm@kvack.org, gourry@gourry.net, rientjes@google.com, weixugc@google.com, corbet@lwn.net, bijan311@gmail.com, ajayjoshi@micron.com, honggyu.kim@sk.com, yunjeong.mun@sk.com, akinobu.mita@gmail.com, lianux.mm@gmail.com, kunwu.chan@gmail.com, jic23@kernel.org
In-Reply-To: <20261217210002.42911-6-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261217210002.42911-6-ravis.opensrc@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:09:00 +0000
X-Stat-Signature: utzxdpm41swtzbjx3nh5qkc8f8ha9acf
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: EA90A180008
X-Rspamd-Server: rspam07
X-HE-Tag: 1797541743-168924
X-HE-Meta: U2FsdGVkX1+9xlK7a8zCriYzXZYE4QnDqSspbc6BV3HBa9sQoGiqfFcT+4/fKe2oLZ/LemYTlL8Ykie1PPDqZnC5DsXI9BWDcL6HRTEUGRlQe4j8bSzsWsixMm+WHZEdgqehAvGFGrlIWCC+L0bI+zjr6sK/6n+tHBvh1ilSVMjUveNHUyVVFpNIkXOuZzmQdrOnIA2CyUXWTNXp23zMKQ2TqUElspXVzwGsOLQMCyKj03ecSrqPc97DFSu/Sf6LiW1++RP3YLR24Jq6k03w0ZHGfKWPi6ULxtaXoS4ZM2rcDfM3PofRkWxjM1DrQdmeV7wFdwrnYxb4CB+6fMkjpbeDCJbIpJAzBqP+fzgDpzkbcvbSiZvmFGrTywNP8D1CHvVt9EwYGUaMRcNEteg0n4oLZHYidWh2zOPpRpwp+ugmmTq4xW08Bj4p+JXbl48I0YRXWkIyWzQMIe/Oai0+8qfZonlgikDkl8dpDwAKomAS/cUEnMWujlYPTWuCoiz5UE/lOt7kuF9i0dtQJrXqsHVqkTZHhnHKvzJJ90WquajmYAVAKdKMBQl52aUYowPNxfRwj5iFds49RaBEHXFm79P1mKnIQAq9xORI3qVp/X+CR7l+TfAiAfnVkFA1zsEPj4cBuoUThnqIc47dATrMkOPhmYgakZLDvhr4upqZqv7S4E7KZfSNNI5EQL4q3bLHPxDM9XTPsi7T8GxYjKbgE4YMmKC1HjPUkRl++ys7JhaBwD1iDjuntsljoUbT5/0xWQwjZ8tQZEy4kWBRAY9mhXsRbKLX3H/RqYvwPi1O8HmPFuNsPb6wYIk75jg8MtJkQ/hzI8fLorniO0piIYcvXYkk4Av/+24nbmQ5p7OpYsASpGyreIpP97x38eCbOo2Elx4O2Orx+yLMrfVP6PWbMmu7q5THV1bS5MemFvuNyKampAcxSnSAKoaON52pKl4yv+uVMv+j1VR8Li8HTSL
 Lfx/2Ni0
 G/DeFCXOVP3VmUsEoJF7oWNXcAzLKMk31vgA5VnZDqnB5hrU4parnboHy+Ucxgrj83OJKajLiq03kHTeL+PqxwH5whQfTsbUHFY0Qf8c0fqC1HQPVXZS3zQ6N7V+lY8kmmoKo0KfyyV1EiSwPAHSh0+fxN9rZEhxBuaNNAGDEd7UniRboHbTfLRkaWDpQRbmWfj0u38DUKF0L6+4XJgIVpVoDqbprquRzBaeNa8HI27ndbIZ9WQpP4eQ4BdL0bSudEvY8+iiqRSwS5I72GpIJ18yk9uQTb+q39KV1aQiYiOgUiwqae4sHzIT2VACvehoWH+P9Rl4Z3PxpQUwSzDsaJwnZwKFE24KklWyH7GkC9QfoRxb7jSTYB/3F/tDWTZQ3j+b5AVQH9jxyG+mL4n55sWkqPSHjhgmBJKCtXDfJC1dTzP6gkBGgO+VMxg66sL2zaERuSFMwku4V9T+PVT42i4Fn3vOMvpul6ylR8ic45IflFF9ba7cSDE6rW6/Fm5XjrlBWcozvhRr6nJxDwf2lyPBnfx8G63xE9q1UpBlJRNI3K7jmhaA8XbTF5Ghtz+IyE1e342x6sIjYE8lsqLeRrltcJ92JBOcumOviMZHNFh9yKdn51bgknIyZZRll0SXbMXgjPlnJUdwCgd3M8jfFtVdyAqQrDTXM6JYc23mjOPq7IzVmGpOP0x9y5MjkKvRI0/VgIl1x5mhwQ+zkBu2qIrh/aSPoIbvad31THVWAmIbt0oUHsowFAJ+CLtxlRh5sOOnk2P5mlC80AGo202uKg9KBn37682fWj9eGll1n0Jc2a3SgiwV+4yR/iuMw+mRhlGndQKvVR9ilPYvgWQb+kFfkqCicP5BjDjpmFI+v34NPbK1AyO4tr8TQW31ibOHPWjDIeihaO+Jmxr1WNe1P87KX313vp+HvoDeX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm/damon/sysfs: inaccurate perf_event ABI doc for mandatory
  sample_phys_addr
- [Low] mm/damon/sysfs: multi-line perf_event/stats violates sysfs ABI
  rule
--

commit 21e9075236380894d5edc3da61cdc654ce07d72a
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

mm/damon/sysfs: expose perf_event config and stats under producers

This commit adds a perf_event/ subdirectory under each DAMON report
producer in sysfs for staging perf_event_attr fields and reading runtime
producer statistics, and documents the new attributes in
sysfs-kernel-mm-damon.

> diff --git a/Documentation/ABI/testing/sysfs-kernel-mm-damon b/Documentat=
ion/ABI/testing/sysfs-kernel-mm-damon
> index 5ac010e5d9359..41a3355378522 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-mm-damon
> +++ b/Documentation/ABI/testing/sysfs-kernel-mm-damon
> @@ -747,6 +747,30 @@ Description:	A file for requesting actions including=
 enablement and
>  		disablement of the producer.  Refer to
>  		Documentation/admin-guide/mm/damon/usage.rst for more details.
> =20
> +What:		/sys/kernel/mm/damon/admin/reports/producers/<P>/perf_event/{type=
,config,config1,config2,sample_period,freq,sample_freq,sample_phys_addr,pre=
cise_ip,wakeup_events,exclude_kernel,exclude_hv,single_instance}
> +Date:		Dec 2026
> +Contact:	SJ Park <sj@kernel.org>
> +Description:	Perf event attributes staged for an 'hw_sample' report
> +		producer.  Writable only while the producer is off (-EBUSY
> +		otherwise).  Fields mirror struct perf_event_attr, plus
> +		'single_instance' (1 to open one counter for a system-wide
> +		PMU, 0 for per-online-CPU counters).  Leaving wakeup_events
> +		at 0 arms with wakeup_events=3D1 and watermark=3D0 so Intel
> +		PEBS delivers samples through the overflow handler.
> +		Per-CPU mode covers CPUs online at arm time; newly onlined
> +		CPUs require disarm and re-arm, while offlined CPUs drop out
> +		of cpus_armed.  single_instance mode allocates per-possible-CPU
> +		rings so PMU migration across CPUs does not drop samples.
> +		Arming requires CONFIG_DAMON_PERF_SOURCE.

[Severity: Low]
Is this description accurate for sample_phys_addr?  struct perf_event_attr
has no sample_phys_addr member (physical address sampling is the
PERF_SAMPLE_PHYS_ADDR bit in sample_type).

damon_sysfs_perf_event_alloc() initializes cfg.sample_phys_addr to 0, while
dps_validate_cfg() rejects any value other than 1 with -EINVAL and
dps_init_attr() sets PERF_SAMPLE_PHYS_ADDR unconditionally.  Users following
this doc will hit -EINVAL on arming unless it notes that 1 is required.

[ ... ]

> diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
> index a870c5e8fd6ca..1c6f5981c086e 100644
> --- a/mm/damon/sysfs.c
> +++ b/mm/damon/sysfs.c

[ ... ]

> +static ssize_t stats_show(struct kobject *kobj, struct kobj_attribute *a=
ttr,
> +			  char *buf)
> +{
> +	struct damon_sysfs_perf_event *pe =3D container_of(kobj,
> +			struct damon_sysfs_perf_event, kobj);
> +	struct damon_perf_producer_stats stats;
> +
> +	if (!mutex_trylock(&damon_sysfs_lock))
> +		return -EBUSY;
> +	damon_perf_producer_get_stats(pe->producer->perf, &stats);
> +	mutex_unlock(&damon_sysfs_lock);
> +
> +	return sysfs_emit(buf,
> +			  "submit_ok=3D%ld submit_busy=3D%ld submit_inval=3D%ld no_addr=3D%ld=
 no_ring=3D%ld\n"
> +			  "ring_dropped=3D%lu ring_hwm_max=3D%lu cpus_armed=3D%d\n",
> +			  stats.submit_ok, stats.submit_busy,
> +			  stats.submit_inval, stats.no_addr, stats.no_ring,
> +			  stats.ring_dropped, stats.ring_hwm_max,
> +			  stats.cpus_armed);
> +}

[Severity: Low]
Should perf_event/stats be a stats/ subdirectory with one value per file
instead of emitting eight mixed-type key=3Dvalue pairs across two lines?

Documentation/filesystems/sysfs.rst expects one value per ASCII file rather
than multi-line mixed-type key=3Dvalue output, matching DAMON's existing
schemes/<S>/stats/ layout in mm/damon/sysfs-schemes.c.  Merging a single
multi-line file locks in a sysfs ABI that cannot later be split.

Separately, the perf_event/stats entry in sysfs-kernel-mm-damon omits the
two-line key=3Dvalue format and five of the eight key names (submit_ok,
submit_busy, submit_inval, ring_dropped, and ring_hwm_max).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217210002.4291=
1-1-ravis.opensrc@gmail.com?part=3D5

