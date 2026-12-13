Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EA78606A31D
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 13:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2We6YKO
Received: by kanga.kvack.org (Postfix)
	id 4A5E36B05B3; Sun, 13 Dec 2026 08:58:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 431A86B05B5; Sun, 13 Dec 2026 08:58:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 343316B05B3; Sun, 13 Dec 2026 08:58:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id ECE466B05B3
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:58:29 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6F1081C48B6
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:58:29 +0000 (UTC)
X-FDA: 85539114738.13.FD0B0AE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id C870040002
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 13:58:27 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G2We6YKO;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797170308;
	b=NQSGsrzDeOaa+iQkfApy3vbETy3OpGOGwMPH4kp2LqiU+vpAKuF4c9ktozV/CsIlKLy1/K
	MKAGVyN84GZJ+iJBaFvAOxjNP8qXF3YRgXcIccWmYgYrficQadJ4LvJgTKlJ0+QmPTl9J5
	aZ3HZddNatrd9x+dKwZrZ8/TvJEdYN4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797170307;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rAIQ0b0W7j9cFovCCypnNp4dfgwjTmbaW9aLr97mY0A=;
	b=A6XIhfi3dZaYRuz/B9gnIqlDZyhl/813+fUwEARg4swFCyLEWt0Gh+x3Hzbrc0/33wOSSV
	devY0ktcLyrxrzHA23kYPZ61yxxlDi6hMvGtCo9H7FKTYmQ5YUolqW6OJFRebxtmRfAO+8
	NASwl0DQN4UJ+7Dt2JjV0sby+B9tvXo=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=G2We6YKO;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 182F66121A;
	Sun, 13 Dec 2026 13:58:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8C5D1F00936;
	Sun, 13 Dec 2026 13:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797170306;
	bh=rAIQ0b0W7j9cFovCCypnNp4dfgwjTmbaW9aLr97mY0A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G2We6YKOabJuYGwTVMtcaKzScqIO6xod+ahPN9W5gV0S14L3n+P65bIc/8FQyqasG
	 mhquOK3B9QRaS/1L7w2H+6JDApDXUieySaVJAswx6AltXDS+TzYNIgx/8xp+LaJMFx
	 LHcfUNYDsZ9qd+hBrHHHIlUAUDs4vqT1WzEChmKMcIb9sFjJNIYrcwM4JTjUxqdMUB
	 gMOeb3/oM1LwTSusJMFIIoF038GgRTtSeb0v+GB2FGSVGdWGPs5C5qt735zkmchw7+
	 PBrxUhxM/nUvJXtz/F+Bc9miBHOTslfMtH8lHUiAZOkycjfYOFRb0zCHkf/jQVlYMv
	 S0DYR8REBycBQ==
Message-ID: <sashiko-outbox-266837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Lusk" <clusk@northecho.dev>, "Christian Brauner" <brauner@kernel.org>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul
 Lee" <hyc.lee@gmail.com>, "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>
Cc: "Christoph Hellwig" <hch@infradead.org>, "Michal Hocko" <mhocko@suse.com>, "Andreas
 Dilger" <adilger.kernel@dilger.ca>, "Baokun Li" <libaokun@linux.alibaba.com>, "Jan
 Kara" <jack@suse.cz>, "Ojaswin Mujoo" <ojaswin@linux.ibm.com>,
 =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Zhang Yi" <yi.zhang@huawei.com>, "Carlos
 Maiolino" <cem@kernel.org>, "Andreas Gruenbacher" <agruenba@redhat.com>, "Sungjong
 Seo" <sj1557.seo@samsung.com>, "Yuezhang Mo" <yuezhang.mo@sony.com>, "Zhan
 Xusheng" <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, linux-mm@kvack.org, gfs2@lists.linux.dev, ntfs@lists.linux.dev, exfat@lists.linux.dev
In-Reply-To: <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 13:58:25 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: C870040002
X-Stat-Signature: xjpdwczb9yijsyqn38z3375s37n48emz
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797170307-626119
X-HE-Meta: U2FsdGVkX1+ihi7l53mDC2jnYhIjPl0AFkJY4PFLN8bbcuyJjFV3c17bO0un8FDgdPF6EQrgwtztqMy30yy1kAQb7mz3O5W4tFNXy+eV1ihzsxbCfLz8AZIXWUIk43CBexhD9VMmQo/TjaFRK4p6H1Im9itlE5dzqaGk4m5TB+DDahpIzs46jpLqgdeMrmE9gA7qqeY5Vx6cJPH3hkJt0QVqNzdkp6nEcUwi/TF9ZYKofWRfn+aHKpP3kO84odfmDCarWe2BMtqIhpcUWW8tmZJ2IWBwEIvYp1sb4eXf/5tLbx3s9eKHo26wHMwyruduHxSsELFIcvMH0qMzgA9j32Gg72X7I8DXpHn2m/DoveVcO1qtEP3zUgWrPBcOdWxM64X4y1MZKsvl0KLR1PTZ77Y1xUshesrTVwRWhbAIgR3lLfDENg5yDdH+NXBYum6PwgnwnQ0jH3Rs6xr9atF0jrcdYfoWCA83SmHPL7jOA/ww/NQLxh1Waj3bb2+SiMGmyC+uS+O4/KPk0k+DK5J4Z/ejZQqh69psK5L2LFcH8AzyW6OcaTCiLHN+t3d2Jsi8rz6h5lr25OCEK00HALxZthabXfHmZdfD6D7HIxXa6dh9WfSEz7xcaISpJ6p+L+tVxsgo4B1nzrSk3hW0zozISvbSRtnb63AF4sgdSaKkX/Yvw7UzFuAmbkXpyfcFxhJRccf6i47Vs3srmq+rQNgaLx+4vIxtnI1DdNowDlLkQZaqNTtnh12pV/qxgXVJrMM91W+Xv8PQGXW/H+LsOk4wknl3ZRh8wrraJhHOGps/qyp6NUMRxElAEB0/aK3aeMOdqW2/9lcWmQDowHLuUzmQqDvPgbqWYN19TgSFCXC7RwoI2o4REsaByaI9/UxQNeZZt55gPUw01INhJer5YOtSTFSOQWR8UHfqN1SUclvFrAeyaVGYHaCEyWuewva9zXE8ibsK6WjJSzzvCTHpu08
 qoDsYEU+
 IIxZSaPNEuhV6J2v/wr4a437lAwt6dbZBi5dC+/bP4/vgHkWDDsIYjSl/G44jpMOKRt9jl8EccugIB62vY04q6fYcxaTS0fzIqVZNXSl8DiZCgCSz/k44rN3xzmCuMW2Vp05kQh5q1L1OLJoKrZtI21Mbk2wuiUnbnG4OzqtbUYVehli6CKEqbegowq2k6xIxGKDV4nyFsHctDphYlruhhSVQ3y/WII8djuqkdvX3XffArBhG3zgzUgTTU/08xD1DbGTyWMFRZjIB0nEFt5hCp3HWypYo1TZsmmHjh9tq4y0B+JvppK/LDwWLtldlpxtxtBu+EWryv4OpyHVSBliPK7yu/LdgPcL9gtvIYFYzCPWxQVgCOqX7n7m+yLsHhnnmGPpgQ9sRb7v1Psngip7QllaaMvBfluUeyEiVEr25Y0Ajl5zEAa98sj3RWvZz4pmqYcS3uPx9neIfkUZ9p8RBXBLjnHA8+s1qRCMQw9QtGRt8GFo0MT3gNzxR8B5eLK+wIyvndAXSjb+ZbDNt7HznMRFhW0qqTG3eTSHmXEGYws4Bg2CMpKHlxhflmXs4sTg5K+mg0bMbvlw3QoP82yi/2iAsnY83CskjXb91uIU3VCZgby/n3QaPtJ3g3MKaO7/UsqxW9AvqksTIUMrLzqauo6hH1XsD4Hd6OysDeOd0Ssizjyq31qnfzZo2EoL2cz7clqDJN/gzXRL0nq2L0ol9Xgg7QdrjAv0pkekVWgxo1STNQf9AwKc70Wqigi4zdxRjBnhLk+WcOwXuaBZ5IK3tzMiwsTbUn1f0h1HJsA9nYyUE4hTyoKlYitK/UsRHdMjV5YMdL+ZX+/JHYQg5mbvmH0DkLUw9TMPMGV8oQ2TtSXJTZz4TO6X9qowSfd1SRr0MsKf6mpwpH/WBuBrkWstFJbHeupBKPv3AKt4lHkyLvA823ZdsPXBSVssrb05F05bOBbXTWASqtdMThk8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ntfs3: unkillable arbitrary-range zeroing in ntfs_fallocate()
  punch hole
- [Medium] iomap: disabling fatal signal check makes XFS bigrtalloc
  zeroing unkillable
- [Low] iomap: Fixes trailer cites ext4 commit instead of d1908f52557b
--

commit a3e37f3f515a066e0e4b05d44e2d6a5dd4017de3
Author: Christopher Lusk <clusk@northecho.dev>

> iomap: don't stop zeroing for a fatal signal
>
> iomap_write_begin() returns -EINTR when a fatal signal is pending.
> Commit d1908f52557b ("fs: break out of iomap_file_buffered_write on
> fatal signals") added this for large buffered writes, but it also
> stops zeroing.
>
> Zeroing is usually one step of a truncate or hole punch that can't
> back out. With buffered_iomap, an ext4 truncate-down zeroes the EOF
> block after recording the new size, and the -EINTR is reported
> through ext4_std_error(), which can remount the filesystem read-only.
>
> Skip the check when zeroing, unless the caller used
> iomap_zero_range_killable(). Writes and unshares keep it.
>
> Found by LLM-driven ext4 concurrency testing.
>
> Suggested-by: Christoph Hellwig <hch@infradead.org>
> Fixes: 68738d77ce86 ("ext4: implement partial block zero range path using=
 iomap")
> Signed-off-by: Christopher Lusk <clusk@northecho.dev>

[Severity: Low]
Should the Fixes tag cite d1908f52557b ("fs: break out of
iomap_file_buffered_write on fatal signals") instead of 68738d77ce86
("ext4: implement partial block zero range path using iomap")?

Commit 68738d77ce86 only added an ext4 caller that exposed the problem,
while d1908f52557b introduced the unconditional fatal_signal_pending()
check in iomap_write_begin().  Citing d1908f52557b also helps stable
backports for older trees already using iomap_zero_range().

> diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
> index 9bf7eed9b2b8c..21432a7a2692d 100644
> --- a/fs/iomap/buffered-io.c
> +++ b/fs/iomap/buffered-io.c
> @@ -1045,7 +1045,12 @@ static int iomap_write_begin(struct iomap_iter *it=
er,
>  	*foliop =3D NULL;
>  	*plen =3D 0;
> =20
> -	if (fatal_signal_pending(current))
> +	/*
> +	 * Zeroing is often one step of a truncate or hole punch that can't
> +	 * back out, so only stop it if the caller asked for that.
> +	 */
> +	if (fatal_signal_pending(current) &&
> +	    (!(iter->flags & IOMAP_ZERO) || (iter->flags & IOMAP_KILLABLE)))
>  		return -EINTR;
> =20
>  	folio =3D __iomap_get_folio(iter, write_ops, len);

[Severity: High]
Does skipping fatal_signal_pending() here regress unaligned hole punches
in ntfs_fallocate() into an unkillable, arbitrarily large zeroing loop?

Commit "ntfs3, ntfs: extend the initialized size with
iomap_zero_range_killable()" converted ntfs_extend_initialized_size(),
but ntfs_fallocate() has another call site that zeros from ni->i_valid:

fs/ntfs3/file.c:ntfs_fallocate() {
	...
	tmp =3D min(vbo_a, end);
	from =3D min_t(loff_t, ni->i_valid, vbo);
	/* Zero head of punch. */
	if (tmp > from) {
		err =3D iomap_zero_range(inode, from, tmp - from, NULL,
				       ntfs_iomap_next,
				       &ntfs_iomap_folio_ops, NULL);
		if (err)
			goto out;
	}
	...
}

On a sparse ntfs3 file, an unprivileged user can allocate a large range
with fallocate(fd, 0, 0, N) while leaving ni->i_valid at 0, then punch an
unaligned hole near N.

Because ntfs_iomap_begin() maps those clusters as IOMAP_MAPPED for
IOMAP_ZERO, iomap_zero_range() loops page-by-page across [0, N) under
inode_lock(inode) and filemap_invalidate_lock(mapping), ignoring fatal
signals and risking OOM reserve depletion as an OOM victim.

Since attr_punch_hole() has not freed any clusters yet and
ntfs_iomap_end() advances ni->i_valid incrementally, this call site can
back out on -EINTR and should use iomap_zero_range_killable().

[Severity: Medium]
Can this also make XFS realtime hole-punch zeroing unkillable across
nearly 2 GiB of pagecache on bigrtalloc files?

In xfs_free_file_space(), xfs_flush_unmap_range() invalidates the range
and bigrtalloc rounding can leave nearly 2 * rtextsize (up to nearly
2 GiB with XFS_MAX_RTEXTSIZE) unpunched for xfs_zero_range() to zero
under XFS_IOLOCK_EXCL and XFS_MMAPLOCK_EXCL.

Because every folio must be freshly allocated and balance_dirty_pages()
stops throttling when fatal_signal_pending(current) is true, an OOM
victim in this loop can draw from OOM reserves while stalling exclusive
inode locks.

xfs_free_file_space() holds no open transaction and already propagates
errors from xfs_zero_range(), so that path could use
iomap_zero_range_killable().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-ext4-ei=
ntr-v4-0-08bf52277046@northecho.dev?part=3D3

