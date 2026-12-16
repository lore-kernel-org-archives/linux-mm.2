Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27D8C606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 13:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kww/VjJ5
Received: by kanga.kvack.org (Postfix)
	id 16D166B05B2; Wed, 16 Dec 2026 08:09:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F6E76B05B3; Wed, 16 Dec 2026 08:09:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00B026B05B4; Wed, 16 Dec 2026 08:09:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id C5F226B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:09:45 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 688DDC09D5
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:09:44 +0000 (UTC)
X-FDA: 85549878288.15.C091C69
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id B7AC640002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 13:09:42 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="kww/VjJ5";
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797426582;
	b=PLBm13yKq5ZO3+r4Xis4rN28ZudiCVbYRsJlPhj8WUMHz0lVVW860RfQv35qxENvRnAHUH
	bhbRDo2HWr5xt1CkvTlznIIVjisD62Sqbm6/Yyel5+lNXLQ/wFx3HB8U1RIkRMSyNHrGNI
	JmSRrmpWfmhC0SHNBnNhJM7GzZfajik=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797426582;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BZ3NoH8NrOtlsN7iIYU0UD2PXYThlwbCkcrmye4e1mM=;
	b=h7kvNeZh5QaDpKZkO5jwPT8b1nwCq7domHJsnvzhSBypaw/kiChZSSjedekEr/wqRE7jsn
	uqvlxe5dtqkfl7Z9SgH+ODIzp+E4uY57i9pfRLLnYipbR6s3prAXBkC/C+HjAzkgSc/0+5
	5SZrLF/GCX4q37mjIcQ5OwUGdmvOFeE=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="kww/VjJ5";
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 750126118F;
	Wed, 16 Dec 2026 13:09:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C1C1F01562;
	Wed, 16 Dec 2026 13:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426581;
	bh=BZ3NoH8NrOtlsN7iIYU0UD2PXYThlwbCkcrmye4e1mM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kww/VjJ5aICAtm7gfUR18MuzuA795nAubsfm6fNrC/vkr9vZmlGIOvBdbllrrZj6v
	 FBzWnP2p/GcWNjrHs2I2qfmANWUBvBV2c9ekWWmX8HRyUUsZk0T0CA4RtTU2xbNnR8
	 wR14sgMWj1Ky2EcJ7MdmwdH0AEV0xu5cFHsUN/27bqJwm1odXJzTu9MgJKlCj244xs
	 7+nSIdlJOr1vlINRV6vjNxKnxvi1MKn7pNv07qcPU2O2tTCm5M83jT62Bivm7Nk+Pb
	 zDOwe8pHOii/+7ooRzVV0pqHgBixVfB91JN3sck1C2bQrNj8erLsStzbejfPDh5Zw2
	 h/KpUlTcCGqpw==
Message-ID: <sashiko-outbox-273047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 1/1] mm/filemap: wait for the xarray lock instead
 of spinning on a frozen folio on PREEMPT_RT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Dong" <donghui@xiaomi.com>, linux-rt-devel@lists.linux.dev, "Matthew
 Wilcox" <willy@infradead.org>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>
Cc: linux-mm@kvack.org, "Andrew Morton" <akpm@linux-foundation.org>, tianxiaobin@xiaomi.com, xiaoyaoli@xiaomi.com, ningzuobin@xiaomi.com, ningbo1@xiaomi.com, linux-kernel@vger.kernel.org
In-Reply-To: <20261215130927.1586-2-donghui@xiaomi.com>
References: <20261210114352.2936-1-donghui@xiaomi.com>
 <sashiko-outbox-263293@kernel.org>
 <20261215130927.1586-1-donghui@xiaomi.com>
 <20261215130927.1586-2-donghui@xiaomi.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 13:09:40 +0000
X-Stat-Signature: 7ttupjazps93wtcdxerfhnxfku46poiw
X-Rspam-User:
X-Rspamd-Queue-Id: B7AC640002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797426582-570393
X-HE-Meta: U2FsdGVkX18N1eC5lglXM9dQzwbCA2vvTLmrPhtK7uY19SNkkdZk5xjgq86BvQ6dtuc66Z+0Y/sAxQdSg+azhQ/gteWb3qbyynSjKV7jrjJ1DbexBnwgLCsuQLIyuV7gMOd0jbJpn/lX0XR299h5UZQIAgXIIyb2U4b4tQWKrV/cmPIzBXoDm/tgD6rJPDwHYPt/zt96vqzf3tQOLZmJEshrjqVfEsk9JOaKzZWAcMnjoHghVheeyDkZSDKLtP8Q+WseCmM8CgP/qTaCx6SM3IhgUXP5gMHM+d1zvONHqQjcm4DMANNrTgj8QcytqBjcNh2dNraESpRUOuRMJTf2bul2YfSajLnCsvfg3a/hlHTuWmOiBPcrAxcFJaZCCqjaJr2C2YPB2rOsjnn/cfpuMImJCm/xbwjK+6DnKnJD7ElpI4HQEqsA60+3LBRNga4fHYLHP1QsnWG0XFUDAqezMKQPO3ZyPKtkO4/egCkGKZQi2HUmgx/JWiBVRi9OH6HDhhlNAIRJ/SfUoyY1SHnhjOFt3+vS9Dh6mn/xrbhWIxP8U3DhlQXdXI3Xb6S4j2fclE4pIyXgUzMQ/2FLPfpGYw3K06E/+IH20hj8V58p9cyEc0TWFeezg+ko/v/ska9Bh/gpkxbcuwxyotHnmGZo1uPWPUrUODbIlj+IhIj/DmXLhV7kPKfVP7llv1kVMX6VxohkPz+fcPmIodDPYdTkA7mLAjw8khxmycnAdWYkngImAZ1jE13zykjNLA+HPKsafTyxcALUaI7hKsQ+vv8CTUHuHBhd+cfJNogXIhmsw768crxOl+vmgGxByI3oQNB2qVFVnAvRr7SJsPo0aKXJMTaHZMPSDtKRgH0osCjqGYWHzX1gucfhf/ywVSxR85fQZ0FOQfnRPc7lzAwKoCLKlTKe+iyy80rfRqYDm4TanJBv8KlUpNQAWE7V7CBDGsEQY+OpnHvt7cx2JHd7s9N
 nZ7Z4Lee
 LQvr+nk2xgpzVVLZ1Socgra70dYPrVEz+ArLHQaFMVFlN65gUxIkWcQupxaeMzwC1PgOUBUDQuWcbmO/gC+INfOFldzrZQcvc5gBOiOdwSUDeWEj3ZuUvoj8VSgeQ3yNGQc9PbNQBoECZ+iSa/opemhCghODutllR05cpLTQCcarcU8ZqbOdq+/v7pHDlApPrHeq4qO9aGJtB9+bFvgoz+VtJ3GkbNTBO53ra9qEkBJKalWjohR4GZVWZirsQ3HxKdXaFGpn+ew2uf/QyTDuVsFmJc9oxV1eNhKz0nWO5ZC9ChedCAua5u18HzTyeYIhw4VK8857FT9+AhdxBa4dFMyAmsQGhcIW1X4TfLL7tU35t+unwA/J2ZM9s2ePiW/PtdIK2CPnpw2kCEwLldZkSDtOXFHtZ2N+cX2xz6gQPDBO0Up7VfOyDZrWR5YY8Gl1XJAlipYVUD7e8/z8PjtYyljo0D/cq6SV1oPLBizJdsNWOPNuUXp9uadhJYLDBIBHrD5fZ7qxG1brZNG859vxAfdcLcmLM8hm5ixtpF/uo5Q9u6uQpixoUl+UUAmUqotyG7Vwgh7bqI7bZralVIOme/Ic03Hz3k7KnSkuxycBPe4M/rjnNz4koSyJ01XzDH7L7zzyXRzHxTDmb6VDPWDW/dIMASh7iJM8wQ3hguDnLGcKEzs9NcFIbzqBQcZ68pwB/5ocED/6WTAAeRMIGKxSgITAyA6ABK6OOWi7Th/vL2DXgZ7ZkF/RW0xKpIXOvQVgFSfitq9A1J01Sg3K84D0jxG5A+tiXYnTBaMAETcVNJQiI/HY0Fs7kJz6qyBmWGCgjkk+DQfAgA6PBqorGjb53IdU9sg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm/filemap: preemptible() guard allows PREEMPT_RT xa_lock
  deadlock in BPF
- [Low] mm/filemap: filemap_lock_xa_lock() locks xa_lock without
  xas_reload() check
--

commit 46c1df969e505fe3380c8d2fa4ec12ab88bb3f64
Author: Hui Dong <donghui@xiaomi.com>

mm/filemap: wait for the xarray lock instead of spinning on a frozen folio =
on PREEMPT_RT

On PREEMPT_RT, this commit makes the four page-cache lookup retry loops
acquire and release mapping->i_pages.xa_lock in preemptible contexts when
folio_try_get() fails, and annotates those loops with might_lock() for
lockdep.

> diff --git a/mm/filemap.c b/mm/filemap.c
> index 5895c9a7bd4ca..7d31857b6ec7f 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -1913,6 +1913,46 @@ EXPORT_SYMBOL(page_cache_prev_miss);
[ ... ]
> +static inline void filemap_lock_xa_lock(struct xa_state *xas)
> +{
> +	if (IS_ENABLED(CONFIG_PREEMPT_RT) && preemptible()) {
> +		xas_lock_irq(xas);
> +		xas_unlock_irq(xas);
> +	}
> +}
> +
> +/*
> + * Tell lockdep up front that a lookup loop below may acquire the xarray
> + * lock on PREEMPT_RT.  Annotate only there and in a preemptible context:
> + * on !PREEMPT_RT the helper above is compiled out, and the xarray lock =
is
> + * taken with interrupts disabled there, so an unconditional might_lock()
> + * from a process context would trip the IRQ-state usage check.
> + */
> +static inline void filemap_lock_annotate_xa_lock(struct xa_state *xas)
> +{
> +	if (IS_ENABLED(CONFIG_PROVE_LOCKING) &&
> +	    IS_ENABLED(CONFIG_PREEMPT_RT) && preemptible())
> +		might_lock(&xas->xa->xa_lock);
> +}

[Severity: High]
Can preemptible() remain true here when a non-sleepable BPF program runs
while mapping->i_pages.xa_lock is already held, causing a self-deadlock on
PREEMPT_RT?

On PREEMPT_RT, xa_lock_irq() maps to __rt_spin_lock(), which calls
rcu_read_lock() and migrate_disable() without disabling preemption or
interrupts.  Non-sleepable BPF tracing programs also enter via
rcu_read_lock_dont_migrate(), so preemptible() stays true:

__remove_mapping()
  xa_lock_irq(&mapping->i_pages)
  folio_ref_freeze(folio, refcount)
  __filemap_remove_folio()
    trace_mm_filemap_delete_from_page_cache(folio)
      __bpf_trace_run()
        ... -> build_id_parse_nofault() -> freader_get_folio()
          filemap_get_entry()
            filemap_lock_annotate_xa_lock()  <-- lockdep recursion splat
            folio_try_get(folio) fails
            filemap_lock_xa_lock()
              xas_lock_irq(&xas)             <-- self-deadlock

If a BPF tracer using BPF_F_USER_BUILD_ID (or bpf_dynptr_from_file())
attaches to that tracepoint and looks up the frozen folio in the same
mapping, xas_lock_irq() tries to acquire the rt_mutex already owned by
current, and rtlock_slowlock_locked() ignores -EDEADLK and loops forever
in schedule_rtlock().  With CONFIG_PROVE_LOCKING, might_lock() triggers a
recursive-locking splat on any lookup.

In addition, rtlock_might_resched() forbids blocking when
current->non_block_count is non-zero or on the idle task, neither of which
preemptible() checks.  Strictly lockless callers such as
freader_get_folio() may need an explicit lockless lookup path rather than
relying on preemptible().

[ ... ]

> @@ -1943,8 +1984,10 @@ void *filemap_get_entry(struct address_space *mapp=
ing, pgoff_t index)
>  	if (!folio || xa_is_value(folio))
>  		goto out;
> =20
> -	if (!folio_try_get(folio))
> +	if (!folio_try_get(folio)) {
> +		filemap_lock_xa_lock(&xas);
>  		goto repeat;
> +	}
> =20
>  	if (unlikely(folio !=3D xas_reload(&xas))) {
>  		folio_put(folio);

[Severity: Low]
Should filemap_lock_xa_lock() check that folio =3D=3D xas_reload(xas) before
acquiring mapping->i_pages.xa_lock?

In filemap_remove_folio(), truncation and invalidation delete the folio
from i_pages and release xa_lock before folio_put_refs() drops the
refcount to zero.  Because rcu_read_lock() is preemptible on PREEMPT_RT, a
reader preempted before folio_try_get() can hit a zero-refcount folio
whose slot has already changed and needlessly contend on xa_lock.

Since xas is already valid at all four call sites (as the xas_reload()
check immediately below shows), checking folio =3D=3D xas_reload(xas) first
avoids unnecessary xa_lock contention when the entry is already gone while
still boosting the freezer if the frozen folio remains in the slot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215130927.1586=
-1-donghui@xiaomi.com?part=3D1

