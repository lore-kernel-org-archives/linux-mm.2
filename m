Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6CDF606A688
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:16:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z4gJEngP
Received: by kanga.kvack.org (Postfix)
	id BAB696B05E8; Thu, 17 Dec 2026 16:16:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B5C326B0628; Thu, 17 Dec 2026 16:16:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A4AF36B063D; Thu, 17 Dec 2026 16:16:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 639CD6B05E8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:16:45 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id ED125160439
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:16:44 +0000 (UTC)
X-FDA: 85554734328.18.79305FD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 3F018C001B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:16:43 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z4gJEngP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797542203;
	b=HS2Q24b+/9QLjhDy8Emuu5KsobAMvzG1S6goQPHuEbF51g6Og3wp4x5jbe0GPRMGKuYW1R
	s7nbq0eeT6bwc+1lcapqnADqM0+eEnQi/XEMkDkZVqkZbKtV09HHXLqRb+onEt/gHkpE1b
	B0IjbP+AjLkmoWBE5FlLrS4mmcrgF74=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797542203;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3GElYuRd5mqyg7/awWvZ1E1fgdOFu5hYZjYqq9jZxUw=;
	b=uuPtt27DzzuQvNN1JpHeFKX91XQ3mLE9EMxLlWwUq9igj8yamXedzZtL9eKt8k+EDYzZPT
	e2SUFN2DmoTUsncbZXE3xdiifepXOlHiYr1alO0wotTphviLnZySbnAvz489Cf88lZbGRu
	i4Iwxju+kjAdhLSEBrgltKpMQXD9/R4=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z4gJEngP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ABB8560210;
	Thu, 17 Dec 2026 21:16:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4E461F000D9;
	Thu, 17 Dec 2026 21:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797542202;
	bh=3GElYuRd5mqyg7/awWvZ1E1fgdOFu5hYZjYqq9jZxUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z4gJEngPlzakxgveqDpjjupSd4SgLBq730pIZTIX8kJ9dJkhfF6mxYt0cif0SCBzR
	 rP6qFNwCFJmagFrH7aIhb6eNvhnTWHvCxYu9ekB0DmcLAn3Kt0P1GQ+rnttJCwa1Jl
	 whf7zHl0otP2iWRrM/HozH4VZVzmHenplr0TRQdE6OIePi+uPT8MsyOwiCe8ulkL7e
	 l5qD2pVO9ktCUVoFvZO1IJt0zEk+ZPM8ykHWtYbcH5fMDEBYWjBZdw360UqFRedSEW
	 E3Jnp/4mwaBZmUzgBMHm+qHYTpF0qF6C5O/irMJGgQRHcD0K1vVbmzTgIZvRGXT5mN
	 w4Drs+HnNXqpA==
Message-ID: <sashiko-outbox-276228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 3/6] mm/damon: add perf physical address sample
 producer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org, dave@stgolabs.net
Cc: damon@lists.linux.dev, linux-mm@kvack.org, gourry@gourry.net, rientjes@google.com, weixugc@google.com, corbet@lwn.net, bijan311@gmail.com, ajayjoshi@micron.com, honggyu.kim@sk.com, yunjeong.mun@sk.com, akinobu.mita@gmail.com, lianux.mm@gmail.com, kunwu.chan@gmail.com, jic23@kernel.org
In-Reply-To: <20261217210002.42911-4-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261217210002.42911-4-ravis.opensrc@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:16:41 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: h5yyf75rwb8mxnxoqzjrkbqfmsxqh774
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3F018C001B
X-HE-Tag: 1797542203-715865
X-HE-Meta: U2FsdGVkX19QxZy+aZiXtNyuqaaUK69uML0r2IFDrcPX1Ew0aDDgfz68V/bgPUssKy1bD2jhqOJ/JFLqmWwQWOewEAHWyhYsPQr/GPsZBicdY0tuAn5Apgtn0qhZ0W+CeBVxFeIHmf21Y65evDGoFnHe20lYDVnjXDV1MLojbYvfacsl9q5uPCTbcEREIOLkqecAp2PW6ZBdW+rxVxUHW8GqDNBHAjP87F6ASreaH6hAqsugMZ3i/hisUVc86MGFwh4EqQ5Xk8gkvrS4/2a8w3pAJBsMs5X2RSOuN8Wrx8mLSwRNNHqH512yi5ZVqjPG2fWdJ72VKRpMIiW1CS/8XAWr+AcAqa/+NUCvpYVvXnvg1W6NE0PMoPA6ybnTQH/nnf0jhFQYyvfuZFf0Z7hO6iA8cRZZex/lLEbtHZp9l/vbx7Sj+w5tWwZx+3c5gL+sMBxJKdxYWP51xao+5ujPITz4U48KtwhqIq1H/2MCClQ9ZqCYCSYFyfjX2fJNHqpqqxs7MAcz3HAYLBX1piECjEaB7CELo2adyw1R32pqQzKA6MEhU1QlZR4x/9VCO/nR7ZDxKvJBuSsArVCIH03FojZwY5HxDYyJ4pei34GEJTkiMF874wxNEtwgs+yUOj7XPb3D/f1ZcR4n/UL9cHDLN1m8KDD6HL4no7GWUwTjzGD92TsV2kzFl6avoMOgH5Hk4xKZ5a0+89ODyzYfBTBOxJVr/xP5NBraC/b7Xs9EebEeVboNqS2OAETnCn0Jaj3BZXKqb2RNHoGP7z8RmZVO5i6DCg91jy80MwVjRc4LIdoTGLW5qxI18PugQVhzzXkj+8/3NMhmimQ5xgFBUMM2Wu6vVjKZepTcyuEAfmkZgRj1nBr4yMYRb0pGstcXXnDvEqbf43XFy6auoy0lSvSL2US0Tr08pcE5h+Ns5PhVREhobo6POeu4akWDaN0uZcXu0BVztAI3lFPO1OO395j
 aJhphzAz
 BsDpzhIdVVmh88BLRVrBj3Sw6k1aGYSywwuskfeL1nKNyeZLrhxSyM2hq360Cw8gVaa+GfHdHVqOD4ihIz/Q9bT4E3A33KJd1oUC9OZ1j0pVgU4HaEtF3ZyKfLjDT46Mxg+F0OeVcg6as5APgRSLhM/SE1vFC5saIbdhFIKNXSra+2YRwHa4BZbFKjuPcD9xohFY3EaGWncbIXvQ7Ipi13ka4uUl1E9hxPo22oTHBMidnm3IADg48mFPz0ITIgF0d7yU27NpGVqYz4I7rd5l4I5CKS8W/yRxQ09kpc72HMDGxIcfD2KSb/faeMhvBgNpkSHh/GhGIaT7rsPom4hv0/GJzZfN1uepCY+3JmyCBGmfCjg19yWmD9X4gRYaEATsoOV7dDcsW+hxdsiOXrOtNiW+zRESxnf16AMIAazJEr24mDPRk7xjrMw3B7ijE0dUpHJzhYd+jtlIDKConAIBRz6n018cGF6rnADP78yfUBmWKg38NxklL/tTtfSAAnG1ab5i6UXcK0tOV41y0VggMRt/ZAxncUIii3avld78Kyw1lNbADBDmoXWcRWZJ1KJD/LnMG7VtwfMzO3k9nggPA5/YhTeKDlfyihZIqa5tUzCgtQAuV21PlI2RPQ51oIL/dBQoaK/9H4+lmUquBMFRdW9jf/TRTbBbSR2yZz4gNmdOLmSFvOZReUiHCS+TX+NTvdD7Dtbk3nhSB0K/HOdJ38GPAf6e+H4GMNuYHZJYCpyPmlDlYQFsKyY7Ti2csqnPHJ/JA+ZQTHVvU1l/8f1aciOiEmhokgAjTUuPxzfCsq1rFwo1KY/F9yv+9I19IjiZtDTZwGOcP5TsG0iDu9lPUe1PaDNDqZll/4LK1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] mm/damon: recursive cpus_read_lock() deadlock in
  damon_perf_producer_arm()
- [High] mm/damon: damon_perf_producer_arm() fails on hybrid and
  subset-cpumask PMUs
- [Medium] mm/damon: unsynchronized e->pmu dereference in
  damon_perf_producer_arm()
- [Medium] mm/damon: unrestricted cfg->type causes kprobe/uprobe union
  type confusion
- [Medium] mm/damon: missing capability and LSM checks in
  damon_perf_producer_arm()
- [Medium] mm/damon: NMI atomic contention and false sharing in perf
  producer
- [Medium] mm/damon: unbounded per-CPU drain starves CPUs and hogs
  system_percpu_wq
- [Medium] mm/damon: damon_perf_producer_arm() silently arms AUX-only
  ITRACE PMUs
- [Medium] mm/damon: hardcoded 20ms drain interval blinds default 5ms
  sampling
- [Medium] mm/damon: order-5 kzalloc_node() in dps_alloc_rings() wastes
  64 KiB/CPU
- [Low] mm/damon: missing locking and lifecycle docs for
  damon_perf_producer APIs
- [Low] mm/damon: redundant perf_event_disable() doubles IPIs in
  dps_release_events()
--

commit a67d7d3d262ffb9f1f50c52dd93807ae92061a7e
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

mm/damon: add perf physical address sample producer

This commit adds a perf-based hardware memory access sample producer for
DAMON under CONFIG_DAMON_PERF_SOURCE.  It collects physical address
samples in per-CPU SPSC rings from a perf overflow handler and drains
them periodically into damon_submit_report().

> diff --git a/include/linux/damon.h b/include/linux/damon.h
> index fd439ef2de92d..9d51a10c60b2c 100644
> --- a/include/linux/damon.h
> +++ b/include/linux/damon.h

[ ... ]

> +#ifdef CONFIG_DAMON_PERF_SOURCE
> +int damon_perf_producer_arm(struct damon_perf_producer **prod,
> +			    const struct damon_perf_producer_cfg *cfg,
> +			    u64 producer_id);
> +void damon_perf_producer_disarm(struct damon_perf_producer **prod);
> +void damon_perf_producer_get_stats(struct damon_perf_producer *prod,
> +				   struct damon_perf_producer_stats *stats);

[Severity: Low]
Should these three new public functions document their locking, context,
and lifetime contracts?

None of them take an internal lock protecting *prod, so callers must
externally serialize damon_perf_producer_arm(),
damon_perf_producer_disarm(), and damon_perf_producer_get_stats() to avoid
leaks, double frees, or use-after-free.  It would also help to note that
arm and disarm may sleep while get_stats does not, and that *prod must be
initialized to NULL before arming.

> diff --git a/mm/damon/perf_source.c b/mm/damon/perf_source.c
> new file mode 100644
> index 0000000000000..774d642d75251
> --- /dev/null
> +++ b/mm/damon/perf_source.c

[ ... ]

> +	phys =3D dps_sample_addr(data);
> +	if (!phys) {
> +		atomic_long_inc(&p->no_addr);
> +		return;
> +	}

[Severity: Medium]
Will atomic_long_inc(&p->no_addr) cause heavy cacheline bouncing in NMI
context on large systems?

In struct damon_perf_producer, no_addr and no_ring share the same 64-byte
cacheline as submit_ok, submit_busy, and submit_inval.  Every sample that
fails perf_virt_to_phys() bounces this cacheline across all sampling CPUs
while dps_drain_one_cpu() also performs per-sample atomic increments on
submit_* despite having a single consumer.

Similarly, struct dps_ring packs producer-written head, hwm, and dropped
onto the same cacheline as consumer-written tail, causing false sharing
between the NMI producer and drain_work.  Moving no_addr/no_ring to
per-CPU counters, batching submit_* updates per drain, and separating
head and tail by cacheline would avoid this contention.

[ ... ]

> +	while (tail !=3D head) {
> +		unsigned long start =3D r->entries[tail].phys_addr & PAGE_MASK;
> +		struct damon_report report =3D {
> +			.type =3D DAMON_REPORT_TYPE_HW_SAMPLE,
> +			.size =3D 0,
> +			.producer_id =3D p->producer_id,
> +			.addr_range =3D {
> +				.start =3D start,
> +				.end =3D start + PAGE_SIZE,
> +			},
> +			.cpu =3D r->entries[tail].cpu,
> +			.is_write =3D r->entries[tail].is_write,
> +		};
> +		int rc =3D damon_submit_report(&report);
> +
> +		if (rc =3D=3D 0)
> +			atomic_long_inc(&p->submit_ok);
> +		else if (rc =3D=3D -EBUSY)
> +			atomic_long_inc(&p->submit_busy);
> +		else
> +			atomic_long_inc(&p->submit_inval);
> +
> +		tail =3D (tail + 1) % DPS_RING_SIZE;
> +		drained++;
> +	}
> +	/* Pairs with smp_load_acquire(&r->tail) in dps_perf_overflow(). */
> +	smp_store_release(&r->tail, tail);
> +	return drained;
> +}
> +
> +static void dps_drain_work_fn(struct work_struct *work)
> +{
> +	struct damon_perf_producer *p =3D
> +		container_of(to_delayed_work(work),
> +			     struct damon_perf_producer, drain_work);
> +	int cpu;
> +
> +	for_each_possible_cpu(cpu)
> +		dps_drain_one_cpu(p, cpu);

[Severity: Medium]
Can dps_drain_work_fn() starve lower-numbered CPUs and hog
system_percpu_wq on high-core-count machines?

Each drain iterates for_each_possible_cpu() in fixed ascending order with
no batch cap or cond_resched(), and dps_drain_one_cpu() submits up to
4095 samples per CPU before advancing r->tail.  With full rings on a
128-CPU host, one pass can run over 500,000 damon_submit_report() calls
without yielding.

Because damon_report_queue only holds 1000 entries, submitting more than
1000 samples in one pass overwrites earlier CPUs' samples before kdamond
can read them.  Deferring smp_store_release(&r->tail, tail) until the
loop ends also keeps a full ring appearing full to the NMI handler,
increasing r->dropped.

[ ... ]

> +static void dps_release_events(struct damon_perf_producer *p)
> +{
> +	int cpu;
> +
> +	if (!p->events)
> +		return;
> +	for_each_possible_cpu(cpu) {
> +		struct perf_event *e =3D p->events[cpu];
> +
> +		if (!e)
> +			continue;
> +		perf_event_disable(e);
> +		perf_event_release_kernel(e);
> +		p->events[cpu] =3D NULL;
> +	}

[Severity: Low]
Is perf_event_disable(e) redundant right before
perf_event_release_kernel(e)?

perf_event_disable() sends a synchronous IPI without detaching the event,
and perf_event_release_kernel() then sends a second synchronous IPI via
perf_remove_from_context(), which already disables the event in
__perf_remove_from_context().  Dropping perf_event_disable() halves the
cross-CPU IPIs on teardown.

[ ... ]

> +static int dps_validate_cfg(const struct damon_perf_producer_cfg *cfg)
> +{
> +	if (cfg->sample_phys_addr !=3D 1 || cfg->freq > 1 ||
> +	    cfg->precise_ip > 3 || cfg->exclude_kernel > 1 ||
> +	    cfg->exclude_hv > 1 || cfg->single_instance > 1)
> +		return -EINVAL;
> +	if (cfg->freq) {
> +		if (!cfg->sample_freq ||
> +		    cfg->sample_freq > sysctl_perf_event_sample_rate)
> +			return -EINVAL;
> +	} else {
> +		if (cfg->sample_period < DPS_MIN_SAMPLE_PERIOD ||
> +		    (cfg->sample_period & (1ULL << 63)))
> +			return -EINVAL;
> +	}
> +	return 0;
> +}
> +
> +static void dps_init_attr(struct perf_event_attr *attr,
> +			  const struct damon_perf_producer_cfg *cfg)
> +{
> +	memset(attr, 0, sizeof(*attr));
> +	attr->size =3D sizeof(*attr);
> +	attr->type =3D cfg->type;
> +	attr->config =3D cfg->config;
> +	attr->config1 =3D cfg->config1;
> +	attr->config2 =3D cfg->config2;

[Severity: Medium]
Does leaving cfg->type unrestricted allow union type confusion with
kprobe and uprobe PMUs?

dps_init_attr() copies numeric config1 and config2 verbatim into struct
perf_event_attr, where they share a union with kprobe_func, uprobe_path,
and kprobe_addr.  When cfg->type selects the dynamic kprobe or uprobe
PMU, perf_kprobe_init() and perf_uprobe_init() cast config1 to a __user
pointer in current->mm via strndup_user(), or pass config2 as a raw
kernel address to create_local_trace_kprobe().

[ ... ]

> +	cpus_read_lock();

[Severity: High]
Can holding cpus_read_lock() across perf_event_create_kernel_counter()
and perf_event_release_kernel() deadlock with CPU hotplug?

cpu_hotplug_lock is a non-recursive percpu_rw_semaphore, and several perf
initialization paths acquire it internally (for example,
PERF_TYPE_SOFTWARE calls static_key_slow_inc(), and PERF_ATTACH_SCHED_CB
events take perf_sched_mutex before static_branch_enable()):

CPU0                                  CPU1
----                                  ----
cpus_read_lock()
                                      cpus_write_lock() (waits on CPU0)
perf_event_create_kernel_counter()
  perf_swevent_init()
    static_key_slow_inc()
      cpus_read_lock() (waits on CPU1)

 *** DEADLOCK ***

This triggers a lockdep splat and deadlocks permanently if a hotplug
writer arrives between the outer and inner read lock.
perf_event_create_kernel_counter() already serializes against CPU offline
via ctx->mutex and cpuctx->online, so holding cpus_read_lock() around it
is not safe.

> +	if (p->single_instance) {
> +		struct perf_event *e;
> +
> +		cpu =3D cpumask_first(cpu_online_mask);
> +		if (cpu >=3D nr_cpu_ids) {
> +			err =3D -ENODEV;
> +		} else {
> +			e =3D perf_event_create_kernel_counter(&attr, cpu, NULL,
> +							     dps_perf_overflow,
> +							     p);

[Severity: Medium]
Does damon_perf_producer_arm() bypass perf capability and LSM checks?

SYSCALL_DEFINE5(perf_event_open) enforces
security_perf_event_open(PERF_SECURITY_OPEN), perf_allow_kernel() for
PERF_SAMPLE_PHYS_ADDR and !exclude_kernel, and perf_allow_cpu() for
per-CPU counters.  perf_event_create_kernel_counter() omits all of those
checks, and selinux_perf_event_alloc() only records current_sid() without
checking policy, so exposing this helper through sysfs lets a UID-0
process without CAP_PERFMON or denied perf_event access under SELinux
open physical-address counters.

> +			if (IS_ERR(e)) {
> +				err =3D PTR_ERR(e);
> +			} else if (e->pmu->capabilities &
> +				   PERF_PMU_CAP_NO_INTERRUPT) {

[Severity: Medium]
Can e->pmu->capabilities race with perf_pmu_unregister() and cause a NULL
pointer dereference or use-after-free?

perf_event_create_kernel_counter() drops pmus_srcu before returning e, so
neither pmus_srcu nor ctx->mutex protects e->pmu here (or in the per-CPU
loop below):

CPU0                                  CPU1
damon_perf_producer_arm()
  perf_event_create_kernel_counter()
    /* drops pmus_srcu on return */
                                      perf_pmu_unregister()
                                        synchronize_srcu(&pmus_srcu)
                                        __pmu_detach_event()
                                          event->pmu =3D NULL
                                        perf_pmu_free(pmu)
  e->pmu->capabilities                <-- NULL deref / use-after-free

For a removable or device-backed PMU, this can oops.  Checking
e->pmu->capabilities while holding pmus_srcu or event->ctx->mutex (with a
NULL check on e->pmu) avoids the race.

[ ... ]

> +	} else {
> +		for_each_online_cpu(cpu) {
> +			struct perf_event *e;
> +
> +			e =3D perf_event_create_kernel_counter(&attr, cpu, NULL,
> +							     dps_perf_overflow,
> +							     p);
> +			if (IS_ERR(e)) {
> +				err =3D PTR_ERR(e);
> +				break;
> +			}

[Severity: High]
Will damon_perf_producer_arm() fail on hybrid and subset-cpumask PMUs?

On Intel hybrid CPUs and ARM big.LITTLE SoCs, x86_pmu_event_init() and
armpmu_event_init() return -ENOENT for online CPUs outside
pmu->supported_cpus.  Breaking out of for_each_online_cpu() on -ENOENT
rolls back every already-armed counter instead of skipping unsupported
CPUs.

Likewise, the single_instance path above only tries
cpumask_first(cpu_online_mask), so it fails unconditionally for any PMU
whose supported CPUs do not include CPU 0 (such as cpu_atom or a
secondary-cluster PMU).

> +			if (e->pmu->capabilities & PERF_PMU_CAP_NO_INTERRUPT) {
> +				perf_event_release_kernel(e);
> +				err =3D -EOPNOTSUPP;
> +				break;
> +			}

[Severity: Medium]
Will this check silently arm AUX-only PMUs such as ARM SPE, Intel PT, or
Intel BTS?

Those PMUs advertise PERF_PMU_CAP_ITRACE | PERF_PMU_CAP_EXCLUSIVE without
PERF_PMU_CAP_NO_INTERRUPT.  Because kernel counters have no AUX ring
buffer, arm_spe_pmu_start() fails arm_spe_perf_aux_output_begin() and
stops immediately without ever calling dps_perf_overflow(), yet arming
returns success and pins the exclusive hardware until disarmed.

Rejecting PERF_PMU_CAP_ITRACE (or a non-NULL e->pmu->setup_aux) with
-EOPNOTSUPP in both paths would prevent silent zero-sample arming.

> diff --git a/mm/damon/perf_source.h b/mm/damon/perf_source.h
> new file mode 100644
> index 0000000000000..31f50508b1917
> --- /dev/null
> +++ b/mm/damon/perf_source.h

[ ... ]

> +#define DPS_RING_SIZE		4096
> +#define DPS_DRAIN_INTERVAL_MS	20

[Severity: Medium]
Does hardcoding DPS_DRAIN_INTERVAL_MS to 20 ms blind DAMON's default 5 ms
sampling interval?

dps_drain_work_fn() submits samples every 20 ms and damon_submit_report()
stamps report->jiffies at drain time, while damon_pa_filter_match() only
queries the last sample_interval (default 5 ms in damon_new_ctx()).  As a
result, all drained reports age out after ~5 ms and roughly 3 out of 4
sampling intervals see zero hardware samples unless sample_interval is
manually raised to at least 20 ms.

[ ... ]

> +struct dps_ring {
> +	struct dps_ring_entry entries[DPS_RING_SIZE];
> +	unsigned int head;
> +	unsigned int tail;
> +	unsigned int hwm;
> +	unsigned long dropped;
> +};

[Severity: Medium]
Does putting the metadata fields inline after entries[4096] double the
per-CPU memory allocation?

On 64-bit systems, struct dps_ring_entry is 16 bytes, making
entries[4096] exactly 64 KiB; the 24 bytes of head, tail, hwm, and
dropped push sizeof(struct dps_ring) to 65560 bytes.  kzalloc_node() in
dps_alloc_rings() rounds that up to an order-5 (128 KiB) allocation per
CPU, wasting ~64 KiB per CPU and risking fragmentation-induced -ENOMEM
failures (above PAGE_ALLOC_COSTLY_ORDER) while holding cpus_read_lock().

Separating the metadata from the entries array or shrinking the entry
layout to fit within a power-of-two order would avoid the waste.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217210002.4291=
1-1-ravis.opensrc@gmail.com?part=3D3

