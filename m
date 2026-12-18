Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37531606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XRPZBp9E
Received: by kanga.kvack.org (Postfix)
	id 49A096B05C7; Fri, 18 Dec 2026 13:38:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 44B6B6B05C9; Fri, 18 Dec 2026 13:38:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 361AD6B05D1; Fri, 18 Dec 2026 13:38:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C43106B05C7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:38:45 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 445771208F4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:38:45 +0000 (UTC)
X-FDA: 85557965010.16.57EACBE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 9A9F28000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:38:43 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XRPZBp9E;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797619123;
	b=5D8sQXrvpbgHThRUYeSziyfxbmfKe+A/+fVOEae9yzyxOtdsSTGbHfLnzzSaz83QWr1wUJ
	z/sK0xFbGM/0w6WZWRzGlGDSQLmfalWZ8K/1OvY+jhQbJILkkP6LSe9pS82GYUIoxa2hh2
	kHhAD6bg43Y1X1UWdmpR4FqG2qRGPjU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797619123;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xQ76l4vX36rie0iFigYiVGsk6rbGXL/wJiWCEJCRV5M=;
	b=OXQQhMSBOR8+deQJ7Ivxcpf2xk9hxGxRFFPrIUx4rQU3n0UJndiVrRuOpjjIKeTOZqW/qo
	LSU+bN6YN9ODVG1Q5UGtaNz8r95Ao2F5hOZOzfg/4Q4YMtWFWeVpkoPx4Srr26n0C+RqID
	Sgf8pAOXmERB8fWqMr2F0kJbIwBIm4o=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XRPZBp9E;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1BF9C62313;
	Fri, 18 Dec 2026 18:38:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A300D1F000D9;
	Fri, 18 Dec 2026 18:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619122;
	bh=xQ76l4vX36rie0iFigYiVGsk6rbGXL/wJiWCEJCRV5M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XRPZBp9E2HiK0BEiATNN1GHnOJYeniAo2vCpOIPr3K2hwE6hLMjNGDHnvTzYVYPzX
	 PE1hbMBHLbbc0gNz39XiddbcTqJ3Srz9oAx8S6a/MYiN5bGoUrspoOk6nipxXRGQSd
	 zW873wFjYzgXY9EILgFC87FdglbNeLIeqqH92q5gNek82WTb4thvaGRq9KX1lesIIr
	 V6I7sxCdYLEFBCdCAGJBYWG6sPgrvrvAaItVTHGIb6uakBwWC3cnqdRyjx/zZnEWOs
	 QH+G7sI5i54nlrj9ZGMzSjGmpTHnMIkrRSwGeYqg/Igh6dhwme87K+68a/wqwOW11H
	 Nh41rEi+22S5w==
Message-ID: <sashiko-outbox-278407@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] nfsd: grant timestamp delegations only where writes
 honor FMODE_NOCMTIME
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jeff Layton" <jlayton@kernel.org>, "Chuck Lever" <cel@kernel.org>, "Amir
 Goldstein" <amir73il@gmail.com>, NeilBrown <neil@brown.name>, "Olga
 Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom
 Talpey" <tom@talpey.com>, "Trond Myklebust" <trondmy@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Andreas Dilger" <adilger.kernel@dilger.ca>, "Baokun
 Li" <libaokun@linux.alibaba.com>, "Jan Kara" <jack@suse.cz>, "Ojaswin Mujoo" <ojaswin@linux.ibm.com>,
 =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Zhang Yi" <yi.zhang@huawei.com>, "Carlos
 Maiolino" <cem@kernel.org>, "Hugh Dickins" <hughd@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, linux-mm@kvack.org
In-Reply-To: <20261217-delegts-gate-v1-1-3de69649d638@kernel.org>
References: <20261217-delegts-gate-v1-1-3de69649d638@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:38:41 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9A9F28000F
X-Stat-Signature: qc631zbw9krxb8yda7gwwh86c78u33th
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797619123-461954
X-HE-Meta: U2FsdGVkX1+gfPfZXlM9q0SH8L9NQG3orcVgsOSuv3XjKMy3zLyD4LKaRqiATJK6fa9IdOETlCoNGcm1AgFf/tlaAUPIKUFMl4+POyCXahi5sCMgFmoppi2nL+Eqj1q4VraIIC4ypqWM49SwHb0pQ4qwXJ5q+Q53tniBgLpObn9f0THEO7Z8ziHE+3rWH0DEwqVWJ4s+VDduTR2DRz7QIBNgj2Ip0TVJ1Cl4J7Y0aH9O+RT363yfyy8rYVEdAWk9sjBSM0w5IMSmVyy4WFRADW1TwGLN4fL+WihL/2y9pZm4ZbkghyksDrvhhuf6rmhLyC+d9l775s26ZsNWtjwL/HsVUw5+sWED9BkpR3QelpcBy0lDLoPGZrBpGZFSgVEzGftPrEmXxEETKUJLjcmOOAwTUSVngVQPPfQIf26jI/w0VbzvsBwwn4PSG6ZcvwiW3ReX5NkpdfSxDbg835CHKShfV2o/FlercaWH/hTBFRkLgYKmNWt7e8O7GMgvrp33/qvd6D7s1Qfvxy+Dswwg07U1Wzmty8G1JOBRygaR6hjJhFVyvJBZ2v8QRMwiZTVXOdOtZLdsQBIIVMXBf1VE0hx77dVbyDhKMk33sxWzc+gD3APH/kTdPH29+LRtnsZT2cx8N2rFlnuw0e0LqWZwfulcv9+uiwO9t/QtJ9cZ8lvQmtNCHo6SIxZMR67UKlLBL3Kn77zkNg34KzfifhQGWIIaacp+1wNEXwqAfvOIEe4WzlWhmWRC4R4vY2w/E+hmPAIh3HcovUFD8YiUr8eb496XWQgXPnlk+dLu2JD4RWRtraVFBL+ymuiADXRAebgdEy/eXeVa/SelP/KNTelzVbvNODXw29TnLyfdo/g7BNuUXPUUYbqAUMC+EyamsdTDp0zZTqiN9SfkGYcfcWG41Xrf3sYBxoQDZQB9K+2Xq0XMo0elzjCUx8IuaTMhcXnvz6i5bF0zWjZ8pEPBWrj
 YaG3fc2r
 bI3JZjX6kTVerw/Mmhiayrx588c4EhTe4GrcG0PLBTpDinNnR/NXLNZWF+5InJ38dlpLYP+2UMue8460f5E52qg+/tOReQRksU0q4edzgV+qH4JQT2PFoDpDmRyx71DEx+pDsHevzaopxTxg2ylUP+qly4BQN1Wqq4b/KDHXJsayWIXWN10ueFjIsQs++9KySMWTtyezKZa3ix74TQXiJoEINM+n3LPf+kdyKS7lyy21Q4eEIM9mmU8CvHdhIPqwD1blULp+SfZKZdbN9li5cIJiMScYGxdehBoVMG1WarbyzSv6XHL/TptqKSpNHXCzHckS3YHnII+Q8Ubn8pKm7I/ok+OHaNu78lDIDL9Nlx3M2E6rxkbv65TI2i9xk9kcqZiwSdVVtnvpYZQNEKKN2oTb+v0T4XgU7xwRteqTRea7Z8cZ23GvoK5ZwufqdawD1aOnwWCwZde1taV1iRmQ2dK59iyoyyxt3MVJ0nZDSLf7l77hDX7vRHJ6P6nMAXDerHlvkqiSMbZgjLNOAmqUgIpFjNGiSnVBdAiNyPpHrs0D/p6DDLY9Spa3iYa5ga7z9eWMzo2ssTk6SOj1N5CLMDI1pnDTMGRlO8wWLcVcaGU5qU3Cz1el5yMAzE0Ztt6SW2daz15+wpShtxB7ijdMI6eHrWaosT1DYtOKuXoEQpGECRbRoNL9Lfnsiz+UVYf7QyCvTqV8srEOnJePfraQo3vdDpY6bUvCQYT4tHlg7Eg3BQdyJQg3BrHVUmi5tDmLY/Iy02j1XPOV5JaD0q8+cP0+f6aKGF94FsUR4//8dtyX4rCIP+soR9FobNVl6We+784KmvP3Zl8WyZO03wKLd6EO7DJPw76Ct8l/Lu2yT3qG3JFv4qHiD5bcbuNLETTvHsGrqOUAsS3DzaSALL3gIHh8WpRn7iX7FNhst4DJWXj0IV5/+nWNGduZkCQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ext4: ext4_truncate_failed_write() bypasses FMODE_NOCMTIME on
  extending writes
- [Medium] tmpfs: EXPORT_OP_HONOR_NOCMTIME bypassed by shmem_fallocate()
  hole punch
- [Medium] xfs: EXPORT_OP_HONOR_NOCMTIME bypassed by pNFS layout
  map/commit updates
--

commit 7ea145a185cc27b5f8034aa914b85e791982add4
Author: Jeff Layton <jlayton@kernel.org>

nfsd: grant timestamp delegations only where writes honor FMODE_NOCMTIME

This commit adds EXPORT_OP_HONOR_NOCMTIME so NFSD only grants timestamp
delegations on filesystems whose writes respect FMODE_NOCMTIME, and enables
the flag for ext4, xfs, and tmpfs.

[ ... ]

> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index 880f664d6c04b..4a5ef30d0a10f 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -1774,6 +1774,7 @@ static const struct export_operations ext4_export_o=
ps =3D {
>  	.fh_to_parent =3D ext4_fh_to_parent,
>  	.get_parent =3D ext4_get_parent,
>  	.commit_metadata =3D ext4_nfs_commit_metadata,
> +	.flags =3D EXPORT_OP_HONOR_NOCMTIME,
>  };
> =20
>  enum {

[Severity: Medium]
Can ext4_truncate_failed_write() still stamp server timestamps during an
extending write under FMODE_NOCMTIME?

In ext4_da_write_begin() and ext4_write_begin(), a transient -ENOSPC or
-EAGAIN calls ext4_truncate_failed_write() before retrying, so even a write
that succeeds can hit this path.

ext4_truncate_failed_write() calls ext4_truncate(), which unconditionally
stamps server mtime and ctime without checking FMODE_NOCMTIME or changing
i_size.  Local observers would see timestamps jump forward and roll back wh=
en
the delegation is returned.

[ ... ]

> diff --git a/fs/xfs/xfs_export.c b/fs/xfs/xfs_export.c
> index 9dd6dd8c27c88..127729bb1c21d 100644
> --- a/fs/xfs/xfs_export.c
> +++ b/fs/xfs/xfs_export.c
> @@ -243,6 +243,7 @@ const struct export_operations xfs_export_operations =
=3D {
>  	.fh_to_parent		=3D xfs_fs_fh_to_parent,
>  	.get_parent		=3D xfs_fs_get_parent,
>  	.commit_metadata	=3D xfs_fs_nfs_commit_metadata,
> +	.flags			=3D EXPORT_OP_HONOR_NOCMTIME,
>  #ifdef CONFIG_EXPORTFS_BLOCK_OPS
>  	.block_ops		=3D &xfs_export_block_ops,
>  #endif

[Severity: Medium]
Do pNFS block and SCSI layout operations on XFS bypass FMODE_NOCMTIME?

NFSD allows a client holding a timestamp delegation to write through an
IOMODE_RW pNFS layout, and nfsd4_layoutcommit() marks the delegation written
via nfsd4_file_mark_deleg_written().  Neither xfs_fs_map_blocks() nor
xfs_fs_commit_blocks() receives a struct file or checks FMODE_NOCMTIME.

During LAYOUTGET, xfs_fs_map_blocks() -> xfs_fs_map_update_inode() stamps
mtime and ctime via xfs_trans_ichgtime() when allocating blocks for a hole.
During LAYOUTCOMMIT, xfs_fs_commit_blocks() unconditionally stamps atime,
mtime, and ctime even when update_isize is false.

Server timestamps will therefore advance during pNFS writes and roll back
when the delegation is returned.

[ ... ]

> diff --git a/mm/shmem.c b/mm/shmem.c
> index a5713109c843c..021f200b674f1 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -4718,6 +4718,7 @@ static const struct export_operations shmem_export_=
ops =3D {
>  	.get_parent     =3D shmem_get_parent,
>  	.encode_fh      =3D shmem_encode_fh,
>  	.fh_to_dentry	=3D shmem_fh_to_dentry,
> +	.flags		=3D EXPORT_OP_HONOR_NOCMTIME,
>  };
> =20
>  enum shmem_param {

[Severity: Medium]
Does shmem_fallocate() bypass FMODE_NOCMTIME when punching holes?

When an NFSv4.2 client holding a timestamp delegation sends DEALLOCATE,
nfsd4_deallocate() invokes shmem_fallocate() with FALLOC_FL_PUNCH_HOLE |
FALLOC_FL_KEEP_SIZE through the delegation's FMODE_NOCMTIME file without
breaking the delegation.

shmem_fallocate() calls shmem_truncate_range() before jumping to
file_modified(file), and shmem_truncate_range() unconditionally stamps mtime
and ctime and bumps i_version without changing i_size.  This moves the file=
's
timestamps to the server's clock until the delegation is returned.

Calling shmem_undo_range() directly in shmem_fallocate() and letting the
existing file_modified(file) handle the timestamps would honor
FMODE_NOCMTIME.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-delegts-ga=
te-v1-1-3de69649d638@kernel.org?part=3D1

