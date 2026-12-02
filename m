Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1DA0D606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 05:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgaFOl3e
Received: by kanga.kvack.org (Postfix)
	id 21DB26B05D9; Wed,  2 Dec 2026 00:51:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F51C6B0615; Wed,  2 Dec 2026 00:51:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 132796B0619; Wed,  2 Dec 2026 00:51:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A1B416B05D9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:51:35 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DFE31C018C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:51:33 +0000 (UTC)
X-FDA: 85497970866.20.1FDA6C3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 4BA421C0006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:51:32 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BgaFOl3e;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796190692;
	b=PWyuP8SVvcyhZRA0LrtjAKd2RjU4nd9rgZbgHb5JOjKA+wDo8biUjpCgyc8hPhbmd990Tz
	C8Zi07mXOSIxtGjFZaaUX13UMQ+Bz0TI6MGf9+9XD2FD5mH9Unt+DicwBHALySrdGRA10/
	kqQiP5YGHOvM57E7xg0WSGcRLfU35IQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796190692;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wJmj96R3ZGqgW1BC9BOX508HZ5oaMlYVd+zLMHRrTio=;
	b=DIrjmtYO0bE4NQ2IiDSMChdtU0QvwfjivaaK5PNAsQXJTQHjc9r8ZODC5cqH/t8yu0f+Aw
	lllLcPHd4oLURivUv/sPe+bJRK8lK/LwiZ0SsURdXnHce8kJzoayAWkoc2v07P8iu56K7L
	aG7aj2LjofqcAOzoJ4dFwxafnKnHBu4=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BgaFOl3e;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2523D61836;
	Wed,  2 Dec 2026 05:51:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50F341F000C1;
	Wed,  2 Dec 2026 05:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796190690;
	bh=wJmj96R3ZGqgW1BC9BOX508HZ5oaMlYVd+zLMHRrTio=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BgaFOl3eT7hM9kXfsSGJd9I2CovPqVVaCOTp+aKX2/SO0G4R7Qu3CPvvSa73LbnI9
	 5yNE6k9zBXglDAX77nVpxmMVMVaqaWnOQhGxs2prXvAgln0gEAiTB0VSipDHaOXP5P
	 xicPKiXNMLhu5SFR2q7I9ILr6ZftjxKOOUgnQySdz77m0RZZ9coJveKBnQqmM0El6c
	 wQQ9OnBpld3Xs9RMzGjLMp8NIVBSEaxIG+LlEA8UklHM+IWd9PpuOBtFOaqVFCMKwM
	 hypPTyu/ivcRN+5H4GHKrbTlXf4U44rMLWp+f68DOef2NXmCa0OZDjmGppKo7FooxD
	 RrxK6kkmzpcHQ==
Message-ID: <sashiko-outbox-244930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] btrfs: re-attach folio private when a released folio
 gets dirtied
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brahmajit Das" <listout@listout.xyz>, dsterba@suse.com
Cc: quwenruo.btrfs@gmx.com, clm@fb.com, mason@kernel.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, peterx@redhat.com, linux-mm@kvack.org, syzkaller-bugs@googlegroups.com, syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com, dsterba@suse.cz
In-Reply-To: <20261202040816.4163572-1-listout@listout.xyz>
References: <20261202040816.4163572-1-listout@listout.xyz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 05:51:29 +0000
X-Stat-Signature: jt94dxx9ffhjju6tj7fnpb9sibpj1exi
X-Rspamd-Queue-Id: 4BA421C0006
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796190692-645638
X-HE-Meta: U2FsdGVkX18LunVMS07JyfOddDoXc/hYkLM0/WiiD4cG0zeSS9dMuyEtqCMgVa8i0yZPy2nF31iNz6Sn9xjd+ouuV3MxaRjH1LH39nWwabPSih4AB/TTYT9Zrq/XiHNsuzxHLQlBGJ1XIcdftY4/tB6/Sa30Bhbah2DWLK0OqoJBTe2hVl1UL+jO4Em6qQvQzdr5nIIYlV9oHv87um5W6W2MGu5NBrhdcO4uinBbAhcJqflMJ+oa3SNNJRXcoNTejDc90bpXgdV0OjkjMkGT9eIa5mz7goObQx3IZLl8tiq9q9GSSdueDvWY4u/orOWQo1YjdgmDQ4Zl2B0d8vzaq+qIG3TauzTJj8GaW8+6qrdzuib5n5yt8rMTuwCi/qEz7uph+n2x0KEV5cIjhvnthHXRk6l6S12uSUnz8UWMAOHx40xKHnTIT9ke9GAk4l4saTbC31nk9kPgp0W0L7t9aLRB/14eblah1jDjpTi7LpW/1qbTKc6S1UsT7FvNasx8vJZGhpukOVzg+4mQ4IHhKprfPke8Do1w/bjcNYfYy/cv/ZrxwYVg9IcZTboK8b3d85aNMivkxMpkEt52P8JDsdATFBd1EyxVtGgQkuDc1gYbnA/DFOAaPlYOM6tRiSC/yxHY9j1PSC7AmIk/CqdYYT231I5VX4YKsjI+hYS0dnsMMrJzMBIr/qhyKkG0cfswH8f+RTTKjJgkCzp8mUWyy9LdMALs21Jsnxa6WJSO3iY4ldpPsqs76TXZZ7di3GQ486ygtRDCMlqDM8G53dMbZoyPKC/fGRK80E2NOp5pnO3Rkj4O3i1AvlKBJThrGNT4W+0dkh2ft7dkzQGfdQz2rwZeeCbZzOOcnrMCsUcGXS1qDx9/5Ect8RXGun7HsxBsckCR6CSOInAs4JPwWihId84DKZ+xN+VsEJt9FGfOjZpsfw9ZIJ5gEsFFBgv3iRCJBmAgz5S3V8JcXb1iWn9
 HQx23f08
 eiFxapd5JCieB8uaLdvjt20u6ltJ4+h0HeiPgZ8BNWiDS1kBd72wCcxOgu13IwAy0/4wRKjfCG9RHRGcOajXJTKTWH1rjB7qb4D4EapxQOqAgGJ+MnfGL9y8GcYx7rivL0twmAHQca/+yK3E9rWog10QeFBGqTa8oJv2Td8IogmgXKEswI2j2eq+uDdxIDbc5uyleWFAPsO0dgOcyWF96WHfead1ImIW9MROh3jXCGxGD+I6yzlII3pgsrRp2GBJGzXg02qytmPtrgB2Ybu6pUr5Tpv2nWr2UFGepAC3XC+Ac65YvYlzIbunZqhyOT+SV+KjFI3yvbYvExTrlPvMBWlshgeaGf4POZarzQnBEF3FPZM3i4n/8PRqbS6FBwpeIimrqykVAR8twg48UVWtsVND1Ex9eBTnGQgIUO1SxOMsho+qSBcuYgDfYs0BwzUI6pIqErgWEsN7SD0CKFxSdXOkO3kRXqyhCozAaN0aLQ+WKurMO2PkPkUmOtCg346UdZVRfqEWRdck16hCSrRKpqMencQ6dhdy5gsDI1sHZpM97bT7LkO/+N2/bMYxBIm50c47fWLaA9SF7ZsE2r/XRtf7Lyx1iN1Uu06qk/TvmpaiiuPcQMhg0BIEnsC89AFG0UoQNpQMsLUZxhkovkdodf4/f9yy1hkOCaK9Iyda/T8fokpmeGcgNYkz9TuomtHJkfN7a6K7I38AsSqSeEhI/Id6q2hH5X6N6B80ixyVIpRRoZjt8qZ0jU1Ka3yzHhwbUjYRBYueuu1xwxInxtDRGFhEJn9xlZrOKTj42QPP6IJBjrjmYWoE+VhOEkpsjNMiFzD/FEKxiSFbIUydGcd0B9fMBIq3CQTKzOMViqI+qmCmZhQkndZGeIw4Ufbgk+FlM7oXYxvygQE0NYB04lQ6mIc5T3kwIcsfJ3XoprjTn+XInyF424c0C8QVLWFPAQaHqT3FAKsGEKH5GhnTmeOP9fUzteJbp
 CIq7bAnR
 +13Ilf/El7MHZ670DjIXU4DPC8dTt2v1wp91UhR5S+Hd0uYzeYpwiRHvDpJDon2iWpi55J518OnXZzxGE4qS7kJ64GGIAqUdcL5G7Wj4xehcNuigSbn3CWYStoYD44W4Fz5RjIISFsEaNTHfFoKMNg==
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
- [High] btrfs: missing Signed-off-by trailer in commit message
- [High] btrfs: NULL deref in btrfs_folio_end_lock_bitmap() after
  GFP_NOWAIT failure
--

commit 95b6c92f6e43e75b16963da0d7b8d1fc848e76eb
Author: Brahmajit Das <listout@listout.xyz>

> btrfs: re-attach folio private when a released folio gets dirtied
>
> syzbot reported an assertion failure in wait_subpage_spinlock():
>
>   assertion failed: folio_test_private(folio) && folio_get_private(folio),
>   in fs/btrfs/inode.c:7616
>   kernel BUG at fs/btrfs/inode.c:7616!
>   Call Trace:
>    btrfs_invalidate_folio+0x26e/0xc50
>    extent_writepage fs/btrfs/extent_io.c:2058 [inline]
>    extent_write_cache_pages fs/btrfs/extent_io.c:2843 [inline]
>    btrfs_writepages+0x129f/0x28c0
>    do_writepages+0x338/0x560
>    filemap_fdatawrite_range+0x1ef/0x2f0
>    btrfs_start_ordered_extent_nowriteback+0x305/0x6e0
>    btrfs_page_mkwrite+0x856/0x1a40
>    ...
>    __gup_longterm_locked+0x1032/0x15c0
>    ...
>    blkdev_direct_IO+0x121d/0x17b0
>    aio_read+0x33a/0x4d0
>
> The program does an O_DIRECT read into a MAP_SHARED mapping of a btrfs
> file, while the same file is being truncated.
>
> A dirty folio of a btrfs data inode is expected to have folio::private,
> but a folio can lose it while it stays in the page cache and is pinned
> by an in-flight O_DIRECT read, e.g.:
>
>   truncate_inode_partial_folio()
>     folio_invalidate(folio, offset, length)
>       btrfs_invalidate_folio()
>         btrfs_release_folio()          /* folio is clean */
>           __btrfs_release_folio()
>             clear_folio_extent_mapped()
>     folio_split_or_unmap()
>       folio_split()                    /* fails, the folio is pinned */
>
> or from any failed large folio split, as __folio_freeze_split_file()
> calls filemap_release_folio() before folio_ref_freeze().
>
> When the read completes, the folio is re-dirtied without notifying the
> fs:
>
>   bio_release_pages()
>     folio_mark_dirty()
>       btrfs_data_dirty_folio()
>         filemap_dirty_folio()
>
> If the folio is beyond EOF by then, btrfs_data_dirty_folio() does not
> touch any btrfs state, and the next writeback calls folio_invalidate()
> on a folio without private, triggering the above ASSERT() in the
> bs < folio size case.  If the folio straddles EOF,
> btrfs_folio_set_fixup_dirty() dereferences the NULL folio private
> instead.
>
> Fix it by re-attaching the folio private in btrfs_data_dirty_folio()
> if it is missing.  ->dirty_folio() may not block, so use GFP_NOWAIT.
> The new folio state has empty bitmaps while the folio, which was only
> released and not invalidated, may still be uptodate, so sync the
> uptodate bitmap with the folio flag.
>
> If the allocation fails, skip marking the blocks for fixup rather than
> dereferencing a NULL private, and attach the private in the beyond-EOF
> branch of extent_writepage(), which can sleep, before calling
> folio_invalidate().
>
> Note: syzbot has no reproducer for this issue.  The fix was only build
> tested, the race has not been reproduced locally.
>
> This patch was written with the help of an AI coding assistant (Claude),
> from the syzbot report, console log and review feedback.
>
> Reported-by: syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dd6f123d4060990f0f3ff
> Fixes: 0680cbbf39ca ("btrfs: trigger cow fixup via dirty_folio()")

[Severity: High]
The commit message is missing a Signed-off-by: trailer.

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
Can a failed GFP_NOWAIT allocation here cause a NULL pointer dereference
in btrfs_folio_end_lock_bitmap() during writeback?

set_folio_extent_mapped_gfp() only allocates when btrfs_is_subpage() is
true.  If that allocation fails on a folio inside or straddling EOF,
btrfs_data_dirty_folio() skips btrfs_folio_set_fixup_dirty() and marks
the folio dirty with folio->private still NULL.  On writeback,
extent_writepage() hits the !folio_test_private(folio) check, logs a
false "marked dirty without notifying the fs" error with -EUCLEAN, and
jumps to done:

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

In btrfs_folio_end_lock_bitmap(), btrfs_is_subpage(fs_info, folio) is
true while bfs =3D folio_get_private(folio) is NULL, so
atomic_read(&bfs->nr_locked) dereferences NULL:

fs/btrfs/subpage.c:btrfs_folio_end_lock_bitmap() {
	struct btrfs_folio_state *bfs =3D folio_get_private(folio);
	...
	if (!btrfs_is_subpage(fs_info, folio)) {
		folio_unlock(folio);
		return;
	}

	if (atomic_read(&bfs->nr_locked) =3D=3D 0) {
}

Also, if another partial buffered write or btrfs_truncate_block()
attaches a fresh btrfs_folio_state before writeback runs, the blocks
dirtied when the GFP_NOWAIT allocation failed were never marked for fixup
or dirty in the subpage bitmap and will be silently lost.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202040816.4163=
572-1-listout@listout.xyz?part=3D1

