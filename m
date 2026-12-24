Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2F63B606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 22:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpGIK9X7
Received: by kanga.kvack.org (Postfix)
	id 2C9656B00EF; Thu, 24 Dec 2026 17:53:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 279BA6B05B0; Thu, 24 Dec 2026 17:53:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18FCD6B05B2; Thu, 24 Dec 2026 17:53:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id ACCA76B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 17:52:59 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 16342A665C
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 22:52:59 +0000 (UTC)
X-FDA: 85580378478.21.27AF0D0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 59C20C000B
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 22:52:57 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WpGIK9X7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798152777;
	b=30/Zc86QSJ9PpwmbQ7scz/ozB+YihhjioMWdPgvRxJaCPR/wANnmTOUnvedhaPNkkGaz4K
	9kFw48PTRLS0kvDS1UWlT4QMil0m4d3nfklhfCsTbRg4g+Ei3veU1H9x9GYODO5iDdwWDM
	ipM9D85uI4GD4vaUpYrBpYMwQ2UzL2U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798152777;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VB3QY/uc57eMIH3v3feh9DyLYHE41uHxhSaSBFhh/no=;
	b=0x2tHfw+Kt4fhIAt/yC5WiCvlVI3PtZ7PgfAe8RR0Zk5Me2YxNflVlZCIu4Bro4HnRUTLi
	Jg4K2lIf/MuV1uxgwVD2F0bIaSITUiXxxJtwYdebF4y8dcp3lKZWNhuSs++gF7nN9DGJ3F
	2IMdlKesmOPen/PjKwTr5tdndmeQbcQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WpGIK9X7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E0D85605F1;
	Thu, 24 Dec 2026 22:52:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB551F000DA;
	Thu, 24 Dec 2026 22:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798152776;
	bh=VB3QY/uc57eMIH3v3feh9DyLYHE41uHxhSaSBFhh/no=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WpGIK9X789PQI0D+8BTIr3yVdvyhs0V69HJGecTZsOp+962dvMHrC3TYF5VWqY2C5
	 b0Gb3QojYKgQP8sJKP6kYkIV+FMBsrug4ya8gDpE2Ts1e7Gtriu09Zjunq11hfaRV1
	 W+m/nWBsXMbhqRw0LiWr/qlqSDn0KyJdSzLg/5UIxUsHmlaXIlKwoPtfWsqyQ9KAnj
	 xeTnYHAKKcbY6RLC3Q0Mho7VMmhIkwDYC2Th7kf26HbdhPkOVeRCeaV1grHCjw9s4A
	 wBITS/2Q1IZQhyhe08D/IjqztNorL3C6Z4/WnZuAYANqNkh/q8q1/tHmvm42tS0AkA
	 kew9He45Tc1Jg==
Message-ID: <sashiko-outbox-287728@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/10] ufs: fix 32-bit truncation of directory page
 offsets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, jack@suse.cz, konishi.ryusuke@gmail.com, brauner@kernel.org, viro@zeniv.linux.org.uk, willy@infradead.org
Cc: linux-ext4@vger.kernel.org, linux-mm@kvack.org, tytso@mit.edu
In-Reply-To: <20261223225121.304-2-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
 <20261223225121.304-2-ndokutovich@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 22:52:55 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 59C20C000B
X-Stat-Signature: ccurietrotrhjjrf6gfo6jh39nf54uag
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798152777-846970
X-HE-Meta: U2FsdGVkX1/0WhnYARJ5Q+ZKL0V+vSydjnXsylLFbfYxorQCqpT4Cjd6ISlMjwWDk4KSfG+daDGsIOxUwOlKMjQV1pOUHcaup3QaI/kvF4csiFHFSvHywustdaenQd5UVTuCcNih1fyPpm/do/tSmQ64dF+JyXD84HzJa2vd4xSf2dfrOm99gPxEDUySFP3n+CRVeXPDibMac+U+FmQCwY+ak9JQ60QsAwgpS6L+S8lAZW48oGduXs5ilhdi9f3SFM/Svij5z9qp+B15KBSdA7gnqXEf2S2hcvtqVFCgJdft0ZQKzjVDwd7imdO4M7vmn+V/a3Oztw71azfaaSIZZjJ0usKlzW+XlKBqdhYV0wOgR7hbqrbHcmUbJpcUI5ze/VJPQ1GzRXdoRvpcecL9k/SAYhUG6XSCA3wT/aRrEKhVixRK1PEx12nIHzFX5iw4umiL+3o6+lImCnVZvWseqVUdD3UUg1R5MirUU1fIYpZbj+2e5YtEMgYm2hZYEHRid8v6yrxhVJWMwOrs0mQHQMHbvZvWNVMmjHUQG/45oCILk+2kWxLN0EagLZsCgIJb0GF6hlubPtwNOpqVbf+In/auxPvJzb7ePn+5IXIAJQBdfsmX6dUhmZCCKo8rkw2+/KJ83uFpZKRzeij6hxydScUOM8ALmaDT+iJ+HKgICkf1K3uC41iRkpOa0LmgmSHdjmH3xLSdiqNgpcYXN08ZhJg9rt3L6MDJSXoIKRdDuBDFS8DailwiID4+vzHSJULa2hIPS6uPaSvKjIkkKiiuYcWJpTGjXZ/+C2gwerZxqueI6HTxXighMOFpqZzB22ol3u9402nqFMZ3/j2R3AB18CPd4OY+BlefNUrdMghZzyKUEP0FD2wUfRVS4z+3NMmy+O/n7+M/ia6ZFbONnJDAMxTXxExSEmoLlYvFjU5dhKj2SIPJHhc4xPEKiWKHLHzbCgJlu8/m95lrWZdAePF
 jjenYvTZ
 3X7cIJjv/x+sieQMYpRuuKc6YHPkoV7OCpBat2ZgL008zmdps2EIfXTX8NqLHDfQou+9FuBKcwzeItIHaoCufoUp0UlK1NJN6SRyYtEoU115XGoQvX2XM3GgZkwavMGbf3SeLpxJ+2+xhvYrfvGro/+QknDTHNpx+taQc4wugSGwMPEcooX6/RJifJIU2fR1CsRaC4QQJnVpp/oEjUdqGP7HHvvTDoK8ysk0w2pNRYy6jC/O53Tv0FGy+liBDh4LJ1yxTZFjEgx16CFEfTtIP//cfVesChEziPu+7qBLkfsjhEI4+AnCeJ1V7LIgPUmwgx8thpC8LuDt91+2AJjraGNOVCFwb/rQoY0CywEhVy8+xaX6r1Qm3+JpkIXaFdUK718PxGW26nbcgcXu157r+lq+q6VKXfWLFWmRtKVsZcCNlGY0N6qNr3b9CHaFajsI6Kck/IN4VhvPFg/6PBYC+c9bubTxTB7K/zxFXurUQbn5Lt/AEsYJcjc+AVlCUv2D4HEgiHPR+ipO03C3DYPRoRFgj00HTcoDU4FC7L3LdKTFBNrcLyOUlcY+ML5g0yiGTMi4xNtYITDD/rrk+rheem5Nn6bH6/pJeq46MjLgFqDsrW/TGo8ohnEFuiHPPFHcNdfQCxtr7zpX2noDDizGJl8UneOpzQY1loxO3ekzKS0EiKahFUKh9W/jBJ2JEOtkIaWpcQuW5Y5AOuHhxjQ4qb6gqRAvAaZN5kRerV80FvmjSohSAZ2oRlkqrrI+4DUvm1cNbJPydGEYhAmt4rl2qlk0V2D2mEUF4H2YAuXCaQXjlzDzx8+yXsyG7qjf+32n7pz51Vb8n5ciygO38NNAF1TOfQQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ufs: ufs_add_link() installs folio at ULONG_MAX index on
  32-bit
--

commit ced55304be77279451c3f199fa4c4367e608804d
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

ufs: fix 32-bit truncation of directory page offsets

This commit fixes 32-bit shift truncation in ufs_last_byte() and
ufs_readdir(), uses i_size_read() and i_size_write() for directory size
accesses, adds bounds checks on directory entries and debug prints, and
rejects invalid directory sizes in ufs_iget().

> diff --git a/fs/ufs/inode.c b/fs/ufs/inode.c
> index fec701330d67f..e653f04851354 100644
> --- a/fs/ufs/inode.c
> +++ b/fs/ufs/inode.c
> @@ -681,6 +681,12 @@ struct inode *ufs_iget(struct super_block *sb, unsig=
ned long ino)
>  	if (err)
>  		goto bad_inode;
> =20
> +	if (S_ISDIR(inode->i_mode) &&
> +	    (inode->i_size < 0 || inode->i_size > sb->s_maxbytes)) {
> +		err =3D -EIO;
> +		goto bad_inode;
> +	}
> +
>  	inode_inc_iversion(inode);
>  	ufsi->i_lastfrag =3D
>  		(inode->i_size + uspi->s_fsize - 1) >> uspi->s_fshift;

[Severity: Medium]
Can allowing inode->i_size =3D=3D sb->s_maxbytes here let ufs_add_link() in=
stall
a folio at page-cache index ULONG_MAX on 32-bit kernels?

On 32-bit kernels with large block sizes, sb->s_maxbytes is MAX_LFS_FILESIZE
((loff_t)ULONG_MAX << PAGE_SHIFT).  After commit "fs: fix 32-bit truncation
of directory page count", a directory of that size has dir_pages(dir) equal
to ULONG_MAX.

When ufs_add_link() reaches n =3D=3D npages =3D=3D ULONG_MAX on a full dire=
ctory, it
calls ufs_get_folio(dir, ULONG_MAX, &folio) before the s_maxbytes check
added by commit "ufs: reject directory growth beyond max file size".  That
inserts a folio at index (pgoff_t)-1 and leaves it cached after -ENOSPC.

Page-cache index (pgoff_t)-1 violates the MAX_LFS_FILESIZE invariant.  Duri=
ng
inode eviction, truncate_inode_pages_range() finds that folio at
lend >> PAGE_SHIFT and truncate_inode_partial_folio() wraps end to 0,
skipping pass 2 and risking BUG_ON(inode->i_data.nrpages) in clear_inode().

Should ufs_add_link() check whether appending a chunk would exceed
sb->s_maxbytes before calling ufs_get_folio() when n =3D=3D npages?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223225121.304-=
1-ndokutovich@gmail.com?part=3D1

