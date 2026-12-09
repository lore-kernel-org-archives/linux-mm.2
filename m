Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B161F606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bM01MSgP
Received: by kanga.kvack.org (Postfix)
	id C39A16B05B7; Wed,  9 Dec 2026 04:13:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C10D16B05B8; Wed,  9 Dec 2026 04:13:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B27BB6B05B9; Wed,  9 Dec 2026 04:13:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3D4186B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:13:53 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 1F51E12032D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:13:52 +0000 (UTC)
X-FDA: 85523882304.05.C06A5C5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 70E051C0007
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:13:50 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bM01MSgP;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796807630;
	b=IWpZ6lpi8roEyPO0OSQsjgL/2Cd1SaGyu9w8HqmwrlRF8Hubh7SZgOWzznvJ84Q58zt6t6
	yT6C3minLajzepr33xUtYmgfIhQkQy9YLCk8vL7xB/tA+KzylqEfmR6u1Y6wDYmwOgt26/
	K0Lx+e1garM/lfvJt2a6X92dQVTSI8c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796807630;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0/FmEY8OkKXxY+IFjcn82WdcjkP7rQmD+8227X0rI1A=;
	b=sdci/t2ihHvaP62aB3gpLyFwMaj22phTE+MUVqSyJ1RcismhSYo1YxKn/WSlMKrMI5/rjK
	jxhtFh547hjcN+Zt9Z+HuQne4DVk2mIzW8mS3XwAYODdM93NhiwZc9z0PJNoYKortFDY+D
	cHVmGMsKMwIWbsW6qvS6MewXI+ie36w=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bM01MSgP;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C3CD760E19;
	Wed,  9 Dec 2026 09:13:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB06A1F0092B;
	Wed,  9 Dec 2026 09:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807629;
	bh=0/FmEY8OkKXxY+IFjcn82WdcjkP7rQmD+8227X0rI1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bM01MSgP/4XPyaORwK1/B+Q0hGzc6vNpd2dm2siiHdhVzJQWWNjJakyxp1/PXBgzY
	 2no4z0Tnchs8dDs2HZKs5CoTYLd0gDLv1erUFhrY21h6QzUY+SosXpPwq2hVj3KdNF
	 8z1B9J1BNY/oICnyug8n9bvA0Bh6SEjDGrpWC/6crQAgyu+uSZOZ7X1mTmpK8cQEsx
	 6pEb8DQ4YcGZ8s0yFFJsL5wuAq0rBQDpk5qNJunQknEOBYwnc6pQU27zZmD6fI6J+Z
	 O75OuA5fXqy60+ltGEGPje+c0lVMa3LThoi10mmNd76Jy/KWmUMlosfDWHnt8B1IYU
	 A9bHRujM7yZxg==
Message-ID: <sashiko-outbox-258359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC] mm/truncate: handle large folios in
 pagecache_isize_extended()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Namjae
 Jeon" <linkinjeon@kernel.org>, "Sungjong Seo" <sj1557.seo@samsung.com>, "Yuezhang
 Mo" <yuezhang.mo@sony.com>, "David Howells" <dhowells@redhat.com>, "Paulo
 Alcantara" <pc@manguebit.org>, =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNs?=
 =?utf-8?b?ZSk=?= <willy@infradead.org>, "Jan Kara" <jack@suse.cz>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Darrick J. Wong" <djwong@kernel.org>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Dev
 Jain" <dev.jain@arm.com>
Cc: exfat@lists.linux.dev, linux-mm@kvack.org, "Chris Mason" <mason@kernel.org>
In-Reply-To: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
References: <20261208-isize_extended-v1-1-53c546980e16@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:13:48 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 70E051C0007
X-Rspam-User:
X-Stat-Signature: 379zb9xbewnpebcjr6gpsnam3mbf4xkh
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796807630-40768
X-HE-Meta: U2FsdGVkX1+HFHKM+1cmKLRityjUvolJ2LkuoEZeSqsUNdcvXnRSF49EciYi82Nb4UK+wnQv8dyT3d8w1uCeXQiihI6ETKhb2rOgr2J2PARo+D8bgmySGKTZxvDx0ndqrbgoxZgw0WIRzDZGn7dkc21L9AeMZNgUZg3fkKA6iphwN7jlGcYNx/+hYDdcBuruEP9FHd1DG4592fZab5Ls7KtHWHc+eMB14045eXVzBqFqaL6GYCPkUGL46QgsfGfBeJHtwHln/98PTNkTxGQ6d6qeiqwjJUV8eO0YayUn7TI4msZc6EPQonx+AYex8y8XPIXZLtT/ZoJJhmJgKPoI/lH2lENRAP0PTudku2keMS8gLqsSfGPVYX+W8c3hO2LMTDZPdvtLFv1VsrvjFHoNVAOcoeenv3yJNGgSQwg7P7NBcP2/DxilfNIjrvrbqw1EHQDTuO3LmLH6q/NB34lu9hp4EpxkFRmJuN3lT1dllj5V3XKklp6z8JCbEXGj1kNNhxAE49TIIjrdUJqGua6Kxhoi2Jp8RMNE+nPaj3DbJ6osDytz5qiUxQvTBRakq4swKfJLvu5ApI8BVqoJ2mquAyO/KpDpNr0E1KrjtRPVX+S51YuSxCOb7tL+A8mvKhEi2uU9EITLyy/UGm3GwJzBIPz/5gdJ2iS8AmcnqVChBbzemh6ZwTXUdFlI1kzbXxno4iJXLOLZ3ypWLuBjnXv0FODclkV4vBMGQ+H2v+73RhSXsVHZ93HOToL9T9akHY8mbj5rdTR1HykD1hq4MqCX+TCv6mB6xu5hy51OJSyP25PWfdbOE+EBAKPahjAixXmmKevGkelNJpNZIo66khBsurhurCCBgHr6UjMNLOHndokWS5XwBdozhVpGouQsM998/8/miHuC4BV3ZaVSvxNZ9C9Fau/g8T3HQGCJNJWoheiWBYQjwk8ktleQ9k9BAcOFpNqWwmeepKrD2IS5auk
 gSviIyKc
 Lpu9WMCcM3PFPbTCoyM+/0PnYElxeQll0V2LW3lBeNaMINUqTcmab5SQC7CQeot9IdJHjJLqJupjAG7KmCgiP5Wcc7Rr1vFEeYI22i3uzqM3HEOWHRJvTqEQ1UFNSYL4YnTwYJQdG4s14wsRTk2HjYBJsPLnxkQQhu288ICVUwqUPlaaZaRZumn2prgbSOIr5X7EHz67FlQAAAQPe3Q3DDRmMyHhz9uHUGQrxFlCg7GB4E73riCBEIBeb+O9ydCW5ngCgnqdBhzCfQa1BxqiiNzMVGQSV6mmK18LjvbxYPHvvGjjEEL8d0+/XnVrmdVxZg58/Kn5atDabi5zTDtFhyPLI41Gb9PBm6jaZqre4DnLAgfaweJFUv6r3YMmheTFad5+tBliSIq5TZztLEDJrdumKqbRPeALYp+SwsvSHUyjnTsSaIogZSS4p4SQ1yrMQ5NM3HGFLT3jxYCHOw1Lub6AvhqHClZ2x0jCA1d0usYDXvuXePCvF4uo0b2HJiHs9gpfqWAP2h9p5riX51CxeJoZKuTWDXuwv7i7bO5EHof+7aojH4F88qTP3EREDzgivnjqWh0C1HONXZXxViolIHvU95CXO7yACfsZxjezeag5JIPR0JS9xGm3J/puWO2ttDR8a90ezsEj8AlNHvpRMyvkV2UQDN5Hhf5C1i7RPnyvjIMTUisvSGfv9lSe2Z4HkLvVc9jVG1Y91WaZn3qw+bSCCKTEwQxMDlqWvhuw35Bxv6m6hPDeecmTpy3aRIcuS4gGr2oWIAoCZ+C1s/STlCPQBxrD0wRH/AGSXHCcaNE4JI+hSb3mwFQRife3xV/BYfwzf/b7PgO/gDmP7kqNIneo1Dp+4IbPW/Lol
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] afs: AB-BA deadlock between io_lock and folio_lock in
  afs_setattr_success()
- [High] mm: pagecache_isize_extended() races with mmap writes to zero
  large folios
- [Medium] mm/truncate: signed loff_t overflow in
  pagecache_isize_extended()
- [Medium] mm: pagecache_isize_extended() locks non-straddling folios
  before size check
- [Low] mm: stale pagecache_isize_extended() docs in netfs_library.rst
  and ntfs
- [Low] mm/truncate: open-coded mapping_max_folio_size() in
  pagecache_isize_extended()
--

commit cae16549a5b3547f994e720e8759c0ae8bd966c4
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/truncate: handle large folios in pagecache_isize_extended()

This commit updates pagecache_isize_extended() to write-protect and zero
the post-EOF range of a large folio straddling the old i_size even when
the filesystem block size is at least PAGE_SIZE, and updates related
comments in exfat and netfs.

[ ... ]

> diff --git a/fs/netfs/misc.c b/fs/netfs/misc.c
> index 5465db834b949..6700d697ff44f 100644
> --- a/fs/netfs/misc.c
> +++ b/fs/netfs/misc.c
> @@ -610,11 +610,11 @@ void netfs_wait_for_put_ra_refs(struct netfs_io_req=
uest *rreq)
>   * and never dirties the folio, so it can't fool this check into skipping
>   * the zeroing the way it could fool the @exclusive false clamp.
>   *
> - * pagecache_isize_extended() can't be reused here: it is keyed on a
> - * sub-page block size (a no-op when the block size is >=3D PAGE_SIZE, a=
s on
> - * network filesystems), runs after i_size is updated, can't honour
> - * @nowait, and doesn't wait for writeback.  Keep the two in sync if eit=
her
> - * is changed.
> + * pagecache_isize_extended() can't be reused here: it is keyed on the
> + * block size (a no-op when no folio can extend beyond the block contain=
ing
> + * the last byte of the old i_size), runs after i_size is updated, can't
> + * honour @nowait, and doesn't wait for writeback.  Keep the two in sync=
 if
> + * either is changed.

[Severity: Low]
Should Documentation/filesystems/netfs_library.rst ("Clearing Stale Post-EOF
Pagecache") and the comment in fs/ntfs/file.c:ntfs_pagecache_extend() be
updated as well?  Both still describe pagecache_isize_extended() as a no-op
when the block size is >=3D PAGE_SIZE.

[ ... ]

> diff --git a/mm/truncate.c b/mm/truncate.c
> index bd571a7f46a19..513e3059bf893 100644
> --- a/mm/truncate.c
> +++ b/mm/truncate.c

[ ... ]

> @@ -896,22 +896,39 @@ EXPORT_SYMBOL(truncate_setsize);
>  void pagecache_isize_extended(struct inode *inode, loff_t from, loff_t t=
o)
>  {
>  	int bsize =3D i_blocksize(inode);
> -	loff_t rounded_from;
> +	loff_t rounded_from, max_folio_size;
>  	struct folio *folio;
> =20
>  	WARN_ON(to > inode->i_size);
> =20
> -	if (from >=3D to || bsize >=3D PAGE_SIZE)
> +	if (!from || from >=3D to)
>  		return;
> -	/* Page straddling @from will not have any hole block created? */
> +
> +	/* Nothing to do if we are staying within the same block. */
>  	rounded_from =3D round_up(from, bsize);
> -	if (to <=3D rounded_from || !(rounded_from & (PAGE_SIZE - 1)))
> +	if (to <=3D rounded_from)
> +		return;
> +
> +	/*
> +	 * Nothing to do if no folio can extend beyond the first block boundary
> +	 * after the old i_size.
> +	 */
> +	max_folio_size =3D PAGE_SIZE << mapping_max_folio_order(inode->i_mappin=
g);

[Severity: Low]
Could this use mapping_max_folio_size(inode->i_mapping) from
include/linux/pagemap.h instead of open-coding the shift?

> +	if (round_up(from, max_folio_size) <=3D rounded_from)
>  		return;

[Severity: Medium]
Can round_up(from, max_folio_size) overflow signed loff_t when extending a
file near MAX_LFS_FILESIZE?

On 64-bit filesystems that set sb->s_maxbytes =3D MAX_LFS_FILESIZE (such as
XFS), any old i_size in the final max_folio_size window below LLONG_MAX mak=
es
round_up(from, max_folio_size) wrap to LLONG_MIN.  The <=3D rounded_from ch=
eck
then succeeds and returns early, skipping folio_mkclean() and
folio_zero_segment().

The same signed overflow occurs in round_up(from, bsize) in the final block
and in folio_next_pos(folio) below when a folio ends at 0x8000000000000000U=
LL.
Using u64 for the rounded values and boundary comparisons avoids the overfl=
ow.

> -	folio =3D filemap_lock_folio(inode->i_mapping, from / PAGE_SIZE);
> -	/* Folio not cached? Nothing to do */
> +	/*
> +	 * Look up the folio containing the last byte of the old i_size.
> +	 * Nothing to do if there is no such folio.
> +	 */
> +	folio =3D filemap_lock_folio(inode->i_mapping, (from - 1) / PAGE_SIZE);
>  	if (IS_ERR(folio))
>  		return;

[Severity: High]
Does removing the bsize >=3D PAGE_SIZE early exit introduce an ABBA deadloc=
k in
AFS between AFS_VNODE_IO_LOCK and folio_lock()?

AFS uses PAGE_SIZE blocks and enables large folios, so
pagecache_isize_extended() now locks the folio instead of returning early.
afs_wait_for_operation() invokes afs_setattr_success() before
afs_end_vnode_operation() drops AFS_VNODE_IO_LOCK, whereas reads acquire the
locks in the opposite order:

CPU0                              CPU1
----                              ----
lock(AFS_VNODE_IO_LOCK)
                                  folio_lock(folio)
folio_lock(folio)
                                  lock(AFS_VNODE_IO_LOCK)

 *** DEADLOCK ***

CPU0: afs_setattr() -> afs_wait_for_operation() -> afs_setattr_success()
      -> pagecache_isize_extended() -> filemap_lock_folio()
CPU1: filemap_fault() -> netfs_read_folio() -> afs_issue_read()
      -> afs_begin_vnode_operation()

Moving pagecache_isize_extended() from afs_setattr_success() to
afs_setattr_edit_file() (after AFS_VNODE_IO_LOCK is released, alongside
truncate_pagecache()) would preserve the lock order.

> +
> +	/* Nothing to do if the folio does not extend beyond that boundary. */
> +	if (folio_next_pos(folio) <=3D rounded_from)
> +		goto unlock;

[Severity: Medium]
Will calling filemap_lock_folio() before checking folio_next_pos() cause a
latency regression on large-folio filesystems?

Because mapping_max_folio_order() is MAX_PAGECACHE_ORDER (2 MiB on 4 KiB
pages), nearly every sparse write past EOF or extending truncate now blocks
on folio_lock() for the folio at (from - 1) / PAGE_SIZE even when it is
order-0 or ends at rounded_from.

In callers such as btrfs_setsize(), this runs while holding an open
transaction handle and root->snapshot_lock, stalling commits and snapshots =
if
the folio is under writeback or reclaim.

Looking up rounded_from / PAGE_SIZE (or pre-checking folio_next_pos() via
filemap_get_folio() before locking) would avoid blocking on non-straddling
folios.

[ ... ]

>  		end =3D min_t(loff_t, to - folio_pos(folio), folio_size(folio));
>  		folio_zero_segment(folio, offset, end);
>  	}
> -
> +unlock:

[Severity: High]
Can folio_zero_segment() here silently zero concurrent MAP_SHARED writes on
large-folio filesystems?

Callers such as iomap_write_iter() (XFS, ext4) and btrfs_buffered_write()
publish the new i_size without the mmap/invalidate lock before calling
pagecache_isize_extended().  With the bsize >=3D PAGE_SIZE guard removed, a
concurrent mmap write into a large folio can be overwritten with zeros:

CPU0                              CPU1
iomap_write_iter()
  i_size_write(inode, new_size)
  __iomap_put_folio(...)
                                  MAP_SHARED write fault at >=3D old_size
                                    page_mkwrite() -> marks folio dirty
                                    stores user data into folio
  pagecache_isize_extended(...)
    folio_lock(folio)
    folio_test_dirty(folio) =3D=3D true
    folio_zero_segment(...)       <-- zeroes CPU1's data

In btrfs_buffered_write(), the window spans the entire write loop because
i_size is updated in the first copy_one_range() while
pagecache_isize_extended() runs only after the loop finishes.

Pages at or beyond round_up(from, PAGE_SIZE) could not have been mapped bef=
ore
i_size_write(), so zeroing past that boundary after i_size is published can
only clobber post-extension writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-isize_exte=
nded-v1-1-53c546980e16@kernel.org?part=3D1

