Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27F6E606A339
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 19:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1zOxYux
Received: by kanga.kvack.org (Postfix)
	id D0AE96B00EF; Tue,  8 Dec 2026 14:59:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C9C3E6B05B0; Tue,  8 Dec 2026 14:59:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B83936B05B1; Tue,  8 Dec 2026 14:59:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3067A6B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:59:26 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B869FA75B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:59:25 +0000 (UTC)
X-FDA: 85521880290.08.2C6CCF0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 1B6A040010
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:59:23 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H1zOxYux;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796759964;
	b=wukH4JEsO25Vr+0JeJ5C7U2Kac3c2A+S/GbgsObtSlMBaKZwaKJlO9FIVWQaNpVrWZY2Hq
	hs9uexDhyqaNFSqCGt/2+Pw6+snL6XTuwlPv9bgwDsDT6u6ufeiJmaSjngKT4phnVk0thU
	xLFOoGGIYVtd1WlJnJU22ZWBZjRpRjs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796759964;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1N6kP9Auo//7fF9j2dMg0xVjjFTeAEz8IqmORsTQoJM=;
	b=mmFHUNCSqUVUCFskYFEbgvDNdB1rXs3m+CL1kkHBVlp+UdDp+vO9wdsbvJTr+XluoRbBP3
	KsHKr7xxjxi1U2Hv6qsi6wrexl2pyznlhzD3Pn7BLjsCueSXjIC3HAUAGW5nLsBJB3lk0b
	/Z+DT5jwR3oc7LoFQJN8o2q8m3fTj70=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H1zOxYux;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8352B60DF2;
	Tue,  8 Dec 2026 19:59:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2D751F0092B;
	Tue,  8 Dec 2026 19:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759963;
	bh=1N6kP9Auo//7fF9j2dMg0xVjjFTeAEz8IqmORsTQoJM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H1zOxYux8DgW7Q+PmE6/vnmmSXeyTdZINcblgt68Lx5vzri91nTytQSpLsGRJl4qj
	 EHoz6nECj1KfzNELBvPBJd52IQtLnvdub9Qlgq7dPCacATu1u9c2OIsIiIEYySjxSi
	 +99TE9A8owFkGM1ctnlZ9LnyLuhXu1IMeb2u3oghZASFXZFSyMvx8QMK85J2xzKhEa
	 tGvM4OQxjl6bpJz8Gcs3jvrMD82SHblFJjZO7lzqP+Bsj7n4WvyBO0NAYswvzOjeka
	 xEC5rY+FtNXWTWzrRVd93gWRwTdSXhMbgbdaBTxnw0bLvV7HWMlah/Lp1WYlSGDk4u
	 f6MCEG7vhSOvA==
Message-ID: <sashiko-outbox-257370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] mm/filemap: clear PG_dropbehind only on clean
 folios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Usama Arif" <usama.arif@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, willy@infradead.org, jack@suse.cz, david@kernel.org, axboe@kernel.dk, "Christoph
 Hellwig" <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com, ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261207195856.2262491-2-usama.arif@linux.dev>
References: <20261207195856.2262491-1-usama.arif@linux.dev>
 <20261207195856.2262491-2-usama.arif@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 19:59:21 +0000
X-Stat-Signature: m5qmmkm1gpw3tayzn4ca4my7igktyhfq
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 1B6A040010
X-Rspamd-Server: rspam07
X-HE-Tag: 1796759963-409203
X-HE-Meta: U2FsdGVkX1/SkzjB1nCKRwNvriUEAo2WzUxve4a49cSn5S4E2kpZbs5J04ypLWE+6bwgkxveFua8Fq154IDfIipJp/NJJWaVDMO6rkFS1dx3uXskBLPyt+z603lPd2wlLqcZZlcR2YPmHlpX7Nbkqf90BSLuODjW9iQMrdY/m3YYC+OXGP+b4DmHdQRAi0euu02SeaQzgRX7g8wnMVc/+tyYe5FE1F+rdfrUt0s6fz7otrYb9auE9CzA0v4h4Wvb1LlEHZ/DcEtuJK5yzHZEG3TibOGd+rxRRZ8aYlzNfcvsXIPnONUzTC9ScrSAdpqeP81FakcMcISkYygwam+/HK4gGCgYBayxn4Rllvptv4yeBqfOfG4ng0lH8GN7xdzGM7QGlbowMAK7YHz0i9vjOldfXd/bk+o+3CU8CeC/X3V4yEBokg1QkbHQxArFDQ3S52qVABXEI0lqSYXxgxaBDjPTMmjqoUhTv0srOkAzjWVoqafU8bs8Ms5qohAUAvp8kIJCyyHWLKgjD0oXYfTu+GJ4e2SyT0ANoOWHyzq4tmHFU/vX3bSxqfB9S9M+gJAAuaxeUupenwdOntwMoIIuO4Da+gO122DrVg4jezhdCQCaN8xfL8anaPodxhp+5g/JLYWtKszt/pVW3Xg6k3VkCI5nOGuEY9/j6WoDY+jFWV5kfEkcYWLUv5Qn0gvADv8J4mviNWrCwaqmCX8F0Azw7qfApl+eWspNRdcxwjIXQ8zAyhot1RbUTWcCThnVxIoJnML0eJiO+imFoutQHXXTxg3GOCJukWoWVmtmVC8V+CCEIIP+9Tw5KuS7MKdXc8/P8T2G8UyuyDM6vHPsBaUFaejvDNrTeDkRvJLa/5HDV/87vvGImZCWyqbbrjifk2w0AKGCHGmP1XoOMEZ6Yl4lDBzN0dhAaVqUMS3NLrE0eO8oLHB/vccjvOOW40LyUuSmL3E8doSFMdDVgT9kJGl
 l/OW0vx8
 VjC+qT+JbcgmIAwmG6ecX9ktVAV7WTWoYRdHgqX3WHcdNMLaIfmuRbiDiw09aQ3SqlQR0M63CwAPEv8EHzsALRyXjFHBXdwkOTkNajtKXeB4VhZKcrcHzO6CO6vGJUTWQbCjhuhU+0vxSX6gn1WqRT+23fJw/5I1yNheLdQjc8vULGDiaNSiNwD8/8G+g2TWV4x7Oo8p+T19+FbeMjK8w27mHc7UPX7Ja6tV/0wn2s7KJ4Z533am9Um5R+yD8FQ+wFNy6JIew3WFgAY85wehzOg5QT7Nuppptk8X/4nf777QGa+Nn3K00E3cXYeP8kUZ9vYJyTKnCBQac9q8MUlIZgqxgG/1W9fEBaWiBct9beUFdmKqLNYxaI1ySA9lxU4Q+N5LzBAEQYb/AEouDAtvybnnTLb8iT7dBqiqqwZUmJNcBB5jZxDfYLdGxHur2OxYN2uSEooSnSu8/N40AR2Mz4UA/wOxabIzt8+QK1k88JehNsBMp+IKwtchxquWxjDj2mFvgTPWFgddkxBIwqBW48+dcATUKBN8L8PRefKnmGmusbUTJWr1BdGOuzNUZsrHkxWDzX8BYio6YYWjRDOsFdhY4ADHnGblYKPgI462gWqVK67f2F5vBXi9Bf0AxSOgWaR6bJEfGLZ4CFQS3v2cRG6yFRN1OiCzBII0akx4/NL8k34P9YQjDItiG4UeT2o1D/L6l361kFSVY5DJgq8mQ+YEnJR/cWUgT5G3PGxiAb8VRNbY/t5wyx2cUwRxn+qtjNhsp2rw0HeSr1p0zlW/4eQX44ji9blXwjh9SwnZuA6WBAfB/Q8io3VYBqaHj3Cg6IZ/cT1idXPh6dX/EPhzUkWcDRzjFHliQcHFLhHrxDCHoPQI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: filemap_lookup_clear_dropbehind() locks in NMI and atomic
  contexts
- [Medium] mm: filemap_clear_dropbehind() still allows
  WB_DONTCACHE_DIRTY underflow
- [Medium] mm: redundant i_pages lock cycle in filemap_end_dropbehind()
--

commit f269092a5e23487d875e819594d1fe5523a792ce
Author: Usama Arif <usama.arif@linux.dev>

mm/filemap: clear PG_dropbehind only on clean folios

This commit changes PG_dropbehind clearing on filemap lookups and dropbehind
completion to only clear the flag on clean, locked folios under the
mapping->i_pages lock, and removes the direct WB_DONTCACHE_DIRTY decrement
from __filemap_get_folio_mpol().

> diff --git a/mm/filemap.c b/mm/filemap.c
> index b529d7511cbd1..2e8ad06bb271f 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -1635,6 +1635,42 @@ int folio_wait_private_2_killable(struct folio *fo=
lio)
>  }
>  EXPORT_SYMBOL(folio_wait_private_2_killable);
> =20
> +/*
> + * PG_dropbehind may only change on a locked folio that is clean under t=
he
> + * i_pages lock. Dirtiers set PG_dirty before taking that lock to count =
the
> + * folio in WB_DONTCACHE_DIRTY, so a dirty folio may not be counted yet.
> + */
> +static bool filemap_clear_dropbehind(struct address_space *mapping,
> +				     struct folio *folio)
> +{
> +	unsigned long flags;
> +	bool cleared =3D false;
> +
> +	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
> +
> +	xa_lock_irqsave(&mapping->i_pages, flags);
> +	if (!folio_test_dirty(folio))
> +		cleared =3D folio_test_clear_dropbehind(folio);
> +	xa_unlock_irqrestore(&mapping->i_pages, flags);
> +	return cleared;
> +}

[Severity: Medium]
Can WB_DONTCACHE_DIRTY still drift negative here?

folio_clear_dirty_for_io() (and __folio_cancel_dirty()) clears PG_dirty and
decrements WB_DONTCACHE_DIRTY via unlocked_inode_to_wb_begin() without taki=
ng
mapping->i_pages lock in the common !I_WB_SWITCH case.  On ext4 with
data=3Djournal, a lockless dirtier such as __jbd2_journal_temp_unlink_buffe=
r()
-> mark_buffer_dirty() can set PG_dirty on a folio with PG_dropbehind and
PAGECACHE_TAG_DIRTY set, then pause before taking mapping->i_pages lock:

CPU0                     CPU1                      CPU2
mark_buffer_dirty()
  folio_test_set_dirty()
                         folio_clear_dirty_for_io()
                           folio_test_clear_dirty()
                           WB_DONTCACHE_DIRTY -=3D nr
                                                   filemap_clear_dropbehind=
()
                                                     xa_lock(&i_pages)
                                                     !folio_test_dirty()
                                                     clear PG_dropbehind
                                                     xa_unlock(&i_pages)
  __folio_mark_dirty()
    xa_lock(&i_pages)
    folio_account_dirtied()
      !PG_dropbehind  <-- skips +=3D nr

NR_FILE_DIRTY and WB_RECLAIMABLE rebalance to 0, while WB_DONTCACHE_DIRTY is
left permanently underflowed by -folio_nr_pages(folio).  Because
wb_check_start_dontcache() reads it via percpu_counter_sum_positive(), the
negative deficit clamps to 0 and suppresses expedited RWF_DONTCACHE writeba=
ck
until enough new dirty pages accumulate to cover it.

> +/* A lookup without FGP_DONTCACHE keeps a clean folio cached */
> +static void filemap_lookup_clear_dropbehind(struct address_space *mappin=
g,
> +					    struct folio *folio, fgf_t fgp_flags)
> +{
> +	bool locked =3D fgp_flags & FGP_LOCK;
> +
> +	if ((fgp_flags & FGP_DONTCACHE) || !folio_test_dropbehind(folio) ||
> +	    folio_test_dirty(folio))
> +		return;
> +	if (!locked && !folio_trylock(folio))
> +		return;
> +	filemap_clear_dropbehind(mapping, folio);
> +	if (!locked)
> +		folio_unlock(folio);
> +}

[Severity: High]
Is it safe to acquire folio_trylock(), mapping->i_pages lock, and call
folio_unlock() on unlocked lookups?

filemap_get_folio() (which passes fgp_flags =3D=3D 0) is called from perf N=
MI,
hardirq, and IRQ-disabled BPF contexts via stack_map_get_build_id_offset() =
->
build_id_parse_nofault() -> freader_get_folio() -> filemap_get_folio().
Before this patch, an unlocked lookup on a clean PG_dropbehind folio did on=
ly
a lockless RCU lookup and an atomic bit clear.

In NMI context, taking mapping->i_pages.xa_lock or the folio_wait_table
bucket lock in folio_unlock() -> folio_wake_bit() self-deadlocks if the NMI
interrupted a holder of either lock.  In IRQ-disabled tracing contexts
holding rq_lock, a wakeup from folio_unlock() self-deadlocks on rq_lock, and
on CONFIG_PREEMPT_RT both spinlocks can sleep in atomic context.

> @@ -1643,9 +1679,11 @@ static void filemap_end_dropbehind(struct folio *f=
olio)
> =20
>  	if (folio_test_writeback(folio) || folio_test_dirty(folio))
>  		return;
> -	if (!folio_test_clear_dropbehind(folio))
> +	if (!mapping) {
> +		folio_clear_dropbehind(folio);
>  		return;
> -	if (mapping && !folio_mapped(folio))
> +	}
> +	if (filemap_clear_dropbehind(mapping, folio) && !folio_mapped(folio))
>  		folio_unmap_invalidate(mapping, folio, 0);
>  }

[Severity: Medium]
Does calling filemap_clear_dropbehind() before folio_unmap_invalidate()
introduce an avoidable second mapping->i_pages lock cycle?

On the hot RWF_DONTCACHE read and writeback completion paths,
filemap_clear_dropbehind() acquires and releases mapping->i_pages lock with
IRQ save/restore immediately before folio_unmap_invalidate() takes the same
lock and rechecks folio_test_dirty(folio), doubling i_pages lock acquisitio=
ns
during dropbehind invalidation.  filemap_end_dropbehind() also does not che=
ck
folio_test_dropbehind(folio) under folio_lock, so it still takes i_pages lo=
ck
even when a concurrent lookup already cleared the flag.

Because folio_unmap_invalidate() already verifies !folio_test_dirty(folio)
and detaches folio->mapping under mapping->i_pages lock, this path could
check folio_test_dropbehind(folio) first, invalidate unmapped folios
directly, and clear PG_dropbehind without a second i_pages lock cycle when
invalidation succeeds, falling back to filemap_clear_dropbehind() only if t=
he
folio is mapped or invalidation fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207195856.2262=
491-1-usama.arif@linux.dev?part=3D1

