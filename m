Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26CE5606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 12:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFRFCKME
Received: by kanga.kvack.org (Postfix)
	id 19DCB6B05BB; Thu, 24 Dec 2026 07:15:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 175B36B05BC; Thu, 24 Dec 2026 07:15:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 08B4D6B05BD; Thu, 24 Dec 2026 07:15:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BFADF6B05BB
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 07:15:31 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3B0C480BCD
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:31 +0000 (UTC)
X-FDA: 85578772062.22.102E574
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 8A7A3C0019
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:29 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BFRFCKME;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798114529;
	b=D4pmDuIAXQ9kalstiBlaUV5p/bjdrIaRExuc7rJJlUUHpDPP2jOAmM8/4FVXTogAIFHTG/
	z4+bbTBmapGRdGeNVR7Vltm1lj5oJQe3cZpsrMplYhTGVEutNZW3U6WlEMJgZP20EcxCeY
	jcavNli6oojIfKXJ1LsJxCq1i4SO6Bw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798114529;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WNXarrgOE7TtkUbjI/tKkLcVgxvJvqYrqaxO3bIdYS8=;
	b=frUengGIoUN9fHfPziqq2BKsBMtkop7zksnVLwB07uCUALkJXeFIdEFOw6aoetkti1oASI
	ARXZVRfjVu0IsoD/JOoZJmzDFlL0zr6gCDDbe1LT7YB1rAwpVIAcDNLCwH1FB5ZJjQRu9g
	q97AxP85RWivpZh2fRRqPQaMba/v1cQ=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BFRFCKME;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E3C0941977;
	Thu, 24 Dec 2026 12:15:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E346D1F000DA;
	Thu, 24 Dec 2026 12:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114528;
	bh=WNXarrgOE7TtkUbjI/tKkLcVgxvJvqYrqaxO3bIdYS8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BFRFCKMEWifSH+pgYXTpoe7lMYQWJAbRjIzc20efNAFD/c19ozZ1PNwG8XyUuz19Z
	 G+q3Z5ykVBqmz34R/i0ROLUcU3HImK8psGTRZ5aKrJ5nekjF0S6e356ao/puxLGzMW
	 1+A1HDiZnX2nNUJg79LkKbwvU8kd75V8CMiE4dpOUNnXPQ+l9pLFmF60+ayn8qo8Dp
	 xFAAUcR95j+pZ/XYAqOL6u9bzsMA70WRPiLxr/Fwb+QRk9W+NnC+fU63IHM7HSW7JD
	 zhSJcvaG+Cd0HII+2kDX60/KTza8vHkkPrgQNnR2WdxVfvRxhwUjEomAr1pz0q8hai
	 Xj+ZwOeVR0TWw==
Message-ID: <sashiko-outbox-287293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 12/12] ext4: protect ext4_acquire_dquot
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
In-Reply-To: <20261223115636.275396-13-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-13-yebin@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 12:15:27 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 8A7A3C0019
X-Stat-Signature: 1bgpj3ottmof5o73om6bd1b4qqgsdhwa
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798114529-659096
X-HE-Meta: U2FsdGVkX18FQM+J9emxUleOBGSsuIlVbZ6Dx1ymUVP4jnIYnIrl0cM1zKzMuabzbZ9c1MfcW5e4Liq6bkv3DxnrwHeVJs7sC5YV2LpXElZIHIfIU3EKAcH+tDc8f0+BAx6O5Z3hH7AEL1fiXATp0rpI50g8l0Mm5q4VrTl0d3BnKkTtME2ids1WOqPjr5HfQ2wm5aGyYO7RRGgm12Sk6F9OhyGRvONkAiOxw1od+Y/KWtbOrfqOA/xYRdJeLx53UPSohFoDahauMBFLMxnWmlCnXaeyxG546OHpeeQsc4LK+AITaQPi/9yqoFHaTQ55mJ0CqHrRJYXy5MRZKvi46OuZEIr4Qonb6gg7VhJBJDCORzFgj6HRuH0/GaViFTd1xa5QODPh5fQr+eE9/ZA7nQ/CdPXAka2kdqL2pKEJuiORdNyTzINAfyex4ORNlg351pKmKosG8IqnF+qco9HMIED17qFlxw1FU31+A/TT3InBuYZa/Iyvp5xl+YCTXs/JVi0F8mWdY4Zh4P1rR79GCPqvi8kON4Pvlbj1qTAjLD3CqvovcyKpncL+k9m2SvisY+AxFOAFA/tnSBk09W4YYWuund5wS9evC1WUOe5cHJBtbYub5MPDT+Tscot5ZwUfLEhI1Eow4jO2YK4b50UqlMeej1WAnNUYcZHKa12wwHQbpywTmhX+u8Bf3jv0ixim6UJhWJZlesYk1D4fG9YH+yeJtzUdBM/NJOIoUF7nusyhCjDyV3VoRfDlfCK9GpaAizHx0zqV1mNmvFcPTvE5TaLoza2j6lk3VohjLfibumkzLKSVKxZgnEG7BgIt5yzDZF0CoYVoQzvtntAb22Y/kFLGCj0kUtfiwy/AGIZh5yrbtiDxlJ8XC1T2nd+SVuN5lEang1w74M+bAXmzswEjpu9DyvzI86+3xO1Y0HzLtIaKPkxLDhJhk37FTzyeER03Ym6y4DtgU339ydovO3T
 gWkYK+xa
 MN8gdvd+NmSwX5taO4zjJn2iaxqtt5HSaGo162UoBQDBx2WYQd2WQ8zYr5iaCrZKXzxUcM0uCFkB8LyleDXz6nReZJ2sk2Nr7fN17QX6zV06gW2UmC24gdWV+s3T0/rXYLJRkKw1oba7l2Fk96MPqw/oyIBpZIcnCdA0++ClVUspJ6PqcjUoUnAWTINpm1XDfM++YPIjxNcK4PXM6JWh9Xxt+8CvgFTaQXsV6H19v2JuKxC0awU+x4sNzlHRxw4mo3fIfBbC8gUFGvD/krYEFBGabn2UXHcxw7EFS+uwZz6KACHuHH6vAB7SA4eh8hSGjBn/dWdCh06r3f3tdFIvDiFnM2MKxW0Q65hD8oI2+NFj7DL/wL13033dc2ro/Zt1yo0VvXW2mj6m3VLFAlOgZYgOkl7UscPy0IrOlGq+j/wehNx1V4mrAptwD3B0LMKrSENJh9xTfhMZXwCIFcS4IwdXZkdoU6yQ9qnTKiF3eTjNa0D+ewMwb0T948F7wpWrjJGWyFT5gpT5on/gJXbif2hwgdXMy0ac8mjFrrRczU9FNnhYw898ZZLAUqWxj4HmCktyl1k2dznEa3iNVujF0wYKuixFJlMvMwsqfORMGm9eqPphgu9f6d7u956TjizbmVyAtXsY+xOZQ5yQvu5QgOIndy0bm+huIB7zZdE2e8FZwDSIbB8ldFAZFMKxbq1CDnOzHu5WtoB8rXls6TbG+op4Ibbw+eRK0lxutBz6sn5QSHX6cF6YS9GGuvx3yQncwiFOwvSwpXEznJYm7hzBg2DXCmxXOm5vyYhU1VmPas+v8M3+MqYaU1aoJBSZ1aVSgyCX3R88MA7KW9J/Fbq5exwZtFFyoMarQdDzOlq5yZXeLpXFyZJHtpm6prkrDf4GHBgJYyzHuOThp0/LEVXLNn2Y7Uet03kQKpRCiQ39Q54nc1K/5Xr2vmb+3P8wdP0YhEuI9t1lR7+vwgEA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ext4: inaccurate freeze comment and commit message in
  ext4_acquire_dquot()
--

commit 5dbee6514d45ff600e9e8c7fca46bd63b1cdec8a
Author: Ye Bin <yebin10@huawei.com>

ext4: protect ext4_acquire_dquot against freezing

This commit wraps the journal transaction in ext4_acquire_dquot() with
sb_start_intwrite() and sb_end_intwrite() when no transaction is already
running.

> diff --git a/fs/ext4/super.c b/fs/ext4/super.c
> index c1de068424ef9..309aa21817deb 100644
> --- a/fs/ext4/super.c
> +++ b/fs/ext4/super.c
> @@ -7180,14 +7180,31 @@ static int ext4_acquire_dquot(struct dquot *dquot=
, bool readonly)
>  {
>  	int ret, err;
>  	handle_t *handle;
> +	bool freeze_protected =3D false;
> =20
>  	if (readonly)
>  		return dquot_acquire(dquot, true);
> =20
> +	/*
> +	 * A writable open reaches dquot_initialize() and thus dquot
> +	 * acquisition without any freeze protection.  Take it here so that
> +	 * opening a file does not start a transaction on an already frozen
> +	 * filesystem (which warns and then blocks in jbd2).  Running
> +	 * transactions are already protected from freezing and taking
> +	 * sb_start_intwrite() inside one can deadlock.
> +	 */

[Severity: Low]
Does a transaction started on a frozen filesystem actually block in jbd2?

Both this comment and the commit message say that starting a transaction
after SB_FREEZE_COMPLETE warns and then blocks in jbd2 until thaw.
However, ext4_freeze() calls jbd2_journal_unlock_updates() before
freeze_super() sets SB_FREEZE_COMPLETE, so j_barrier_count is already 0.

ext4_journal_check_start() warns and returns 0, and start_this_handle()
does not check sb->s_writers.frozen.  The transaction therefore proceeds
and can modify the frozen filesystem after needs_recovery has been
cleared.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D12

