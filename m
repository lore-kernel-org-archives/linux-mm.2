Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42245606A31F
	for <linux-mm@archiver.kernel.org>; Fri,  1 Jan 2027 10:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvwjZz35
Received: by kanga.kvack.org (Postfix)
	id 51CCC6B05B0; Fri,  1 Jan 2027 05:51:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4CD9B6B05B1; Fri,  1 Jan 2027 05:51:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E4396B05B2; Fri,  1 Jan 2027 05:51:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C1AD26B05B0
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 05:51:23 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3403A80D14
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 10:51:23 +0000 (UTC)
X-FDA: 85607590446.30.F462150
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 6DB41180008
	for <linux-mm@kvack.org>; Fri,  1 Jan 2027 10:51:21 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NvwjZz35;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798800681;
	b=muyYteGivCpKUU9BJlHNhA+en7SC2b5R5vYa1SNiAEoSMnrmnLIlUut7Qx3TAmNpDczh/L
	XqiAm6mFuLZxjLgtcISSuuSuAbi7rgH6/YtRi2h0R41ZhxeQ/kxmuNHHyna13/JNrbz/ZY
	YbxINtA3j0t4LoRKgF5N4uWhQX5MAAU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798800681;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oXMLfkhkXpsr+9Va6fDY9xFWLs67WNRYSRQNcUDCvhs=;
	b=3zrTWjV3dod/7cFTgJjGx3IPP+/PsOsSYxyNyHaDUu3URHVHIPLrGBsOdQ062HKuLwBtGz
	4iU4HyzxzmPFoEfVJuBYo6ZL2+KXw/J6sWGbivk4yLDjx6l42VRzYPwxkv+iOthMkimYUf
	Main3ikxL3Ce2L++elmNXeFJCOh1IgA=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NvwjZz35;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E20D942088;
	Fri,  1 Jan 2027 10:51:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9539E1F000CA;
	Fri,  1 Jan 2027 10:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798800679;
	bh=oXMLfkhkXpsr+9Va6fDY9xFWLs67WNRYSRQNcUDCvhs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NvwjZz35UZqJdUZJB434g+tDoF+JBLu2WQvOexkYB6PUP3h0Q0hbiBjyqP3pqwIkH
	 lI5dJ4gWOz1wLxAcIr0t5R9aJUWAynSGY2lp+MyHMWjA5FS9Ty+mqybtnGrPlTJbSU
	 8Bp03QrTBNunjZT+hX48ed30I+lMNYWUvs5aWEMNqdpBJUHE2enOVkVdHtCF+1T8oc
	 KyVqnL73cn3ulKn9MrQSbnwPl7YEigvNA+qn+s37b2YcESILsULCYvUUUaFv81ogJr
	 vnZsFFJJ8+SPCZSKRjGoLAMT4fhbLdYVWWwtFCWQT9YtanXyeQWXCu8YlJrPD/Zgkh
	 mUo6R6XmJWBNA==
Message-ID: <sashiko-outbox-294666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] delayacct: support per-type delay accounting via bitmap
 sysctl
Reply-To: sashiko-reviews@lists.linux.dev
To: xu.xin@linux.dev, "Andrew Morton" <akpm@linux-foundation.org>, yang.yang29@zte.com.cn, bsingharora@gmail.com
Cc: linux-mm@kvack.org
In-Reply-To: <20261231105045.6232-1-xu.xin@linux.dev>
References: <20261231105045.6232-1-xu.xin@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 10:51:19 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: a6snws5rytocadwphdzezrpssuukc1tm
X-Rspamd-Queue-Id: 6DB41180008
X-HE-Tag: 1798800681-806702
X-HE-Meta: U2FsdGVkX1/y6izg9uTsrUUTjzAmuSKzULKONiNEJuJBSDa494l+X1soTWs/asnWpzptFlSHP0gggkB3xwQOwrYEvKNClv/t20Bld99uJYh0qQUh8QiP2IU8cLzkTiC2KCeJOsV9jPwVRzabdVff0C1/Vz7j1h+DCWXfjA+L3BOZxTpBE6dgCqd/btvU749VjovBgDU9N/DYp9M2Goz2AZwwTlNFmo3S6Davp1HEZd9N+o8iCnSYALlovefbge/KoAto8boCQfaXrw070aduVnl90/voOio/hH2neF1vJipON9qwa3paBetDpsPXg8Sobe0fbHyA4RdWONm+LGwXPAt/j8BGxVnqLgJzo1YFNfySPhY4NHHv+xUIFSjB5xP2rw6LDqXpsZq+Od1l5SH0pgd9ZvFm7OxaKmCXaodsotYpvREl/Qx5pQ8xVPa2uLEhF8HmZNZV6+EUV/r7l+I7SMFqUWZn47j/Uywq+zNoiNUh2r24iqlVF9tYDyBSWfbaZ+fOPLXRDc5CZjeqZhkCFr3GJvdcw7OS5c9mK6rVEfcqkZHODZJWpCeKd8kJf5fnM1GPymJa5bpAyDi5SVcFLuvIaPXtUMYpWqBE/mNcgSYS9FESWe2YHySeomOXS0CfvcLDEtQJkGlHChBbHtCt3d1gUK/gcctSjT4FlVCIl8noFzhI2RN/WrgNF84ERi3x9CJZXW6wc6GVRFsC0lRaOqtIxrkPRoBr9lYXW12Qt7uF/afIJECs0rfW/EwBbrPZh9sXUyDf2xVFXYk3H90/iaCzCbb7cJ0APjGQ+pO4Pg7tKAoLmGqTPGrtyF3drn2s6kn10dfZRhW47Sd/WVDngiE44BVT2F3M+RL9Aa+jaFo2iYTQTnhKSP1Yex5sx7AqfUYwo4YsGQj60W/pHKXAUXs8Q1lyutgdTqD82E9v+CN0FaA2ToK0Us9rjO896j7eUkCOuWjgLYZtO9co90o
 kX3qH2dS
 4Khi7HH7BZjx6ZNfvKQiVd3DlPBoXu04ThNFjzh+aNmffT2UUGcVjhYxtuqYuZTq9Q0KxxE/2xme7YPYOCydhD2VhUrrahTQNek1zTnnVFtEyGSHGPAAjvT9etIhz5Sd7Glrocq7CgAQNzWtCfv+rOdkQp6se7BU43Sfk2UgQ2glclScMzfVWL9A6nSPdLTCqeHll9aMm7UE8UVFlrixj/kGUq20Lo0YaodPZN3pzucXd5/pqDtrdCvc6UTwQBPtmy2VvhBXv2k2u02R3NDlf9eougk1chi4ziCCImqrBUSKx3cxewwBxWidmA6FnMX0TLZmSTsHxfuBdvFVqnctqnH9MAY2lU/kKfZqH1LQ1yiEcxNxcCqxU35uInd1K1AZIeyXoYs7WF0ZkvcFqeLo9RIOk4zYVudwcuvcZgMWmq7iGe0K503L+tI7bt2v5XSovH47a67nBTPP41vyEoxf1t65YPqejwADfx/YH5QddB55ZqrTj7IYj4jy3/hjf5w6Q9V75TuFqHurIx4/Rmxas8UkeIqTHRxG2PNtOL6xG0039etwGdfd+HRfFhGw0zPtUsVL0jAOWslj7gpfBB67HoXvJaF1yprcJjcfeKLOy05a6/p+75VrcQebeoiPunxzFj5Ze8fUQnGmDEco/RhwBpvIzf6Ys7pQsxU7uAqHi3UjGz9JBPPEuKSgb6rkIgW5lVfdRfrCD4FNlqOvQcSkj5Q5TYQU7nT6WsOeynZJzItBcyBRVeXVW+SfuqMx871ZvageIHik2Ed3mH775FzDXPAclDJ/zsl/K2kQl1dyhRFMKL/eqUbBx/lh3NA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] delayacct: task_delayacct readback returns 254 instead of 1,
  breaking UAPI
- [Medium] delayacct: delayacct_init() exposes uninitialized spinlock to
  hardirqs
- [Medium] delayacct: enabling keys mid-interval corrupts
  delayacct_end() with uptime
- [Medium] delayacct: toggling thrashing key reads uninit stack and
  leaks in_thrashing
- [Low] delayacct: docs, commit message, and DELAYACCT_MAX misstate
  valid range
- [Low] delayacct: unlocked plain reads of delayacct_enabled_mask race
  with updates
- [Low] delayacct: unbatched static_branch updates in set_delayacct()
  amplify IPIs
--

commit d96177450d11c1303dd76d0adeaf75b4d585be90
Author: Xu Xin (vivo) <xu.xin@linux.dev>

delayacct: support per-type delay accounting via bitmap sysctl

This commit extends /proc/sys/kernel/task_delayacct from a boolean toggle
to an 8-bit bitmap, replacing the single delayacct_key static branch with
seven per-type static keys so individual delay types can be enabled
independently.

> diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/=
admin-guide/sysctl/kernel.rst
> index 608055d7ccc4b..cae158c5f0aa1 100644
> --- a/Documentation/admin-guide/sysctl/kernel.rst
> +++ b/Documentation/admin-guide/sysctl/kernel.rst
> @@ -1263,9 +1263,28 @@ task_delayacct
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

[ ... ]

> +Valid values are 0 to 255 (0xff). Writing 1 retains the original behavior
> +of enabling all delay types; reading back returns the expanded mask (0xf=
e).
> +Bit 0 cannot be combined with other bits, so values such as 3 or 255 are
> +rejected with ``-EINVAL``. Enabling this feature incurs a small amount

[Severity: Low]
Does the documented valid range contradict the actual validation?  This
says valid values are 0 to 255 (and the commit message says bits 1-7 have
valid combinations 0..254), while the next sentence notes that odd values
like 3 or 255 are rejected with -EINVAL.

Only 0, 1, and even values 2 through 254 are accepted.  In
kernel/delayacct.c, delayacct_max is also set to DELAYACCT_MAX (255) even
though sysctl_delayacct() always rejects 255; using DELAYACCT_MASK_ALL
(254) would match the real upper bound.

> diff --git a/include/linux/delayacct.h b/include/linux/delayacct.h
> index ecb06f16d22c5..b864dce1987a5 100644
> --- a/include/linux/delayacct.h
> +++ b/include/linux/delayacct.h

[ ... ]

> @@ -171,7 +177,7 @@ static inline void delayacct_freepages_end(void)
> =20
>  static inline void delayacct_thrashing_start(bool *in_thrashing)
>  {
> -	if (!static_branch_unlikely(&delayacct_key))
> +	if (!static_branch_unlikely(&delayacct_thrashing_key))
>  		return;
> =20
>  	if (current->delays)
> @@ -180,7 +186,7 @@ static inline void delayacct_thrashing_start(bool *in=
_thrashing)
> =20
>  static inline void delayacct_thrashing_end(bool *in_thrashing)
>  {
> -	if (!static_branch_unlikely(&delayacct_key))
> +	if (!static_branch_unlikely(&delayacct_thrashing_key))
>  		return;
> =20
>  	if (current->delays)

[Severity: Medium]
Can toggling delayacct_thrashing_key while a task is waiting on a folio
read an uninitialized stack variable or leak current->in_thrashing?

folio_wait_bit_common_timeout() in mm/filemap.c declares an uninitialized
bool in_thrashing on the stack, calls delayacct_thrashing_start(), sleeps,
and then calls delayacct_thrashing_end().

When another delay type is already active so current->delays is allocated,
enabling DELAYACCT_THRASHING mid-wait lets __delayacct_thrashing_end()
branch on the uninitialized *in_thrashing, triggering a KMSAN splat and
bogus accounting if the byte is zero.

Conversely, disabling DELAYACCT_THRASHING mid-wait skips clearing
current->in_thrashing =3D 0.  Because __delayacct_thrashing_start() exits
early when current->in_thrashing is set and fork does not reset it,
thrashing accounting stays disabled forever for that task and its children.

> diff --git a/kernel/delayacct.c b/kernel/delayacct.c
> index ea1424524654c..90b61ac74ab68 100644
> --- a/kernel/delayacct.c
> +++ b/kernel/delayacct.c

[ ... ]

> @@ -29,24 +49,80 @@ do { \
>  	d->type##_count +=3D tsk->delays->type##_count; \
>  } while (0)

[ ... ]

> +static void set_delayacct(unsigned int state)
>  {
> -	if (enabled) {
> -		static_branch_enable(&delayacct_key);
> -		delayacct_on =3D 1;
> -	} else {
> -		delayacct_on =3D 0;
> -		static_branch_disable(&delayacct_key);
> +	unsigned int new_mask, diff;
> +	int i;
> +
> +	if (state & DELAYACCT_ALL)
> +		new_mask =3D DELAYACCT_MASK_ALL;
> +	else
> +		new_mask =3D state & DELAYACCT_MASK_ALL;

[Severity: High]
Does expanding DELAYACCT_ALL (1) into DELAYACCT_MASK_ALL (254) break the
existing 0/1 readback ABI of /proc/sys/kernel/task_delayacct?

Previously, booting with the delayacct command-line option or writing 1
to /proc/sys/kernel/task_delayacct caused subsequent reads to return 1.
With delayacct_enabled_mask storing 254, sysctl_delayacct() now returns
254 instead, contradicting the commit message's claim that existing 0/1
semantics are unchanged.

This breaks existing scripts and configuration managers that check whether
task_delayacct equals 1, and any future delay bit would change the readback
value again.  Preserving 1 on readback when legacy 1 was set (as
kernel.sysrq does) or using a separate mask sysctl would avoid the break.

[ ... ]

> +	diff =3D new_mask ^ delayacct_enabled_mask;
> +	if (new_mask)
> +		delayacct_enabled_mask =3D new_mask;

[Severity: Medium]
Can enabling a delay type bit while tasks are mid-operation corrupt delay
accounting with deltas equal to full system uptime?

When any bit is enabled, delayacct_tsk_init() allocates a zeroed
task_delay_info for new tasks (and publishing delayacct_enabled_mask
before enabling the keys also exposes this on a 0 to non-zero transition).
If a new bit is added while a task is already in an operation such as
iowait or reclaim, *_start() was skipped and *_start remains 0:

CPU0                              CPU1
delayacct_freepages_start()
  /* key off, start stays 0 */
                                  set_delayacct(0x0a)
                                    static_branch_enable(...)
delayacct_freepages_end()
  delayacct_end()
    ns =3D local_clock() - 0        <-- adds full uptime

Because delayacct_end() neither skips *start =3D=3D 0 nor resets *start to 0
after accounting, the unmatched *_end() adds the entire CPU uptime (or a
stale interval from an earlier enabled period) to *_delay, *_delay_max,
*_delay_min, and *_count.

Checking *start !=3D 0 and clearing *start =3D 0 in delayacct_end() (and
enabling keys before publishing a 0 to non-zero mask) would prevent this.

> +	/* Only flip the static keys whose bit actually changed. */
> +	for (i =3D 0; i < ARRAY_SIZE(delayacct_keys); i++) {
> +		unsigned int bit =3D delayacct_keys[i].bit;
> +
> +		if (!(diff & bit))
> +			continue;
> +
> +		if (new_mask & bit)
> +			static_branch_enable(delayacct_keys[i].key);
> +		else
> +			static_branch_disable(delayacct_keys[i].key);
>  	}

[Severity: Low]
Can this loop batch the static key updates with
scoped_guard(static_key_batch)?

Toggling multiple bits (including legacy 0 to 1 or 1 to 0 transitions)
currently runs up to seven separate text-patching and broadcast-IPI
synchronization cycles instead of one.  Wrapping the loop in
scoped_guard(static_key_batch), as ddebug_apply_class_bitmap() does,
coalesces them into a single arch_jump_label_transform_apply() cycle.

[ ... ]

> @@ -54,15 +130,18 @@ __setup("delayacct", delayacct_setup_enable);
>  void delayacct_init(void)
>  {
>  	delayacct_cache =3D KMEM_CACHE(task_delay_info, SLAB_PANIC|SLAB_ACCOUNT=
);
> +	if (delayacct_boot_enable)
> +		set_delayacct(DELAYACCT_ALL);
>  	delayacct_tsk_init(&init_task);
> -	set_delayacct(delayacct_on);
>  }

[Severity: Medium]
Can enabling delayacct_irq_key before delayacct_tsk_init(&init_task) expose
an uninitialized raw_spinlock_t to hardirqs during boot?

start_kernel() enables irqtime accounting and calls local_irq_enable()
before delayacct_init() runs.  Inside __delayacct_tsk_init(&init_task),
tsk->delays is assigned before raw_spin_lock_init(&tsk->delays->lock):

delayacct_init()
  set_delayacct(DELAYACCT_ALL)        /* enables delayacct_irq_key */
  delayacct_tsk_init(&init_task)
    init_task.delays =3D kmem_cache_zalloc(...)
    <hardirq>
      sched_tick() -> update_rq_clock_task()
        delayacct_irq(rq->curr, ...)
          raw_spin_lock_irqsave(&task->delays->lock, ...)
                                      <-- uninitialized spinlock
    raw_spin_lock_init(&init_task.delays->lock)

A timer interrupt in that window triggers a bad-magic bug under
CONFIG_DEBUG_SPINLOCK, a lockdep error under CONFIG_PROVE_LOCKING, or a
deadlock where an unlocked spinlock is non-zero.  Initializing a local
pointer before storing tsk->delays (or enabling the keys last) avoids this.

>  #ifdef CONFIG_SYSCTL
> +static const int delayacct_max =3D DELAYACCT_MAX;
> +
>  static int sysctl_delayacct(const struct ctl_table *table, int write, vo=
id *buffer,
>  		     size_t *lenp, loff_t *ppos)
>  {
> -	int state =3D delayacct_on;
> +	int state =3D delayacct_enabled_mask;

[Severity: Low]
Can unlocked plain loads of delayacct_enabled_mask here and in
delayacct_tsk_init() race with the plain stores in set_delayacct()?

While set_delayacct() holds delayacct_sysctl_mutex, fork() calls
delayacct_tsk_init() and sysctl_delayacct() reads delayacct_enabled_mask
without the mutex or READ_ONCE()/WRITE_ONCE(), triggering KCSAN data-race
reports.

In addition, reading delayacct_enabled_mask outside delayacct_sysctl_mutex
lets concurrent sysctl readers observe the new mask before set_delayacct()
has finished flipping the static keys.  Using READ_ONCE()/WRITE_ONCE() for
delayacct_tsk_init() and locking delayacct_sysctl_mutex on read fixes both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231105045.6232=
-1-xu.xin@linux.dev?part=3D1

