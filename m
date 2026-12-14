Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 446B7606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIIRnzLo
Received: by kanga.kvack.org (Postfix)
	id 26A5A6B05B4; Mon, 14 Dec 2026 13:44:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1CCD66B05B5; Mon, 14 Dec 2026 13:44:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0966E6B05BA; Mon, 14 Dec 2026 13:44:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D46176B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:44:28 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5079C401B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:44:28 +0000 (UTC)
X-FDA: 85543464216.20.95A1F7E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 9E8AD40010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:44:26 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NIIRnzLo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797273866;
	b=xHfkrHQ+DnkJQFm5iJbBjNJbaZIZ30+2ESKVM7Fp6dJjHy1Bs5WBKfgQ15RkTRPmhDALNn
	QpRGZcnxJW5aWtXaBfBepiQP2MbxrlRo6DO6EOMicsoDSeiNl8uVappg3YMzns9M3GWPmO
	SQmXXtc6VdZv+0rPyUdmUrO8NCMnFSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797273866;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CwnKyh2pmHvjs0ieQ5Fs9fZqyRQTS2b4iVouic90tLg=;
	b=jU6KHz+BkR4f82NMs6G1YJ7ROsVaxRsus47UusYsiwtgR7oYr+PLvo0zKbndWAyzlG8Fc6
	srSft16YdlHD6J50nxzJlxoG+7YbBv9TKOvIKvqW9PGxcbrAEvmnOfS6lFFZdzimL4kGWR
	QCH/RkZzrdR3o8MA2CnBWAZpwTu0rlo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NIIRnzLo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C991F435F1;
	Mon, 14 Dec 2026 18:44:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DC301F00936;
	Mon, 14 Dec 2026 18:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273865;
	bh=CwnKyh2pmHvjs0ieQ5Fs9fZqyRQTS2b4iVouic90tLg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NIIRnzLoy2gsQZHQ1A83Znt1qMh8ongpjbvN8gu04tPXbHUn0lZNa8GrBQ80HF23T
	 Z/1+7e5LIs9iNCm8vjzBjHvoqbI6dJCBcb1n1Yp1kwTznOYbPRlq089CUmVuWPG6Lw
	 NIpHx8h7HgMabv82harf0tjI0reE4LfozgtrmM88nW2C9nLcT8zD1u099Vbso9r458
	 96omgmCYVMDpCzv94dKrSb0b8Ul+su7gAAOXRa4FI3LqRWLk3A3npeMnjrGyWIGt29
	 6Vnicg4NNcBad1iV++FMd6rndOnEAHUjxpmwz8kPzQLOFYV77dNrcrQJHyI4UhZ+8j
	 fB4+tI0RRJTOA==
Message-ID: <sashiko-outbox-269282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH linux-next] alloc_tag: let procfs copy the argument of
 ALLOCINFO_IOC_TOGGLE_TRACE
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>, "Mark Brown" <broonie@kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>, "Abhishek Bapat" <abhishekbapat@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Hao
 Ge" <hao.ge@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261213184407.1714862-1-sashal@kernel.org>
References: <20261213184407.1714862-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:44:25 +0000
X-Rspamd-Queue-Id: 9E8AD40010
X-Stat-Signature: oymm63u5dttpmzzupr9ebsrcqysntetf
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797273866-150116
X-HE-Meta: U2FsdGVkX1+MKyxkyOE8zY/d1h/oWpP6MfoSIipKrSYV7nseCJaMmMIQoA+3//ZgvHm0as2+5VlwVVEqpD9AeIlZNbpU6rmVNRoFYEyia7R3zKrTOX72XLO7lWiry1d68zMjpM9xJ5JpzKFDoqwElLucUZ3HAF+jrUz7uMnHEbjUq1qO4le4ojV+p63JKTbC91J0BiIODF0Jj8qmMCvUSZR8xM5ImgbGXJJTC4H9XYsCweTLAmpQBB5v3gzV+n98FvGnpf8PKikDBD47M/XX7iBIde/qgaSiWvIMiiigA5fwnQN3TUCfHHMHIP0+PPiRAYv+aaueWhqiCWmoYC2911bi+1RjU9DA3HjgPj5CQDMJyc47+n6KD9am0ub3Tg6RJ9B8doxqFO31SS8KYxjkcVOkkOQmaL+6XNSz2dWLbNEaHZzvKpwQeyYHViTm35sFEwNAqjidz5mR2YiOIoqKEgHli4lAlYuHuvX/3jiHZoW2LCXFfswNVkBn9vNgM67nKzXT3hWK3qr+lEobzaP1dTWOdWqLFYDEP/oIHyx6e2WRPGv5UZ3d/XVJb6Jrkiso1Yb2jZaSK2de0ILwOzsefAugVfeT27pf0qs+b8hR/FxA8trJgZmlzk1YgtR8Y7mbYVi/XNJDvvWBez+7tIHJhA4AdZODpCY7bmqPEKGC6S/543gfphtoVAXKZd3eLfsiQimZ/zgZnDZeI8z9OV11+YtZ2zA7jOp4d9BzFpphppbvp81fmwn5xdZK3TMgBr/M6k5iilp6FiQuhFYeSh5P41LHtAsCPBim33f2DbJLZp1QjSxn8cQk7noOvkWV1Kvar0ojtnxo/5INjxijnvMvB8s19jYEwLPlnwY5JpiGXb077c+affRI41IcS5PWaQUduAu6NDJDn/RER88EmUrjABrx978IOKRr4SFuSonHyTCW58bxZZvqXkYhrZOoQCGVsgOpo3Y6K1jeaQ/ipDP
 3H1g/Vev
 Vg4yDyxAag6Pyx8TXWXa/Aq9fcT2F4iwd2WYsmV0Yh3tweYLJyT23RUrLMvkif51ocDtox5KErm6Qp70zPWuAD8s51MuXXc+bRjTJjDcTxf1beF9MdFo/Z/6Q7mpW8Ld1uETmuGUpxVQ+rSMvQt1zDDDnoWZoVsEQgMFoFBzv/xBkfRkvEftDN1WQWj/CmoHJdIlON6HzpAuJyQjWT1mqopc2ukC7fkNCa8FTzfNMTEsKmuzLxVeegcuAFYverg2cBm5XN7k21V5GTbD07udZK3bPJMiGHr40Tcs7XkSEENZw578CvFkZ4VOiq2DTbmHdFnknGRECrBm+j6xwWMUcO+S+1dVRoXc9mZN9dOKzlNKsqGwZ9RT1Kfzroo9mhz5OLmX6H6utj5zMsXbNZdZIsLdZRJYQkXGA1AtIXWO1JBQFpiM8WGRq6/sW8P+QZhgij6O+XJZlau2W7t5nMcR1KXrbNzwS1xMIK8GFNN5Uq8btfuzFIfWtBRQIBbXJQnG0PKcS1EEgK6q9OVRbZiylzH/bYtdEyQkwebD6D88auoodkEqts5QSgnUBJBL9K8C/3BDllrcGEmFpIp2OCQsT9ZAAmyKn3Q2J3lenAcUH6iikbmd/q6rHh5QG6B6wKFIgiZkk2b/R0L9tBWtUVCan3xSWXSkodv/NlEg2g2WZcfQ+7TUMw9pmSoaBEGtt53VZu7RurXmFqdkY5PAB0PcpRn7J7TKgN7kH7OunYFsXwIHeJ0rK3CRuaDuHj8HhpXiRH8pfWqYYkyz7KL1E0pJjU/69F0YhL3crBGf5g+LGrK0Roc40KK8tfLIG6fo9AxexSjM2
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: Fixes trailer references ephemeral linux-next merge commit
  cbb1481c37ce
--

commit f928857c6eb3ecc5f0324ec23f81cc9e0a52599f
Author: Sasha Levin <sashal@kernel.org>

> alloc_tag: let procfs copy the argument of ALLOCINFO_IOC_TOGGLE_TRACE
>
> Commit d7c2fa638f96 ("alloc_tag: let procfs copy the ioctl arguments
> of /proc/allocinfo") in the vfs tree moved the /proc/allocinfo ioctls
> to ->proc_ioctl_buf(): procfs looks the command up in
> allocinfo_ioctl_args, copies the argument in and passes the handler a
> kernel buffer.
>
> "alloc_tag: introduce IOCTLs to toggle allocation tracepoints" in
> mm-unstable adds ALLOCINFO_IOC_TOGGLE_TRACE the old way. mm/alloc_tag.c
> merges without a conflict, but the new command is not in the table, so
> pde_ioctl_buf() returns -ENOTTY for it, and the handler would call
> copy_from_user() on the kernel buffer if it were reached:
>
>   # Failed to toggle tracing
>   not ok 2 test_tracing_toggle_and_filter
>
> Add the command to the table and read the argument from the buffer.
>
> Fixes: cbb1481c37ce ("Merge branch 'fs-next' of linux-next")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

[Severity: Low]
Should the Fixes tag be dropped or updated?  Commit cbb1481c37ce ("Merge
branch 'fs-next' of linux-next") is a daily linux-next integration merge
commit that is recreated on each release and will never exist in mainline
git history.

If this fix is folded into the merge resolution, the Fixes tag can be
dropped; if applied separately after both trees merge, it should reference
the mainline merge commit instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213184407.1714=
862-1-sashal@kernel.org?part=3D1

