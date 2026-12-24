Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E781606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 12:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzpYB57z
Received: by kanga.kvack.org (Postfix)
	id 45C506B05B6; Thu, 24 Dec 2026 07:15:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 40D9D6B05B7; Thu, 24 Dec 2026 07:15:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 34B4E6B05B8; Thu, 24 Dec 2026 07:15:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 02C746B05B6
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 07:15:25 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7E4BA80BB9
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:25 +0000 (UTC)
X-FDA: 85578771810.28.9F9CAB8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id CA0BA1C0017
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:23 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PzpYB57z;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798114523;
	b=VIgBBq4V22SoMv2mfgvzCSavsPdtbcmIE0NGF7LFMhsoz8XZvT8SMWr70UDEOx6/PWpDx8
	PcqjdkKEEt6SLxANnbrcRsgithTS3pfYlI2KkZUDwrzEkduK90jW8f0g9D1NC2Cn8RJ1aW
	5KF1ri4uXXwOf6qRICeXswFz3C9mTvU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798114523;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3JTz2rVzGHVoGqGR/Aca4uXiAxCDLP0pVhE4lMEVN+o=;
	b=s5pApe9o3EOpd8Rv1ZjVcEgVtXZ3BwOKQF7xQwCrWhaaCCaioCyp2vZ5p2fOF1KTU6xnfL
	reL7s4uGzeUUdPcozZs0mVCY6gyqjIy79TsAhtyfGE+T/UpDSqw1G0exV+foIwiec8lhVL
	1TfZFixY+tTEyM7Bj0Cl6sSnj0c6lfM=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=PzpYB57z;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6569D60F96;
	Thu, 24 Dec 2026 12:15:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7F51F000DA;
	Thu, 24 Dec 2026 12:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114523;
	bh=3JTz2rVzGHVoGqGR/Aca4uXiAxCDLP0pVhE4lMEVN+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PzpYB57zrGh8a9vJLBb1TbqSyKxvUvZFQsxJXspSqLVdSI8hY1swbL+OgfhW/hUD8
	 +faN/eJXaq6LNxIz0G0QwpFlpdBLg9K86iMHE+OuG1NZ6MmnITWaJfLRPz+jHb3b8c
	 pEqTQfoX6Ta2D0AFJEhJCjSq9FMzDQ5+uGWtLioKoK9Ux0scXIvhpuA0t4GA2auM77
	 lOGFcL4kkHNu759E7+5RIJkoXggF90a3MkekgI6V22XoXhosoGM7lEiwRTMtlMRx8Z
	 QmEaK7KlF1r5MuNJQJst9l6QQAQx97lkuIxNBUPr4tZPkgmD1oG9ijd+lspWtzjckS
	 GoKZu/OD2mkYQ==
Message-ID: <sashiko-outbox-287289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 08/12] jfs: protect dquot acquisition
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
In-Reply-To: <20261223115636.275396-9-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-9-yebin@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 12:15:21 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CA0BA1C0017
X-Stat-Signature: sy81sitp9iaatxtxxi8f7957xxr6myjd
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798114523-194764
X-HE-Meta: U2FsdGVkX19jLMpIcwshk7BOvf6Qe1lgN2+6mLF4jcDEQq1+79Li2O7/YwAwgU0J3EQKyCfAM4jIh2pgIJkR/oJO4hUpMOOb/Jdh7wWUAkmaWJjY4uX+sK/H1PaSZJw/OQ6CS4pLNcsFX9AUacXEl9krVlmNsQ+b27gRidMp3f4AUFamuAkZXBWvxmwb4pNV9TZZl4Yx+olSdm7DC9ZWv/mEkCB70UK898RXss0x/bgIxmlh6AK32yv6YJXJ6FY+sioWG4MHvaT6LJHiHxc+M3xDHtREgr0zVVxg77b3Tf8ZrERQO/tUJ0YOl2g+CTNCHp33qtBICaX8nadLHiKurifm3fuolD3aiQ/iJM+N4BTUtD3Lri2N2rKBnEnQfdTOM+5wcFKtF+hVMtb830VoNNZBaAbxjjYIPDEldHsTSLVGhfqZpJCMZKLWwLqvFH7yr7toVDSX+yU/hOEE09oK6qMg3tm4/n5T+B/RD8oCrO5cf0JnxOgKnxPjK5umscJvNTRIcreMlDYf0pvp+ZYHMuc7hdF0ufGidMxQ9SUpd6MX9shTRt7YJ+I4uAibUe2ooROHTtkAZk39WwGknnDTCLRtvcUhIR5s0jwEAciM7T1pnAt1+Mx2zkwSdqXGt4CJWfzZrRPwPIznYis0IpibBca6aQsvEsNvxCYRbaoPomqIpGgtMlbKMKx0PyMt1VnyjINms6me4Qep9lr77sFuerUDQfYVJEHBfTfIZKfPrfkw89p8LkHXRDz7B+M8djw/QlmApe32YvO3DLg2myFWzkUG3gcOpR7RYntWWpPt2sOKeY2hIGPivlXVyBS7YorgIViAkGgH5EKUs5KyACjibQb/i+A20gym9h5ewZwBomRhMmNawJ0dkQkC4qUcIYnxyUL5nGsk8FI5C8mrbh0JYzmXHQcx36ti6kra2OxDd78AWWbPMGWZdYAi8PxgiFtFoRDRL3GqgKUsakRGZNW
 TWb+DHOq
 /4wDoCbUO/tcdg47IZoxAghCMgiUS8UAK7T6bG8VW2fhNve1cG9l9LlpOc51SjW9J5d6JeLAbp/IqviHg2ecMkZZaIXqh1CsgrAxIdgIBkuxdvtrN7ZtpD2IjwusP5mX6YElUZJbOORgNalKU3LpxDLHIGqOikxqYtaR4kMoCYz2cdtlkCwlVeqx4QD8tK51NjeWDFX6GpuS5DflhZd77RKEMjfh8VjtPOK4IptCwRkPU1pbJSeRXP9UsdXPPEvmKfXxVJ1DAF+4oJozViFYO6dpg9BqVWyGeIkWYQJZCuzxVJ70+8Qajcqj5aMjjE31CtTP8wwHdNDCHXieAwAq0X+gmgnRzbY7KE0O+pa+Ark+bBJcD3ujpYwWrJhHr5COk/OmxIqfKo8kbAJPZDCVPbCo7e1KkOkmZ8YEViD+BPRMsYArH9kueZmKMGbwH632s7HNFzRau75cWiV1qh8UDvxH3bg7WbjCLjdPxTD4YIQvsTvwbq2sCPsipyibsq1WC05RVkqkpF4QARgNYmnuNEL0fPQr001WqggCVJTGJ/HsKv2A9v/WZrMuW4OIj4jQcr0CdZ8Fn8jqvdCQRSQlYhZpJif33CjxoMDFMZ/1JRjD9dBMmdcKVcBkn2IneSWUSQxQ6BOHzRurkBVMg5AREr27oRZybpJ9JLDgL2t0K4YuBjaPB55TPmOnW+xJSUtjP/WRhd2LSwkSlL2+vRpKlQuaupvcBpEGz4oeCJzn+wQGS/ca8tmUIuYyLY6q1+fB7tz1Vp9qQsG7KsbD/3xrhO08iGR2EMh7wYHN49R5dGXQBiyONr2S33HScoLFIwl4Vbia4zyUyKuzs+ausltT/65Hl0OW71doBaNQPi0Bs6Uw2ONlPeWhQOmkqkL8jXLvzCsr1Nffi6kQvNaILtLM/DuKbhQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] jfs: deadlock on Q_XGETQUOTA/Q_XGETNEXTQUOTA on frozen fs
  before patch 10
- [Medium] jfs: sb_start_intwrite() in jfs_acquire_dquot() inverts
  i_rwsem and rdwrlock
- [Low] jfs: Fixes trailer cites 907f4554e252 instead of 115ff50bade0
--

commit f1e35b32ca122ef7fe861eecd5f8e9caba553c44
Author: Ye Bin <yebin10@huawei.com>

> jfs: protect dquot acquisition against freezing
>
> Writable quota acquisition may need to extend the quota file.
> jfs_quota_write() calls jfs_get_block(..., create=3D1), which for a new
> quota entry enters extAlloc() -> txBeginAnon().  txBeginAnon() sleeps on
> log->syncwait while log_QUIESCE is set by jfs_freeze() until
> jfs_unfreeze() clears it, and the acquisition path already holds
> dquot->dq_lock and dqio_sem at that point.
>
> A read-only quota query on a frozen filesystem holds s_umount for reading
> and waits for dq_lock/dqio_sem, while thaw_super() needs s_umount for
> writing, so the blocked quota acquisition and thaw_super() deadlock.
>
> Protect non-read-only quota acquisition with sb_start_intwrite() before
> dquot_acquire() takes dq_lock, matching the freeze protection added to
> ext4.  If the filesystem is already frozen, the task now blocks before
> taking any quota locks; otherwise freeze_super() waits for the acquisition
> to finish before calling jfs_freeze() and setting log_QUIESCE.  Read-only
> lookups skip the protection as they do not write the quota file.
>
> Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility int=
o the filesystem")
> Signed-off-by: Ye Bin <yebin10@huawei.com>

[Severity: Low]
Does the Fixes tag point to the right commit?

907f4554e252 ("dquot: move dquot initialization responsibility into the
filesystem") only moved existing vfs_dq_init() calls into filesystem
methods.  The jfs_quota_write() path into extAlloc() -> txBeginAnon() was
introduced earlier, so this should be:

  Fixes: 115ff50bade0 ("JFS: Quota support broken, no quota_read and quota_=
write")

> diff --git a/fs/jfs/super.c b/fs/jfs/super.c
> index e7b43c2860a33..176b32ed66a0a 100644
> --- a/fs/jfs/super.c
> +++ b/fs/jfs/super.c

[ ... ]

> @@ -821,6 +824,36 @@ static struct dquot __rcu **jfs_get_dquots(struct in=
ode *inode)
>  	return JFS_IP(inode)->i_dquot;
>  }
> =20
> +static int jfs_acquire_dquot(struct dquot *dquot, bool readonly)
> +{
> +	int ret;
> +
> +	if (readonly)
> +		return dquot_acquire(dquot, true);
> +
> +	/*
> +	 * Quota acquisition may extend the quota file and start a JFS
> +	 * anonymous transaction in extAlloc().  Take freeze protection
> +	 * before dq_lock so we either finish before jfs_freeze() sets
> +	 * log_QUIESCE or block before holding any quota locks.
> +	 */
> +	sb_start_intwrite(dquot->dq_sb);
> +	ret =3D dquot_acquire(dquot, false);
> +	sb_end_intwrite(dquot->dq_sb);
> +	return ret;
> +}

[Severity: High]
Can this cause an ABBA deadlock between s_umount and SB_FREEZE_FS on a
frozen filesystem?

At this point in the series, dquot_get_dqblk() and dquot_get_next_dqblk()
still call dqget() with readonly set to false.  Because quotactl_cmd_write()
returns 0 for Q_XGETQUOTA and Q_XGETNEXTQUOTA, quotactl() holds s_umount for
reading without waiting for thaw and blocks in sb_start_intwrite():

CPU0                              CPU1
----                              ----
lock(&sb->s_umount)
                                  lock(sb_internal)
lock(sb_internal)
                                  lock(&sb->s_umount)

 *** DEADLOCK ***

CPU0: quotactl(Q_XGETQUOTA) -> dquot_get_dqblk() -> dqget() ->
      jfs_acquire_dquot() -> sb_start_intwrite()
CPU1: freeze_super() [holds sb_internal] ...
      thaw_super() -> super_lock(sb, SUPER_LOCK_EXCL)

An unprivileged user can trigger Q_XGETQUOTA for their own UID or GID on a
frozen JFS mount, wedging thaw_super() and any later s_umount lockers until
reboot.  This is also a regression for already-allocated on-disk dquots that
previously succeeded without calling commit_dqblk().

Later commit "quota: use read-only dquot lookup for quota queries" switches
these queries to dqget_readonly(), so ordering that patch before this one
would avoid breaking bisect and stable backports.

[Severity: Medium]
Does taking sb_start_intwrite() here invert lock ordering with both the
regular-file i_rwsem class and JFS_IP(inode)->rdwrlock under CONFIG_LOCKDEP?

Inside sb_start_intwrite(), jfs_quota_write() takes inode_lock() on the
quota inode (sharing &jfs_fs_type.i_mutex_key) and calls jfs_get_block()
under IWRITE_LOCK(ip, RDWRLOCK_NORMAL).  Meanwhile jfs_rename() calls
dquot_initialize(new_ip) while holding both locks on new_ip:

CPU0                              CPU1
----                              ----
lock(sb_internal)
                                  lock(&jfs_fs_type.i_mutex_key)
                                  lock(&jfs_ip->rdwrlock)
lock(&jfs_fs_type.i_mutex_key)
lock(&jfs_ip->rdwrlock)
                                  lock(sb_internal)

 *** DEADLOCK ***

CPU0: jfs_open() -> dquot_file_open() -> jfs_acquire_dquot() ->
      jfs_quota_write() -> inode_lock() -> jfs_get_block()
CPU1: vfs_rename() -> jfs_rename() -> IWRITE_LOCK(new_ip) ->
      dquot_initialize() -> jfs_acquire_dquot() -> sb_start_intwrite()

jfs_setattr() hits the same i_rwsem inversion via notify_change().  While
VFS holds SB_FREEZE_WRITE across these operations so this does not deadlock
at runtime, normal quota workloads will trigger lockdep circular locking
splats.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D8

