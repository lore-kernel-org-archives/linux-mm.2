Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 692AE606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 12:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JagDZrSw
Received: by kanga.kvack.org (Postfix)
	id 6F4B76B05B9; Thu, 24 Dec 2026 07:15:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6CCB36B05BA; Thu, 24 Dec 2026 07:15:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 609626B05BB; Thu, 24 Dec 2026 07:15:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id ED2026B05B9
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 07:15:28 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 63E56120B9E
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:28 +0000 (UTC)
X-FDA: 85578771936.14.FF7F4EC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id B0556C0004
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:26 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JagDZrSw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798114526;
	b=gRwaH5L1/XwUKsNMN+4//3Ca3dO76Tx24WDzH/kPAmo7r8hLIKIzmTfyZ0DrMVyPt9pE7p
	0CS7JxzOUPXR7VPNQPBu90rvmp2OGeIFe0rFgD+hTkg09c7i0cOZtz31DRqHJyK71ZtbtD
	fci0LwmenxOSizIF9YS9TbloV2SJkn8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798114526;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8rydh+8Mk8/dAbmlXK+NoR0MnmORBlMgZd6HXQ1SfX0=;
	b=RcXAwUwjWG7S00KeYbv0fGLIVPoEw/EbcweBFUO5cNbn5+kYs+4yUvyDr8qOXWYEyDSvBi
	ACe9CUU21hjC4PF4Bs3yJFFjO+bIz3HeaaPTQbWK3XiJ2xRK/l/5eIJvrJBA733ktUI8Cg
	QnB649Rpg4YZsjqpuyuEgATPeu9g87A=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JagDZrSw;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 47F6261130;
	Thu, 24 Dec 2026 12:15:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0686E1F000D9;
	Thu, 24 Dec 2026 12:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114526;
	bh=8rydh+8Mk8/dAbmlXK+NoR0MnmORBlMgZd6HXQ1SfX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JagDZrSwfRoK2068NKp6ZT+Oz5tCJKxVd6ldKTPYYnbLZLqVhnxrh/gvSMCKfKYE5
	 sAdG3ZjNyxuz6yJSR1AovX7fWfpUqI+UvvHz7vA1o9D2P9DOGkBhKa+6oqhoPaooSr
	 bk9AkA7WJFDbzk1wmEjJ5s6s/zJYXuJXCmYY84livodPXeUmNW+WFTgPGfet1glxv+
	 b5VEmuw/EErVf1PPRLP01+bTtLET0Ti7Xo3Wxqr2+hvcExaxT7g+aH/5k+tD+XtgtJ
	 hRp4ouMV2OuQkCw60TH1LjHIgDhWPPiJuwj4GBVgd+1ohPQ0GvcKxte19iOB1T2HOZ
	 vyenXt/bCZjsQ==
Message-ID: <sashiko-outbox-287291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 10/12] quota: use read-only dquot lookup
 for quota queries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ye Bin" <yebin@huaweicloud.com>, "Jan Kara" <jack@suse.cz>,
 =?utf-8?b?VGhlb2RvcmUgVHMnbw==?= <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Chao
 Yu" <chao@kernel.org>, "Mark Fasheh" <mark@fasheh.com>, "Joseph Qi" <joseph.qi@linux.alibaba.com>, "Dave
 Kleikamp" <shaggy@kernel.org>, "Hugh Dickins" <hughd@google.com>
Cc: "Ritesh Harjani" <ritesh.list@gmail.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, "Al
 Viro" <viro@zeniv.linux.org.uk>, "Christoph Hellwig" <hch@infradead.org>, ocfs2-devel@lists.linux.dev, "Andreas
 Dilger" <adilger.kernel@dilger.ca>, "Ojaswin Mujoo" <ojaswin@linux.ibm.com>, "Heming
 Zhao" <heming.zhao@suse.com>, "David Hildenbrand" <david@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-ext4@vger.kernel.org, "Joel
 Becker" <jlbec@evilplan.org>
In-Reply-To: <20261223115636.275396-11-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-11-yebin@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 12:15:24 +0000
X-Rspamd-Queue-Id: B0556C0004
X-Stat-Signature: w431myti5b9jcx3mp5oydkh1ufsu8pr8
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798114526-622794
X-HE-Meta: U2FsdGVkX1/IOO7ApE1hqJJb77px0OVd7rdKmAcqPDYrv0W8yGUxbzD0MflJVUU3/5ItsvOyGlBN7lz36v6lZ/u5de2rq5IxsSSLY5osN/2DLNCcIBqsO+i0/EYLMMXVl1T2nuJBBxDp/eZFRpWkVpl5bUTLeaPntVmZLedP0Us/WvrqajMOUaNNO7lzjG21+Muh7AQIj8w3ab1gALZoy1qx6n8DLMzn+4p+7+89IlR2vTansDk3a/O/HIGn5i7wm4cs/eL+zny7QVle502ku4O7qmZRAsXbZiSjbJ+ByoKQxzqKwf8gjufUIvFsbOEiUj67RnW2i4oDQ5U5oHsKgdnwXon6igL6/UP3h5paCc31iKVGv/j6rIPBFbz7a4sQp1vUxWfh3KFsOmL8KjbnoY/GDvsp/+argNaASfy+nYcKZKQekK1yYPLz532ZzX7ELxNoJCEAGKFI1l5YbA0zqZHysEUR+OYeUbaAyf6s8kl77zvMIeEKyQlYNoZC13B9yd39G6QWexVEensrvlGmDU0kkNDZYJzl4g0WCQ8W1y+O8HM51bjIuL9t4zOjc2muQNZE3NPoqt3panoXJbPYkyRyP7JxhUsCdb+K1vzdvx5kWIe44ZNNk0s2RXbEhTq55fBaOC5MCqVCMdSYKahfg58GDclmXrlgb/MOUXNck7MRtSDNucj6uyIgx/kpmEzVjl0MlncF2a19BGhwDulHH4D9HvIFyAOjMiQCQvtDCL9FwL9Rq9+J6hwXZaLY0W7kpFpR5q0v02x/BNKc2n6dm2Eym2wcr3M8OZa/C1slETGyjEQ5xr/UzaaEzYtJvL4omAQiEVhroqsIdPgl6LurAIg6UfO6LxfzBB6ftOF6hwzkVjFnMADT9juXQ2bFsqwH54s5EHq8UMAUEE4eJsjtfWn57qyajzQx7byUhD6QL8ONW21aFbCdjQH2mqboGZRnLn8W6TBMPtMYIH2LvMC
 lTF6lnIy
 dacDtHW+OY0j+zAPNNKnxvJclkWD9HwBhEpKx62okGPZ23pRY4B6IMtF8oP3DrcqR6357QB6ZuOsCVJzBoxybiNnIRJJ63KCv9hgO36YNpOtThciT5GURpQbko4ti9az0/07x5oWXGcwzDgIUkDvNchf0juWOPvDMCcHVBbIIktuSDYNgqJRGvg21XwQrQsPxl0zpVMI57/DvQcQ1GpGKKSzc9DnXeRWZyA5Wt5N455uTkrhMeEweFa4bx3x2ZTEoH0nntYTPV8nn069tRuKaljgR100KEjI+rjJZHhJtOYFz0Zp1HIJYXnvBLXM9n8Fnc4EGvjK15kYyy4fnNtCqFjJqjnhYVN5x0dycSYC4f29Q/bO5QmNaajvh9P+0didzinAzZxTqPIjR5VABmQHIJKJPS/fKPoW2QEapeicGnizO9mh+7PolyO0Wdg5U9/af5G4MpFzA0W1MMYmaeusW9QLzGZZFV+MFINKkG2WsIKT5d8FSL49kgFh/l7P9XstSW81+jOV4UGP0P7S0B4m7Q6qZe3SwMQUTOxh2hGCZ6XaDkMIsvTMAz/L3vsx4HqzTdsmtrIiWqQQ80FKVNKoAGEQ9jK1zPmG3/8fUx2gBvk5+ezw/vUNct4udLOljAzeww+XdwJbyJpIzq1FzWYp55LsYw9te4p0jQGL6KdW0Ak77DwREkUC7smGeSArS5MKpwAjy4PBjwI9cyYY6ipXpLRk3ptIj59gwz/9kOQX/Fb4hWZ3IgS/Ra4Q3lTXPnqWbBkUZ5rbDJ8hYTGkjtuYMcbwOQ+lt4tpeFsiZ7uXUtHDKZ8JxxV9BgZEv0w4vwlTv11tcwVpfV3Y3+dMJQ/5sGoJSts8N0/CeVxW8YdBeZhKdwMRKP6eXQQ4sCcR4NHiu1rz68FlJUZdMgOvj8jBJqPdhCw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] ocfs2: ocfs2_acquire_dquot() readonly race zeroes dq_off on
  active dquot
- [High] ocfs2: readonly quota queries trigger ip_alloc_sem EBUSY and
  worker spin
- [Medium] ocfs2: qtree_read_dquot() byte count triggers ML_ERROR on
  readonly query
- [Medium] shmem: readonly quota queries take exclusive dqio_sem write
  lock
- [Medium] quota: readonly queries re-enter acquire_dquot() causing f2fs
  CP retries
--

commit 812bee58fb3582dbe3cbd2013a23d275171f9f72
Author: Ye Bin <yebin10@huawei.com>

quota: use read-only dquot lookup for quota queries

This commit switches dquot_get_dqblk() and dquot_get_next_dqblk() from
dqget() to dqget_readonly(), and classifies Q_GETQUOTA and Q_GETNEXTQUOTA
as read-only commands in quotactl_cmd_write().

> diff --git a/fs/quota/dquot.c b/fs/quota/dquot.c
> index 9be4206c9271a..6c59839243052 100644
> --- a/fs/quota/dquot.c
> +++ b/fs/quota/dquot.c
> @@ -2705,7 +2705,12 @@ int dquot_get_dqblk(struct super_block *sb, struct=
 kqid qid,
>  {
>  	struct dquot *dquot;
> =20
> -	dquot =3D dqget(sb, qid);
> +	/*
> +	 * Queries are read-only operations and may be issued while the
> +	 * filesystem is frozen and s_umount is held for reading (quotactl
> +	 * holds it), so they must not instantiate the dquot on disk.
> +	 */
> +	dquot =3D dqget_readonly(sb, qid);
>  	if (IS_ERR(dquot))
>  		return PTR_ERR(dquot);
>  	do_get_dqblk(dquot, di);

[Severity: Critical]
Can switching dquot_get_dqblk() to dqget_readonly() let an unprivileged
Q_GETQUOTA race with a writable dqget() and corrupt the OCFS2 global quota
file?

__dqget() drops dq_lock before testing !dquot_active(dquot), and
ocfs2_acquire_dquot() does not recheck dquot_active(dquot) after taking
dq_lock:

CPU0 (dqget)                      CPU1 (dqget_readonly)
__dqget()                         __dqget()
  !dquot_active(dquot)              !dquot_active(dquot)
  ocfs2_acquire_dquot(..., false)   ocfs2_acquire_dquot(..., true)
    mutex_lock(&dquot->dq_lock)       mutex_lock(&dquot->dq_lock)
    ... set dq_off, DQ_ACTIVE_B
    mutex_unlock(&dquot->dq_lock)
                                      /* no dquot_active() recheck */
                                      dquot->dq_off =3D 0;
                                      qtree_read_dquot(..., dquot);
                                      dquot->dq_off =3D 0;
                                        <-- zeroes live dq_off

That overwrites live dq_dqb and dq_use_count and leaves dq_off zeroed on
an active dquot.  On the next sync or release, __ocfs2_sync_dquot() reads
byte offset 0 (the global quota header) instead of a dqblk entry and calls
qtree_write_dquot() with dq_off =3D=3D 0, corrupting the on-disk quota tree.

Rechecking dquot_active(dquot) under dq_lock in ocfs2_acquire_dquot()
would prevent this.

[Severity: High]
Does looping Q_GETQUOTA on an inactive OCFS2 dquot cause concurrent quota
operations to fail with -EBUSY and spin quota_release_workfn()?

Because dqget_readonly() leaves DQ_ACTIVE_B clear, every query re-enters
ocfs2_acquire_dquot(..., true) -> ocfs2_lock_global_qf(info, 0), holding
down_read(&ip_alloc_sem) across qtree_read_dquot() I/O.  Meanwhile,
ocfs2_lock_global_qf(info, 1) uses down_write_trylock(&ip_alloc_sem) and
fails immediately with -EBUSY.

An unprivileged user querying their own inactive UID can therefore fail
other users' file creations and quota syncs with -EBUSY.  When
ocfs2_release_dquot() hits -EBUSY, it leaves DQ_ACTIVE_B set, so
quota_release_workfn() spins via goto restart retrying the same dquot.

[Severity: Medium]
Will ocfs2_acquire_dquot() log an unratelimited ML_ERROR ("status =3D 88")
on every readonly query of an existing inactive OCFS2 dquot?

On success, qtree_read_dquot() returns info->dqi_entry_size (88) instead
of 0.  The readonly branch of ocfs2_acquire_dquot() leaves that positive
value in status and jumps to out:, where if (status) mlog_errno(status)
logs it as an error.

Because DQ_ACTIVE_B remains unset, routine quota queries such as repquota
or repeated unprivileged Q_GETQUOTA calls flood the kernel log.

[Severity: Medium]
Does leaving DQ_ACTIVE_B clear in dqget_readonly() cause every query of an
inactive tmpfs dquot to take the exclusive dqopt->dqio_sem write lock?

Previously dqget() activated the dquot so repeated queries bypassed
shmem_acquire_dquot().  Now every query re-enters shmem_acquire_dquot()
and unconditionally calls down_write(&dqopt->dqio_sem) to walk the
rb-tree even though the readonly path only reads.

This serializes quota queries across the entire tmpfs superblock and
stalls shmem_get_next_id() and dquot acquire/release paths.  Taking
down_read(&dqopt->dqio_sem) on the readonly path would avoid this.

[Severity: Medium]
Can repeated readonly queries on an already-read inactive dquot trigger
spurious f2fs checkpoint retries?

Because __dqget() only checks !dquot_active(dquot) and dquot_acquire()
leaves DQ_ACTIVE_B clear for readonly lookups, every query re-enters
f2fs_dquot_acquire() and takes f2fs_down_read(&sbi->quota_sem).

During a checkpoint, __need_flush_quota() and __quota_flush_pending()
call f2fs_down_write_trylock(&sbi->quota_sem), so read contention forces
block_operations() to unlock, run spurious quota/inode syncs, and retry.

Across ext2, ext4, f2fs, and jfs, re-entering dquot_acquire(..., true)
when DQ_READ_B is already set also re-acquires dq_lock and runs
smp_mb__before_atomic() plus set_bit(DQ_READ_B, &dquot->dq_flags),
serializing concurrent readers and bouncing the dq_flags cacheline.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D10

