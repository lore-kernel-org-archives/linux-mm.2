Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C02D1606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZ9huxtO
Received: by kanga.kvack.org (Postfix)
	id E00416B06D9; Fri, 11 Dec 2026 06:44:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DB0C26B06DB; Fri, 11 Dec 2026 06:44:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC7D96B06DC; Fri, 11 Dec 2026 06:44:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B12866B06D9
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:44:14 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3E03780A08
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:44:14 +0000 (UTC)
X-FDA: 85531518828.26.90274EB
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 90B32A000B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:44:12 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XZ9huxtO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796989452;
	b=5mru2O4tdf6otsyv+DJDO3oDovKW8AChonH1zIQ/w0MJ9c5zx7u4OcaUwizIXq2Na3dKZe
	wVwD9qcUkJcccT/Bv2GQwHzuNzEpDH2dIyb24jsf1rMN+mgbdGmv8lmhZISNkbZmbgfAoK
	sq3zj0UJVXdlBYDJR4j5mbrn54CW6cY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796989452;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=py8+T4RrDppjKOU24Ab4tYfLLKNfLr4jDqqyrPDrIZI=;
	b=PI01s1x4SkbaByOtX4gb5Py/6w6wuFlVNhJBRIcOA3EuRiS+UwDDmlYIj4DDlAz5cIaQfd
	Kd6zgw7Z0n90NZuo7w37HeL8uoD/CnjEg7lwGRrkgo0wAovI3k96m0zvoqzC9HkILWBD4p
	lASjmf5CY9UTOxHC3y9OETr9CZEjkYw=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XZ9huxtO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2D707626D8;
	Fri, 11 Dec 2026 11:44:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70B591F0092B;
	Fri, 11 Dec 2026 11:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989451;
	bh=py8+T4RrDppjKOU24Ab4tYfLLKNfLr4jDqqyrPDrIZI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XZ9huxtOVn2KheC6n19PwbQttoRj0PlQrEVA+u4EonWGhPBEcZHR16P05DKmU6CUA
	 uIf2Od462dlmkOlzkUtRo1PnqKKE8QxRAknOTRKo29nzjG/pfdBuCwtjNLJtBLxSuy
	 SQc+fgmhk524warlRmOKjukRMs75/XGpnkjjQ4qKpQ3MNOk+tULH34FaY22kZizdHe
	 epW/kGv36scnWuv2/ra0xTMbwPB65pB8hXII9ZrATMwxTq97inMctOY1VQ7i/lOBOJ
	 fqqcbVfGayyGPpt0tubiE3iT9u3GTub1+MoxogD+mKRMMCPRf1sIUSfchBBtuQifQb
	 hzo9BMTbEQIbg==
Message-ID: <sashiko-outbox-263293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3] mm/filemap: wait for the xarray lock instead of
 spinning on a frozen folio on PREEMPT_RT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hui Dong" <donghui@xiaomi.com>, "Matthew Wilcox" <willy@infradead.org>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, linux-rt-devel@lists.linux.dev
Cc: linux-mm@kvack.org, "Andrew Morton" <akpm@linux-foundation.org>, tianxiaobin@xiaomi.com, xiaoyaoli@xiaomi.com, ningzuobin@xiaomi.com, ningbo1@xiaomi.com, linux-kernel@vger.kernel.org
In-Reply-To: <20261210114352.2936-1-donghui@xiaomi.com>
References: <20261208101743.Wu0lGvK9@linutronix.de>
 <20261210114352.2936-1-donghui@xiaomi.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:44:11 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 6hmxjd4jkinrqrj19ya9oathsf84scrn
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 90B32A000B
X-HE-Tag: 1796989452-559741
X-HE-Meta: U2FsdGVkX1/9GKCXV7iqpqU69v2CfI8U4tShpSVcuevo4adzz3aczAPef75ZQo9/U2GTGGicr3JMCO58+lxVw7A6RMQJ+te65B174Gz/WhVsvbKFU7waM9Xfax7TQSil6Hp8zMxhxtbWJ1oY8PZy6vrfFa6+cO+v3M1j0ADKPX9+Wlm7zvyj2cAzkM8EEreWkwlOuEHL5u1pZfDyyvKYF52Pe8r1+iyxnKG1KIvpX4eTmj8pkgi0Ji0ZoO2vHFvfZTKi9tnBH8WktlaBVL6MEPLjbGmVLChhqfhmsmrucrfv3FrSmgY2Y1k5hjM25L8ClaJodP+NvPIlnvJ9PdkSvO8B+o1NgwgnJuAu7+paUuSJeVDfd58jxlGGLpMtZS63gCcAJhWdFZ0IO3qaIpU8w6chRvsf16ND1glDrJkEVOVds6Z4bGuZdqiOAMTmrgGyTtQDD9Yh+hz/ERTiabh1imyaIcJ4tciWzdDkvl6HvweNiP6/fNE2+NghWj/F298FRFf00q9rdIFF2C5h+YoJZigdR7KPtYfG8zDG3hpmuozWIIj+au6azXE611Rvg/HBSXu54deaobewgi4SRZf8zFh2r9n/tfAcRTQocQ/DeFe/+uz+d/6v63u0SP6iNd8K3l2NRxcEDylvKPfToncYR84FUlfczY+beKPA0cfo3Em7f4hwo/qh61P2SN+YzQWbtTwvahKfTNRno0sZI58hZCYPTi8BICyrAo6CSTmavzvdlPiUEAyN9jh7/UDBzWo9ZosmPjuHHGLlA65GNVrb6UpQCuh60uF2mBtLpXJZwVt/xmRcN9ciZo66D5Q4/jVv1BLrtXQUexHeDxnPRp4pjvam+QmDrWIOlP5kCllQBbp6nlRLWgUQnTw5Z6i4hDS5RkM5bRccUzATAW8R6DIWqZKClgWH+m7GUb4HBxKSEuXRwdZTU9OL+OHQQNvv935KIbRjfzHR239TyE6eLr+
 tjwHgY/e
 dXOc2lP+2Hyrqg7Y25YO9P01y5aLdFYnG1r2a5Zm43Ywc/kXuIfUiEPDZ3zN8XcD9o1Gd7rSYzkVmIWGBV7w7lXijaEyxd1whMtzAO9zsehJrdGumvY3Ch9XWr21txOqOpdZ37CTmm00wzULAHkptgoHxWOfANL+rxkiLsndThxEWye2wPehkhi4z3mLaiVHyr6jCHY84YXYD0ON8whHpWHGs3BZBXTSm3uBf1P1B5pij2H8qwUUVm4ZXYUiiO4ezed4P0C6yfhf0y4ucBrzmzqLy4mTAr3sNKKUmDM3n8cGRD7Wzx7DRhfDDyx0dcxZQWNFvUlYHfShfyAXcbggLPCyEzug9SkpFBsDmNd3YLG3XAqT4hasw3Ur04R3Qyz8qlB/0P0erEJ7JVltAgCMUyGQ2tZAjLqif6ZjlshoPtm7EUr+z4OPOqg7Jic19X3BGwMhiUVHEPqZItpmiXNsONHRNjYiV3pitCR7r4PfAA2eoDGDoNO7ru3AfbxRJCzuOoT6yjm6yYMbC8q8iHKh8AH3UuSIvYNdm7IBpIeFDnFBqktGb1pwh0X+SICa/dbOKp5gev0Q2cB3UgbBi2X2fTLPChnIj+kZDulAjGnFfS7Hu571t8cq5qzC7WlaROvzYCOP6umCfT5ILBxykxzMyVWoH86E8IjjUmJLX8Y8vtU8DZPcdEtTrh372u6he71Oup5+oZPr3z8aK5zJz4HEoxbcBr3Fd0QibfXF55ncE8y4enviPDBrh/Hqd5KsCJAgA3yu7tHfxHSTZNwr9sgmPaqFHSrDChD+DHwJAEvfJFiVDEsgwX4VMNuu24MBRHh/Q9GILSvjkdslE5Pf+Dg1oHW/wZQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mm: filemap_get_entry() can sleep or deadlock in atomic BPF
  callers
- [Medium] mm: filemap might_lock() triggers lockdep IRQ-state splat on
  non-RT
- [Low] mm: find_get_entry() calls might_lock() per entry inside
  rcu_read_lock()
--

commit 4cf36aaf2425509c76dba7a425cf41fb6c097e46
Author: Hui Dong <donghui@xiaomi.com>

mm/filemap: wait for the xarray lock instead of spinning on a frozen folio =
on PREEMPT_RT

This commit adds a helper that acquires and releases the mapping's xarray
lock on PREEMPT_RT when folio_try_get() fails in page cache lookup loops,
and annotates the four lookup paths with might_lock(&xas.xa->xa_lock).

> diff --git a/mm/filemap.c b/mm/filemap.c
> index 5895c9a7bd4ca..9d15f8dec257f 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -1913,6 +1913,28 @@ EXPORT_SYMBOL(page_cache_prev_miss);

[ ... ]

> +static inline void filemap_lock_xa_lock(struct xa_state *xas)
> +{
> +	if (IS_ENABLED(CONFIG_PREEMPT_RT)) {
> +		xas_lock_irq(xas);
> +		xas_unlock_irq(xas);
> +	}
> +}

[Severity: High]
Can filemap_get_entry() sleep in atomic context or self-deadlock when called
from in-tree non-sleepable BPF paths?

In-tree BPF programs can reach filemap_get_entry() from NMI, hardirq,
preempt-disabled, raw_spinlock, or xa_lock-held contexts through
freader_get_folio() -> filemap_get_folio() (used by non-sleepable
bpf_dynptr_from_file() readers and BPF stackmap build_id_parse_nofault()).
On PREEMPT_RT, hitting a frozen folio from a preempt-disabled or
raw_spinlock context will try to sleep on the rt_mutex-backed
xas_lock_irq(), and a probe firing while mapping->i_pages.xa_lock is
already held will self-deadlock:

__remove_mapping()
  xa_lock_irq(&mapping->i_pages)
  folio_ref_freeze(folio, ...)
  __filemap_remove_folio()
    trace_mm_filemap_delete_from_page_cache(folio)
      <BPF tracepoint>
        bpf_file_fetch_bytes() -> ... -> filemap_get_entry()
          folio_try_get(folio)          /* fails: folio is frozen */
          filemap_lock_xa_lock(&xas)
            xas_lock_irq(&xas)          <-- self-deadlock

Even without hitting a frozen folio, the unconditional
might_lock(&xas.xa->xa_lock) in filemap_get_entry() triggers lockdep NMI,
invalid wait context, and recursive-locking splats on both RT and non-RT
kernels with CONFIG_PROVE_LOCKING.

[ ... ]

> @@ -1930,6 +1952,7 @@ void *filemap_get_entry(struct address_space *mappi=
ng, pgoff_t index)
>  	XA_STATE(xas, &mapping->i_pages, index);
>  	struct folio *folio;
> =20
> +	might_lock(&xas.xa->xa_lock);
>  	rcu_read_lock();

[Severity: Medium]
Will calling might_lock(&xas.xa->xa_lock) with interrupts enabled trigger a
lockdep inconsistent lock state splat on non-PREEMPT_RT kernels?

On non-PREEMPT_RT kernels with CONFIG_PROVE_LOCKING, mapping->i_pages.xa_lo=
ck
is acquired from hardirq/softirq bio completion in __folio_end_writeback().
Because might_lock() calls lock_acquire() with sync =3D 0 while local hardi=
rqs
and softirqs are enabled, mark_usage() marks the lock class as used with
interrupts enabled, which conflicts with its IRQ-context use and disables
lockdep (or panics with panic_on_warn=3D1) as soon as both a page cache loo=
kup
and a writeback completion occur.  The same applies to the other three
might_lock() sites in find_get_entry(), filemap_get_folios_contig(), and
filemap_get_read_batch().

Using lock_map_sync() (which sets sync =3D 1 so mark_usage() skips the
IRQ-enabled state check while still validating lock ordering) or gating the
annotation appropriately would avoid this.

[ ... ]

> @@ -2109,6 +2134,7 @@ static inline struct folio *find_get_entry(struct x=
a_state *xas, pgoff_t max,
>  {
>  	struct folio *folio;
> =20
> +	might_lock(&xas->xa->xa_lock);
>  retry:

[Severity: Low]
Should this lockdep annotation be hoisted out of find_get_entry() to its
callers ahead of rcu_read_lock()?

All five callers (find_get_entries(), find_lock_entries(),
filemap_get_folios_tag(), filemap_get_folios_dirty(), and
mapping_seek_hole_data()) call find_get_entry() in a loop inside
rcu_read_lock().  Unlike the other three lookup helpers, placing the
annotation here runs a full lock_acquire()/lock_release() check on every
entry visited during gang lookups and file scans when CONFIG_PROVE_LOCKING
is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210114352.2936=
-1-donghui@xiaomi.com?part=3D1

