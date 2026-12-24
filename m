Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EF7BA606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 12:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ut2Nl6q/
Received: by kanga.kvack.org (Postfix)
	id 60AC26B05B4; Thu, 24 Dec 2026 07:15:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5BBC56B05B5; Thu, 24 Dec 2026 07:15:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F7A76B05B6; Thu, 24 Dec 2026 07:15:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E92AD6B05B4
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 07:15:22 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 67DD7140C3E
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:17 +0000 (UTC)
X-FDA: 85578771474.04.1FA4FD8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id AF5DA20012
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 12:15:15 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Ut2Nl6q/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798114515;
	b=2RE48hvX/TZsPBrZPkpnte/FAeeV/anblshxJnZoZnZjkWSel6mIkDp8NLNlrfDiKHhHF2
	RkpTfNzgzYGq5aGPw4m5cBlRkGvH9VwmL6++2Q9fpscE0jyoWSyzuHKqvtb2z39krP484U
	o80hF0UftyyWL3tWFVb5/1nDaK1skBQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798114515;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WEu62PiRDrPCcDleBcK3hB9ghQ5XlThHMH9OO9nQQXQ=;
	b=AHB4ptTFKeJghmZJsJ5gWROjQItjyXMC2L3KpRPH1JsKdVGe9cHEHC52SmO/AlDMBGF/Jg
	16/y01pihX0lmZPbg+O6tvmjPfSbtZT1Rcbw8FJ/jCLwrbpapEtLzLfA/qUiHpw3nyX8v/
	lGZrkx4j9mP/sV2lh7kLttdCO9ZJmSU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Ut2Nl6q/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E753A412CC;
	Thu, 24 Dec 2026 12:15:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD39E1F000DA;
	Thu, 24 Dec 2026 12:15:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114514;
	bh=WEu62PiRDrPCcDleBcK3hB9ghQ5XlThHMH9OO9nQQXQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ut2Nl6q/T41azwztmX3zjsLxqKNrjNmO10BDgsLMIVV2IpCihBD9BaAREbTkFGRWi
	 NvOO/kJdojNCcE/ICjRlhOeqfKriSpL+luk3edKfgjluW9kTmmYkHezB77kbIuadd/
	 0CYxgz927J1TEICmEq7EdibNfR2/63uX7emmdM3bR7iuqTSdPpziANR09sX6s+cbXt
	 1ALlvt5fSiHi6OS7DRf8icmJsbD+aVyvznRbua81MMa4Ae7tp2W5CtV/PyEqt2V1dQ
	 j05Yj1x1yoCnWgZKs2kQR7G0bSG9qeJfRnaXF4s4o4iteS7mJFPSsGsTjG9sS/82it
	 VrFUDbOZsUhkQ==
Message-ID: <sashiko-outbox-287283@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v4 02/12] shmem: support read-only dquot
 lookup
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
In-Reply-To: <20261223115636.275396-3-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
 <20261223115636.275396-3-yebin@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 12:15:13 +0000
X-Stat-Signature: 7nenyb41xioucfeyimahdjfhhs38h7j1
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: AF5DA20012
X-Rspamd-Server: rspam07
X-HE-Tag: 1798114515-583725
X-HE-Meta: U2FsdGVkX1/5fz+YXHD9Njq3ItRKZQ+6Fd3Vy/t5W8B40FDbMf4wS4AmHPblW85R9vcgE4ozfr54Wh1gAoMQoXak0LoNJRIlSZcAW4GFLl03qCWyTwxSa4y4wfE0ZjtbZAHrlcLnB8ud3JVM8bqSx7iN2YMmdIdxbFNAiWxaG70/i0RwfD61Ypdbh8fo266rj/1BR5DIrTDVfBaONICcd2GoL+KLqfUC6GGFdbje9+MsJCnmN8YsLTBnisP3I9gNIHP9Knwn92MLDPoUrxT7wJs4yg3ttLq86KJ0UO9zcCNbIdlF4zXOStYecJP6OAtwPbIyZaGdbWIUz+f0XziFZDvz5fzuNH84a+PfcsjNGi4/tnxEL46koUsCWAUhCISSFn2NOAZRznRvGs+jLxwWiKslvAXcGXWQotBhfdAmvhHZecuL11M+dcr1zPP3QUd/ynXlnW7mmYl0b3Q1bA1Gk55L0RKoJy2eRZ1gt+y0y77hLvWUw8Dowy6lxlWcHL8uNSvB/ZbYAQsqnaNnbm89nY0OMMSV1Y9tm9eRhADeZSv/QOY742TXUx/YFlWUvELb598V4vx+m0LF31YNFdjKQ+8cJ3eoZdM4DKQBEstxz7fiR29xnyct2+4BgmBP9n2+u/2/Yd0hsBctynYHBcPuo+zDDkLqOVwwC9aKd0CHuy0wXozKS7Uwav2EZl6Ce+2wY1jAE5tjQNThcgUGVUfHWnn50cHdO38f9yCyzL8X5SPWJ8KYxCtjwa6lVyQs77+qVFgcHMJQuodfwab8Z2se5uNTcWTYPQeW/YpKvAndUOYYSLUtcx8uo1Yt+YnawumBtUy4oxbTOBuHI+jmZI4j9grMGlDSm+eB1jYrHF7HBvU6Q6MKEqzNVZKaKItdHpkMxvE/5gfk/QxBM8IuiGxQgUul/MmLczO6buA55OnJgW2mN91bo3BUtblktckDsUAJQKexanPIN4WEXSWj6VO
 dIkeQDRM
 BcQwHxoJcxZ9k+lE1RAvYq3YwVIt8GdrXCX7z0ispZwscV/mpLhzUozlpWQ1UnwYZlEjW+3S1EKVuZy3urbkvsAak9lYeLWpaN0dHcfJ26LanTtEqRMfPW8qWIumfOqoaox0LtKYADm5npM9xVVhvSK3o1sRQEdH7/KMKHVaCx/4PvVJS61DYQxuUmlT/PxWw2z9JMMP2pr8IaIMO1I6xshEOXec5D40Plsed1JQoJy4ktTVmlJHQxunqAX0cWnf7bvFGVuKjm//S884OAF4xvQgOxmJP6ilDgZu+WzG0g8sHNy44kVUVRUZNqgL8+L99DAaoMDICJb39q8dXGUcUCx55FWcg8eEHkxY/mwVMGv1sxOEzDmJr6YK5rUmHGRU0Gv9KUWxFEjp6OVAVDy2IXTywYGRJEgwYFCgEWBF1NKkVh+H9xzB8DTMO1T9cg5XNn3KNnhDGQGJucOH9tojCUaVSx69vvGZZnIUXMKox8vTyjtXYlNaMcxkdiTfSxKfsh3guQtpmgbSYMvGB3OmFn3rbxpMXN7ykpZBwOUuo8YoFBhhuLGeLfU0Tl1nIvWE4fPwXMMXno0F9uC3/M9CKVNLxiW14egQtCdszFcM9R+UMGtOMQf22vXV8keSlx6xE8Bj6SMFA/HHATsYdxSky59OUuvr95u00kmvJEFCLHUYO7bK4wJkiKHw/Wp4RaJxML7wQ7C2onIJb6w89rtbkIgzc7ioKA5qAgZaMZldCgQ65PYr7A8A+dFXrND1pnOsH+bQJSEvUrME9ZarBffsrgtMdXpGGLjIx6zerp/iV+e2GjO4WZeuSetuhmYD4lh1SENOqwmpfFvlyMeRZOYfXGUbp3cvp64NXZHogu/GF1tD056rhMFf61T/N8OxtMks3oI0S5FN8L6yi+YCmiy0X7nWKAg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: shmem_acquire_dquot() takes write lock and skips
  DQ_READ_B on readonly path
--

commit 55c825888df0979ef64c474648980222192234eb
Author: Ye Bin <yebin10@huawei.com>

shmem: support read-only dquot lookup

This commit avoids allocating an rb-tree entry and skips setting
DQ_ACTIVE_B during read-only dquot lookups in shmem_acquire_dquot(),
returning the mount default limits instead.  It also factors the default
limit lookup into a shared shmem_default_limits() helper.

> diff --git a/mm/shmem_quota.c b/mm/shmem_quota.c
> index 63f0e797a12d8..d6e967cf7261d 100644
> --- a/mm/shmem_quota.c
> +++ b/mm/shmem_quota.c

[ ... ]

> @@ -230,9 +252,11 @@ static int shmem_acquire_dquot(struct dquot *dquot, =
bool readonly)
>  		set_bit(DQ_FAKE_B, &dquot->dq_flags);
>  	spin_unlock(&dquot->dq_dqb_lock);
> =20
> -	/* Make sure flags update is visible after dquot has been filled */
> -	smp_mb__before_atomic();
> -	set_bit(DQ_ACTIVE_B, &dquot->dq_flags);
> +	if (!readonly) {
> +		/* Make sure flags update is visible after dquot has been filled */
> +		smp_mb__before_atomic();
> +		set_bit(DQ_ACTIVE_B, &dquot->dq_flags);
> +	}
>  out_unlock:
>  	up_write(&dqopt->dqio_sem);
>  	mutex_unlock(&dquot->dq_lock);

[Severity: Medium]
Can shmem_acquire_dquot() use down_read(&dqopt->dqio_sem) and cache the
loaded limits with DQ_READ_B when readonly is true?

Because readonly lookups leave DQ_ACTIVE_B clear, every repeated
dqget_readonly() hit on an inactive cached dquot re-enters
shmem_acquire_dquot() via __dqget() and takes the exclusive
dqopt->dqio_sem write lock even though the rb-tree is never modified.

Unlike generic dquot_acquire(), shmem_acquire_dquot() does not test or
set DQ_READ_B to skip re-reading cached inactive dquots.  Concurrent
Q_GETQUOTA queries on a mount will therefore serialize on dqopt->dqio_sem,
blocking other readonly lookups, shmem_get_next_id(), and dquot releases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223115636.2753=
96-1-yebin@huaweicloud.com?part=3D2

