Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC687606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 21:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBL9ojSD
Received: by kanga.kvack.org (Postfix)
	id BD0D26B05B0; Sun, 29 Nov 2026 16:34:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA84C6B05B1; Sun, 29 Nov 2026 16:34:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE59D6B05B6; Sun, 29 Nov 2026 16:34:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8E34C6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:34:47 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 260891405A3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:34:47 +0000 (UTC)
X-FDA: 85489461414.24.B36A5C4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id 7B11A140007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:34:45 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lBL9ojSD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795988085;
	b=CSiY4yz6XslDLBA2M4SuXWH582P51x7tZGv2jvYF6iedHS+tvtP8ku09j7hLWJsgcZsSXj
	cRpId5FPWSdaT/My10kQ9/XshBDPkA8JC1sF3JF1LCfWAYZ3bufb+8rgyf1FWk8xcuGtSf
	ZwD6RFC7ZCPX3o2Y8DprflC0OGj7pOU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795988085;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SZkPMmZt+/ZBASdwPKJvz90tg9vRLV2pdmfIlKUY+/w=;
	b=rJ1IF3bEYd5gZpzpBzaui9g94Ya+8KSzuAxGN0iWrmzAZ0inOq4QP0xmwGKrAAuB/7hZyu
	vbvTZluFIl0WtC8syYb3ozwTtm9nG2g/SsQYseIL8Lox6sv9vrqB2g/aP5t1MwNrw3kLqI
	2rxO1HHHxY74YsuUKiJ4a7XsmmDrCvI=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lBL9ojSD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7897361105;
	Sun, 29 Nov 2026 21:34:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB4531F00898;
	Sun, 29 Nov 2026 21:34:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795988084;
	bh=SZkPMmZt+/ZBASdwPKJvz90tg9vRLV2pdmfIlKUY+/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lBL9ojSDTjV7BxlK0YTig1LJ6lIy9Bw9PqIdDeYcRp8LHmu9Q1qXy+ZyaZ8gKhgKE
	 jD+YyH0PpBu2ZklrSLaTF4h7XkfJQV7HHxeWnJrHhC87bmsOmHJwi/ib7RCljUCxyG
	 JlSiOKIgDEwdNoZDAvVyoJN/vHN4xrM+wnyYUF3iry6e7v6U20XPj52Rz8n3OygD10
	 iWlGQTAqSkqpWekzOIkgyegotH+K2sAYhOAGMaYvu7MaePrgD6SlrPP6fzfgZkM0To
	 AJaIq0uBGyLVXk4STPbJIw3XwiXb4WaLjQkD2Ys9Ax1qPg3TrphoEmi0z0tIcIfNMK
	 XZFHbH7dANp2g==
Message-ID: <sashiko-outbox-240055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] percpu_ref: replace the global switch lock with
 hashed locks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Egor Shalashnov" <shalasheg@gmail.com>, linux-mm@kvack.org
Cc: akpm@linux-foundation.org, dennis@kernel.org, tj@kernel.org, cl@gentwo.org
In-Reply-To: <c54762a0-ad7a-47ca-b260-29f44c4e1a33@gmail.com>
References: <c54762a0-ad7a-47ca-b260-29f44c4e1a33@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 21:34:43 +0000
X-Rspam-User:
X-Stat-Signature: 7eaczgfk8q5gzuupetf5ozuozx1cc448
X-Rspamd-Queue-Id: 7B11A140007
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795988085-986757
X-HE-Meta: U2FsdGVkX18Zl71KbxePgEP6G5JcWOySQNEJTKYItmGABuqGM76vaU7HESqUUXpaUqtj5MUdDR7M33oF9DwMqW2XiDollgqQOaq1pY3ckRmfnsX3Iio8rcu2AL3bDKMsXgmOamlGGey4tz7zVuvk0mFBJ8K0RVl7Czp0FNiN51zvnHqfMOe+FndSKQ7kCGXjbJtqPFlEaD1b+k+Z08VwWwIgAHoO/N2Cwpm6JJTRr7fj5BeQvKOnmd/Tjey7XmnrJpVN1C0FVJTNrl9JmhwGwgMBSbpPOfisstTUWhYWe0rqKi2Mx4CIY8XzjwrchDTdDiKM6xqLESU2Rvi1NJEFfUmMMXpuD12WpGrXqkHGRHzbpd+aFxYAqccuYJ7+t04JPjxkeGqDJreeJUeRq3pur7gIEZXAJMFp3tyaLkO/ryzVilHC3oPvDPehzEH81I58CHQzKBZ+x1UusO6aoDEb7KA88druryuFsvWuoRhWA4LHMSN62k5Yti4G8+TVzWSJNzAVKZYyLW2iKGH98QBMU+UlKOPHWh0N/BXIBBMUTU2z3+Ufy8CRwtHqrivWbpgxcp22OWT3/E9oCykwZCsGv8u8lvOlirQaVk7jrTkI91Ar7wDA5kMO+LCQimyoy8DjbhUJYkEPPNkpB11EGv7W9FdeUyN0RrYsoBHO8plt/3Dcd7S4ZtBUfGwsAeDsWtdB4kxCBaetjnJpOQaxQHyYiWpruA1MmU3tqAP8ehanTjbzEb/Xoji9XfFkN7Fw1kItxjeoaGgwoflKtFoSAlZN7mdxyWgVlqe4hdpRdPZgN2qVZ5+XkntXOwEuZwqrEMteaCz/1T0YvyO7/rxu8JZwSCZcQ/G1Qx4Q6v3kMoVL+wNZTnqhRdA+UNe3StDaTemdUl4sCUCIVDsvTSX5Kcg2Lefe1fUw81Czohphju2/ZTQxjuZElAkCh0G1YZ0JcMt8HarOkOLDzya9AUF1vCf
 32dBISU/
 4XpHQH+K8I9b/Pj22touHLPD4pCUjf4wz92tziavqMdw08F/FXWOOp8wN4+w7oxGB4YUvoB3nqDD0xy7R49pnefslwzDdsGpiQL3VvWp1mwv3RDXqLlmDtmA+YBZ2rjSBh2h4zPaFWnW71zTwTU2OLKw0d7IPhPj3FzH44Py3KiczxD1oxxcb6QrRanrzHPsp+9uf38UaH45VjGe012TdQeWy62LnoDg78/CDHVMfvYhWrymHTkyUifAplH7jcIhx540G6vv/UaS2edv61mYZ5EMaHqKJl32jloRX9QMyNwL1EkBNSNjK2QZdyuAAZ7PQ/E8KDgn8dh7mtxQq98iQdj6LU0HNrUHfgzZ38ZKo8bYVlFSojymbKhERmj1jvoA2JitY6lkkiMzATPkOFuchLkRHMh39wraqp7VYocf/MazNtZ+vFq2gknLdymwsptnmV7AWWv+/ONhkCXCXQp4aR7T5YyXzmacGnmEWsGUZkYfVgtcJ0xDxDCFIdMtJ1CMRlZIz5BqRqD5C8RWm2vRX/G0/+K2qtK/lvFjwVLCBmf29nBlI5m/GY+zGyROXH5S1dB7Onb05e12+ivj40G6fvTVvD03TSrfmPktZOfKcGsCgp5Vz0E0N99cLPC58NDHQROitBohlkI6W2zHUVZgZaE5D+zhPDZI05DX1WAVRCo9vtNhYrSl7KZFi4VHdGTWuuXnTIiGcy7LJqzFakbiQE8ebUPmHtGn+mq3U41NhXZTxVPuU3zP4uEmNVQSqYWCyM0vUbPc42Sdw4ntJ9rhAMsLJlw7ZRqeDLN/8npKO2gDByOYS5dWlQX2SSjo9EEjMdwqBs1KY+BRkAnr7jJaPTCdyWlHPvcaqn8spqVuT8Gm4EMA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] percpu_ref: uninitialized percpu_switch_lock spinlocks before
  pure_initcall()
--

commit a266d7241fd78d3a31f1a9d5601843fafd5034eb
Author: Egor Shalashnov <shalasheg@gmail.com>

percpu_ref: replace the global switch lock with hashed locks

This commit replaces the global percpu_ref_switch_lock with a hashed array
of 64 cacheline-aligned spinlocks initialized from a pure_initcall.

> diff --git a/lib/percpu-refcount.c b/lib/percpu-refcount.c
> index f8d90689af9f5..2c89bcb56e885 100644
> --- a/lib/percpu-refcount.c
> +++ b/lib/percpu-refcount.c
[ ... ]
> @@ -36,7 +39,26 @@
> =20
>  #define PERCPU_COUNT_BIAS	(1LU << (BITS_PER_LONG - 1))
> =20
> -static DEFINE_SPINLOCK(percpu_ref_switch_lock);
> +#define NR_LOCKS	64
> +
> +/*
> + * Ensure each lock is in a separate cacheline.
> + */
> +static union {
> +	/* Serializes mode switching and teardown within this hash bucket. */
> +	spinlock_t lock;
> +	char pad[L1_CACHE_BYTES];
> +} percpu_switch_lock[NR_LOCKS] __cacheline_aligned_in_smp;

[ ... ]

> @@ -474,6 +503,16 @@ void percpu_ref_resurrect(struct percpu_ref *ref)
>  	spin_unlock_irqrestore(&percpu_ref_switch_lock, flags);
> +	spin_unlock_irqrestore(lock, flags);
>  }
>  EXPORT_SYMBOL_GPL(percpu_ref_resurrect);
> +
> +static int __init init_percpu_ref_lock(void)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < NR_LOCKS; ++i)
> +		spin_lock_init(&percpu_switch_lock[i].lock);
> +	return 0;
> +}
> +pure_initcall(init_percpu_ref_lock);

[Severity: Medium]
Can a lock in percpu_switch_lock[] be acquired before init_percpu_ref_lock()
runs?

pure_initcall() only runs during do_basic_setup() -> do_initcalls(), after
start_kernel() and do_pre_smp_initcalls().  However, start_kernel() already
uses percpu_ref in cgroup_init() (for example, cgroup_setup_root() and
mem_cgroup_css_online()), where an early failure unwind calls
percpu_ref_kill() or percpu_ref_exit() and takes lock_addr(ref) while the
spinlock_t is still zeroed, triggering a SPIN_BUG_ON() splat or hang under
CONFIG_DEBUG_SPINLOCK and operating on an uninitialized lockdep_map or
rt_mutex_base.wait_lock.

Initializing percpu_switch_lock[] statically at compile time with
__SPIN_LOCK_UNLOCKED() (similar to atomic64_lock[] in lib/atomic64.c) would
avoid the uninitialized window and make the initcall unnecessary.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/c54762a0-ad7a-47ca-=
b260-29f44c4e1a33@gmail.com?part=3D1

