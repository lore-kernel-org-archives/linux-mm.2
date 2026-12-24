Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FDD0606A320
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 12:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7H/x81N
Received: by kanga.kvack.org (Postfix)
	id 3E82F6B05B3; Thu, 24 Dec 2026 07:15:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3BF6D6B05B4; Thu, 24 Dec 2026 07:15:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 260136B05B5; Thu, 24 Dec 2026 07:15:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EC3046B05B3
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 07:15:21 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 695D440B8F
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:21 +0000 (UTC)
X-FDA: 85578771642.19.F2E161B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id C317C40019
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:19 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="U7H/x81N";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798114519;
	b=yObuokhKrdrwq0A+hoZ1DskcE2lE+/1L1Serux1DtODvKoI0JYEzIiwSrCH7m9Tqj91wt8
	5E8dcE5ik38QJw2eolH55CxEiKDlz8cQm0rpeGkS4Arpoev2RKCG/tB49dCnu2gysWbN5y
	/vRIWqgc0+w0LltzOIUKPpLe/k6sgEQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798114519;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lo3hR6e88PrFJkEkdCL3fitR1RAxc3Y3/WWDC94qW70=;
	b=eFZWzYFRqTDlENRvFxk1yD9n9o+bWgxB4uz7/DreJ5vmx0Xmecr2cTXI9PfCNcyBCsMVDE
	tLEwC8K1DNb25J11UZSLFHEoMIGtwaTmsxZKX7kqImR666HfOFBkbZywTxTx1lRpwXiwqd
	tOJAO4Hb7au+53B5zefjiKlutw0Zc8Q=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="U7H/x81N";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56DDA61D71;
	Thu, 24 Dec 2026 12:15:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18B891F000D9;
	Thu, 24 Dec 2026 12:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114519;
	bh=lo3hR6e88PrFJkEkdCL3fitR1RAxc3Y3/WWDC94qW70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U7H/x81N2H7MsJ+ZXxaBEFVCXYcvR1Slu5CMAlGRCKV7xv7IEyyEi3XfekO9enXhm
	 4R0th7nMpWk6EBwrHBr2jkSxCagnfoGUvUXU/LybyJLd04+7/RurmQDE8m6v0mj5fm
	 KVPFiM5atXG2DFQTgHNHYyTf7ceBISRVwlelDZZBYE9L5b+wHst1wdCmsBd6ptIWxQ
	 lVtJ9bHTXrqcqM0/6otoqS6b4Xl3EJ0wCSB6ddMkNM05+7F8rGtJQc1Rm9qMLqXgJt
	 U85RDJrbsQJ91CRmK+JIlrtV3qLCKCDisgAKf+YFHCmPoopHbKYjNf/AbyujL5yidr
	 3kphONc0cpJUg==
Message-ID: <sashiko-outbox-287286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 05/12] f2fs: protect dquot acquisition
 against freezing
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
In-Reply-To: <20261223115636.275396-6-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-6-yebin@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 12:15:17 +0000
X-Stat-Signature: wrtwneg8jdnptok69ki6b3ke1xant7ue
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: C317C40019
X-Rspamd-Server: rspam07
X-HE-Tag: 1798114519-379371
X-HE-Meta: U2FsdGVkX198cCTODZ3MciehhOslKz26hr6LD8rhJpGzwNp/cbkdtUHAc0AcoTMDVz8ysd8Y5jdZoMZs7MkwI+1Zhpzrwuv8APMXD8G1jqAOrrwrjVxxJ7vnnECtIsMnM2fmJKmjuJJvotOhmduoqqlgip5fA9EH2J7oSsOyvigst697c6WeGTgGZPrS9GYK7zHfdqDeY7vegiFVOXmewR9I1srr3aE2souuqEVeRg9PL7PpfcP/7tlulvtLHqBXKoQOKTO+jtOVxjLndIAzlls4GQ9uTR26f+HghYtSoAwki+yc4SOCZ/iaDJJswkuxOptg8oH8zgC8lo2h5RTIRnUVG4Vq7sN9BgQYUEPVRmBW/y55U5K95o7/92ICLIjsR+JcFun4DK58pYhQMhzYPsxI0f4rWl9xUMDRVBiEsQPZOQTHBIk1L3wooY/fiBHwu7+0SAy+C0m9943hOrSbdkTUJZa24ayoUI3Rxpx5KSwmI+dnwdawg+9j7klIRCD494XGNYY8ynepAvX7hSh3SNVOqX8x7jX1pnKH4MOC4QQGtMuT9QquY3GuUx9evXUwsmIncv6ZTT1U8hAcVQvWf+yCjy6WlUkfrtHJsGqw8isVXJ93o31ClyJPft9jL30ikpIHYfoUzPpQVwRHdcBqZg2f325pDnrDUaIf/BtupfdGih6OfgUCe8eTO/RqhTr+Uz7kLqHWO1gRH43a7GX9qFexDebKcQEIbqnGrx5gA83m1rsRCNgkbvalkLvgj7bXG+UcNpYJxhDG69anIiNrW9SOShI53qdBq/c8ADSpj2qCtvbSbrTGHMDL6WQXwdoepqNjsw1fKQE5ZKjJB89myFI8wdYiYWvkUzFZHggGNfT7IPGae2HdRfr4jXgXQlM4CL7f8MTM9Y9VxZ4DK+rmM2wWSt8HJNCiVcjmJCT1JPtgazlPunVxkUuCMNpAkbZGdwnqpzwfFmMbr3Hq298
 AprN0bF7
 SC96r0/ZYtDQZpLgyf9TcYsotqQfYWSLJF53Qk0gsg7QmnAIg47LDMEMTcktDK88Is5LTT3pEHJ0WB0tyEq3UGNksH6C2bkikA44wwKFc7tPyadL0JzL4uB7cq/GNO+M0pxg+tqJA2gVtR4pPkNSQAixPx3hgVSkMi4NOy3STUwXJWAZ/VFfrg1gjImXEcZF6by2+kB8zbsT3hXF570ByHqqhxe09F1v7K4r0DSdVxF+zDBH3QIhgrjXjXX2tWD/gFLzFHOHAJ37jMlusF68KPdt/qHiVBjCq8+5sZvYXYPYZTfrYecnczoX7VRoYCz7Uz3dJCRuPBNI8GkKp4sQbvLrFUaWkB7NMk9bJxiP4t3/bAhixvWwUDoxMI4HhP6ELcChvOppbbx5dfAFqZEasj+QUjEIsDUyRLw9IMFViF7MrhokcVIW/3pNlJEi9DLHwIRHpZB70J8Yv0S3THflGeYmgmfEFDUQr2y3Wp58/mmHIM2kNKyyMxNwbkdeqFcTX2u8Fzwq+kAEguVJTjjp8sqoApyiCJUhDkTaUFcqnGaQFzgM21zeioROfnrKaJkM8IagF8qExv33SkD7gj4UmHNzpd8glkhJ2XViaien2qvix87cqmPBU4x0gVXsInLXSpk4ysR3n9UTuVoXuA0T9Lm91GHB5NzH+t+2/Bd1RxuQkSqPtc4Iy60/QySW6S87xIQf/sph21gg3EaKb7KOCsdihqUAbqsuf2qUwF6atZWCtLTUphP07E1N4q9kRITwGTTqKN0lCD4hgItu2Gqw30unt1sKhjqBeMjYM+PTtbGRmWUwVwibCaqBmL0xNMGXiMKGeH7OWMlZq45jJhwxiyWAvywDqdWCi/hhauzVrhEmG9fOg4wCQsMqtUh8hj7RMRcBwuXkfhSgIBGng3Vw99svGYg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] f2fs: shrinker deadlock via f2fs_delete_inode() calling
  f2fs_dquot_acquire()
- [High] f2fs: recursive sb_start_intwrite() via f2fs_truncate() in
  drop/delete inode
- [High] f2fs: unconditional sb_start_intwrite() in f2fs_dquot_acquire()
  deadlocks
- [Medium] f2fs: Q_XGETQUOTA deadlock before patch 10 in
  f2fs_dquot_acquire()
- [Medium] f2fs: cp_rwsem vs SB_FREEZE_FS lock inversion in setattr and
  setproject
- [Low] f2fs: f2fs_quota_read() sets SBI_QUOTA_NEED_REPAIR on readonly
  lookup errors
- [Low] f2fs: Fixes tag cites 2010 commit predating f2fs quota support
--

commit 6940034ea32c9b64d2cde3588ca11854e7220958
Author: Ye Bin <yebin10@huawei.com>

> f2fs: protect dquot acquisition against freezing
>
> Writable open reaches dquot_initialize() through dquot_file_open() without
> holding any superblock write (freeze) protection.  Quota acquisition may
> write the quota file through f2fs_quota_write(), which can dirty quota
> file pages after the filesystem reached SB_FREEZE_COMPLETE and violate
> the freeze snapshot.
>
> Take sb_start_intwrite() around the writable acquisition in
> f2fs_dquot_acquire() before taking quota_sem and dquot->dq_lock, matching
> the freeze protection used by other write operations.  Read-only lookups
> do not write the quota file and skip the protection.  Also do not mark the
> quota file as needing repair when a read-only lookup fails, since such a
> lookup cannot modify the quota file.
>
> Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility int=
o the filesystem")
> Signed-off-by: Ye Bin <yebin10@huawei.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  907f4554e252 ("dquot: move
dquot initialization responsibility into the filesystem") is from 2010,
before f2fs existed in the kernel.

Quota support and the dquot_file_open() call in f2fs were added in
0abd675e97e6 ("f2fs: support plain user/group quota"), and
f2fs_dquot_acquire() itself was added in af033b2aa8a8 ("f2fs: guarantee
journalled quota data by checkpoint").  The Fixes tag should cite one of
those instead.

> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index f7f278354e352..7afc0f0238103 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -3730,11 +3730,20 @@ static int f2fs_dquot_acquire(struct dquot *dquot=
, bool readonly)
>  	struct f2fs_sb_info *sbi =3D F2FS_SB(dquot->dq_sb);
>  	int ret;
> =20
> +	/*
> +	 * Writable open can reach quota acquisition without freeze
> +	 * protection.  Take it before quota_sem and dq_lock so writing the
> +	 * quota file cannot race with freezing.
> +	 */
> +	if (!readonly)
> +		sb_start_intwrite(dquot->dq_sb);

[Severity: High]
Can calling sb_start_intwrite() unconditionally here reintroduce the
shrinker vs thaw_super() deadlock during inode eviction?

Commit ba900534f807 ("f2fs: don't get FREEZE lock in f2fs_evict_inode in
frozen fs") guarded sb_start_intwrite() in f2fs_delete_inode() with
SBI_IS_FREEZING, but f2fs_delete_inode() calls f2fs_dquot_initialize()
before that check:

fs/f2fs/inode.c:f2fs_delete_inode() {
    ...
	if (f2fs_dquot_initialize(inode))
		set_sbi_flag(sbi, SBI_QUOTA_NEED_REPAIR);
    ...
	if (!is_sbi_flag_set(sbi, SBI_IS_FREEZING)) {
		sb_start_intwrite(inode->i_sb);
		freeze_protected =3D true;
	}
    ...
}

When memory reclaim evicts an unlinked inode that needs dquot
initialization on a frozen filesystem, super_cache_scan() holds
sb->s_umount for read while f2fs_dquot_acquire() blocks on SB_FREEZE_FS:

CPU0                              CPU1
----                              ----
lock(&sb->s_writers[SB_FREEZE_FS])
                                  lock(&sb->s_umount)
lock(&sb->s_umount)
                                  lock(&sb->s_writers[SB_FREEZE_FS])

 *** DEADLOCK ***

CPU0: freeze_super() ... thaw_super() -> super_lock(sb, SUPER_LOCK_EXCL)
CPU1: super_cache_scan() -> ... -> f2fs_delete_inode() ->
      f2fs_dquot_initialize() -> f2fs_dquot_acquire()

This permanently wedges the frozen filesystem and hangs reclaim and thaw.

[Severity: High]
Can this recurse on SB_FREEZE_FS and self-deadlock when called from
f2fs_drop_inode() or f2fs_delete_inode()?

f2fs_drop_inode() acquires sb_start_intwrite() and then calls
f2fs_truncate(), which calls f2fs_dquot_initialize() ->
f2fs_dquot_acquire() -> sb_start_intwrite().  f2fs_delete_inode() hits the
same nesting via f2fs_truncate() if its earlier f2fs_dquot_initialize()
fails.

Because SB_FREEZE_FS is a non-recursive percpu_rw_semaphore, lockdep flags
this immediately and a concurrent freeze_super() turns it into a permanent
self-deadlock:

CPU0                              CPU1
f2fs_drop_inode()
  sb_start_intwrite()
                                  freeze_super()
                                    sb_wait_write(..., SB_FREEZE_FS)
  f2fs_truncate()
    f2fs_dquot_initialize()
      f2fs_dquot_acquire()
        sb_start_intwrite()  <-- deadlocks waiting for CPU1

[Severity: High]
Should freeze protection be taken at the unprotected open entry point
(dquot_file_open() or f2fs_file_open() with SB_FREEZE_WRITE) instead of
inside the low-level f2fs_dquot_acquire() callback?

Aside from the eviction, recursion, and lock-ordering regressions above,
using SB_FREEZE_FS here races with freeze_super() because freeze_super()
runs sync_filesystem() before waiting on SB_FREEZE_FS:

CPU0                              CPU1
freeze_super()
  sync_filesystem(sb)
                                  dquot_file_open()
                                    f2fs_dquot_acquire()
                                      sb_start_intwrite()
                                      f2fs_quota_write()
                                        set SBI_IS_DIRTY
                                      sb_end_intwrite()
  sb_wait_write(..., SB_FREEZE_FS)
  f2fs_freeze()
    is_sbi_flag_set(SBI_IS_DIRTY)  <-- returns -EINVAL

Taking SB_FREEZE_WRITE in the open path drains writable opens before
sync_filesystem() and avoids both this -EINVAL freeze failure and the
f2fs_dquot_acquire() locking regressions.

[Severity: Medium]
Does taking sb_start_intwrite() here introduce an unprivileged ABBA
deadlock with thaw_super() via Q_XGETQUOTA at this point in the series?

quotactl_cmd_write() returns 0 for Q_XGETQUOTA and Q_XGETNEXTQUOTA, so
quotactl_fd() takes down_read_killable(&sb->s_umount) without
mnt_want_write().  At this commit, dquot_get_dqblk() still calls dqget()
with readonly=3Dfalse, so an unprivileged user querying their own quota on a
frozen filesystem blocks uninterruptibly on SB_FREEZE_FS while holding
sb->s_umount:

CPU0                              CPU1
----                              ----
lock(&sb->s_writers[SB_FREEZE_FS])
                                  lock(&sb->s_umount)
lock(&sb->s_umount)
                                  lock(&sb->s_writers[SB_FREEZE_FS])

 *** DEADLOCK ***

CPU0: freeze_super() ... thaw_super() -> super_lock(sb, SUPER_LOCK_EXCL)
CPU1: quotactl_fd() -> do_quotactl() -> dquot_get_dqblk() -> dqget() ->
      f2fs_dquot_acquire()

This is resolved later in the series by commit "quota: use read-only dquot
lookup for quota queries", so ordering this patch after that commit would
preserve bisectability.

[Severity: Medium]
Does this invert the lock order between sbi->cp_rwsem and SB_FREEZE_FS in
f2fs_setattr() and f2fs_ioc_setproject()?

Both f2fs_setattr() (via dquot_transfer()) and f2fs_ioc_setproject() (via
f2fs_transfer_project_quota()) hold f2fs_lock_op() (sbi->cp_rwsem read)
across dqget() -> f2fs_dquot_acquire() -> sb_start_intwrite(), while
f2fs_freeze() and f2fs_delete_inode() take SB_FREEZE_FS before cp_rwsem:

CPU0                              CPU1
----                              ----
lock(&sbi->cp_rwsem)
                                  lock(&sb->s_writers[SB_FREEZE_FS])
lock(&sb->s_writers[SB_FREEZE_FS])
                                  lock(&sbi->cp_rwsem)

 *** DEADLOCK ***

CPU0: f2fs_setattr() -> f2fs_lock_op() -> dquot_transfer() ->
      f2fs_dquot_acquire() -> sb_start_intwrite()
CPU1: freeze_super() -> f2fs_freeze() -> f2fs_flush_ckpt_thread() ->
      f2fs_write_checkpoint() -> f2fs_lock_all()

Even though VFS callers of setattr hold SB_FREEZE_WRITE, this triggers a
deterministic lockdep circular locking dependency splat when transferring
an inode to an uncached quota ID.

>  	f2fs_down_read(&sbi->quota_sem);
>  	ret =3D dquot_acquire(dquot, readonly);
> -	if (ret < 0)
> +	if (ret < 0 && !readonly)
>  		set_sbi_flag(sbi, SBI_QUOTA_NEED_REPAIR);

[Severity: Low]
Is checking !readonly here sufficient to avoid setting
SBI_QUOTA_NEED_REPAIR on failed read-only quota lookups?

dquot_acquire(dquot, true) reads the quota file through f2fs_quota_read(),
which still unconditionally sets SBI_QUOTA_NEED_REPAIR on any non-ENOMEM
folio read error:

fs/f2fs/super.c:f2fs_quota_read() {
    ...
		if (IS_ERR(folio)) {
			if (PTR_ERR(folio) =3D=3D -ENOMEM) {
				memalloc_retry_wait(GFP_NOFS);
				goto repeat;
			}
			set_sbi_flag(F2FS_SB(sb), SBI_QUOTA_NEED_REPAIR);
			return PTR_ERR(folio);
		}
    ...
}

A read-only lookup that hits an I/O error will therefore still mark the
quota file as needing repair and cause later checkpoints to skip quota
flushing and set CP_QUOTA_NEED_FSCK_FLAG.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D5

