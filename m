Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BFC1606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 04:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ef4lHPub
Received: by kanga.kvack.org (Postfix)
	id 9809D6B05B4; Wed,  2 Dec 2026 23:12:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 931566B05B5; Wed,  2 Dec 2026 23:12:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 847326B05B6; Wed,  2 Dec 2026 23:12:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0B4A96B05B4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 23:12:02 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 29D15160561
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:12:02 +0000 (UTC)
X-FDA: 85501348884.05.E2CF4EC
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 6CA8E40004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:12:00 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ef4lHPub;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796271120;
	b=2QSrg8Uh4Ub6XaBH5vCo1kVldp0FXf4WUjBz/j0h+BIQLUMY/Vpre8TmeUUwby+tKvGVUI
	LtLgLdpXZJ9XinvPgJwak9jewgIm98sf49lO7m8XY1tsqHn55D6et/DQiqvGQ6inPhcve6
	U8qP6n5HxRJSI9e5ONzactvjT+nVzTQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796271120;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U+x10qG8/GRNuPuy7HlHKhY0uEAD27cGjzEABXIONIk=;
	b=Zn2Dx60pM0Dh7BGIUmn4U/JCfgX0ykwIQda79PYZwY3HvUKnB+wzu5W2xmjzBDRcA7y3sD
	W5aHcBQIZs0REfotBchDU+O8iPbED+rRNTVIodbZ8tn5rd/ET3d+lE9T+DkdAREUjQTEoh
	nmCOpyKSOYP3FIdTdwLl1i1OuOxtTTA=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ef4lHPub;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 963A0432F1;
	Thu,  3 Dec 2026 04:11:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07B811F00893;
	Thu,  3 Dec 2026 04:11:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796271119;
	bh=U+x10qG8/GRNuPuy7HlHKhY0uEAD27cGjzEABXIONIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ef4lHPubBWXv86grvB1UjF8Xzc56nRvqBPSIG7Vcx7qIa5vwPlpAgVyc+N1f5fHKd
	 CSWBq221cmWURByzDuepBdOYs3iHtLviao4ALxc7t0lzy7cooLwp8kO/BLedhzjqJI
	 YeF9SprrE456AZzrvfAZeRizlC00AyT19CdM7GYoJog7Smzmgpnk0IkVQcLzBSCJlW
	 Va90rHPjGoYV5B+jSk8aNh+b0dkXSg3zdoKEVk1bQ65tvwSYsZz99ryrvZExzfGhE6
	 aWexMfvQKr1XlS7udh3k3cI0RaGIjBHItiTOAJLm6GuZAyRaUxe8NiG7YNCGGfdwRy
	 Gqfnya5oUJfNA==
Message-ID: <sashiko-outbox-247147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] btrfs: re-attach folio private when a released folio
 gets dirtied
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brahmajit Das" <listout@listout.xyz>, dsterba@suse.com
Cc: quwenruo.btrfs@gmx.com, clm@fb.com, mason@kernel.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, peterx@redhat.com, linux-mm@kvack.org, syzkaller-bugs@googlegroups.com, syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com, "Brahmajit
 Das" <bdas@suse.de>, dsterba@suse.cz
In-Reply-To: <20261202041128.4168140-1-listout@listout.xyz>
References: <20261202041128.4168140-1-listout@listout.xyz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 04:11:58 +0000
X-Stat-Signature: cj1s9z75h51wwsxjz96ci4cuarbznft8
X-Rspamd-Queue-Id: 6CA8E40004
X-Rspamd-Server: rspam05
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796271120-657316
X-HE-Meta: U2FsdGVkX1+IuWA1fMOq0Ga0zHSnBfyso7UCXInXFr+pst1d7WYps/AFSWNk8NWQBfl4mglrssaxi02cjH3zM15ILfnXuVP0z3Sg+ZjdNIwIGneaUgM5ANAi7IdqB+QVUZB3fhuHRvw4eG4vs6uh/mMCY0K6EHwQ7iCSnbNPu6nzSAJth6V9sPGGnYbd/e2ymPfPy0roAYqiCx5h9lK8kb6zTgMJQrLdW/9IcaN+ycc+L8zI8ZECUsb7+AVIk9l1gBSZKVOhnxO3Muql7RZJ8/CrDvNVauYi55hdyALagIzacXGcBRLoBZ4kmG6BcosjXoiV4EwDQYeHjxyy+f0nJ5UszR/pA0BUDyGbv51XCIBI/N4TGtS1YiNz0HZau5lziNPfgxBApqmb9GmDXbJQO9eYvxarVDmGxXbCiryICqohespRggbhFbZlqI8oapjeqzGMmxjIGr73Bsa20fAD05YVmOcuWXCM9Q/xXaJtReOtKjFXdgq+XdNR5rpi9xwB3cVNTEswrXTAmWhtuLcJmBKseuv+RQ0d8atu2/Hx/kCAMXnjPhWLRSxnFyjDkc08IhCdhd/o+D9bsLsaiwEFaAC9THBAuxxqvWYCc7awLNZ+cj5T1Wpt1OewWjTtrgSVmAJNsepFTtxq1dK93KPF5MmOGc1Wh627qHcyDAEmXnN7wdJNJYJTjfAy4QOAenNbsH15bB2xCX3Fwx4fIuZnyXKHteeuyoJC5zRW52RCHS5Lfh+BFJ88abX+Kiigi008k0sXGfNLVX5xDj8iok2Gn5J5Ic2dENs+T+yTKBitaUovv0Qz7olLTA+rGB02ZORN3igp7AFKh9A+cYFmAtgJUZ9FzWgiyC6nZY05CY9sMmsVmbdEGyV9YMD+nesmBp4EbnHxKMPQa8sfPzCIyfJXWH1i1yFhgqFlLzKhQNvR3ohxAWNGPgUn95Tn8hUruOCJJsHPvqutPjEiJjSYKq6
 4B/XeqJV
 PDNrTdOibSYHlJSNRysQNKga/kKxERyjj8vngdpUSiRqDDQI7OqmmxtTWvn0lp8/B0zBgRHzJzVFInJrzh3xaCotc2xuFOcizDNQBMDW7ZWw/NbFrQ72dmdwD9GjMivDqsFMLKuIILPGA4V9iZmkcNVYMdbZsmRsE+waD+hZS4i3wYrF/dVrz1OMN8KiV2QR97HZ+vZeqVTCFaCr/bchn+wXBtg88eLTYS5xcLhPBpqzPIDvO6tA725nZbu1tQ5EyBkiZU1kDfLwVnEeaBq971ydKdw9haR76ZXYqBC8oWZdl1m8X6uRHOjVCLB+Onjaf8kmtW/+gfOSFWyaXxlwoyqnv2NFoIjKPamzSKfashKmJVNCIGJO88IvGM4vQRC57nJogmnFMcT+TzLBmvmoXl0VbmT2PuRoyo1LZEDt+mzxFbAtxuahkGBxAb/Q6Ys6IQugDVS7HHkF0S5GNBmu+wT44aX1fyMI8bp/mdnRB2RrbW/4Kvn8Heha4/TLRBhfQnAStO/FVl39WB1r2wRwLxBdvhfcUCCChhSn9fZ+HILsZfqUqdjDNXwq1YpP0OvHlMdd0NFfTCBFfxlpvXnwHgnYBvIuUXhjDIu36wYO/9BG/+fTkg6jWR5UnHbm0yw1KUAn+sDMKImd+KYxupOIkq+KyQe8bI09Ahqr4JBxxF3JiN29/vlVcCF0TC27T7beO3DDUDDFmfrri8CGqyIi3UiXusthmSEh4bcHbHAVPaW7rXBcNfi62pbs0H8rCKTKzhMdbsJupb+D0//15n/TwebS9mPbWz7sOKuUmKHmfGVFdrdhKGqPrcLLRVclQUaLogC59P/ii7BCAfEdfgG31px4NjdA3GS0/ndthwe5rphZPRF6F7lQwt0ZepLTpR/3Fga2FUj03QiyqdTxW58GOgbvgwKkH6dHcoJ9dG9Af7zrpTMRaGhvBu10CeO2P0p5U6ADgH5ZkLjNTw/nvCNiffB/e84Vy
 f/Ye02TP
 YUxuJKYfH4noVVKFBD1wk5UAJno7E6fl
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
- [High] btrfs: NULL pointer dereference in extent_writepage() on
  GFP_NOWAIT failure
- [Medium] btrfs: unsynced subpage uptodate bitmap in
  btrfs_attach_folio_state()
--

commit 0c19f450904f3d6a2c814ed2d4ee9f4abff7f475
Author: Brahmajit Das <listout@listout.xyz>

btrfs: re-attach folio private when a released folio gets dirtied

This commit re-attaches folio->private in btrfs_data_dirty_folio() using
GFP_NOWAIT when a released folio in the page cache is dirtied, with a
sleeping fallback in the beyond-EOF branch of extent_writepage().

> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index b2739838c6462..9d54dbd015918 100644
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
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 95c9530554d02..f30f334a099e9 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -10739,7 +10739,27 @@ static bool btrfs_data_dirty_folio(struct addres=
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
> +	 * We may not block here, thus GFP_NOWAIT.  If that fails, writeback
> +	 * attaches it later for folios beyond EOF.
> +	 *
> +	 * The new folio state has empty bitmaps.  The folio has not been
> +	 * invalidated, only released, thus can still be uptodate, so sync
> +	 * the uptodate bitmap with the folio flag.
> +	 */
> +	if (unlikely(!folio_test_private(folio)) &&
> +	    set_folio_extent_mapped_gfp(folio, GFP_NOWAIT | __GFP_NOWARN) =3D=
=3D 0 &&
> +	    folio_test_uptodate(folio))
> +		btrfs_folio_set_uptodate(fs_info, folio, page_start,
> +					 folio_size(folio));
> +
> +	if (range_end > page_start && folio_test_private(folio))
>  		btrfs_folio_set_fixup_dirty(fs_info, folio, page_start,
>  					    range_end - page_start);
>  	return filemap_dirty_folio(mapping, folio);

[Severity: High]
What happens during writeback when set_folio_extent_mapped_gfp() fails in
btrfs_data_dirty_folio() on a folio that is inside or straddling EOF
(range_end > page_start)?

filemap_dirty_folio() still marks the folio dirty with folio->private =3D=3D
NULL, and extent_writepage() only calls set_folio_extent_mapped() in the
strictly beyond-EOF branch.  For a subpage or large folio within EOF,
extent_writepage() hits the !folio_test_private(folio) check, triggers
DEBUG_WARN(), sets ret =3D -EUCLEAN, and jumps to done, where
btrfs_folio_end_lock_bitmap() dereferences NULL bfs =3D
folio_get_private(folio):

fs/btrfs/extent_io.c:extent_writepage() {
	...
	if (unlikely(!folio_test_private(folio))) {
		DEBUG_WARN();
		...
		ret =3D -EUCLEAN;
		goto done;
	}
	...
done:
	if (ret < 0)
		mapping_set_error(folio->mapping, ret);
	btrfs_folio_end_lock_bitmap(fs_info, folio, bio_ctrl->submit_bitmap);
}

Even if another path attaches folio->private before writeback runs, skipping
btrfs_folio_set_fixup_dirty() leaves the fixup and dirty bitmaps empty for
the dirtied blocks.

> diff --git a/fs/btrfs/subpage.c b/fs/btrfs/subpage.c
> index ebf18efe1ea31..c779bf4771b98 100644
> --- a/fs/btrfs/subpage.c
> +++ b/fs/btrfs/subpage.c
> @@ -36,7 +36,8 @@
>   */
> =20
>  int btrfs_attach_folio_state(const struct btrfs_fs_info *fs_info,
> -			     struct folio *folio, enum btrfs_folio_type type)
> +			     struct folio *folio, enum btrfs_folio_type type,
> +			     gfp_t gfp)
>  {
>  	struct btrfs_folio_state *bfs;
> =20
> @@ -59,7 +60,7 @@ int btrfs_attach_folio_state(const struct btrfs_fs_info=
 *fs_info,
>  	if (type =3D=3D BTRFS_SUBPAGE_DATA && !btrfs_is_subpage(fs_info, folio))
>  		return 0;
> =20
> -	bfs =3D btrfs_alloc_folio_state(fs_info, folio_size(folio), type, GFP_N=
OFS);
> +	bfs =3D btrfs_alloc_folio_state(fs_info, folio_size(folio), type, gfp);
>  	if (IS_ERR(bfs))
>  		return PTR_ERR(bfs);

[Severity: Medium]
Should the subpage uptodate bitmap be synced with folio_test_uptodate(folio)
inside btrfs_attach_folio_state() instead of only in
btrfs_data_dirty_folio()?

During an unaligned shrink truncate on a pinned folio, truncate_setsize()
detaches folio->private via truncate_inode_partial_folio(), and then
btrfs_truncate() -> btrfs_truncate_block() immediately re-attaches
folio->private while folio_test_uptodate(folio) is true:

fs/btrfs/inode.c:btrfs_truncate_block() {
	...
	if (!folio_test_uptodate(folio)) {
		ret =3D btrfs_read_folio(NULL, folio);
		...
	}

	ret =3D set_folio_extent_mapped(folio);
	if (ret < 0)
		goto out_unlock;
	...
}

Because btrfs_truncate_block() (and similarly prepare_one_folio() ->
prepare_uptodate_folio()) skips reading when PG_uptodate is already set,
the newly attached btrfs_folio_state is left with an all-zero uptodate
bitmap, and a later btrfs_data_dirty_folio() sees folio_test_private(folio)
already set and skips btrfs_folio_set_uptodate() as well.  If only part of
the folio is later marked uptodate, can_skip_one_ordered_range() can trip
ASSERT(btrfs_folio_test_uptodate(fs_info, folio, cur, range_len)).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202041128.4168=
140-1-listout@listout.xyz?part=3D1

