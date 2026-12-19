Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50DF5606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 18:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVQG6b7e
Received: by kanga.kvack.org (Postfix)
	id 1E7596B05C1; Sat, 19 Dec 2026 13:10:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1BEA86B05BF; Sat, 19 Dec 2026 13:10:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 086566B05C3; Sat, 19 Dec 2026 13:10:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id CB90A6B05BF
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:10:32 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 458D6A0454
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 18:10:32 +0000 (UTC)
X-FDA: 85561522704.11.AD172DA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 893EC180010
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 18:10:30 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gVQG6b7e;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797703830;
	b=Qt5Vf73XA3KG+hAtKUeAc8kVClSig7d9DHbAgx26D2DRuCkWWweQ+cGMrN+cjnpe9q9z8u
	y5x1RKmIgtIlBkO5gUp9UZ7SRbC9q43qOk7vY0zIss1e2AbDiBT4eXEIAgvmkZRlORELhZ
	bmidmVVAgXGrx6Ge9s1NHICAAtv1jsg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797703830;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jFH1JpnLuzcecln40tmKoy8GUBYb3GffUUQa6gQUfOA=;
	b=0bzE5Ynk97ZkUlCXTjAGUdQne4IUaTMBEnRqgC2Kx5f0zRqm70Yg/7knwjCq3JdPP5VI3m
	SieWw+8KDMClU0LSIq5AbndEZxar2MVed8/489cYbIQrwkaVpXOxiilZ6ts+igra7BWriB
	DzhqvBa9mgk0JYe3sF0VRU3geEomDmQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gVQG6b7e;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2470260F2E;
	Sat, 19 Dec 2026 18:10:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 747521F000D9;
	Sat, 19 Dec 2026 18:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703829;
	bh=jFH1JpnLuzcecln40tmKoy8GUBYb3GffUUQa6gQUfOA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gVQG6b7e2T5Ug32bRCmSdv51IqSKLm3axe1R2OhzWBF3yryan4ShBKJZ4Z4hyXKXS
	 2Ve8kB3pgWmya/72PE+O5RMgvnzMRLzKeFwk3SgTuxvWHw6SUD2gaNteK6af9BsZu6
	 G/Ip1e6Z/jr5+q5lwyz/FxbU0IyYbj29SC1jd0CkgPklQojm+5KCVMUNUIX0GA3Up4
	 53UC9AXkyk1/t9CsFl9gxq/MZVRuFCykVh76J8BgYFRVwjunjeNtTBYsLpwLWux3Ki
	 JCJBGKGkhgZFaQqj7c71ki6se3hZVOdxrwZiS+noVAJwDiVFb3L3U2qu8kPagieiXS
	 vEMMcST08fpBQ==
Message-ID: <sashiko-outbox-279757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] fs: fix 32-bit truncation of directory page count
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>, "Jan Kara" <jack@suse.cz>, "Ryusuke
 Konishi" <konishi.ryusuke@gmail.com>, "Christian Brauner" <brauner@kernel.org>, "Al
 Viro" <viro@zeniv.linux.org.uk>, "Matthew Wilcox" <willy@infradead.org>
Cc: linux-ext4@vger.kernel.org, linux-mm@kvack.org, tytso@mit.edu
In-Reply-To: <20261218180946.77-7-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
 <20261218180946.77-7-ndokutovich@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 18:10:29 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 893EC180010
X-Stat-Signature: uimsrgo3r44gegdgimy3zaoixdwnaxy8
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797703830-854262
X-HE-Meta: U2FsdGVkX1/foVIcvqm8MdFo2NzmMbMZmE9SDm/NZfCo4I8+C2NNqtyFw+wIgg25LjsQzquCrX6jkO96/o0eYgSXpoCwMZj9haXhhE2tfsa+wMaiJM0BomsnKHKMvjr2sLJxeKavX24elMUBm4ia32Z6Lh+3qZNL7ElEs+BkbIyytfjMF1h2LuYUqNjMrJQ5QWxCCuFMHonYS85SY3PIQjgxuf0JzP2KparBNxvG1vP96XlCA8vD8qlcdojOllAD3a90Pec6K/vuc1IKpLapwNPu7OoXQlMRf4sB/1OoOC7r7EYXJqpRXpT2XRn5tr+tawL4mZPjHPZBs5MysqRn6m9lwRNGNUSfPltmvp6e5c9zjWROT5jcQnCtVNAI0v7Dm7FFI9kkaTRmh+8oR0UCFPSS9MTe4OAOUg9AE49eMmA42cT4SeaY15xI+P25TYRhzhJwVNysAW07MT2L3wbbglpZYMXeqvn6rOHcflbJgH+UqTfd858WQCJ+apFPlqAGS7aDgYomiY6kVuMuwSugyQ5NzFICW9Z4VNBWOF0OQJO0frFnJgrWIszPVtlw/ibW6LOdWVFTnnaFREwiDLpVK/CfbeoNwFuEit907KFuoDw6Aj3sQj3BME8R0VFX/0wSOBYn1NBYGvGIHRh/bRvdHdNnJXGAx/TD+45hrX+DcxCei4wfwYIN8PpIpvpiukzSg8eEzNQ0d+qr2nkXX5QdCShJWBer4+h+Z3IZj09FukMqEO3FJ1ZihAfTYDK3A1hTH+eSbgFndRxzcJ/fL1IK76Hy4OU61ahpW9BLXdA404ar22nWajUUApgCYKf4LBCbhK6qk/HEFTf5JC7Fe1alDK0+o5Yoff0gIrwIvRScull3Zohv2hpg/lCTeDm36n+u56nktYVfrZAmDvhAwhPEsqT8kcdAo3B8NQ2YdpOgsh0PNJGMr5+qkLDvUOpQp/7MnMAagliq549IYhcSL7j
 uNhW/uPa
 7iF5+Cs4wrGv0bIZfyNZEISHK7cXrEMcXI5Ik/eWLAE/Gfp1kaC5E1tm/hiLzoYPzZ18+9v41zFoUAzKYuYHD1OKYJYC2ZUMEbDEQDSIbLGrvLvqfTxALr+XQzxFO8j9dPboe1VEyS5v1pw+GT4n5Mg5axJ//1rAXUPULgNLdPkjQtu2SHmrR0XfOjHQiVq6FlvVqzHL6V96jfvGWGkfPmNuzR43+nhphZMhg7vDHPqGBbKLUavQ5Iu02bCTBDh/HJiviw3cCwD5pLsvgoSuyyeecwDqhgJK0CS44XZDTJPwQpWstUcTOzh6St9RKaMQOaNEOCpw68yv7uY24V/0nELzeV+F/EEYOqEOeCY62BPgns8yQJk4MaJv7N8FTPLPnDYNhXF/ytQg9fYL1lDrf1wK1/ugjz9+08frcyyhF+AKjncwXC0oUG/vqJTlWeDXwHOFlwqrv3NPaQ3KEfus6tv4nOZ8CDamh0b8FRWHIYMCkqAt2wQf+cs4lJcLz3mz/efejoJ3CDwMdldpCXtbDE0x4m3f2OP8LonLcxFpkSedHH8gCHa+qdfRkuyD/L+wlFT2UaTXhnKeiMxu4DY0uejdJ0qp1FFvzh/0hfpFrz/OjVeZKNfT9TpVH+upuee8o+ZF/Cn9FuwcNJGvLjV3TJivO0zCW8WGIdlgjLDyKwuGFtw5JR0dCXCTN3YXfczlhI1N/x0uSj5qr26jFdt3TvLItxpyxiwvUBB/fwCmj7QGZpsnEPXyuVOcJDACLsHseYX/8H7EPnRHR+s7MTQlkKLMt8M3zzcAjaWnqo9D5YKdzU2QKFUgFCwvccA2UtFUIGg6I1xiAk8i+AMFfqD1NmrOxGA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] fs/minix: unfixed minix_add_link() 4 GiB cap and
  minix_readdir() 32-bit pos
- [Medium] fs: nilfs_add_link() and ufs_add_link() overflow 32-bit
  MAX_LFS_FILESIZE
- [Medium] fs: dir_pages() reads inode->i_size without i_size_read() on
  32-bit SMP
--

commit 69b72994b3bf064b6bd52718e7da1eb0aab6cfb5
Author: Nikolai Dokutovich <ndokutovich@gmail.com>

fs: fix 32-bit truncation of directory page count

This commit casts inode->i_size to u64 before adding PAGE_SIZE - 1 and
shifting by PAGE_SHIFT in dir_pages(), so that 32-bit kernels do not
truncate directory sizes above 4 GiB - PAGE_SIZE before computing the page
count.

> diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
> index 73af18a373670..76e826cfcbe45 100644
> --- a/include/linux/pagemap.h
> +++ b/include/linux/pagemap.h
> @@ -1632,8 +1632,8 @@ static inline size_t readahead_batch_length(const s=
truct readahead_control *rac)
> =20
>  static inline unsigned long dir_pages(const struct inode *inode)
>  {
> -	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
> -			       PAGE_SHIFT;
> +	return (unsigned long)(((u64)inode->i_size + PAGE_SIZE - 1) >>
> +			       PAGE_SHIFT);
>  }

[Severity: Medium]
Does this expose unfixed 4 GiB bugs in fs/minix/dir.c on 32-bit kernels?

The series fixed ufs, nilfs2, ext2 (including commit "ext2: reject
directory growth beyond 32-bit size limit"), and qnx6, but omitted
fs/minix/dir.c.  On Minix V2/V3, raw_inode->i_size is __u32, yet
block_to_path() lets a directory with s_maxbytes =3D=3D U32_MAX reach 4 GiB.

With dir_pages() now returning 0x100000 on 32-bit, minix_add_link() has no
U32_MAX cap check, so dir_commit_chunk() can grow dir->i_size to
0x100000000.  V2_minix_update_inode() then silently truncates the on-disk
i_size to 0, making the directory appear empty after eviction or remount.

Separately, minix_readdir() truncates loff_t ctx->pos to 32-bit unsigned
long pos and runs ctx->pos =3D pos =3D ALIGN(pos, chunk_size).  At ctx->pos=
 =3D=3D
0x100000000 on a 4 GiB directory (or when seeking near U32_MAX), pos wraps
to 0 and readdir() loops forever instead of returning EOF.

[Severity: Medium]
Can nilfs_add_link() and ufs_add_link() now grow dir->i_size past 32-bit
MAX_LFS_FILESIZE and cause dir_pages() to wrap to 0?

On 32-bit kernels, MAX_LFS_FILESIZE is ((loff_t)ULONG_MAX << PAGE_SHIFT),
so dir_pages() now returns ULONG_MAX at that limit.  Both nilfs_add_link()
and ufs_add_link() loop with for (n =3D 0; n <=3D npages; n++) and lack a c=
heck
against dir->i_sb->s_maxbytes before appending a chunk.

At dir->i_size =3D=3D MAX_LFS_FILESIZE, iteration n =3D=3D ULONG_MAX extends
dir->i_size past MAX_LFS_FILESIZE in nilfs_commit_chunk() or
ufs_commit_chunk().  The next dir_pages() call then truncates to 0, letting
rmdir() remove a non-empty directory and causing add_link() to hit BUG().

In addition, if iteration n =3D=3D ULONG_MAX finishes without finding space=
 or
returning an error, n <=3D npages remains true for unsigned long n, so n++
wraps to 0 and the loop spins forever under i_rwsem.

[Severity: Medium]
Should dir_pages() use i_size_read(inode) to avoid torn 64-bit loads on
32-bit SMP?

Previously on 32-bit kernels, dir_pages() only depended on the low 32 bits
of inode->i_size.  Widening to (u64)inode->i_size performs two 32-bit loads
without i_size_seqcount protection, while exportfs reconnect_one() calls
nilfs_get_parent() and ufs_get_parent() without holding i_rwsem:

CPU0                                CPU1
reconnect_one()                     nilfs_add_link()
  nilfs_get_parent()                  nilfs_commit_chunk()
    nilfs_find_entry()                  i_size_write(dir, 0x100000000)
      dir_pages()                         write low 32 bits (0)
        load high 32 bits (0)
        load low 32 bits (0)  <-- torn read, returns 0 pages
                                          write high 32 bits (1)

A torn read across a 4 GiB boundary can return 0 pages and fail lookup with
-ENOENT/-ESTALE, or read 0x1fffff000 and scan ~1M pages past EOF.  Since
dir_pages() callers run in sleepable process context, i_size_read(inode)
can be used here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218180946.77-1=
-ndokutovich@gmail.com?part=3D6

