Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE82C606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 22:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfA3ThWg
Received: by kanga.kvack.org (Postfix)
	id C18176B05B2; Thu, 24 Dec 2026 17:53:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC83D6B05B3; Thu, 24 Dec 2026 17:53:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B05716B05B4; Thu, 24 Dec 2026 17:53:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 7AF9E6B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 17:53:01 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id BEC21C0CD0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 22:53:00 +0000 (UTC)
X-FDA: 85580378520.27.6E833C8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 26DAB1C0005
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 22:52:58 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JfA3ThWg;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798152779;
	b=PLW/82BaJT/xbrgyur1Q+MY8146zMUjGpWBwcI+/883TsLgX+4dNMecvdChpaGRlPNMhLP
	ZQw17sbxhhKDTAxmZugNyplAjm7bYucBYYKbCJ6k0TBqWNuZYQjfTHYsLISeqsPa+c2cQk
	0t/cyrqvYLawdU6xD1NOcqrNaRmWfzI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798152779;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GrZSNKgIxsCgsSHblViPONgUAiCXYQUs6YPj/tsyIIo=;
	b=vF33kUGuO3YcLCLze7AbF8t1j4QF/7GhUDEdOaO15NrSN8yTvt7GNyZdHdWI//redUp5SA
	2AK2s7ydQiLCr9Kc7sRJh6JHUCg+5kGixwHivL2Cy2JFwO3ORHx5qHZBJKsTLaG9aeCTtW
	NovXu2v9bQTsFDIWnr1uTCxRDNjFqZs=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JfA3ThWg;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A555660A66;
	Thu, 24 Dec 2026 22:52:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F387B1F000DA;
	Thu, 24 Dec 2026 22:52:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798152778;
	bh=GrZSNKgIxsCgsSHblViPONgUAiCXYQUs6YPj/tsyIIo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JfA3ThWgIcz1+rjyPuHIluvcGgurC9UpL2iqsHn3vGrmXfhpBrN1pA9FV2fRsbwvO
	 mq/w7HE5Fwimddfqle+QEfS1kiBpMsR4lccmtQKoMURGLhekZMgA7Flq56J/xUAXpz
	 32rLKunjTkCf5yGq9+ckM6UKTGIm7Fclw6WGQOVsQEOYEjGdJ0O4Tkfrvx9pe4S02g
	 nqMpm79rTfUqbcogy9opx3six5tQn1UKjwEnY9cRgjtukpTvDx/FGDa/IukUrB2i9w
	 eeunJPq2pCFdU/J2VjrV8luLqC/Chq5kIkym0ENs3UQk8JtKwsuJsz/P/4EMAvNJSG
	 MQnUG76T7VJgQ==
Message-ID: <sashiko-outbox-287731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/10] nilfs2: reject directory growth beyond max
 file size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, jack@suse.cz, konishi.ryusuke@gmail.com, brauner@kernel.org, viro@zeniv.linux.org.uk, willy@infradead.org
Cc: linux-ext4@vger.kernel.org, linux-mm@kvack.org, tytso@mit.edu
In-Reply-To: <20261223225121.304-5-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
 <20261223225121.304-5-ndokutovich@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 22:52:57 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 26DAB1C0005
X-Rspam-User:
X-Stat-Signature: srnb3qo5x8xuodigxyqh6k8ehsroddti
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798152778-290413
X-HE-Meta: U2FsdGVkX19Q4omxKiv2cTmejlcvAw3BmOPMJq8lLHXH4+ivnGdmHNgPx+XRSUL0EgV619dIHlxsM5teoUl23LTpb2cCC07h5lombYGHq09zRm7iDrNtot5NsWyiXnKwZ3oCcz+imhhsQFOgCDrarkbz3NgJeKv9i/SmXfZ5nuSoiderCs+t3pLcRG8O3HW85EOhHvzRImjo4jzpH3fT1Z7GohERjST/l6NdvCAJXTQkbAqx3Omj2l4BIzbTk4FdbVRnBYXcrYOvh1gHAyEFZRn8tllsvbsbL8CJ5dGTE/Cs3+v/Myy2L7+t4t25r7z/5IHuFBGCfHYWFjcQDwSGx+PSP1AbQhJPmSdrmDt7wRMXTwiE6ZRPVOCYz1wEtL7lJmTVjzFs8MM2hvY74XWsmbag9OvHnj9zE908FZkl/sSYNsuQ0hh640ZGjmh98C2M2eJ/Pc0FrZ60IUDXyBJINv5uc357tWso3OH3BHcsydCWMnE39BrA68b3NGh6B95I8dUIpoTHtstlKGofFhpXnBum0jY6LpU0VrS7EaSLgQntgSjPv/lkm2bO/RIX971oS+0LvVPKaYj+mlCepRQGeENxs1g3AE4+CsiYeU6aR7dZPc8iXbKieaSMi8b4Ph/VbeX4qPDxujnEjyPN0BRtkpeXnV7z/kIPXNNffa5QKsY4tDYk5MCXHdfbP6IuRGvS9MM99WpmCiXKS5gYZYReG9nyVYALvn1EkcRWjRg4he0viCdCBa80QjSFaRAviUJ4HTZTX/efq9T+nyz7gHj+1ft05AKrd6PZqZ3PATE+Q45sz8BwJDHIIJjbl1a0F0NjGyFau0MNg0gIEN5DMke5pVvGqaLzf8HHg+96Z76OEpHd7xvu4ts0OaONLhvsmRGna1Hrd4EronY3orL2c3cCRtOda0Eb1cdzwYni/SZxXcO4guPwxx7LMKbb/FUk1Lj5FbZp2B+rjzMRa0sT2FS
 taogoMjR
 HYByTPJvp/f0b3/NkKiEutUbVyb7dxb5JIoVGPjXvZI1gFenlwKpOxDhtf3tcjbqar6rpUFyRTu49/gey9EbOo2+Th3yz+H1+zZHfIFYdj1W7VDcAZNSxgTt9e/MUKN1RFIPETQ/ZyllRWLLRcTos3IJY6CxkgQHTVobfbrE5k8bb3AM3ulP5nK/+gpRBl4dUEZUT1XJA51rRKEIbifhpwlxegiNC948dw8TRUEry1LtFISSJwnxJN20sewsCcA6F5//2ArSSwsAJUIuCsDOorpUR7Nvtw/fteS1KjOhQoErt/UwtoBAzlrdt0qfxtRb0h+pp1cEgQsvxcJYjEaOBqG+aItttZpNd0p8o/6UUsF3C3HPsH38Ouetke+mL6FFcLMCkKupPSbaG3M/l3xgRIjtJ1A7Hq9avVBEe66xVOF9g/hIGKimR2TinP2ShfJqf83o8GaJVJm58HXMd2akpz34u7NETNFqpgugi6pct/Gfymw3Q8kdPH2F5ts8PiuuEmYKn+Taz6Nat0MyUi1Qvz2zGSJFIu5dyP3ZnViQ67AGbqlWvrkTTjh5C1W7sPknYNZCZjss8QXuhkOS2SNBj1Cdd6cSgCnd0spC9YuZ02AoCcskxBux70TnwNfTKg3rwfzgeELXVYOWqNloLCI/N00BGeUkTNgkJjXj3Z1bN6wxnDyoio+5jYH6vwy/aE7kn7Ry+h9IC6ZXODbnGgaqsCA+nuhYET1+kDaViiVgepdgn7XZy76h61snbje+tecVPiIWyD3tcNoljFYTLofg7Br/cTRzN+fES+PxuQBAwjyPj1UV8rjDLTi3wgTRRE0TTh88+bTtClR71WBNVDoRaz8ihKg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nilfs2: nilfs_add_link() caches folio at ULONG_MAX before
  s_maxbytes check
--

commit 23e3551ccc013236238c4dc90f2473ce96914e0f
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

nilfs2: reject directory growth beyond max file size

This commit adds an s_maxbytes check in nilfs_add_link() before appending
a new directory chunk at dir_end, returning -ENOSPC when growth would
exceed the maximum file size.

> diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
> index 30e2ffc13a33c..cfb51aeed3e47 100644
> --- a/fs/nilfs2/dir.c
> +++ b/fs/nilfs2/dir.c
> @@ -509,6 +509,10 @@ int nilfs_add_link(struct dentry *dentry, struct ino=
de *inode)
>  		kaddr +=3D folio_size(folio) - reclen;
>  		while ((char *)de <=3D kaddr) {
>  			if ((char *)de =3D=3D dir_end) {
> +				if (dir->i_size > dir->i_sb->s_maxbytes - chunk_size) {
> +					err =3D -ENOSPC;
> +					goto out_unlock;
> +				}
>  				/* We hit i_size */
>  				name_len =3D 0;
>  				rec_len =3D chunk_size;

[Severity: Medium]
Can nilfs_add_link() still cache a folio at index ULONG_MAX before
reaching this s_maxbytes check?

On 32-bit kernels at MAX_LFS_FILESIZE (npages =3D=3D ULONG_MAX), once all
existing pages are full, the loop calls nilfs_get_folio(dir, ULONG_MAX,
&folio) before checking s_maxbytes.  The out_unlock path returns -ENOSPC
but leaves that folio installed in dir->i_mapping at index ULONG_MAX.

During nilfs_evict_inode() -> truncate_inode_pages_final(),
truncate_inode_pages_range(mapping, 0, -1) finds the folio at ULONG_MAX
and calls truncate_inode_partial_folio(), which wraps
folio_next_index(folio) to 0 and sets end to 0.

truncate_inode_pages_range() then returns early on "if (start >=3D end)"
without running pass 2, so any locked or writeback folio skipped in pass 1
remains in inode->i_data and triggers BUG_ON(inode->i_data.nrpages) in
clear_inode().

Checking s_maxbytes before calling nilfs_get_folio() when n =3D=3D npages
(while keeping the dir_end check for sub-page chunks in the last page)
would avoid caching an out-of-range folio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223225121.304-=
1-ndokutovich@gmail.com?part=3D4

