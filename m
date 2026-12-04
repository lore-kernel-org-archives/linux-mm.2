Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60F04606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjC6HBa5
Received: by kanga.kvack.org (Postfix)
	id 7FAEA6B05C1; Fri,  4 Dec 2026 08:31:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7ABF46B05C2; Fri,  4 Dec 2026 08:31:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E8CF6B05C3; Fri,  4 Dec 2026 08:31:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 42BA76B05C1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:31:52 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6FDCEA7F1E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:31:47 +0000 (UTC)
X-FDA: 85506388254.26.FBB0CF9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id AEC7F180011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:31:45 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MjC6HBa5;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796391105;
	b=4XY+CyL6KHo1W5NdcbbYADYnkxHrw8ALsRM1XWtBjImu2fZs4g3JKWcLNXZaIHTfUybJZx
	281w/C0T3Uvu0o8cdn/CEIIslW0oA+BySvWPpDX5n5kF7LnI2y3Rok39yCq2rvIPT7j1rb
	O7AFz0XfRYrvdAKGPSbO9iT3lnddGCo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796391105;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BtlFuRV7l8TNe8RiPHjFZi4+RM/owKhCOIhfF5i2uXg=;
	b=CGHxHAb4ZuaXLsMA6fRsgA8Tmup8qX82j58aGYgmAhvKLDzlKwQ1xnIYpCPGEuxOnUjUyH
	NrJGduDIMW7AoglV+LkWFqX7h2UXhCvi7IfhYMa3RtTq0toF2NFEvpv/EeR1vN5VEklyWI
	7wrYjIJp7Mm92DL7GKNKQ5L7CICrXZk=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MjC6HBa5;
	spf=pass (imf16.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 034254422A;
	Fri,  4 Dec 2026 13:31:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4019A1F00A07;
	Fri,  4 Dec 2026 13:31:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796391104;
	bh=BtlFuRV7l8TNe8RiPHjFZi4+RM/owKhCOIhfF5i2uXg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MjC6HBa5hLNl/WoW35kX/yR4sPv0rZqAopJnVe9qx/tTKssdSKsEqftA4LVIQEKfC
	 03j262iD9C/aiHqfBeHu8YQ2jNFvBw2p4sXDoqWZBjeGuWhEr6Euzi5OAvbf8aZRqJ
	 2ZujQSSZsuQOmFP1jYqHJLGZBSgWeb16T5iXooraQDEstecBdGSbZI5ALuvnE9YSt+
	 d6KImwyIqH6YogsWdXYq8piFT/nuZcxCOsBreNrGr1ViLSyCyoMcpDVK4FfpoXmYho
	 LidakGhXUk79S9kLu1bOdV/WDFORZiexmJ/4qnxY87FRyvbs0o+1HTPnn9867+HzMi
	 76LdFarZK3LFQ==
Message-ID: <sashiko-outbox-249872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] btrfs: re-attach folio private when a released
 folio gets dirtied
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brahmajit Das" <listout@listout.xyz>, "David Sterba" <dsterba@suse.com>
Cc: "Qu Wenruo" <quwenruo.btrfs@gmx.com>, "Chris Mason" <mason@kernel.org>, "David
 Hildenbrand" <david@kernel.org>, "Jason Gunthorpe" <jgg@nvidia.com>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, linux-mm@kvack.org, syzkaller-bugs@googlegroups.com, syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com, "Brahmajit
 Das" <bdas@suse.de>, dsterba@suse.cz
In-Reply-To: <20261203133059.2193197-4-listout@listout.xyz>
References: <6ab2d179.e8212013.2d060.0001.GAE@google.com>
 <20261203133059.2193197-1-listout@listout.xyz>
 <20261203133059.2193197-4-listout@listout.xyz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 13:31:43 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: AEC7F180011
X-Stat-Signature: jp3et3f1fbnzz3ygsjfdstfaytqmtnfe
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796391105-137512
X-HE-Meta: U2FsdGVkX19lapexI9HUs0fBgfL9FQ04xzD9ab6jsuMFEbvDHO/OOTKdBkWxsTLELacYWngKfiiu4/ZgRpIZQb6Tp0TKEC6axobo2vFx2206UcXKn9bOSVJ/kKwKJq4Dy/UfkfPM9NasUJcMJzsNp66K57E4+Z0bX+KYvTTEhWj0qlrvjmVZMII9ZgLafFgla5lHpkxfPGjbGCmhEmECG5mQjIHTV5OGtLpeE6n7WOw1ZuplQAYvaQapw+ZVegQ12+tNQCveoKC1jSxV/H3sOs0thlyFUz3Xv82G58Td+yfwEA15yi2RcabvF5eiOq6Yv2tFiZj9p8hz24QxFsDKlBB19+igpmDMTDcpLFVL+PO8KisC6qxDdSJB+8LB/68POw4Wl5cE3+blGPSVlC7TGEBsd9AX12QuxLuDS6mYkkgIt7m6jCVP+W29eH/uZlFyNYWGvOA6FLY/+ZodjZ4XUi711U5RrRn+mXkSE2TFqjldcKIsDeKZyShfpb12VYnYuZTssLI2I/FBqW7cTq4MUj4CjXrcbijKm+j0yHPoQGhsNW8IzERpg33TBAEEbugMGecBnvtrWGUb2ZP2PBP2lomsuCpSKT5YTIFNMHfO5lDnHRhzWCbqZbpkRkpEbszPIDHKNPbleUYFcJSzzDbEXD9+2DRItJ1OAWg+7BCMvQr/7P6kGzyYM9Sln09P4UjxCFPU9viFl3L8G4mfPgmJb56JrjD+wYRDaEUZl9U8OSymYbjMCwJx16mfQsUyotrsWMGaG8QTPVd6dBAXhzVmoAwXXvb0AkF+lyEzwj6QqomkJDhz++46xr1BHnwh/g5jPTQEoxNtPPLppvdqJVvdJEQZ0KpQ5IEaLdXD7lRXKfSYvGCplFSxjzuSKaEPpEb1rldg2Noo22nhFcS/SgWoDXGEa4LHo/6+olCMFWatau0Q8cWcK5vZss9lpWLhx4mpDrqnHgRXPevBMlkKY3B
 qPIOlOsG
 huuQc7c4o5aVtr7CyZiyfSmmTkbeyr/W+i60lqgiQ6nQYIDli7JjBUrr21jvIrq8aEOBXQQtYaD1PyjOCaaMpBX2zyhuKYvVateXtO0vmc7GWUWNmqTmEwcY+RETOp952E3e5KkvJVpG3Erhy9c8leoGpyK5ZDYbnC5jRGySluNwIZRTphDcGul6osQOIlxpAisBpZMGuNStwiGuTCU6cVvTrv8L15YH+SbPicRPfrsjX7oJGyGnvGb4q2vUsWUxhoonCa/IFEQ3ZNQ93baDCj7WrWjt6BS3XD+QEsKthJeXMePO8BUbWcAfNWKNK9qE46BfU1Uq4UzVTQAGMWNUfX2MPCfWTMxOSJ7P+ktpRGcqoUxjjDx9MjpP1Eo6gjBAblHxM6yFEzJ6O9WFeKukOjIqzzas7h0nni8ZTGPz/4pRyn2cWO5MqeBocEL64UMvg3ViQCCX86bjrd1oJM7ySWuflvidMpcfxsFESeC/rCuMDsd9ZybEFwChNJJCFEznoapIpqjv3n6gPJbf2zRNAXKZYDKScY0iMi02adx7QCoiUBp7sD9GF3EJXPggOQOCNoAbmPRmTa4FTY4aWyMMzuz+t0mTAmHuK36BcysjfnrqxGptrI7JESIaBz+PbxDj2U9+jqWOzY2JQjnMatgvtM45X+2CsPJxBU79mSv33fBRa451BDnboslUQUSKl3W12vlY+9hgboyqPI1yxmWIY27EnQuaqoWO1gZWlsQHcrEOmN1COCGTN2HM43UKAs0zz7AXJmrTBO0OcEq87A6QulzK15DdvnkrjRGFaKGKlg0RUg1IHyt0O9QYckI8P7eQ36vW3MB+NA7SW+IFKbel79b0Awi1eBAX9PIUM0qFbaLSRjO/M33tSIrUtOiRIqmA1sfm2fVNhrDTxPzEF4LyrhS81yUrE3l+E6ll2WKtjj1E9rWmkZf8o+4Vdn2bE/2r8V1DInpenPp1TMH6d/s8RQPZsgSPe
 MPvvzi14
 LMqI/B+2SW5045qKiZrn4CdGe6WGsCh1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] btrfs: GFP_NOWAIT failure in btrfs_data_dirty_folio() loses
  data or wedges WB
- [High] btrfs: unlocked folio private attach in
  btrfs_data_dirty_folio()
- [Medium] btrfs: -ENOMEM in beyond-EOF extent_writepage() aborts
  batched in-EOF writes
--

commit e78785cc7760f906528c4b79c739cf40ed3170e4
Author: Brahmajit Das <bdas@suse.de>

btrfs: re-attach folio private when a released folio gets dirtied

This commit re-attaches folio::private with GFP_NOWAIT in
btrfs_data_dirty_folio() when a dirtying path encounters a folio whose
private was previously released.  If that allocation fails, it skips
marking the folio for COW fixup and attaches folio::private in the
beyond-EOF branch of extent_writepage() before calling folio_invalidate().

> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index 9dded5c670de1..e2a6a4bf7f4b8 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c

[ ... ]

> @@ -2046,6 +2053,17 @@ static int extent_writepage(struct folio *folio, s=
truct btrfs_bio_ctrl *bio_ctrl
>  	pg_offset =3D offset_in_folio(folio, i_size);
>  	if (folio->index > end_index ||
>  	   (folio->index =3D=3D end_index && !pg_offset)) {
> +		/*
> +		 * btrfs_invalidate_folio() requires folio::private for the
> +		 * bs < folio size case.  A folio can still get here without
> +		 * it, if btrfs_data_dirty_folio() failed its GFP_NOWAIT
> +		 * allocation.  We can sleep here, so attach it now.
> +		 */
> +		ret =3D set_folio_extent_mapped(folio);
> +		if (unlikely(ret < 0)) {
> +			folio_unlock(folio);
> +			return ret;
> +		}
>  		folio_invalidate(folio, 0, folio_size(folio));
>  		folio_unlock(folio);
>  		return 0;

[Severity: Medium]
Can an -ENOMEM here discard valid in-EOF writes that are already queued in
bio_ctrl->bbio?

extent_write_cache_pages() walks dirty folios in ascending order, so earlier
in-EOF folios can already have PG_dirty cleared, PG_writeback set, and their
sectors queued in bio_ctrl->bbio.  Returning -ENOMEM here skips submitting
that bio.

extent_write_cache_pages() then breaks out and btrfs_writepages() passes
-ENOMEM to submit_write_bio(), which calls btrfs_bio_end_io() with an error
and fails the ordered extents for those valid in-EOF writes.

[ ... ]

> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 95c9530554d02..a8fdd1b834f21 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -10739,7 +10739,21 @@ static bool btrfs_data_dirty_folio(struct addres=
s_space *mapping,
>  				    round_up(i_size_read(&inode->vfs_inode),
>  					     fs_info->sectorsize));
> =20
> -	if (range_end > page_start)
> +	/*
> +	 * The folio may have lost its private while it stayed in the page
> +	 * cache, e.g. btrfs_release_folio() from a partial invalidation or
> +	 * from a failed large folio split, while it was pinned by GUP.  When
> +	 * the pin is released, the folio is dirtied through here, so
> +	 * re-attach the private, as every dirty folio is expected to have it.
> +	 *
> +	 * We may not block here, thus GFP_NOWAIT.  If that fails, the blocks
> +	 * can't be marked for fixup.  Writeback attaches the private later
> +	 * for folios beyond EOF, and rejects folios inside EOF with -EUCLEAN.
> +	 */
> +	if (unlikely(!folio_test_private(folio)))
> +		set_folio_extent_mapped_gfp(folio, GFP_NOWAIT | __GFP_NOWARN);
> +
> +	if (range_end > page_start && folio_test_private(folio))
>  		btrfs_folio_set_fixup_dirty(fs_info, folio, page_start,
>  					    range_end - page_start);
>  	return filemap_dirty_folio(mapping, folio);

[Severity: High]
What happens if set_folio_extent_mapped_gfp() fails under memory pressure on
a subpage or large folio inside or straddling EOF?

btrfs_data_dirty_folio() ignores -ENOMEM, skips
btrfs_folio_set_fixup_dirty(), and still calls filemap_dirty_folio(),
leaving the folio dirty with folio->private NULL.

If a partial buffered write (prepare_one_folio()) runs before writeback,
set_folio_extent_mapped() attaches a fresh btrfs_folio_state with zeroed
dirty and fixup bitmaps.  Writeback then writes only the newly dirtied
blocks and silently drops the GUP-dirtied blocks, with fsync() returning 0.

If writeback runs first, extent_writepage() hits the !folio_test_private()
-EUCLEAN path and unlocks the folio without clearing PG_dirty or attaching
private.  Every later writeback pass repeats DEBUG_WARN() and -EUCLEAN,
aborting batched bios and blocking higher-offset dirty folios in the inode.

[Severity: High]
Is folio_lock() guaranteed to be held when btrfs_data_dirty_folio() calls
set_folio_extent_mapped_gfp()?

a_ops->dirty_folio() does not require the folio lock; for example,
netfs_rreq_assess_dio() calls set_page_dirty() on GUP-pinned pages without
holding folio_lock().  On subpage or large folios, btrfs_attach_folio_state=
()
then hits ASSERT(folio_test_locked(folio)).

Even without CONFIG_BTRFS_ASSERT, attaching folio->private before
filemap_dirty_folio() sets PG_dirty races with folio_unmap_invalidate():

CPU0                                  CPU1
netfs_rreq_assess_dio()
  set_page_dirty()
    btrfs_data_dirty_folio()
                                      folio_unmap_invalidate()
                                        filemap_release_folio()
                                        spin_lock(&mapping->host->i_lock)
                                        xa_lock_irq(&mapping->i_pages)
                                        folio_test_dirty() /* false */
      set_folio_extent_mapped_gfp()
        folio_attach_private()
                                        BUG_ON(folio_has_private(folio))
                                          <-- kernel panic

A concurrent btrfs_release_folio() can similarly free the newly attached
btrfs_folio_state before btrfs_subpage_set_fixup_dirty() locks it, causing a
use-after-free.

Concurrent unlocked folio_attach_private() calls also leak a folio refcount
and btrfs_folio_state, and concurrent truncation clearing folio->mapping can
cause a NULL pointer dereference in set_folio_extent_mapped_gfp().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203133059.2193=
197-1-listout@listout.xyz?part=3D3

