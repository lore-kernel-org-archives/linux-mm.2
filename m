Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BC3C9606A325
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 07:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxvIBUpO
Received: by kanga.kvack.org (Postfix)
	id AA71D6B05D8; Thu, 10 Dec 2026 02:23:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A57046B0660; Thu, 10 Dec 2026 02:23:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 993F26B066D; Thu, 10 Dec 2026 02:23:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1DC436B05D8
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:23:15 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7611B1A0184
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:23:14 +0000 (UTC)
X-FDA: 85527232308.08.F1D7B52
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 6BCB7140009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:23:12 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hxvIBUpO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796887392;
	b=bkg+aOT7dFR0ojUAicobjcAMWCs3TNMRHucYf5PY7Gv38D4ND5TvLpz5V7FbXIG/aSacqZ
	QrFzNWbo1hqUqbIa4ZHmdS/zKcQXQ6UpTiS9NqyC0PvpujLXDZ6tzU7er7NfM7dBzcJuA8
	xI3NujE3txnYFgnGih0o8Cj3JgiF+Zg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796887392;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rcwDDb+EQtpvgO4R5MLeNJHbhK87vu2pPRqJxI2LLHc=;
	b=6aJKeAGkc1Bs2U/wVmn4uplZPnQMy+UXm2b7+66kcqQNH7DzfnqtP5iuUedp8lcevk9ctq
	SJbK7THDp192jvzp/zJQL9+oc1qYP2+a79Va6TsThxmozhh7XuNLxcSGWMI5dMvEZVhrVc
	g25xZTKOmZ4FH0Jao7WylV5searlgiI=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hxvIBUpO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 69350412DA;
	Thu, 10 Dec 2026 07:23:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CB361F0092B;
	Thu, 10 Dec 2026 07:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887391;
	bh=rcwDDb+EQtpvgO4R5MLeNJHbhK87vu2pPRqJxI2LLHc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hxvIBUpO126sDoCNjVJ+QqXANyBqrw7cW0+q48yJC4E3KS8nWDoQoGL0N2qaMMnGA
	 9gGE/Q/KStEgjBIPL0LcCiB8f8gPiS497/iWADZYugJk6LzNqqT+DIzwGMwVbsfS+R
	 vfo26xzg4vR0+02e8k6AQT2tsSqFE8Cj4MN77BHZylJr76SlW6WSKiyfPMPWR8qPKh
	 eCLFmCQ5qofjoRV5Hcq6ow3zwnKkDEcPBX1yI5m/Sa0bu7ZIwvJnR7slJU4vRNTN4r
	 fgZs6mwThhdP6Zf+9LWslX/+ayiovnTcNZyh/MDwyezhJyiVuXZf4k8ZB7aT+QsfUh
	 rbYke6vpVUEEw==
Message-ID: <sashiko-outbox-260397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hugetlbfs: fix symlink creation always failing with
 -EINVAL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yili Zhang" <zhangyili01@baidu.com>, muchun.song@linux.dev, osalvador@suse.de
Cc: david@kernel.org, linux-mm@kvack.org
In-Reply-To: <20261209072244.1614-1-zhangyili01@baidu.com>
References: <20261209072244.1614-1-zhangyili01@baidu.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:23:10 +0000
X-Rspamd-Queue-Id: 6BCB7140009
X-Stat-Signature: oq65kupn4fgssk8emrjbeiqmxgah8dkr
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796887392-493034
X-HE-Meta: U2FsdGVkX198HiHbwd7PxQt73N2ZqfQ80MhCMbkJ9xbmps3c8zmHLfpA2wOUKznkxnr0qvH+uqdPoO+TTXOfd0WFiZ9LRpUX93gkonBHCcPRQsw1WbqLGE0sb/QiQocFIrlyxBt8qlOD10hYy+McLMoSxwGhirhvyXN8CoTzDezzUrvjuMWjODvawso1kC1MpKoi/nX8AW08GKGL/RNrfkKR7VDYYkdTR7cXrDFm7BUa8l0M832lO145KzrIWGShdek37W5dY94v1c9G/CHDw0pdUnFroJjmnAy3qVYFU873kV5Jl3uOuf/kodclWU5oeB+2pyRQ0fBafYb+yOaEbCgv4OwSb+9xnedIoNiwh0gd0SyR1e8M/4ffZ3vm8x/1foOLuR/nc+Npnx9T2YGyg5jiEEH92clkfHoxZm/HG9CJvFbULA2oGMdaKcBEjiziLLnwr27HJm/4CuQWU/MV1oi+4+m3ZXu3W+z0kp7CFhIhs34oRQVtquK2AH6/OLC3o7fsy/WWukp0ptZMo6oS0Lf09W+fGUIYNV+RwGUgZzW/gBTBhulcGxVYSjz9NeTUWhsDNxKr0Na1Wx+Nck/ZjtSmHfp8qFAQt795xXF9hqED167NwYB5lzjX7oDAYGLeyKbVIcm7oPd9rZs0QmXELPDrOGomujEMZy9SeO3ZzyQpshJg1oPb3fRxNeO+8wa21DbRW+htbOi7JHptm18/X+yiVJ2lRa4XFof/OqJkDjLPlpbu8dknPsJbaNe0eF7EjGYknVZ6FyWrjDN4WxC8Q8AlHT5DEcFJjijgHsW4CDutMuqV5G6EJuF48JlarLQELX6+TjAXKvEKePwJgplBRg3QTnDs77UiVIZaoZQoaWvqj6NnI19WYClYywQ9xNNr4XlPIV1mWe17XfwNF39f2xLCq2yxeQexlydXGxua3wpPmcfeEo0Tcy+qlrl3TkZp5AA+q2vRjXxb9QVRiXI
 /9w6E1oI
 23Fx9wTY9WFyFxPg8+bqqFNcV2GVg11kIC8//qGd7YAyBWF26noBAnzEP09tPMMizqB9T/d7MMMVvYSEVFp9ZR6nHys7KrfYgE+TGTzm9LJDSUFRPZTFiun3uDcPLCVUHmoExiLnhtKn1VuzWaw5SRgpBEoZFw9vsuNIxcAhTn4pzIOy03XzlfhUvW17Fc3kUzbORENQ8PQ6Rm9mVH6VlS/E4jabuIo9j/p99msK7HFERP22Xe6StMN6CE5vCB9G9S4szPCG7Hw3wuKU/vrSrWx7mUvArpCtppwfCSY6y4YDVVBAoLMGy1vEH+76GZ7s/9MzKLZwoxTZM4ioleXVvx62a+vMl80RAOXhopo+I7MaJLpGNBz7UHfpcSsM8JrBvmMEerO/30D7d7nfCxEBXC6cKCwGRuywCfjsNicSfNswwaSjlmHkV8HIaWsK8sLP7YIYFueQ2AQbrcZZdYPj1ZuV8ZcSBKDhoLyRYNhJFdjE/+QXOp3Qci8GjaZSDaqKe3suKouy0lc6ymXcnhDWXdWiFZPjzguURBAzP2sOopQGCjivqsqdwAQEoVsZSpsc/BEPnq4l0q7nPhNmzH98nYAwBw0Bs0yjHfVsBVYCcf7dcw5/xt73i0Emk/9sJDUN5lrqWDhRLkF9AWwNA+8f4N/NA3ZmFwCG8kHIvg4FZ48Au7LVGJlrY8gBjp1UxFv30FHOncmZJMpZ73MHNWtFKXf6W+aytB1MJMgE/h0O+LAzyHsjJ7Ndyod5Jc9leRVtHNjNPiMB7VMBy5SY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hugetlbfs: hugetlbfs_symlink() uses GFP_KERNEL instead of
  GFP_KERNEL_ACCOUNT
--

commit 85554867f0d13f5d5b4319b6bea3b3ad001f413e
Author: Yili Zhang <zhangyili01@baidu.com>

hugetlbfs: fix symlink creation always failing with -EINVAL

This commit replaces page_symlink() in hugetlbfs_symlink() with a
kmalloc'ed symlink target stored via inode_set_cached_link() and drops
resv_map allocation for symlink inodes.

> diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
> index 5d9ac7bdb868c..db652e5a7e724 100644
> --- a/fs/hugetlbfs/inode.c
> +++ b/fs/hugetlbfs/inode.c

[ ... ]

> @@ -1030,22 +1029,28 @@ static int hugetlbfs_symlink(const struct mnt_idm=
ap *idmap,
>  			     struct inode *dir, struct dentry *dentry,
>  			     const char *symname)
>  {
> -	const umode_t mode =3D S_IFLNK|S_IRWXUGO;
>  	struct inode *inode;
> -	int error =3D -ENOSPC;
> +	char *link;
> +	int len;
> =20
> -	inode =3D hugetlbfs_get_inode(dir->i_sb, idmap, dir, mode, 0);
> -	if (inode) {
> -		int l =3D strlen(symname)+1;
> -		error =3D page_symlink(inode, symname, l);
> -		if (!error)
> -			d_make_persistent(dentry, inode);
> -		else
> -			iput(inode);
> +	inode =3D hugetlbfs_get_inode(dir->i_sb, idmap, dir, S_IFLNK | 0777, 0);
> +	if (!inode)
> +		return -ENOSPC;
> +
> +	len =3D strlen(symname) + 1;
> +	link =3D kmemdup(symname, len, GFP_KERNEL);

[Severity: Medium]
Should this kmemdup() use GFP_KERNEL_ACCOUNT?

hugetlbfs_inode_cachep uses SLAB_ACCOUNT and VFS accounts dentries to
memcg, whereas shmem_symlink() only uses GFP_KERNEL kmemdup() up to
SHORT_SYMLINK_LEN and falls back to memcg-accounted folios.

Here each symlink allocates up to PATH_MAX bytes of unreclaimable slab
memory outside memcg.  With no default inode limit on hugetlbfs, a
cgroup-constrained process can pin roughly 4x-5x its memory.max in
unaccounted slab memory that persists even after process exit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209072244.1614=
-1-zhangyili01@baidu.com?part=3D1

