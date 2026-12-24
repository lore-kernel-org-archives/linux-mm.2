Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54A7C606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 12:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMd3Wgzr
Received: by kanga.kvack.org (Postfix)
	id E95F86B05B8; Thu, 24 Dec 2026 07:15:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6D806B05B9; Thu, 24 Dec 2026 07:15:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DAB366B05BA; Thu, 24 Dec 2026 07:15:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 999396B05B8
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 07:15:27 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 03C5080BCD
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:26 +0000 (UTC)
X-FDA: 85578771894.14.009C2ED
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 512324000C
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:25 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MMd3Wgzr;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798114525;
	b=3+bdELp01sVSzM0cJHcTG6JtfT19e3MGVyEmXV9aiQpZS4M8CI+HfnS4I7is4qRNmCn6yL
	64iv7H+tuHgIljN/mMfA8bFUcB6Pd5XosJnJJVCmjeCtnqc2R+LB/hrh6EO7/3LM3cc/D4
	MQZ+qlSnKJqsGylu3cff7bPcsxJoWPE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798114525;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Yf5lSHM8qFRb+aoJVqDzcIw3B0NXNzxYDcJlUIsHM1k=;
	b=QH453urC0cThXPnArApJSm2sVY6QCP6WBeY+kqTXTucaH51iGMkj5dkcURw4N07r7O2PsP
	jVRdLvIEvp1UzTUCRETQtkQt6sKgeUvnhUPxPRXFHsPWlpg+Xdn1ZFYAZsnBKGEm58NWSy
	8V+jZcLe7wWIgO8Uqw0cJFn6EJcyKJk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MMd3Wgzr;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A08FE412CC;
	Thu, 24 Dec 2026 12:15:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 939D41F000DB;
	Thu, 24 Dec 2026 12:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114524;
	bh=Yf5lSHM8qFRb+aoJVqDzcIw3B0NXNzxYDcJlUIsHM1k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MMd3WgzrICe3tyRz/xW2HnTnkz2AM8mFMptwkubrnF3EK/AxS6W7r95gmH/z8N6QF
	 OqfhlaydfUzPZat0z4QroUWezmsTfAFyym8uE5lzwOXFoTQDMz50GujnKdQeeY6z8Y
	 /04PcWaBzjISPoUZr0958wVou/hoKSCQDPsUXlfoMf6R/tBKxuOtHk2pogvR7cjPt6
	 n3Ybdye0oD1mVoLcMNLPLLnINX8z6rQt5LxS8mMNpZS03NOtX+2FZ+F4oe/z1oowbo
	 8WwqyHf1lxJwzyb+SXKkYLeiNq3k1ZKAxU/r+bsnX39T5JBBORDoNiLVJUfu+y9604
	 3KWgHvaVYdkCQ==
Message-ID: <sashiko-outbox-287290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 09/12] ext2: protect dquot acquisition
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
In-Reply-To: <20261223115636.275396-10-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-10-yebin@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 12:15:23 +0000
X-Stat-Signature: e6ykn7hzjuyfdg8aoa71qechrab9csun
X-Rspam-User:
X-Rspamd-Queue-Id: 512324000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798114525-61186
X-HE-Meta: U2FsdGVkX190GOqLhsPEpzI8LoFKFa8DPZtJCKf2UeSQAsO2JC1I3S+NmWR+ja6XPbsioIxXgNcGVPUf31ZG6BBXSQkRkgHC/MJbaCfnSCd9lUYuraX02aenVs1c5Bq+95Ih8FcXZ07jgVXWZA1g8aYKPEXu4r2DuWLTBrTt0TMWcpJJ5CsA7pvDZLaWU2Ej9Ix5wKgM7VhrY3od71Gc93WycAr6X7upcfeE445Lim88z8qaAUAaB/NpTrBIMFsgG4Gj4NXgQF9HsdsCFQbs1B6wBZ/6c8i7xzRzXoLYk9GvfnhVyjeRvsB5VKqCO3OvV8fdtR0MYN7iPt8B+DyoHYudu/nRGei3T/IUVDJY5nTEDepy6iLPMr6QnV4CWHW/GK4hXMncruHBv18Czw+tvZMYKg4cnJzvzRklKODi08rF4HEC5lbwVnBwS8+nOXNbeA09V3h6VLBZTfX7iUJ+7zkR/77Wf6TuPeYzAt+6K9gvbArky0OWCAUuF2HLuLgnFx/BsO8U/THdHtYQn5qwCvo37gSwmMWjeOKz2YXZU+Br8Ih5QljtNBojFp4xz+Fm56kBVMSeB82ZNLFrtzwskJ0hIPjej1eWXLfADlz6S1fe/PnRmYB3VqxBpG1aprcoxxPW9NtM4TRqFtQWJNAicLATfTUlZkQ7Eoz2pHh17kHhuaIQFlOmaTqKVeZuQJSTQiiOgNLzrHMgnvsL4Gv7grXbUQ5iNpUi5FoXM3zvtxV6m9J4b5muAtqsqj7IzPKZTkUQINaRYia34mqBOVuPaSKl4L5j7q/pVMdTSfwtm5IXb1YpUl9eQbq0iQxM/Wz43r6FX8yAZe5lBS48iBJgiSwSjGnddcnyXuvjpd5gNTiFzgJRQWZjtpUhnu9BZjZ+K9OUCZGny3tZH1LH/SZf/QinsAXkVbGTPcOabFYRumgMrF3jtIbRANAcFg1ygZqTKJD/8WWsRyEeSdt9eMP
 6jVgxPrk
 FeiaOgfBHmOu1rL+j/Hw9RzUVNHBR7T2l96R8I8SrVWMdxW/xS7oQ5HEo5uK4s57Lr5SPdRAp0WAtQ4uybEew8avBFdCINQpase0stmyXfc68mHE/3pIAAoDZ2WuIe2iGOOYxm4wsbpWgmalob6JLlLwH4RbkuyKpa0x9ncpqwzd8h0fSwQzTvUh9NhPqmm9doSnfap5hmtNg6vmHoy1Xl2t8HjjBq/WEJSBvaaHEmSQui0IUiWDqFdzR5cf8dKXrRAgNRvdUok5akz+IGMe97qIbA2spf29k+tBuFJwB8b75aR1Tfdq58MubAVyqQeIx6/F1vun+EOqvvCfgABH4WukTy574bZn1hKou0/sU6aFGLWJDtDY2AOHLhfGV1JNrXVzfpXvNSV5JaqF497F/iwoQq2NyrNaNQ88OaM+kW1URbJlAV5AzNNxKic2KUU49A/AaFexCCT8Eqr6mbc37W2+SKV/76HaKZzh9mHqf7PklatwXqMN8UZ33Fsh3lb32xFbU95qAYukSayiEiL4/G0DJ+jHu0x5u/23Kv2u/5ndDDJNIkvIK1WqAL4elQQwynV7ZYraBmsDIvYPBWEXV+tMZxXtiQZ3EigOwt557OwvtM0fAU0ebBvi0QwBXxc3QM0gxwBWP7k7bzHslHU0jGc96gW6lyKTZYxe0tr2KxLnojCQ6CejXPFW6stNNmCtsA4AEduWSsJ3HSlr+yMzvFHdLs2kRbyutVFy84dG8NXJpMui8M0KG2B9yH+AZOYNcqQx73VR7s+zmUci6CVI+08jPOkxUwJFr76YVTK9UlIey6RP4LCN7TnWxYsk5uKmuUKjXZdXmecobL56AMm5R2ULLfoZY4aaDU4gTg0q2bE16ICQHC8drXc+yn07RarCoXAc7ByDG6Hw/pCQ+jlZJ1oo7rQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ext2: ext2_acquire_dquot() deadlocks with thaw_super() on quota
  queries
- [Medium] ext2: ext2_acquire_dquot() SB_FREEZE_FS still leaves dirty
  quota buffers
- [Low] ext2: inaccurate Fixes trailer citing 907f4554e252 instead of
  1e8b212fe5dc
--

commit 3bb5b5f402f6098a184ed71e73101d4b3856a6c7
Author: Ye Bin <yebin10@huawei.com>

> ext2: protect dquot acquisition against freezing
>
> Writable open reaches dquot_initialize() through dquot_file_open() without
> holding any superblock write (freeze) protection.  Quota acquisition may
> write the quota file through ext2_quota_write(), which can dirty quota fi=
le
> buffers after the filesystem reached SB_FREEZE_COMPLETE and violate the
> freeze snapshot.
>
> Add ext2-specific dquot_operations with ext2_acquire_dquot() that takes
> sb_start_intwrite() before dquot_acquire() takes dquot->dq_lock for
> non-read-only acquisitions, matching the freeze protection used by other
> write operations.  Read-only lookups do not write the quota file and skip
> the protection.
>
> Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility int=
o the filesystem")
> Signed-off-by: Ye Bin <yebin10@huawei.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  At 907f4554e252 ("dquot:
move dquot initialization responsibility into the filesystem"), ext2 did
not support filesystem freezing yet.  Freezing support was added later, so
this should probably be:

  Fixes: 1e8b212fe5dc ("ext2: Implement freezing")

> diff --git a/fs/ext2/super.c b/fs/ext2/super.c
> index fa688e89ddf41..04dc5a846f7bd 100644
> --- a/fs/ext2/super.c
> +++ b/fs/ext2/super.c
> @@ -349,6 +349,35 @@ static struct dquot __rcu **ext2_get_dquots(struct i=
node *inode)
>  	return EXT2_I(inode)->i_dquot;
>  }
> =20
> +static int ext2_acquire_dquot(struct dquot *dquot, bool readonly)
> +{
> +	int ret;
> +
> +	if (readonly)
> +		return dquot_acquire(dquot, true);
> +
> +	/*
> +	 * Writable open can reach quota acquisition without freeze
> +	 * protection.  Take it before dq_lock so writing the quota file
> +	 * cannot race with freezing.
> +	 */
> +	sb_start_intwrite(dquot->dq_sb);
> +	ret =3D dquot_acquire(dquot, false);
> +	sb_end_intwrite(dquot->dq_sb);
> +	return ret;
> +}

[Severity: High]
Can this deadlock with thaw_super() when an unprivileged user runs
Q_XGETQUOTA on a frozen ext2 filesystem?

quotactl_cmd_write() returns 0 for Q_XGETQUOTA, so quotactl() holds
down_read(&sb->s_umount) without waiting for thaw.  dquot_get_dqblk()
still calls dqget() with readonly=3Dfalse, blocking in sb_start_intwrite()
while thaw_super() waits for down_write(&sb->s_umount):

CPU0                              CPU1
----                              ----
lock(SB_FREEZE_FS) [frozen]
                                  down_read(&sb->s_umount)
                                  sb_start_intwrite(sb)
down_write(&sb->s_umount)

 *** DEADLOCK ***

CPU0: thaw_super() -> super_lock(sb, SUPER_LOCK_EXCL)
CPU1: quotactl(Q_XGETQUOTA) -> dquot_get_dqblk() -> dqget() ->
      ext2_acquire_dquot()

The later commit "quota: use read-only dquot lookup for quota queries"
switches dquot_get_dqblk() and dquot_get_next_dqblk() to dqget_readonly(),
so ordering it before this patch would avoid a bisect regression and
prevent a deadlock if this patch is backported on its own.

[Severity: Medium]
Does taking only sb_start_intwrite() still allow a writable open to leave
dirty quota buffers and a dirty quota inode after SB_FREEZE_COMPLETE?

freeze_super() runs sync_filesystem() before locking SB_FREEZE_FS, so a
writable open that enters ext2_acquire_dquot() in that window is not
blocked:

CPU0                              CPU1
freeze_super()
  sync_filesystem(sb)
                                  dquot_file_open()
                                    ... -> ext2_acquire_dquot()
                                      sb_start_intwrite(sb)
                                      ext2_quota_write()
                                        mark_buffer_dirty()
                                        mark_inode_dirty()
                                      sb_end_intwrite(sb)
  sb->s_writers.frozen =3D SB_FREEZE_FS
  sb_wait_write(sb, SB_FREEZE_FS)
  ext2_freeze(sb)                 <-- does not sync inodes or bdev

Unlike journaled filesystems, ext2_freeze() never calls sync_inodes_sb()
or sync_blockdev().  This leaves an inconsistent freeze snapshot and lets
background writeback write to the frozen block device; flushing them in
ext2_freeze() or taking SB_FREEZE_WRITE on writable open closes the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D9

