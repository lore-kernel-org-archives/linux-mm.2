Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25E54606A32E
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkuV5NmR
Received: by kanga.kvack.org (Postfix)
	id EE5A16B05B3; Fri, 18 Dec 2026 14:55:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EBD5E6B05D5; Fri, 18 Dec 2026 14:55:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DFC7C6B060A; Fri, 18 Dec 2026 14:55:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AEB226B05B3
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:55:44 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E0DF6120935
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:55:43 +0000 (UTC)
X-FDA: 85558158966.17.E046022
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 2CFCC140010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:55:42 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hkuV5NmR;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623742;
	b=aFFEAv9yQtdcMvVms2GqbDzh20h+KENe5V+xMceFJYpoiPqr0OW90KG/OfCZOkLHncWCHg
	dC+FXSoQ6CYHL6DTj80aCZJvFlcozFjSUouQa+9KQHuEa2qnu/amgXia6iln8DorGFuwWO
	RHkooEFOFmup/1BMTsqxbuvXOHEN0Kk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623742;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xIEP6X2USGKyGuNu6NlRPpWdcK6ma8KoUYTP38+UdB4=;
	b=ucj/b03ssmCM1v5vlOS/f4utv3bUGzK+GvcYOmyhpCwTm+b/e5k17DJSJJr3bsPr5PegPt
	12iV9D1GFXMdg8JBP4H/p39vOL9UfdUjPuHK15wfm+0foSx9lMr7iLGTN4jgT0KSlkurdh
	mGtTe2hy4DbXtHS7Oi2+dEs4fCn0Ocs=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hkuV5NmR;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7730C40197;
	Fri, 18 Dec 2026 19:55:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B1B71F000D9;
	Fri, 18 Dec 2026 19:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623741;
	bh=xIEP6X2USGKyGuNu6NlRPpWdcK6ma8KoUYTP38+UdB4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hkuV5NmRhuC9Ym6WOBEXO9l1wChbblMPB2RbRux8Rdt2/4+tVdsgrPFTJXgYkR9gw
	 U+fk8Rtz8Uw+sO6WXNC14AArcqxiEq0/LAZseiJ48Y5R/BRFCKT2JZueEVuQCNnsm9
	 lBm4841lGy3SLyevyoJd0FDq0EVLEvvK7fEiC1xtINiX1EpO0iqvFyhS1Psfk9VjhX
	 hfhHANnq2mxiqA+PWekZg/UYDHqrKuCAuqQeDaaTZlD+gAxcpH0mMYhHySxF+Pn1v5
	 fHrw4dsh7OPS0ITV2krPRgUbrORK+5f2E31B9HVNrxtqBlAr6zxuuOq+tG72ck6M+o
	 4R8XbcHQS1CBw==
Message-ID: <sashiko-outbox-278590@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 58/83] pipe: serialize pipe_fasync() with the inode
 lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-58-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-58-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:55:38 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2CFCC140010
X-Rspam-User:
X-Stat-Signature: yjkrqha5jg9z1qjf6aca6dajbf5ho1yx
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797623742-583464
X-HE-Meta: U2FsdGVkX1+eFlrobCRHnsI0jJOexUeqXzqrNUo4iIWNtJOKYot8p+xVa3iXSSXQnmk67TjaFqTWR4J22XY7PW4q1wxxBpNqW/B1GNLtcvzMMIBguixqnnbWpWeNXlF8TGKvBccm6sLIGgfv//yk5wydeAE1JJVbAvwoBIJLAjhVKQ4owcr1JyZZgnG3/IwJzqGnwnTQSSMGHCgsL5VI3V3kGSS/su16IU7+WDT8GgQZMZIY0oO/aWKMd7hZ+dOwWMxMatfr+rMIt+foPL2X2LrovNXn/QAGDUMHyKk9GI2zYImK1jBIAsNdJgosLp5WVlFKRplm4k9XvWWALbWUNmPvhC3KZMcyA8pS0vJx2g2mkMg26gsEXU1JKD46/2qaimxzJ6+s3SciJf10uB9bOqotAWr3b7//1hZ1T14in797ckkv9CVvPY/MSOmGkvZeO87pf3N2uSOM/uJm/gR09lg1fjrGPEhwjD63iNnIPvEZSnwOJiAi1JpmarlDv90m7ZHjKyvk84Vc+xXtNmo+O6QJiR1T8jXnfOu4+g5lMQq21eKyuG8tZBzpLNWmISQwhMcD+SlSEmTPLwGNv2ntZMKUdPCzp1n5GgYgePzVOzvAA8fNXhQhGYfbenbmHBM4Vi2lqq0fk8ubYy0mguy/Q1M3aTihKngslGwAg6S3WfaDIEXldCJ2dR7Ni18cJDnwbA/IfJlQqSFWOGiM/a8qPRNeR2c7+Yfddfsd4QEkIIXodImWA1OiozAxRe7h48Hq65QRS+PZtPV7BPt2yc2WsQdeW8mDFuQuFc85EjZ7k7I3yKRZKHGuOXE7GaV5YqrNWwLJzdA0VwxT7jQpL0+dUt3CKoT1iSiOmL9SP2IdGX27tXyxj1B9pYvMBX5AhOCSLBIv5oQZG+O0aa/BHbAbPggmQ/N0M5c8sfKeuZSp/uUBPNveUBdiikOp87hjgR2a6mATlSXcHgtO53Szc7T
 C+hxjJ0Q
 /JYCfdNcsXoIkZkx5NKq4JIlczJ0WW8Z5Aa0u2v0cWhz0BfMpKcYQQTDCpi1/Jm/jZvjc/gP3SACg0xX/apCBv5VqxtsN2EjDJFPRVtXnWUKvm9uWViYdXQdDd7htzCjjGK9Jc/4zzM+RceoEDRQEpilnWG9GMSTPPK3kduMhVE9dAsMUG3AZWjVPv1OrTrBaVrVWkCkVHaJAnEVd9LIsiDnBSI/ts1Ylx8U/bWcNVpaiJiZ6rZV9USUCwNBV4HhESIP5uwHGRkpgR8GNRiEOfa78KFhPzMP1+Pw85CAvyjPpFItQCY4h6tItgCayzLuJZIU0HgkJK7CY1hKUBl8/ARyQKKnuSiESQcy62zQN9KICrmx+B6SAMbbdfqte7wrH/d/9DWMIf03NVhQld7Qp5j0yqGQt9ut2izEHZPTkEq8gudvdLKFKVMB4jhFoXUSv39u4vHNTya+ejW9c1vcoEZ7RcCmXc9ncU0bFc3KDPG2EQh0IjKvkrlcONhCIdVQ+q8KW8rfAZTZt7c/w08OBjDUYxZUFe6pz/els3wTuB7GDAmu4v74Cjx6eitjOG+NL9oNOGrbit32mWmLciCnOan9N9NH7v4q1bKY2GXZwhumLBhBY6b96B6/KOPJNZv3kTBBbulP8gOJXZAfB2SE20U96nkWeRB1HznkeQx8r+IysDx8n4hN7P1n7+uIlzxjdz5jTbnCDck4mPUvypyH+NmcB6MESZA28AX6nCfAJAZ74XHVIXgW4s9eK7MnWSmLAFgXpLsMJiZvUbkoU+2fqRxWUaAtXJYVaKqrYbkSkr3rB5fQ8+XW6KzeUPRgpURVeqXJn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pipe: inode_lock() in pipe_fasync() causes FIFO stall and
  teardown hangs
--

commit a75ce7f901a0926e6ccb751adec4378ff9656418
Author: Christian Brauner <brauner@kernel.org>

pipe: serialize pipe_fasync() with the inode lock

This commit switches pipe_fasync() from locking the pipe to taking the
inode lock so that fasync_helper() allocations do not block pipe readers
and writers.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index b0dc3e2360e6e..8d60b0af080d6 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -1781,9 +1781,14 @@ static int
>  pipe_fasync(int fd, struct file *filp, int on)
>  {
>  	struct pipe_inode_info *pipe =3D filp->private_data;
> +	struct inode *inode =3D file_inode(filp);
>  	int retval =3D 0;
> =20
> -	__pipe_lock(pipe);
> +	/*
> +	 * fasync_helper() allocates so we use the inode lock to keep both lists
> +	 * in sync.
> +	 */
> +	inode_lock(inode);
>  	if (filp->f_mode & FMODE_READ)
>  		retval =3D fasync_helper(fd, filp, on, &pipe->fasync_readers);
>  	if ((filp->f_mode & FMODE_WRITE) && retval >=3D 0) {
> @@ -1794,7 +1799,7 @@ pipe_fasync(int fd, struct file *filp, int on)
>  		if (retval < 0 && read_ret > 0)
>  			fasync_helper(-1, filp, 0, &pipe->fasync_readers);
>  	}
> -	__pipe_unlock(pipe);
> +	inode_unlock(inode);
>  	return retval;
>  }

[Severity: Medium]
Can taking inode_lock(inode) here let named pipes stall filesystem metadata
operations and block FIFO teardown on remote or FUSE filesystems?

For a FIFO, pipefifo_fops uses the underlying filesystem inode, and toggling
FASYNC requires no inode ownership.  Because fasync_cache is SLAB_ACCOUNT, a
reader or writer over memory.high can throttle in try_charge_memcg() under
inode_lock(inode), stalling vfs_unlink() while it holds the parent dir lock.

In the reverse direction, vfs_unlink() and notify_change() hold
inode_lock(inode) across FUSE or NFS RPCs.  Since __fput() calls
pipe_fasync(-1, file, 0) for O_ASYNC files, close() and delayed_fput_work
can block uninterruptibly on a stalled filesystem RPC.

Pre-allocating with fasync_alloc() outside the lock and updating the lists
via fasync_insert_entry()/fasync_remove_entry() (or using a pipe-private
lock) would avoid taking the filesystem inode lock here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D58

