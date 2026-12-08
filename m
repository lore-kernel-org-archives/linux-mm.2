Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8ACEA606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 10:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Rgy+YefQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=RjlhDvDn
Received: by kanga.kvack.org (Postfix)
	id B23AA6B05B7; Tue,  8 Dec 2026 05:17:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFB026B05B8; Tue,  8 Dec 2026 05:17:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A12316B05B9; Tue,  8 Dec 2026 05:17:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6FB3E6B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:17:54 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 05D05A8961
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:17:54 +0000 (UTC)
X-FDA: 85520414868.01.3113B03
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	by imf16.hostedemail.com (Postfix) with ESMTP id 3009E180013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:17:52 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=Rgy+YefQ;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=RjlhDvDn;
	dmarc=pass (policy=none) header.from=linutronix.de;
	spf=pass (imf16.hostedemail.com: domain of bigeasy@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=bigeasy@linutronix.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796725072;
	b=0YTZ9JO82r5TCBCT4heqHAVn5amgOf//4flUOWnWvj/xxi3lqEl/LeXFpGF6nsQtjHSOVs
	eueXE0dCKVq/+jXX48bs+b6buLgzGSA0ZZOGJatj7LgfxNPt2qW3eLeQ8CFgqZTHmWa+Cv
	7vj76J5soh1sqfbrshPWoi+CEYIkVgk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796725072;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UNVZcCB4NnQnCa03LtcKog5MeP88fWpknLldhVFA/Ik=;
	b=2HK5Ixn07wGKAFa98WEosiAAwII3rlnNXBnPXKupSwGcEyFXgRliB04uJj3s/roBgnjas0
	YoTjloRKWG+gIODyOmTvfuqOExdRBEBJA9y0lthRvvxlPjMRa3i+9M8gJBoKCNffvbXshR
	2frQUbm0djHXv8eU66Tq4W/3lTDHZH8=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=Rgy+YefQ;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=RjlhDvDn;
	dmarc=pass (policy=none) header.from=linutronix.de;
	spf=pass (imf16.hostedemail.com: domain of bigeasy@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=bigeasy@linutronix.de
Date: Tue, 8 Dec 2026 11:17:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796725065;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UNVZcCB4NnQnCa03LtcKog5MeP88fWpknLldhVFA/Ik=;
	b=Rgy+YefQwpfDsdjnYaqXNuyF0Bv2pCVnQLcfmUqhu7AzV0lyoL2DiH4V37pC//bUvF9AiD
	Y4HdcQNLWbOyFymmWNaVoIiE7Eicim5zf20Xop2WJiLfX9omTQ2CA0iN1HLINVZorDXqIv
	JwiROOiUd3G00jU4OH60hvWBG1abh6JLyUt3tfi2fPzE3EC0CBFo6Kkjxq+kg8m0t+9+c1
	IuMegR5Id8UVB/eOKv507TmQeLvC+LD7H+LWPmtJq7ZQdaAlN/hwOt3Yz9qLl0hjfsmYWy
	rxiJCV58E1wrjGzljw3zDOezwvlfdQ/o1mh/NyhI+HOxQUhfj9gMYOGfFoeDYg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796725065;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UNVZcCB4NnQnCa03LtcKog5MeP88fWpknLldhVFA/Ik=;
	b=RjlhDvDnMrVkemw6b3Ks7SiiF7V7+8tw4BV9T4bydGYEmZ08UpyuXS2WGvyrdO3VnjL6YI
	3YxEB2zBzDIjR9CA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: =?utf-8?B?6JGj6L6J?= <donghui@xiaomi.com>
Cc: Matthew Wilcox <willy@infradead.org>,
	"linux-rt-devel@lists.linux.dev" <linux-rt-devel@lists.linux.dev>,
	"linux-fsdevel@vger.kernel.org" <linux-fsdevel@vger.kernel.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	=?utf-8?B?55Sw5a2d5paM?= <tianxiaobin@xiaomi.com>,
	=?utf-8?B?5p2O6bmP56iL?= <xiaoyaoli@xiaomi.com>,
	=?utf-8?B?5a6B5bem5paM?= <ningzuobin@xiaomi.com>,
	=?utf-8?B?5a6B5Y2a?= <ningbo1@xiaomi.com>
Subject: Re: [RFC] PREEMPT_RT: livelock between lockless page cache lookup
 and the folio freeze->removal window
Message-ID: <20261208101743.Wu0lGvK9@linutronix.de>
References: <5e2579d3df16445ca38456ee5093cd12@xiaomi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <5e2579d3df16445ca38456ee5093cd12@xiaomi.com>
X-Stat-Signature: tecbkh4mwtiygw57x7rz3sst46hrs5dn
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 3009E180013
X-Rspamd-Server: rspam07
X-HE-Tag: 1796725072-401132
X-HE-Meta: U2FsdGVkX1/q3r75PzjXxRwd08b4a1Oh8oEgIchnncx8+a6JQ8PvaEqgKIriejyeHtd2BCn04eeOYZRPh+AWseDi1qcDwGfh3/HcubeYfxAesgvkeXeh11QEZGFhMnIROWIB/aiiI7KkN/jn2Fu8VXS9qQSfQOdKQyF2G3csLKZGh1FlD5ZRHSuvKhBbF+YX/dumbYFm5BBhU0nhj/S5cTHxcUrq2YdWW1CLNyy1F6vIYK+w19qA/ECb6Cf3470Og27dp17s0Ry8WQG7URtUU+7kv4yu1TSjLzLdJu6aqQFEqr01Sd+cHnnfZwj/BpFMkuwIfXTaV7/6jmNVK1kK14FtJKbONtcp0pYNjU3GBsKkwNfvv2Zx4JrEkUC1miUVapA+5gXsWDYy+sVkJQSh7pZhzkRg1PZNKE+g9VEFlcxiy+aqfy7gV1tExkPPk+slYlYGp41Hl6jFt7tZn4PASNvwnnqzYQsiaSZuiRsubhROjTPM/HpWMpll1ozCMJXWdPUlryZjz2Ywboq6yV91i6EaWyGx7GFMc4Prg0GTAlKRONJpp/IQcxlWgROxWWC7E6CV8OEILFChZekpU/4L8RH8B/p9Wsh1DF1DURBjCvqif9EN48KM2loNR6+iex7Y/BmBKDZUEJP8gieEYc/AGGoaHoomznj4c9I4SMDTvM4+YrEcGRThzG+L+lRvqjmeBVqBi6759rU4uWP0YkV+Xvzgf40c4AwpRakMzGAv+Coi+UD6eBlmjHOytAoq7IP7dZBiFi281m6/vjGDlJNx1cZ4pEdhmVTaxswy9rhVkAbgfp0hXaQW7c/4IlC10L/5cvSjXoYZl+t1lHVJGneHzRbIvnQrv39QSqGx8Pxfk9V1aK6UTwmFh1hcOrs7EdP944YcUufpPtWMVowDFrYPUpMSyCm/KEho12v/HxUlXOPv1eSJ5BLpFmsloJIWFH25IuTZwjkNPpC9bZmbpf8
 DPQibY06
 3vzwOosAFX9NAibEsoEUKwvPF8T2WYjh8ClU2nyQ8fIGZj1h9rNSRGldxvFwCJhYXnBT0iWmntcePcq43PYD3AEjywVk8tiBSwteQZAzKH5caYPkt8oHCmbrEcqQDlRprkW884CnTMMWCJiJ2D4S0RYMq4bat7VaYk6xB/L95jX6hCJWxC6i1q+XQmc+xBZ2ojZW19rxjr6hkdlqCmNznrmQO51ehOG7yTOvZMJjcEFfK3pUNXdriCbJURgUxdHe7jcQ1/afsC637Xp97MxEE2UNBiI9Mz8iUeGNwi8fpc76yjex4HIgfk32wGZNqK0Y8tmt4TMFvjQGo4W4nc2mrtYUgBIY8xfgKjdwy6teMXNUHGJJ3ZcTcaAu20f16PeLoNirJnQN/Y2cvdEM4YG4O8Ko2WmhIhJnFPWb3uWcCcdXyCcysDNGbzMC3NbR2pylDovNaPXZgQZ07fKBrU6KlGUV9NsRiFypbdT/xU5mRSAMieDjcmhqxqU8371XogMmYkqbvh83jUVurzXySxv9OrXkuzw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-07 12:00:29 [+0000], =E8=91=A3=E8=BE=89 wrote:
> Hello,
Hi,

that patch has broken formatting. It can't be applied or tested as-is.
So the bots can't test it.

> From: Hui Dong <donghui@xiaomi.com>
> Subject: [RFC PATCH v2] mm/filemap: wait for the xarray lock instead of
>  spinning on a frozen folio on PREEMPT_RT
>=20
=E2=80=A6
> Reclaim and migration freeze a folio's refcount while it is still in
> i_pages, under the xarray lock, until it is deleted or replaced.  Without
> PREEMPT_RT that window runs with interrupts disabled, so the lockless
> lookups that fail folio_try_get() on the frozen folio retry only a few
> times.

I *think* I asked about this and the answer back then was that it can't
happen and those are not retried endlessly. However I can't find it
anymore and I wanted to documented this behaviour.
So I am not sure if this changed or there was a misunderstanding.

=E2=80=A6
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -1820,6 +1820,51 @@ EXPORT_SYMBOL(page_cache_prev_miss);
>   * folio_put().
>   */
>=20
> +/*
> + * PREEMPT_RT: whoever freezes a page cache folio (step A above) holds t=
he
> + * xarray lock until the folio is deleted or replaced and unfrozen.  Wit=
hout
> + * PREEMPT_RT that lock disables interrupts, so the lookup loops below t=
hat
> + * retry on a frozen folio end quickly.  With PREEMPT_RT the holder can =
be
> + * preempted by the very task that then retries here, and a retry loop t=
hat
> + * never sleeps is invisible to priority inheritance: the holder may nev=
er
> + * run again.
> + *
> + * So on PREEMPT_RT, when folio_try_get() fails, sync with the xarray lo=
ck
> + * before retrying: the reader sleeps, priority inheritance boosts the
> + * holder, and once the lock is acquired the retry sees the final state =
of
> + * the slot.  The sync is rare, so the loops tell lockdep about it up fr=
ont
> + * with filemap_might_sync_xa_lock().
> + */
> +static inline void filemap_might_sync_xa_lock(struct xa_state *xas)
> +{
> +if (IS_ENABLED(CONFIG_PROVE_LOCKING) && IS_ENABLED(CONFIG_PREEMPT_RT) &&
> +    preemptible())
> +might_lock(&xas->xa->xa_lock);

Please do this unconditionally. might_lock() is lockdep and this helps to
detect a deadlock on non-PREEMPT_RT builds. The code flow does not
change here.
I would also rename it from _sync_ to _lock_.

> +}
> +
> +/*
> + * Called with the RCU read lock held and without a reference on the ent=
ry
> + * @xas points to; returns the same way.  The RCU read lock is dropped w=
hile
> + * waiting, so @xas is reset: the node it caches may be freed meanwhile.=
  The
> + * caller's own state stays valid: RCU only protects the walk, and folios
> + * collected so far hold their own references.
> + */
> +static noinline void __filemap_sync_xa_lock(struct xa_state *xas)
> +{
> +xas_reset(xas);
> +rcu_read_unlock();
> +xas_lock_irq(xas);
> +xas_unlock_irq(xas);
> +rcu_read_lock();

Please reduce this to lock+unlock and limit it to
IS_ENABLED(CONFIG_PREEMPT_RT) only.
There is no need for the reset and also to clocse the RCU section. You
want the boost and this happens from tickling the lock.

> +}
> +
> +/* See above.  Callers that cannot sleep keep retrying, as they did befo=
re. */
> +static inline void filemap_sync_xa_lock(struct xa_state *xas)
> +{
> +if (IS_ENABLED(CONFIG_PREEMPT_RT) && preemptible())
> +__filemap_sync_xa_lock(xas);

This should get away if the above is followed.
We have a similar pattern in seqcount for instance. We check there for
preemptible() but only because the code is also for mutex_t and there
the same synchronisation is required as with PREEMPT_RT for spinlock_t.
This here however is limited to spinlock_t and therefore to missing sync
on PREEMPT_RT only. And here it can't be invoked at all in
!preemptible() context.

> +}
> +
>  /*
>   * filemap_get_entry - Get a page cache entry.
>   * @mapping: the address_space to search
> @@ -1838,6 +1883,7 @@ void *filemap_get_entry(struct address_space *mappi=
ng, pgoff_t index)
>  struct folio *folio;
>=20
>  rcu_read_lock();
> +filemap_might_sync_xa_lock(&xas);

I would put this before RCU statement.

>  repeat:
>  xas_reset(&xas);
>  folio =3D xas_load(&xas);
=E2=80=A6

Sebastian

