Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24848606A326
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 12:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1n/WZ2I
Received: by kanga.kvack.org (Postfix)
	id 19E1D6B00EF; Thu, 24 Dec 2026 07:15:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 14DF36B05B0; Thu, 24 Dec 2026 07:15:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 063F26B05B2; Thu, 24 Dec 2026 07:15:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D53EC6B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 07:15:16 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5A68A1A0C38
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:16 +0000 (UTC)
X-FDA: 85578771432.23.446E088
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id A7E01180004
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:14 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="T1n/WZ2I";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798114514;
	b=va1Wu+HHc8tcs3ezgKVbWrkGY/DJzckY9cfv1bKDN6GQE8IWs1MzmcXJnfFkUfdpE7Tv/E
	ydF3OepAV35crVZbaepA/UMgUjlLxeVBlD4s3qLWfHo5qIETb+MdsfvgZI9kkiqi5k67Tw
	X6Plcvp/7CqRWsP9yYlOSgalc+0PH1w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798114514;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rVZu9cR7Z4UThaoSA1xQVTH2jxadNNDjGvGtPLP5kCI=;
	b=mFNsAdMiJVDZtfgFvVBd468vw0w0tUwQ/ZmjTIvME45fYCnunMNq8VI+iAmkyt9ZkzE0bV
	d2STLMYQ6sqgTGwZthS95xYwF6JLzRpA2hQp0raDLkomreSnCwqUpaC5fhIQtpCdteEKcP
	HDUPUs+BqXdNn1kNUOiUb5UWaehBvOk=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="T1n/WZ2I";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5E6760F96;
	Thu, 24 Dec 2026 12:15:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC0A1F000D9;
	Thu, 24 Dec 2026 12:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114513;
	bh=rVZu9cR7Z4UThaoSA1xQVTH2jxadNNDjGvGtPLP5kCI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T1n/WZ2Ijs2gpY3riHLnLAuAbjEpWvEMxBumsL5HGMwaMVu3cssB2gC7sUEpuHeQc
	 3t592LAGt1D+oQ8vz3NNouYD0E7hoN8HqmVbzODUbsV9txuL3Fp8QuikAvK4LiPZ6j
	 t9vtA6nKaKLNHDE/LbcRbxiIJyvmtN7ZOy4Mu4IUTvhckV/3xKtJM/zQRev1eLNX4I
	 AadiKcsi7QUXkw/vWrIfI9x6sv2tr8uYWWbHA9S1No5nOIxDT/nMcVIC2uMDzsB9HL
	 HDtSqwU3s33tCXwOhFQtKg5TCjWyva7cf3BeSRxzd1W16QD21jh7L+WdcyYOrNV7QC
	 uWJR25UpSVPWg==
Message-ID: <sashiko-outbox-287282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 01/12] quota: pass read-only flag to
 ->acquire_dquot()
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
In-Reply-To: <20261223115636.275396-2-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-2-yebin@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 12:15:12 +0000
X-Stat-Signature: 8mzmgan5xspcwbmkoqneqtwt3y4b5bie
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A7E01180004
X-HE-Tag: 1798114514-279636
X-HE-Meta: U2FsdGVkX19RUtMO+9kjwZ8zzmnK1EEl88EH4/WAFvMLlRukt9QzNKEBLHr9WCTKiYWTe9f8FjXr7EFr6FRjDN9PSRie5bVcJaYcvNTRaYqKYcGD32UkGsdfmgql/hmc+Dx+OjeyeY8f8a0FxUIkgdHwLPratZLqivXx6PJ8gXpTMsmPzRIMAbdAJB6lT2EhmmB9TuCtAXtFMUxQzMzWHxs3508t8cmqqIQVFI2mcgWEVkeQP7cilyO9LCzA2TSBaH4k/1EJuvOSjKofUCJMy0c/9N7m/f5KDlobrGuD0w+yARz3xy52XU52T9AEl+ZNfLSNOVT9bFyJUd1+AkpOd8C27+Blc+MwpzYASltn8wDPxAw2BX+hyphwVYwC2/yCh6fRjAQz18pzbkZwU2LyE8ULsE++EECgZ080xWGmPbfmYAZ0w/qOkPu44RdAL0jsl8iqy6yAFIdAJ77A3pUj8NoeKlU+/evvBDvqAx6J54Ga+Pm8N1oOIPZdQ7kQ+F20dBmCj7rgvGViEbqUhXzGLn8HFT4UPYdcTrncHuHW0CV5tENP792+ePKCGLe7CEgApQgA6XZnEA1u7mQCUq/Meh5sS8Pc1z2mHlBsN9UoK8x5iTd8cWGg/xCHzkabMhqdyWLODM5KM17o6tHkyyzgTR2peZNklNDZiagGkLVKnxLJRKDOrjcGGPOUS81ul0asFHxH02FfWpWsQ36sCkiZNQw4lLJ3UbMYBDkwzcX8QOgw0xjCBgtaca1GXTfkZP8dysgq3POFM2zJjvUccvCpIEOedizvWSJfSa+o8on+T6bsPil0UfIonRxYm3J8FoDEI6f5YLpgItPALXTf26Pnz7ONf7W385mTDtY4SZm+sG/fuSlhGnbZX1ayNfb4UnGe0LJfLaNafNo1RAqGyj0TVFAQi8T5+x4W9w5PTgvH6JqDlX71KWDJTin10ZLz5WTZeE2dDpBbzR/4VBbyyVp
 3xw28b4t
 SMXfunBJ3OaQ67MOrgVDjSdPHP5+HM5UUqFXr97JkAkPTPrbVlthH5MSvtXnovRI/Z+bTs2W9BdBqUtSyfpECvAdYUsxm5LfaNyDfnGkZCCwUtuorU3mae/gNbx+K/ci/Q8pyRo0Im3J6EFj6jz2gYB9j9RCkCr4FRXCWx2eE8vM1v6nc9IluQA1xOAnMMIggz4QKQL2UHSieCZTv6cUAoMM8hsdafVsxNrzQECRt7aeHlHobnwPCt561OSqpdvEOcxoqra+ZZ2TqKil4Wf6LQMm41lyYwP65zAgJZU8vFisT1YSuWWTZsAQB+qVVZqxrq+ADitHs+scAOa/0whi+L9x+aNkY0nAk5Txxc3u1BIkSFrWCyJ7HeTM7roOmdlcP3mKzd2MEGxKDn4XTwVwABsazkwx2leh6W82fpv/KIRBDKeCCZhMSTHcxyn6k9AocrFROnlSUz3Ob0Rl8ribxkWBb4zcOrll8tMlFuw9Q9Agc3qTyx5W1JI6+x5JD8TSMg3k+djj39Xiaoys1Ahh94O+UBfnjouT3X9I4FCTV2KNPkbtQPP0PtqVGIvv6Hr0xCJqAdw6RbgKwUlqMaZaSrePfo+jMqrDc1MT1taM4yrpbdBkcaI6GdzCxL2+T8HXa1Sl0PHfAfTpXETR0I8KS9knYraHgHAJ9Tirb+8LwmmOc37+RQH2bRtxtFGsUCWjZ0i9qxGB4GspxscQhVtEvgnHYU+s3c84ch/nJMP8x3unN8PrKcUrI0a3Q7TQ9u1h3qtYOKXWkWtTkZHQguqk123xRa6gRubwo+18GZJUjSX1UgqD18+beB4DmY2NHj2hcGusbrYXusIOSOX3wiXJJJqMsyM3QIADYNLg+vRNPKGG5lak3M8bcU23hJn8XMIl54gx+hmIWFoCyMU9mDfajCjsmVD2q7InCNpb9S36JieL8WtNkf9M8YD6BzluM117YQKLp6rm8KuaWkn0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] f2fs: f2fs_dquot_acquire() holds quota_sem during read-only
  lookups
- [Low] quota: stale acquire_dquot prototype in
  Documentation/filesystems/locking.rst
- [Low] quota: dqget_readonly() bypasses fast path on already-read
  inactive dquots
--

commit 1fb8602e860f67d32d726db4d3de7f8369710df1
Author: Ye Bin <yebin10@huawei.com>

quota: pass read-only flag to ->acquire_dquot()

This commit adds a read-only flag to struct dquot_operations::acquire_dquot
and dquot_acquire(), introduces dqget_readonly() on top of a factored
__dqget() helper, and updates the ext4, f2fs, ocfs2, and shmem
implementations to match the new signature.

[Severity: Medium]
In fs/f2fs/super.c (f2fs_dquot_acquire(), around line 3728), should
sbi->quota_sem be skipped when readonly is true?

In f2fs, sbi->quota_sem is not a reader/writer exclusion lock between quota
readers and writers; its purpose is to signal in-flight quota updates to
checkpoint.  Both __need_flush_quota() (fs/f2fs/checkpoint.c, line 1509)
and __quota_flush_pending() (fs/f2fs/checkpoint.c, line 1538) call
f2fs_down_write_trylock(&sbi->quota_sem) and treat any active reader as a
pending quota modification.

When a read-only lookup holds sbi->quota_sem across disk I/O in
f2fs_quota_read() during a concurrent checkpoint (such as freeze_super()
running alongside statfs() on a project-quota directory):

CPU0                              CPU1
f2fs_dquot_acquire(dquot, true)
  f2fs_down_read(&sbi->quota_sem)
  dquot_acquire(dquot, true)
    f2fs_quota_read() (sleeps)    f2fs_write_checkpoint()
                                    block_operations()
                                      __need_flush_quota()
                                        down_write_trylock(quota_sem) -> fa=
lse
                                      f2fs_do_quota_sync() (returns fast)
                                      ... (8 retries) ...
                                      set SBI_QUOTA_SKIP_FLUSH  <-- triggers
                                    update_ckpt_flags()
                                      set CP_QUOTA_NEED_FSCK_FLAG

Because f2fs_do_quota_sync() also takes sbi->quota_sem for reading and
returns immediately when nothing is dirty, block_operations() can exhaust
DEFAULT_RETRY_QUOTA_FLUSH_COUNT (fs/f2fs/checkpoint.c, line 1565) while the
read is still in flight and persist CP_QUOTA_NEED_FSCK_FLAG into the
on-disk checkpoint (fs/f2fs/checkpoint.c, line 1722).  If a frozen snapshot
is mounted or the system crashes before a clean checkpoint clears it,
f2fs_quota_on_mount() (fs/f2fs/super.c, line 3383) and f2fs_enable_quotas()
(fs/f2fs/super.c, line 3466) refuse to load quotas until fsck.f2fs is run.

Like ext4_acquire_dquot(), f2fs_dquot_acquire() could return
dquot_acquire(dquot, true) directly when readonly is true without taking
sbi->quota_sem.

[Severity: Low]
In fs/quota/dquot.c (__dqget(), line 1033, and dquot_acquire(), line 490),
does checking only !dquot_active(dquot) cause repeated dqget_readonly()
calls on an already-read inactive dquot to bypass the fast path?

Because dquot_acquire(dquot, true) sets DQ_READ_B without setting
DQ_ACTIVE_B, every subsequent read-only lookup on that cached dquot still
calls into ->acquire_dquot().  Inside dquot_acquire(), it locks
dquot->dq_lock a second time after wait_on_dquot() and unconditionally
executes smp_mb__before_atomic() and set_bit(DQ_READ_B, &dquot->dq_flags)
outside the !test_bit(DQ_READ_B, &dquot->dq_flags) branch, dirtying the
dq_flags cacheline on each lookup.

Since DQ_READ_B is only set by dquot_acquire() (not by ocfs2 or shmem),
skipping ->acquire_dquot() in __dqget() when readonly && test_bit(DQ_READ_B,
&dquot->dq_flags) and moving set_bit(DQ_READ_B, ...) inside the
!test_bit(DQ_READ_B, ...) check would avoid this overhead without affecting
clustered filesystems.

[Severity: Low]
In include/linux/quota.h (struct dquot_operations, line 328), acquire_dquot
now takes a bool readonly parameter, but Documentation/filesystems/locking.=
rst
(dquot_operations, line 551) still lists the old single-argument prototype.
Should the locking documentation be updated to match?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D1

