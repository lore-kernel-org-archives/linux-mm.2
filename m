Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 809A3606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 00:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozh4Q7W6
Received: by kanga.kvack.org (Postfix)
	id 80B2C6B00EF; Mon,  7 Dec 2026 19:10:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7BD056B05B0; Mon,  7 Dec 2026 19:10:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D17F6B05B1; Mon,  7 Dec 2026 19:10:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 43E986B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:10:59 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D4D371C463C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:10:57 +0000 (UTC)
X-FDA: 85518885354.12.FA0EBC3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 947D940010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:10:54 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ozh4Q7W6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796688654;
	b=epIVSQdhrqYKxymo9VDhFq9LZsVlf7wXRGgsR8T5tD1fGVyDGUD9eJ+BqPJKr75TtNveHr
	/PinVrL3bzvGDEBgN3Vuq5RC5egroWnKKDvf3kJsFtg68m3iEOXVP6WNoCVgBtGRJWVOqA
	QlQL5dD1DE5TZGjkSV8/fmmkQR4mIKM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796688654;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1k8GuvqFtclLi/KqfkeHprzAvHb/dX+p7FI3lItJYDs=;
	b=A4DE8ztPNgeuz1Cp76CCBSOi5TZsMsoYGzvn7TAK0VlUwwnG8h8nTdDPBQFlC79lkXi13N
	JIMd3fXsi9njaJen/5OJTdinEPH6+brBTTa45ih37aantVC54TI/wYFhs9UQe7pJhyJPvw
	UXF+Rnkj+tGQzducbjG4QD5OOMIJKCE=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ozh4Q7W6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BE1F844835;
	Tue,  8 Dec 2026 00:10:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 678751F00936;
	Tue,  8 Dec 2026 00:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796688653;
	bh=1k8GuvqFtclLi/KqfkeHprzAvHb/dX+p7FI3lItJYDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ozh4Q7W6p5ucroSuRI+24Poc/FL93rSKVkZ4X5p39kJau6axS2kCxidjAqcGoWqbd
	 drrouIyW4YswQXqDQUh/UGlvKBVKLBUCKpLyGZbIuW7qALXg1tCIl+e74wystRPjCU
	 RdjtW67qUwMqoFCyOmReXQQujzbR6RxiCeaTp6jkrbmmQr1iT3bV17JKbF4+iMcXvr
	 zG2ZZA+bqdGQYCGMnBtdcwupAKkySNpSxJKS9iIKQb0yaimr+EOGu1FVrQQO1KMhso
	 d7R9juwai/JEtapmPrhm/KdjZkjQHmJpya49kjAgtG4pqdnVqgob+AIwd3WeK7RqqA
	 qE9ziAQNFkGjw==
Message-ID: <sashiko-outbox-255437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] percpu_ref: replace the global switch waitqueue with
 hashed waitqueues
Reply-To: sashiko-reviews@lists.linux.dev
To: "Egor Shalashnov" <shalasheg@gmail.com>, linux-mm@kvack.org
Cc: akpm@linux-foundation.org, dennis@kernel.org, tj@kernel.org, cl@gentwo.org
In-Reply-To: <20261207001028.523644-1-shalasheg@gmail.com>
References: <20261207001028.523644-1-shalasheg@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:10:53 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 947D940010
X-Stat-Signature: tb81u3jjts679ghdsiiq3ms7urjq3qca
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796688654-349722
X-HE-Meta: U2FsdGVkX1841+jNfD7MtmUP9msdNajNzDUkZoVlUfIesWEZVkii0nRTbU3E8ozIOZBLN7QROoqATOcYCghTnpv2+l8hIOC0ti2FQmJtjkzJ3g8QPYYh6M2qK590r//wnuxdrOLfhkoWvjkzZ/OUP2/t4aLCLT4WzkMk0fK0kNBbqM4I2j3jzSUtchF10KZAyahAQ1nUEIkU9iqO/sfiiMNSLQhKgO3Kl16r1y4lqXeuRCh53UT+Gf3cyR/m/4DD84M0EUCA/9OCm+j71Xj0pOZx59eAizNJE8zOzYlMfSMiDjBQI04rLUuqbpn08qFnXMJxeJL9UpQiZWdr0vGIznJPN8dn/s+RYzi03yADSupbjqypvZMASOKsGBSD321T34VtHZsqUHvzxGk8MrfAfE93u54dupFlayaPKsGTTvjXF3mn8kEbmVnXLcctw9m9OA1JO3P7QLRDIFB3fJJjIyOZWOU02xYOlKRVW5xl90xkcGmcxMZdEUZ5MX3bLIBbPCXQ6VUskw8IdFP8G2eJUpaWDpOC21Heg263KnWuKmQwvurWoUZ81mBmTjQMZ/boKcr8qp3+TpYgmClVNbpV0s0uwDsLdxRH6GsNSk6dzdvQx/DI3BYa5e2MINnbsRl6oHUxsEZ/aSpH5ywaaXrJrA7NktRiesxczW7k552H8x/sN+5qeGjKGR4eMM9Wnwzi27XT8dtUvGmy8iFnTTkuIw2MYHlt2KLP6+OXri7hGz5DzKoElxoTwsofRw9AjCrOT3hRsGn8u5SO6HnSUpRK7p78QO9y/1ZiHq674XajEB9L4Oterp2B5E5TZ8MVbPUGsmw5BrXwFUTMtFJxlvyXWP2miHqH2VGeDnjeFZa1pvnWUgHQE7EFU7nH3D8riLMmXfd54qdR//jzbjXNCr2fFgFGwdGZ7jKinNqTKZV9B/HeMt6ZNIVBkRtnO7AL59VQncD7129M5QpH4fLVPk7
 wW6BvL62
 ZRfOnevzoOPcC90eKbGf236NWgnb0krpIdYLMgGLWyUFj77DwAxQiXsyDYJLrL7JNfiumubxvTRt+z2BARuHR/v3prAUG9fUlnkSsWEy3uq5/ul9aaHomYX6Z3e4X6C/e1mPzCLZA0TdGZK1sTXH5/c6+fNP/+sSmmSAgbXXZZTC39p3YhPqk0Rrv9eS+KT0iGc11E+j67pOO0de7Ff3fFYJ1Tk9FOux9X+Nw/0GVtCu5+3hv2+PpP4u14KfoOKxbRnRBIotMbkpALixSxHNZYSi1sLn4YSmsTouSWvx7vGjOf38tlKa1c85/lDn6W6PGI5WnKCaE5KjljDGmPSH+NYcqGhTHhb+W9uezK1Qcr4FXGRj4awM/wcjG1cYVw668bKnhvZOG4tV3WnOzkr01t4n0PeZqfzQhkUZ8PVWM0zhrjCMhdyuXmVPFdkPI2LaGKDOAuubqPnnXpu9ujIvDHhBtZ/wzC8rJTvL2Xbswc4rOFoirH0l1FRvPx6aP9w2nNUVf5NGm6JnaBGyHUba+M06eNIo4csSEc6B+D06jNjZFw85yjFvfN//a4YIR4f7c33szK6NkBEe6p/JNGx4JzyES+q0FJSAteyZODT6DmikPqxJ3n+wZ2Ecnv9hCYoC8tIPERpvLrYay8GGPpMGWBLpyvERXBvIczXvRPobEgxkv5twc1AilKkSy2DUPqH3FWKLGFqwIiLuj5oGzx0VoTpSXjh3TC555GPFYVEmYmWwyGjKEGLseQG61MuWvVX/fzbogvBejLAWnzNLySX5GUhW6YvQZCFxLcn3odavcu1kquILUSgq4h5z8XiANLyIofR6qr2hQxORTg5dtha57gnv9Olyd9XeAe8Q5p+AzJWx3sFrs27OrQrnWE8yWmBNiL6E0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] percpu_ref: unconditional wake_up_all() lock and custom
  static waitq array
- [Low] percpu_ref: static percpu_switch_waitq registers 64 separate
  lockdep classes
--

commit 8bd032e892430b08166fc46212a053f59cc41b04
Author: Egor Shalashnov <shalasheg@gmail.com>

percpu_ref: replace the global switch waitqueue with hashed waitqueues

This commit replaces the single global percpu_ref_switch_waitq with a
statically initialized array of 64 cacheline-aligned waitqueues indexed by
a hash of the percpu_ref pointer.

> diff --git a/lib/percpu-refcount.c b/lib/percpu-refcount.c
> index 538741162758d..930787b63d6de 100644
> --- a/lib/percpu-refcount.c
> +++ b/lib/percpu-refcount.c

[ ... ]

> @@ -58,19 +60,54 @@ static struct {
>  	},
>  };
> =20
> +/*
> + * Each queue needs an initializer referencing its own list head.
> + */
> +#define WQ(n) \
> +	{ \
> +		.waitq =3D __WAIT_QUEUE_HEAD_INITIALIZER( \
> +			percpu_switch_waitq[n].waitq), \
> +	}
> +
> +static struct {
> +	wait_queue_head_t waitq;
> +} ____cacheline_aligned_in_smp percpu_switch_waitq[] =3D {
> +	WQ(0),
> +#ifdef CONFIG_SMP
> +	WQ(1), WQ(2), WQ(3), WQ(4), WQ(5), WQ(6), WQ(7),
> +	WQ(8), WQ(9), WQ(10), WQ(11), WQ(12), WQ(13), WQ(14), WQ(15),
> +	WQ(16), WQ(17), WQ(18), WQ(19), WQ(20), WQ(21), WQ(22), WQ(23),
> +	WQ(24), WQ(25), WQ(26), WQ(27), WQ(28), WQ(29), WQ(30), WQ(31),
> +	WQ(32), WQ(33), WQ(34), WQ(35), WQ(36), WQ(37), WQ(38), WQ(39),
> +	WQ(40), WQ(41), WQ(42), WQ(43), WQ(44), WQ(45), WQ(46), WQ(47),
> +	WQ(48), WQ(49), WQ(50), WQ(51), WQ(52), WQ(53), WQ(54), WQ(55),
> +	WQ(56), WQ(57), WQ(58), WQ(59), WQ(60), WQ(61), WQ(62), WQ(63),
> +#endif
> +};

[Severity: Low]
Does statically initializing each element with
__WAIT_QUEUE_HEAD_INITIALIZER() register 64 separate lockdep classes for
percpu_switch_waitq[]?

__WAIT_QUEUE_HEAD_INITIALIZER() leaves each waitq.lock's dep_map.key as
NULL, so assign_lock_key() keys each static element by its own address
(64 classes on CONFIG_SMP, or 128 on CONFIG_PREEMPT_RT because
rt_mutex_base.wait_lock also gets its own class).

This consumes MAX_LOCKDEP_KEYS, multiplies lockdep dependency edges across
callers, and splits /proc/lock_stat accounting across 64 buckets.
Initializing the array in a loop with init_waitqueue_head() (as
wait_bit_init() does) shares a single lockdep class across all buckets.

[ ... ]

> @@ -189,7 +226,7 @@ static void percpu_ref_call_confirm_rcu(struct rcu_he=
ad *rcu)
> =20
>  	data->confirm_switch(ref);
>  	data->confirm_switch =3D NULL;
> -	wake_up_all(&percpu_ref_switch_waitq);
> +	wake_up_all(waitq_addr(ref));
> =20
>  	if (!data->allow_reinit)
>  		__percpu_ref_exit(ref);

[Severity: Medium]
Can this reuse wait_var_event() and store_release_wake_up() instead of
calling wake_up_all() on a private 64-cacheline waitqueue array?

wake_up_all() unconditionally acquires wq_head->lock in
__wake_up_common_lock() even when the waitqueue is empty.  Every
percpu-to-atomic RCU completion still dirties the bucket cacheline and
contends on >64-CPU systems, and 1-in-64 collisions wake unrelated waiters.

bit_wait_table already provides 256 hashed waitqueues sharing one lockdep
class, skips locking when waitqueue_active() is false in __wake_up_bit(),
and matches waiters by exact variable address in var_wake_function().

Using store_release_wake_up(&data->confirm_switch, NULL) with
wait_var_event() in percpu_ref_switch_to_atomic_sync() and
___wait_var_event() in __percpu_ref_switch_mode() avoids idle locking and
unrelated wakeups without adding 4-16 KiB of static .data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207001028.5236=
44-1-shalasheg@gmail.com?part=3D1

