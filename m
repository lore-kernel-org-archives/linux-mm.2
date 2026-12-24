Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A80CF606A336
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 12:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iw/0DBCP
Received: by kanga.kvack.org (Postfix)
	id 7911D6B05B2; Thu, 24 Dec 2026 07:15:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7415A6B05B3; Thu, 24 Dec 2026 07:15:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 67DF66B05B4; Thu, 24 Dec 2026 07:15:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id F01C36B05B2
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 07:15:20 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 33BBDC0C26
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:20 +0000 (UTC)
X-FDA: 85578771600.10.0949212
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 6DEBA180004
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:18 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="iw/0DBCP";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798114518;
	b=TTeyt9mUJ/fojsBRhC+n9m8ldCWTAelEUdu+hyUsdbbh7I30bS1gfDjtqiUsxLNaQTJMJx
	rL+GNKk8C5XyLSoQwUXYbhYfu9HFvlMh05XCLQVN1Ff0Yc+/VSkdYzO5Lx8Q3bNF4oqrIk
	MpSoVjkiIcGMep52X8vTpIvHEyL/dhs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798114518;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Pc2LZoMkBoPW1QbBitatA0GHj/XH1126eC+ofViIRBs=;
	b=vKuKPbSgjMbhFKmUEZTipihAWK60m3HOR2R84EP0rVGf2tkAWEC1ZMtD6NwIh8UwRsjdoS
	JiOeMwU2qtTLZdLLGhDhM7rP8TBjzcFnupurN9PL+l/ahL2qfhcbAg4uK5gv1NTz4HhfK1
	zQN9XldiHHxSzhiT5jS8MB3UGxtEwRg=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="iw/0DBCP";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B11654384E;
	Thu, 24 Dec 2026 12:15:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A36EF1F000DA;
	Thu, 24 Dec 2026 12:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114517;
	bh=Pc2LZoMkBoPW1QbBitatA0GHj/XH1126eC+ofViIRBs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iw/0DBCPAsZkq+wCxoZTkmM19Td1seyt97us2udipi4ahF2Jp4y5Mamptth7EPYnI
	 n7O4REqGYmIkwqf/Pur6icfjg0FQ3H+1oVf9nYwe6raGvMGBROuLOMZmJ4WjwhfRJU
	 FQasq/Et2K6rIpvZooP+Cz0gptxMVeAwBgfWqZQPrOq6khyJkCfZD9QUXF0t8s+Iod
	 qeC7ZnxPXeVFLGOc5Udtjsw3PK1CHO9Jd0ix8KtsNp76gaz9YBQP3P/oXMYdGa5WFk
	 Wbdgf4Ki20wCoQahW8qlFqBegdRQ7BVEo2/dUSfMu0pBXOHU4XArdUSEPgjlGeGvPX
	 1ilsBWvrl9NYg==
Message-ID: <sashiko-outbox-287285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 04/12] f2fs: use read-only dquot lookup in
 f2fs_statfs_project()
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
In-Reply-To: <20261223115636.275396-5-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-5-yebin@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 12:15:16 +0000
X-Rspamd-Queue-Id: 6DEBA180004
X-Stat-Signature: 1xsg15ez6c7r3rfxo6ue4azy8o7e6nf3
X-Rspam-User:
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798114518-934212
X-HE-Meta: U2FsdGVkX19h/R8og2bUR6nfDdqseMjrIkyP3tqNYHYnLCA/FH9hgGy8pN++1BUfx7QmnnErMG7+oayyWh+tboT1I6WGOgM3QQHwW29mXkzQ/H/D+qvd5lEE7z+ZQmgYDispoUuWAufr4uP5hJhlQnF39cLxCogIv83kAScrPB5pHK6/Cyjbz5GdEqfxF6rEBmWgXT9Wo3gDhmHb9wiTydqc5mK91+0uckov4SVW/gYrd3uDy9kqChawDDua/5XprMuObNMwxefi0h2eJFpTR1ldf/21saJSIM1V3rRPYM48KMn1vU8+VDlA3snejQc7/YSiXqlfnts2XDqBXq1gV+2nCKeUCPejhBA1tXt5D63OKw5PedyBjUSNgA5mVdfMdChnZKQJfyqLHELRNDyxBTt0F+3OQG5YwtiCN2QYXVEgkhOdaFdd0qSV60bGnMVwhvKTjrtKiIOX7eTR3wuQWGH1CR++/XmWBYQgpvmc7dWWBApLyVLrVTKdg2ZtC29+NvtxbqV/OLdmUnr0jWpQDrSKaJjCM/47PhhzypnZQ+XUwWDYpFsRDs2V1j5g+UOtnwkoSCL1lDa1QATXh8i2RKG3ZHTh2zwEcQALmNhOPFj1bZbpKx1B7jr9GpWgT87iSWktfYSumK6vvvR/TuGKl54o2GV7Ok1VdpxyduBEcrOWKVG+dKkGxDMCy02ipHeum8QwFCAKsJmVTiSYlDbVeR+nfZT5xN5Yuux6vywdZlZQeNDLI36xOQLVsA2rKJK4on7eCwG4L2mUXwn12YsvyxJHC9LLLvXnIeRUgkap0e6KQefYDCDGv0I7oXntdoMNaye41nmlw0gMet+9TRihidUPXKtZ71YvLO9ut+sX1hXMfSIHH9P3sZQ+PHuFNaIjpwioRV72AuOz/oiAQ/0Z7nX6pd/NEioNlbsszN5mYxjOImOZrskc1WB4KDYWiFENbpE0ttVD7APZhDj77I4
 3vfXOzO/
 hcq/K6/EYTOv31odFToiokew8Xv5l4HPKTYIQoj2+vo1jGGEurwkZz7Hs3uEcpmv0R2Bg5YABWDKvUdndoTAze+5DMs7SWaeektQ1uU1O8bEA041VaTquZ8e80DrFWo9gCQ+7UL0xMW1XlV/hhKIhN5xAVkPi05MjUNuuBYvIoVpVvZyjvgZ7DgwP8BKqSSETYv644hn+p/9IQ0wzPkY/HuwDA/7uzuwlemstWTRyLmzwMTagAoO2iZuyI1iXjmJzd6odcY+EKgsE7ovzkQM/uG5t3rbYJGOZsdK1e0QWz6k3HqbBoJfLrtCBsYr+gJH1o6vIkFZNU+ecIOG5iWQkmC98LA4MlCVC7rzpDnQUiqMqVkTFylKqNBr/+wft3e8zkuy3vYZN1e/yKelVm3YuFeIvU507PXHd9VArwsS76DTbhhL73qMQUUHxAAR7TxZ/qkXzROCnEfmc02XmmpMlFY+XCH01vpxI8lvpA0fhzY5bWWolgQ+vgiKocwk/k4YUgXyb3ePDD81OQOU8akezdikFy39ERvtetSY2VpUr+p5QdR0z4ns7FXqWH8SUM8FAbK09D83Y8SADmJeFbzeca/TDAxpHvfzZHoeLW7aO51hV8LW6eoUZYf8A94iImFwgL6xHUYPWIpf13Kfa9lsW+ZldNsSmFR+bQ7CTjDDBftb/6u3kXAIsRj1FnCl99pb2/gC1FfZgj2jDDPGeyAp6Mm+QMT1ArEaDJOSJbzUHdD7o6mNVMTkbx4DPr5BT99grnrDmp7VImjQd+m4uYtYXfAY4vTs9a04W6UYGEHi3dSS7bD+RRgvdG/Vk2iDiEJXMOORAub5lR0E9UiBW3tXY3Ng8cHZMuBnFtq6eUmvrCX5JOBB+Cr2Jyf+3hGkTca9tM3OPsQtWOg16FX6Yek7d8SLVBLvkyRPKMBknRo7NgD8Ij/E1Oqo4hQD17nPb3X1E1P07bbk44w5g8Vc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] f2fs: dqget_readonly() in f2fs_statfs_project() contends on
  quota_sem
- [Low] f2fs: missing Fixes trailer for f2fs_statfs_project() deadlock
  fix
--

commit 583650abe5b63fb744d39a1960fb95161f397bfb
Author: Ye Bin <yebin10@huawei.com>

> f2fs: use read-only dquot lookup in f2fs_statfs_project()
>
> Like ext4, f2fs_statfs() can be reached from ustat(2) with s_umount held
> for reading.  Instantiating a not-yet-cached project dquot via dqget()
> writes to the quota file and can deadlock with thaw_super().
>
> Use dqget_readonly() so statfs never instantiates dquots on disk and reads
> limits either from the quota file or from an already active cached dquot.
>
> Signed-off-by: Ye Bin <yebin10@huawei.com>

[Severity: Low]
This fixes a freeze/thaw deadlock introduced when f2fs_statfs_project()
was added.  Should this include:

  Fixes: ddc34e328d06 ("f2fs: introduce f2fs_statfs_project")

> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index 79214d4a54713..f7f278354e352 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -2230,7 +2230,12 @@ static int f2fs_statfs_project(struct super_block =
*sb,
>  	u64 curblock;
> =20
>  	qid =3D make_kqid_projid(projid);
> -	dquot =3D dqget(sb, qid);
> +	/*
> +	 * statfs() can run with s_umount held for reading (ustat(2)) and on a
> +	 * frozen filesystem, so it must not instantiate (and thus write to) the
> +	 * quota file.  Use a read-only dquot lookup instead.
> +	 */
> +	dquot =3D dqget_readonly(sb, qid);
>  	if (IS_ERR(dquot))
>  		return PTR_ERR(dquot);
>  	spin_lock(&dquot->dq_dqb_lock);

[Severity: High]
Can repeated statfs() calls on an inactive project dquot now contend on
sbi->quota_sem and cause checkpoints to set CP_QUOTA_NEED_FSCK_FLAG?

Previously, dqget() set DQ_ACTIVE_B on the first lookup so later statfs()
calls bypassed acquire_dquot().  With dqget_readonly(), dquot_acquire()
sets only DQ_READ_B while __dqget() still checks !dquot_active(dquot), so
every call re-enters f2fs_dquot_acquire() and takes sbi->quota_sem.

CPU0                                CPU1
statfs()                            f2fs_write_checkpoint()
  f2fs_statfs_project()               block_operations()
    dqget_readonly()                    f2fs_lock_all(sbi)
      f2fs_dquot_acquire(..., true)     __need_flush_quota(sbi)
        f2fs_down_read(&quota_sem)        f2fs_down_write_trylock(&quota_se=
m)
                                            <-- fails, retries quota flush

Because statfs() takes neither cp_rwsem nor sb_start_write(), an
unprivileged user looping statfs() on an FI_PROJ_INHERIT directory can
repeatedly fail the trylock in __need_flush_quota() and
__quota_flush_pending().

After DEFAULT_RETRY_QUOTA_FLUSH_COUNT (8) retries, block_operations() sets
SBI_QUOTA_SKIP_FLUSH, skips flushing dirty quota data, and do_checkpoint()
persists CP_QUOTA_NEED_FSCK_FLAG on disk, causing subsequent mounts to
refuse loading quotas until fsck.f2fs runs.

Every call on an inactive cached dquot also hits a slow path that
re-acquires dquot->dq_lock right after wait_on_dquot() and unconditionally
executes smp_mb__before_atomic() and set_bit(DQ_READ_B, &dquot->dq_flags).

Skipping sbi->quota_sem in f2fs_dquot_acquire() when readonly is true (as
ext4_acquire_dquot() does) and skipping acquire_dquot() in __dqget() when
readonly && test_bit(DQ_READ_B, &dquot->dq_flags) would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D4

