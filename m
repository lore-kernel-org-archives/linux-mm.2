Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13E54606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSIQI3OQ
Received: by kanga.kvack.org (Postfix)
	id B2CF16B05E3; Thu, 17 Dec 2026 16:12:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ADE156B05E4; Thu, 17 Dec 2026 16:12:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A1A836B064B; Thu, 17 Dec 2026 16:12:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7B7566B05E3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:12:47 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E60E71203FC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:12:46 +0000 (UTC)
X-FDA: 85554724332.05.2AE0FFD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 1F3FB180004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:12:44 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VSIQI3OQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541965;
	b=EgaVXb+26KOlyGQoQ/VPJescFlkz5oPmqbjTVKZq4FbSKOyzrvD8Aijlf3irAqrEKtzUVq
	g4RJnOvgw4zL0wvDLEAv9KvgSnKdNWOklU2pwzWyqyaDxOzZSR69kdpkrGDF1ohcNAf9E4
	9+VwnqI1bCYCVstUMlkL1VCesTb9f0I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541965;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jloLUcukkwx2dGUQsDuqvSKHOlLu8Y2w8mvCtxaahLY=;
	b=N+GCR+XIHJ3JUjXF1DCp4S7aT2eWMjQd42cNbZk+aDUhtOX1wBh+D8ALIfoWmXq2qVnnGy
	7ZF+NaS+KYV0U3REkjfLXU8KZjltvskvclZZgtFQ7Q6fzur1X/8tR8pNIdfoNjArbDFD1b
	hupo3HZ3+msu7EeNbd/HILJQSKeKqns=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VSIQI3OQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9364F60210;
	Thu, 17 Dec 2026 21:12:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95F2F1F000D9;
	Thu, 17 Dec 2026 21:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797541964;
	bh=jloLUcukkwx2dGUQsDuqvSKHOlLu8Y2w8mvCtxaahLY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VSIQI3OQQDv8c0g1FBBSKvnPYA3s7FfFaR7s/XBow6HNx0P5wPhr8WSi4DHbjugHB
	 Fy9xT2KWMtfj7W6DnoGEMM/e8+B7BGTo5a9GmUn/ymPXfsK+MrFBsg7ADmJnIKZUeq
	 hboXYnYJvrtCqktg0N0GCBq/tCVWDwOQMvROXKwDJrPNNPM/FKp5QiPHUAPjQ1UvLE
	 yX7I3TP+4SCLXLttqXu//v7sDVbece5TqOxv/XRgmssnc00YNReyA2DcvYQpzVut9l
	 9In0/UROjWohXyhP5M1mDgdhiaxFQviWdTVJoWwhH3kJYvTdxaGbhNh+mblkH2PzOP
	 k1UVateOpVs4A==
Message-ID: <sashiko-outbox-276226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v5 6/6] mm/damon/sysfs: arm and disarm hw_sample
 perf producers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ravi Jonnalagadda" <ravis.opensrc@gmail.com>, sj@kernel.org, akpm@linux-foundation.org, dave@stgolabs.net
Cc: damon@lists.linux.dev, linux-mm@kvack.org, gourry@gourry.net, rientjes@google.com, weixugc@google.com, corbet@lwn.net, bijan311@gmail.com, ajayjoshi@micron.com, honggyu.kim@sk.com, yunjeong.mun@sk.com, akinobu.mita@gmail.com, lianux.mm@gmail.com, kunwu.chan@gmail.com, jic23@kernel.org
In-Reply-To: <20261217210002.42911-7-ravis.opensrc@gmail.com>
References: <20261217210002.42911-1-ravis.opensrc@gmail.com>
 <20261217210002.42911-7-ravis.opensrc@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 21:12:43 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: yt3kg5ufxdq45pf6mow6t6g8tbf91hdd
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1F3FB180004
X-HE-Tag: 1797541964-415036
X-HE-Meta: U2FsdGVkX19wBIQxknRFanCGUbwWk16Zrs0RgvBt+GUgGtsCpTlxUNmsE/h5s5iBxMcYEzm5e+7rh+pviH6Hjq3rFuUx7W7Fbd0a5rWlrttEdSR5leh44oWaMG87xnad78BsTjcvKh5S1hJbJs1ehusH32tGP7rwLr9wlcqAOe3IZLOoVM+WjkmxHHiWW0gzwst6MbOdY+Zt6NTKixL7w3eHCPxA2gOXGj5lHTKyhAR7etxmG7RHx/3uDrhsPTZveA0dMdXecnuNuNnxeZ77/4POvIm8YgTRNSMzoz94Sk0SvqwjYTl9sqq+N5kK63iazrFG5JiOGKBMpWKNxNxiPLL1vGZ4yXYov+P7ifHZ3id1SBMHp62pnUHBu5w88lLcACnhFADczRP00qZ1WvLV1FFWjh72T5KB8QTyfUiUqaaSlu07UuPxEHOIyc8meagycT9ixzwrEEuUGlaaqqtmX1aouM/IQlXMDLukMwH+AeJHKduKRyiv+C7YTou30qhQOZpi0MHrxzHsgCCa1syiy+kidvKJ3D/qeuFzjaXyis6ANQkLJ20jbtURGuLb96kW0V6SgWIzPLxO6dNsQMQEYU3VcOIA4xBpT+dZGPVnA9LMUT9rf3WniBhFra7ubLWGUSv+W0RZIXErdM8kKlTXW72+tngNtTci7C4NGAn4APLybonYCTbCJ5qUQ+louUkZ5aLdqu1n7oyeNYMXeWcX3OPFjwB2UbP74XpBtjKlxDfmEC2NV9YKGzOr37WL2SiipG9zrbCnIkX///cpkBJDhAlgO1W0IhvixfwLjhy6uWA6/GZcxVv5m4/UckL2RhZlcN5o819QGV19tbJTEUM3kWr6JVdWYg8m+imjr+PPOxi5kZ/jOALtHF1aMGk9yG5rsfoLCL261OXMRS9TnXiRWQYT/Jn4M/CtnZHt01jNMbf7DLN8JdPcF1OPh0VMRdM1zqRoTKpmNhq5ro2K9aS
 FUyAUY8F
 e9JdknAMXv3sHZvR4oLwiVhOxwjEE85V8UgsmeXMG55Gjw/5empO6zcgu5O4bsMNA8R1CoGT0ga/KrcrxrNypjRlBFv0fGWiCzaldpdz7zpaMIjuZd0yoFN8BmQKGLljsRwa2WA6GbAg1Ln4I0TuBYkZwH7OJgT1yY+j43DIPOw+wOsyAVw3y1EpVUgEMTHOhDZIceUBSk99kraZw8QCvyvHF1t0PikVXSBaoKjOrm8ehz03Zn/pAm1sZZnhwZheqaAsH371Gi1iZTc387AC8zYmIM3iIaJkJvM8nF1ECONakeRKxQbylj5X9TcarjPSfUIdrYs6mhdUeSGmc1w+ygeMM0pm7/xEpdtHdK6bcDI1Qye4xKXM086cEeAUzq3HeMvXGQ/wwECP0lkr9GJu3uv1SYA01DwnxW5fcee+fM7dYpiryqq5Pz7UKgMnsxFajh4HnBH9lden6EIbyyNspbMuPwCQbRTgA/MvtZFFZg3sLLid9kvvBZ4W7cf5bdHUGXR5QjOaW6n9Bpa9QQVwMHAZf3ArAdBU8GjoKVJtJMStJ1APjBHNBoKo1dDn4UixJCiYopEJNWkt1tAmMeWIcCXPr+qEGDjVXUiGsml1dlG7ubsZrtqXXTDjJvbUdmUh8HFIy2Ey43IoKKUKf2xEx8b1/1i2FlMcnWpSSW+sEw1zEhLabC5fAFl6lxE/n1RRj0COkdYpJYAo1d/8Yb98JjR5isZ6S9UisBOYTQRBuZVR2Yn3LDUfUUB8itF5HgDeOTdKdM4kCTA6x6DellxHOO0hXOhHHL4bSdGfhzgWcdBBQ1YMepP83XeAt4Y1MRWehwTemK6mxA64+UMGf2KpAbKK26B3NchPamfJss1ObA5pcEUDZbv8vJinEm+MGmkCbvcM6q1YhsY6C7nI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] mm/damon: recursive cpus_read_lock() and AB-BA deadlock in
  damon_perf_producer_arm()
- [Medium] mm/damon: NMI cacheline bouncing and unbatched atomics in
  perf producer
- [Medium] mm/damon: missing perf capability and LSM checks in
  producer_state_store()
- [Medium] mm/damon: unvalidated perf_event type aliases kprobe/uprobe
  user pointers
- [Medium] mm/damon: global damon_sysfs_lock held across submit and perf
  arm/disarm
- [Medium] mm/damon: order-5 kzalloc_node() per-CPU ring allocation in
  dps_alloc_rings()
- [Low] mm/damon/sysfs: unlocked reads in report_type_show() and
  producer_state_show()
--

commit e5e244cfa68c8e5d1e43445c6dd802e64643f6a8
Author: Ravi Jonnalagadda <ravis.opensrc@gmail.com>

mm/damon/sysfs: arm and disarm hw_sample perf producers

This commit allows selecting hw_sample in report_type_store() and wires
producer_state_store() to arm and disarm perf producers under
damon_sysfs_lock.  It also disarms perf producers on release and rejects
nr_producers resizes while any hw_sample producer is armed.

> diff --git a/mm/damon/sysfs.c b/mm/damon/sysfs.c
> index 1c6f5981c086e..b1293424a5f60 100644
> --- a/mm/damon/sysfs.c
> +++ b/mm/damon/sysfs.c
> @@ -3452,18 +3452,23 @@ static ssize_t report_type_store(struct kobject *=
kobj,
>  	ssize_t ret =3D -EINVAL;
>  	int i;
> =20
> +	if (!mutex_trylock(&damon_sysfs_lock))
> +		return -EBUSY;
> +	if (producer->enabled) {
> +		mutex_unlock(&damon_sysfs_lock);
> +		return -EBUSY;
> +	}
>  	for (i =3D 0; i < ARRAY_SIZE(damon_sysfs_report_type_names); i++) {
>  		const struct damon_sysfs_report_type_name *type_name;
> =20
>  		type_name =3D &damon_sysfs_report_type_names[i];
>  		if (sysfs_streq(buf, type_name->name)) {
> -			if (type_name->type !=3D DAMON_REPORT_TYPE_USER_REPORT)
> -				break;
>  			producer->report_type =3D type_name->type;
>  			ret =3D count;
>  			break;
>  		}
>  	}
> +	mutex_unlock(&damon_sysfs_lock);
>  	return ret;
>  }

[Severity: Low]
Can report_type_show() race with report_type_store() and return a spurious
-EINVAL?

Now that report_type_store() can toggle between user_report and hw_sample
under damon_sysfs_lock, report_type_show() still reads producer->report_type
on each loop iteration without damon_sysfs_lock or READ_ONCE().  A concurre=
nt
transition from hw_sample to user_report can miss both entries and fall
through to -EINVAL, in addition to a KCSAN data race.

Similarly, producer_state_show() reads producer->enabled without
damon_sysfs_lock or READ_ONCE() while producer_state_store() updates it und=
er
the lock.

> @@ -3482,27 +3487,46 @@ static ssize_t producer_state_store(struct kobjec=
t *kobj,
>  	struct damon_sysfs_producer *producer =3D container_of(kobj,
>  			struct damon_sysfs_producer, kobj);
>  	struct damon_report report =3D {};
> -	int err;
> +	int err =3D 0;
> +
> +	if (!mutex_trylock(&damon_sysfs_lock))
> +		return -EBUSY;
> =20
>  	if (sysfs_streq(buf, "on")) {
> -		producer->enabled =3D true;
> +		if (producer->report_type =3D=3D DAMON_REPORT_TYPE_HW_SAMPLE) {
> +			struct damon_perf_producer_cfg *cfg =3D
> +				&producer->perf_event->cfg;
> +
> +			if (producer->enabled || producer->perf)
> +				err =3D -EBUSY;
> +			else
> +				err =3D damon_perf_producer_arm(&producer->perf,
> +							      cfg,
> +							      producer->producer_id);

[Severity: High]
Can arming an hw_sample producer recursively acquire cpu_hotplug_lock and
trigger an ABBA deadlock?

dps_validate_cfg() does not restrict cfg->type, so userspace can stage a
PERF_TYPE_SOFTWARE, PERF_TYPE_TRACEPOINT, or PERF_ATTACH_SCHED_CB event.
damon_perf_producer_arm() holds cpus_read_lock() across
perf_event_create_kernel_counter() (and perf_event_release_kernel() when
PERF_PMU_CAP_NO_INTERRUPT is set), which re-enters the non-recursive
cpu_hotplug_lock via static_key_enable()/static_key_slow_inc():

CPU0                                  CPU1
----                                  ----
damon_perf_producer_arm()
  cpus_read_lock()
  perf_event_create_kernel_counter()
    perf_trace_init()
      mutex_lock(&event_mutex)
                                      cpu_down()
                                        cpus_write_lock()
      tracepoint_probe_register()
        static_key_enable()
          cpus_read_lock()            <-- self-deadlock

This also creates ABBA lock-ordering inversions between cpu_hotplug_lock and
event_mutex, tracepoints_mutex, and perf_sched_mutex.
perf_event_create_kernel_counter() already serializes against CPU hotplug v=
ia
cpuctx->ctx.mutex and cpuctx->online, so perf_event_create_kernel_counter()
and perf_event_release_kernel() should not be called under cpus_read_lock().

[Severity: Medium]
Does arming an hw_sample producer bypass perf capability,
sysctl_perf_event_paranoid, and LSM checks?

damon_perf_producer_arm() sets PERF_SAMPLE_PHYS_ADDR with user-controlled
exclude_kernel and calls perf_event_create_kernel_counter().  Unlike
perf_event_open(2), that internal helper skips security_perf_event_open(),
perf_allow_kernel(), and perf_allow_cpu(), allowing a process with write
access to DAMON sysfs to create system-wide kernel-address perf counters
without CAP_PERFMON, CAP_SYS_ADMIN, or SELinux perf_event permissions.

Enforcing security_perf_event_open(PERF_SECURITY_OPEN), perf_allow_kernel(),
and perf_allow_cpu() before creating the counters would match
perf_event_open(2).

[Severity: Medium]
Can staging a dynamic kprobe or uprobe PMU type cause
perf_event_create_kernel_counter() to dereference perf_event/config1 as a
user pointer?

dps_validate_cfg() does not validate cfg->type, and dps_init_attr() copies
type and config1 verbatim into struct perf_event_attr.  When cfg->type
matches the kprobe or uprobe PMU, perf_kprobe_init() and perf_uprobe_init()
pass the union-aliased config1 value to strndup_user() in the current task.

Besides the confused-deputy user pointer dereference, this faults user memo=
ry
and performs VFS lookups while holding damon_sysfs_lock, cpus_read_lock(),
and pmus_srcu, allowing a slow or userfaultfd-backed address to stall CPU
hotplug and all DAMON sysfs operations.  dps_validate_cfg() should validate
cfg->type and reject non-hardware or probe PMUs before arming.

[Severity: Medium]
Does dps_alloc_rings() intentionally request an order-5 (128 KiB) physically
contiguous allocation per CPU?

In struct dps_ring, entries[4096] is 65536 bytes on 64-bit, and the trailing
head, tail, hwm, and dropped fields push sizeof(struct dps_ring) to 65560
bytes.  dps_alloc_rings() allocates each per-CPU ring with kzalloc_node()
under damon_sysfs_lock and cpus_read_lock(), rounding up to order 5 (above
PAGE_ALLOC_COSTLY_ORDER), wasting ~64 KiB per CPU and risking direct
compaction stalls or -ENOMEM on fragmented systems.

Since struct dps_ring is never DMA-mapped, using kvzalloc_node()/kvfree() (=
or
keeping the total struct size within 64 KiB) avoids order-5 allocations and
halves memory consumption.

[Severity: Medium]
Will cross-CPU NMI atomics and false sharing in struct damon_perf_producer
and struct dps_ring hurt multi-core sampling scalability?

struct damon_perf_producer packs submit_ok, submit_busy, submit_inval,
no_addr, and no_ring contiguously on shared cachelines, and
dps_perf_overflow() executes atomic_long_inc(&p->no_addr) directly from
NMI/IRQ context whenever a sample lacks a physical address, bouncing that
cacheline across all active CPUs.

dps_drain_one_cpu() also performs an unbatched atomic_long_inc() on
submit_ok, submit_busy, or submit_inval for every drained entry instead of
accumulating locally per CPU pass.  In struct dps_ring, NMI-written head,
hwm, and dropped share a 64-byte cacheline with worker-written tail, causing
false sharing between the sampling CPU and the drain worker.

> +			if (!err)
> +				producer->enabled =3D true;
> +		} else {
> +			producer->enabled =3D true;
> +		}
>  	} else if (sysfs_streq(buf, "off")) {
> +		damon_perf_producer_disarm(&producer->perf);
>  		producer->enabled =3D false;
>  	} else if (sysfs_streq(buf, "submit")) {
> -		if (!producer->enabled)
> -			return -EINVAL;
> -		if (producer->report_type !=3D DAMON_REPORT_TYPE_USER_REPORT)
> -			return -EINVAL;
> -		report.type =3D DAMON_REPORT_TYPE_USER_REPORT;
> -		report.producer_id =3D producer->producer_id;
> -		report.addr_range =3D producer->addr_range;
> -		err =3D damon_submit_report(&report);
> -		if (err)
> -			return err;
> +		if (!producer->enabled ||
> +		    producer->report_type !=3D DAMON_REPORT_TYPE_USER_REPORT) {
> +			err =3D -EINVAL;
> +		} else {
> +			report.type =3D DAMON_REPORT_TYPE_USER_REPORT;
> +			report.producer_id =3D producer->producer_id;
> +			report.addr_range =3D producer->addr_range;
> +			err =3D damon_submit_report(&report);
> +		}
>  	} else {
> -		return -EINVAL;
> +		err =3D -EINVAL;
>  	}
> -	return count;
> +
> +	mutex_unlock(&damon_sysfs_lock);
> +	return err ? err : count;
>  }

[Severity: Medium]
Does holding the global damon_sysfs_lock across submit and perf arm/disarm
cause avoidable -EBUSY failures and stalls across unrelated DAMON sysfs
operations?

producer_state_store() previously handled submit without damon_sysfs_lock,
relying on damon_submit_report()'s internal lock.  Acquiring damon_sysfs_lo=
ck
via mutex_trylock() now causes user_report submissions to fail with -EBUSY
whenever any kdamond holds the global lock for blocking state_store()
commands or periodic damon_sysfs_repeat_call_fn() refreshes.

Conversely, holding damon_sysfs_lock across damon_perf_producer_arm() and
damon_perf_producer_disarm() stalls unrelated DAMON sysfs handlers with
-EBUSY for the full duration of per-CPU perf event IPIs, ring allocations,
cancel_delayed_work_sync(), and ring drains.  Using per-producer
synchronization for state transitions and perf setup/teardown would avoid
contending with unrelated kdamond sysfs operations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217210002.4291=
1-1-ravis.opensrc@gmail.com?part=3D6

