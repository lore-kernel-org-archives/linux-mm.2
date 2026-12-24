Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25B4C606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 22:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rx4qa3pp
Received: by kanga.kvack.org (Postfix)
	id 38C0B6B05B0; Thu, 24 Dec 2026 17:53:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 316056B05B3; Thu, 24 Dec 2026 17:53:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1E25A6B05B0; Thu, 24 Dec 2026 17:53:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B0CE66B05B0
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 17:53:00 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2929D1A0C9F
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 22:53:00 +0000 (UTC)
X-FDA: 85580378520.29.1DBD155
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 7E3D220002
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 22:52:58 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rx4qa3pp;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798152778;
	b=O2YxaAmSaC636SHuS4TtAxtXWqaQ6gbCSnyZZKOlSs923gqyBqJSaaB3jDY1oZPzHOzU5m
	cOQPP4byLCAqJttl3v6ltqQmg87z8uRZkawgGCx8Gr2+QM1iZ6129Eh//9u6W/iQgxedMa
	WytaNHiwFtOCD3DAe1tYhvV5eBetWd8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798152778;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qWESz6CqKaaqGkKcrVNTrb8WvMM3+JINfNIIQ8sW6MQ=;
	b=5WLX3J9MdrSohmjReFHz+MUH2wgNh1bK7j4dnHvXN1Mbb/8l7S9NQKdn7LyXK9qzzYkgWB
	jEUvZHBrjuvpt8H0Ra/Euwokzi6VBI8oVdoHqKiEOoT8luCCmLFzM4nv1X6LYo0el6hQi7
	pvQskVVp7YSSjG2HGjgmKeuRfk38MXg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rx4qa3pp;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 999F842A42;
	Thu, 24 Dec 2026 22:52:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9231F000D9;
	Thu, 24 Dec 2026 22:52:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798152777;
	bh=qWESz6CqKaaqGkKcrVNTrb8WvMM3+JINfNIIQ8sW6MQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rx4qa3ppI1Z77k/SKQGA+h46SgOAECDsKMc4ZURo590G5oYmX4o2O1p/rLLxg44uC
	 Wn04sKnrLSbZtRfYiBGBS2qABMxLbWzv7KbWfHAs2wZgQprqMX4uzwqSkCMHZoL0yg
	 d9X57iQ8umS8PozzDQ+2QDWMqbBhTjU8AOrZFkqwxZ8oT3VPlEpeSpT08ujpaQCFyU
	 grncWOc+P8LttKUZWyOFSF///iVydKmeM57OHLIW2gsQpm2OzNieVI4Fs9HSdQiBFj
	 euTiuKt/PiCC89k50+8YwlaIIFwe/lXQE4CWoOe2SwXnlyFGFSHE8bw6tQE/LG2S3x
	 G7jFQJtBv0quQ==
Message-ID: <sashiko-outbox-287729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/10] ufs: reject directory growth beyond max file
 size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, jack@suse.cz, konishi.ryusuke@gmail.com, brauner@kernel.org, viro@zeniv.linux.org.uk, willy@infradead.org
Cc: linux-ext4@vger.kernel.org, linux-mm@kvack.org, tytso@mit.edu
In-Reply-To: <20261223225121.304-3-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
 <20261223225121.304-3-ndokutovich@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 22:52:56 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7E3D220002
X-Stat-Signature: a36yryk1e3xhqzf448zafoo7d56uzobf
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798152778-413118
X-HE-Meta: U2FsdGVkX181bYetsAf7gPV4vIiV89gMwhO9RahhXFJ1Ans6Gg4zvTLrLfnKBFcdQ01WwyKEMW14gNy5bjxocqZxbMOaKWY45lc4CEXGvfePpRjzgH88ycNucBlzvv4K+DuuI86bARhPrsT17chovFcpROGSLAUZiRtcC2ZcgLwG6RDeLSnfLSqGTsgy4o45g82wzNBHPsZ6FSbzYLuL7Jsiytg+xZLnmrkFC7Y1xVrbPeIlya1rnDDc85KJAGyLqj1PJcJgIseyjEebdIXh4PKXdZSacqoFsmKwul5h0DrLSxIHcGGBpR7GVSi1eAO3pLczOZm5GuSubSgOS5oeXnUcgoqpoz+yuoUiH6j71qQQDeFmiIsgEwmTrWvLOlhQE4GGiuF17an3JfDltk54h+qw9mwhGStPSkQa/zo9NloivGJlhlG+Bp6i3UB2EgNg6eFUN5mpqIQZCi5IwYYd6HpHT0UrB6Tv21lvhE63odAHbNfKLYiAkTpnaeEjgVAkm1kcqQDI3wle/hL3vamsUwPZ8vaelOv5wvfDGUQu5wai0c/nP+/VE804Pysb445+yAETIxnc+m1IyCsZ4wbo/IniXBFTp/ToMnPzRWg7mQXKVUIB+TqWvn1AkvfE8AllcNSwJj93tWU8RgZF2xZfYMKimSnaweIr8m1EuCb6CIWy5MHleoZlCQCwdvWl+Gqu/GmaqGAkQqNZFoyqTuTN0JCTptl8k1BnK5femri+K49eIeMjPuPAU9qP95RKBHHt4IU8H6Xzhq8HIK3EBeRlD5pz8RJTM7VW8hky0Cm/O8i6jybSeYGbEOlb87nloDDzy0FJ5nH9LoIWNlA4UEDt2PYKgyHdIQKYKTVH+5UoFHKziG3IgvEGFniWn3n2KF+MQ7dPohMvY6eIEF2QTuK2nyLHlP4II1qyFg8k8JEUH8ki8gD70wDNtpEJ/9jesxluTlEpcMM2ErtUFhMm0HT
 ulyCbnSi
 807bzIyRUvvcSnjguSK/2/p3myT6cfTsbQEHS1Rv9t52hr3yLi7Q4W86g7yyQ5y/RBxtqJIqmphc/BsPf6v5CyNP5R4Aukrrpx5f+7joHocADRYQwZPbjI2QR46p1N3wW8QwE7Dl07r+o7t449na6uM90pGESi3XjNJ45EamUvk639DVlFgnysm20zVkowYYjHfnc9lJjdNDbr8ppcNwkI7GOoXZVmPZdA339dAHnjwCj7a+htLRmDcvdwQ78CFb6zLM2gLyYl7iBClda6ftQ0UtTofm46uK6eq9jtDqV/sPEt7a5Kn1Ayn94uX6wygwQhHpxToo2VxRg6Y/jOSLVLwgVnpJ1CHLIWTBSS2d/b4p2j3uZ7TgAan7r1dumb6CoYEAkzqXdKGh87wGc3LZp9JGXDclUFO+kw+OyPpIYlQ61NLz6v9ANvIItP3DBLL3Qvj/CvosZpFY1Xut3fiUd+MO+/lPzWuuPuoM4BztPwuE5QGEE9uZWEYIfcwfF3+XsefiIGPe57MCeJpaSKrD4ep21WIjQFwsRC5UOVmSupJ6BMFxUQ0nYv8/8ErhZkfIn5w5xPbmbur8aKDb3fXIGHfTqjTBLiTTepU5edlhPW9gBsdJJ7/Ty885W9En04amF2xZ+7yacOpAQ18W0257DFVbPXxu4EKaRZbXbrYrVo1nZeRaewNj0linL3dyDTXKcx8LVAOxzVHjbztTiCKSELj8y7iYvlYXKy+vV/7Ljw/d6FIpWbdBMBXqNC3b+5yZsumxvbYteXtEuzaN9LeMZ6c8aR819FNbzOTqEIddnJHrP9UkHKwt5jNT6+4QpBXxoZUhgxndWVkQRm6Ro1iL5wpdHXQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ufs: ufs_add_link() caches folio at npages before s_maxbytes
  check
--

commit 159f067f57642b9b387db143bd2fe6500553ab9a
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

ufs: reject directory growth beyond max file size

This commit adds a check in ufs_add_link() to reject appending a new
directory chunk when doing so would grow dir->i_size past
dir->i_sb->s_maxbytes, returning -ENOSPC.

> diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
> index f23e607a3b2cf..0d73fa9d34159 100644
> --- a/fs/ufs/dir.c
> +++ b/fs/ufs/dir.c
> @@ -343,6 +343,10 @@ int ufs_add_link(struct dentry *dentry, struct inode=
 *inode)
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
Does this leave a folio cached at index ULONG_MAX when ufs_add_link()
returns -ENOSPC?

The s_maxbytes check runs after ufs_get_folio(dir, n, &folio) has
inserted the folio at n =3D=3D npages into dir->i_mapping->i_pages.  Even on
64-bit, a full page-aligned directory at s_maxbytes caches an unneeded
folio past i_size before failing.

On 32-bit at MAX_LFS_FILESIZE, with commit "fs: fix 32-bit truncation of
directory page count", dir_pages() returns ULONG_MAX.  A full directory
reaches n =3D=3D ULONG_MAX and leaves a folio cached at (pgoff_t)-1.

During ufs_evict_inode() -> truncate_inode_pages_final(),
truncate_inode_partial_folio() wraps *pend =3D folio_next_index(folio) to 0.
truncate_inode_pages_range() then sees start >=3D end and skips Pass 2, so
clear_inode() hits BUG_ON(inode->i_data.nrpages) if Pass 1 skipped a folio.

Checking s_maxbytes before calling ufs_get_folio() when n =3D=3D npages,
while keeping the dir_end check for a partial final page, would avoid
instantiating the folio past i_size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223225121.304-=
1-ndokutovich@gmail.com?part=3D2

