Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D83E606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 15:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlnuyyNN
Received: by kanga.kvack.org (Postfix)
	id A51186B05B2; Tue, 15 Dec 2026 10:19:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A28A26B05B3; Tue, 15 Dec 2026 10:19:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 93ED66B05B4; Tue, 15 Dec 2026 10:19:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2B93C6B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:19:33 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AC030A8D58
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:19:32 +0000 (UTC)
X-FDA: 85546576584.10.9CF362B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id EF69D40011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:19:30 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QlnuyyNN;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797347971;
	b=I1TBVEu45tUzpW9eB+LAKUVYxHx6c31dgUjIEZAiv0/Eu8kk7nw3RpgMCGuDGNqUsOT7LP
	z0QfdGJKu2BOu1AAtePWuwhaz4kdVPvI1Yqdl3wsl0YycLgBKJom2ZW51AbwUutyyjWKU5
	6IlUXREAXMfuLyqYnssBDIzRu0rFRH0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797347971;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0Wvizj1rg46nNKoBuHH7YTeEHaDPY7bPTuyE+Iu/fpc=;
	b=Uql3yy52SNDSWvR750yagH/+m3GrQ1lVhdTJTOumZHWJxr2Mqzg3Fk6QQ4Wy1TL+Jujlfz
	cDYdb/zrBmVpyzLLjJ5ULaYXWrVjy1RNFdZ7UhMgEmrATHKcGxRW5hTFqrgeKG/CNkyLra
	4JsU6rq8tSq5w9ckTqAcn94O8XBPz5A=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QlnuyyNN;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3E0F3419A5;
	Tue, 15 Dec 2026 15:19:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D0681F01564;
	Tue, 15 Dec 2026 15:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347970;
	bh=0Wvizj1rg46nNKoBuHH7YTeEHaDPY7bPTuyE+Iu/fpc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QlnuyyNNLtfVFP5CJJwA6nQ6skXuv7cUNF11aYtZPE4n8wGj67wWY51VDQ5XxONgW
	 KiA11sebcLOcRDu9ZVrVEMO+DtsZ8ek0uPsOlJthMa9Qe5vsW3ya4WICla9emQ+idr
	 tSyx22ys7p0GUXAKb469aSOkv2tdKuSRjxWZbiPEOYEq7Iiw6jzNL4AGXVzZqcoK5l
	 Y98BNNRxeL9dY1NznWw1II+4fJ2eZmbjbGFX2AWBi7lsF35wvrSa9zdBgGLARFJPlk
	 9ec/3D2/KydIqIH0ZYz2sArg1Cutl4Hmgn6g2ERLUJw2G9l8LrTM1HdWVCk/WzL1vg
	 VlBS3DBnwVWjQ==
Message-ID: <sashiko-outbox-270935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] mm/huge_memory: skip huge leaf check at unchanged
 VMA start
Reply-To: sashiko-reviews@lists.linux.dev
To: Offihito <gserdar734@gmail.com>, david@kernel.org, akpm@linux-foundation.org
Cc: linux-mm@kvack.org, "Zi Yan" <ziy@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Nico Pache" <nico.pache@linux.dev>, "Ryan
 Roberts" <ryan.roberts@arm.com>, "Dev Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance
 Yang" <lance.yang@linux.dev>, "Usama Arif" <usama.arif@linux.dev>, "Kiryl
 Shutsemau" <kas@kernel.org>
In-Reply-To: <20261214151843.292318-1-gserdar734@gmail.com>
References: <20261214151843.292318-1-gserdar734@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:19:29 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: EF69D40011
X-Rspam-User:
X-Stat-Signature: 6djh8mosu6ux4t9z57c7ugirfmk1jqiq
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797347970-461899
X-HE-Meta: U2FsdGVkX19LbpF9f9YjF9uA2G5XZ96ClQolWVykhEHKhxxw6dxrh9c3GFQnIBXSS2ZMW5vtiGPWPg7WnvYItkUY0Znj4vpyl/3yh63KRsYBYO6Gc1xKJDnipUhnFOz1MtqNCvT56iKIQT2z1AAspsEu4asFtKX91Cvu0W3Cqu9NGJ9iL7VJ4pIo9Ep1j45u1OrpGNvf+wecKIlcE1gvZj6dshSZNVFVkxhIcmjXIYfCLcUwJvZ/fc7YYY2K5+DfuJ110OJI78BK8SMcocd0GwmerFApwlxwjZZivq+AvcegnCB7UUMTR9lS4n73NNa+e+ZGhws+w2juj+5JZyoOjrmS2IvPbjOZ97zfhbJjTFA6kHi5GMhlFX875z2zehysfmFHhppvWYxsw/fVXs0KmXqsyOGXsSoDXNxUWznlObUCb325U6YbfUcpeQ9vQd+2dU1xycqkqG39uzq+zmRfA9FvZHv3WYMz0so9Z3HxJ3qwH8v8TW5gHNlRzrCiXrLnx0usUwFFgCqPJphfq6lhurD8Pt+2Ip3Sz/fOtxj7/nFhIx4fqxXrB8SFbQR+awgltmPiQp1IspSTwQb4asGCtrj1oj4/rerveO0mXILsMnHc30yG8bxYWWBwG0Oq70fQt0J1/nu8VmDOYlc3nm1zT7yE3UnyDl8c3GPr5Bk2Uw5UCarue29Qb2mzsT9Aa5Yj5lXlhEbnY2bVu2RYMVg2hmKcRWWVNymraCNe4SPq5S6AEMG5oRbFZyxnBpRUav6j1TxDDxkmZTdOP6QgFlPNt2KH5gYVsxsVGg8J7Gpsp1oaXe+eMLFwkVuF7wYvN3WbMxugi83c68bDZuAOAM+qmaWbOJLlkrDlv0xLxhveHzNIQm4HDCkJuYse/iCDVJ6UuopdCGbc3tzrXMCDgKROVZzURMKB80CPbwVx+PFJs3kmJZl7wW1623/pnM9aqBhfFTfIJRXTzeeSy/WmbLX
 79WlojC8
 /moXY7jtztyk7Rn8UZxTkNM67QIstXFqBhlGi7JaMkm7GbCDonOLk6/OZfVCID2S0HvUdEoljLL/UyYB7Jb93IHIp3BiWXI3TrAVIirIyJsHeZXEVwAInv3uPYC44wHQ4Zya6lThDGTfUEcz4oB4DUZXnKTa4gTxCkapg+q10aToDl8GMzWqYaw0woTELn3BM/nBV5C9p4mij8AehuLzOdQ/yueF30I/mHk6XUv8PdZJoc/Lc92zM3VObMA9Bk9508aUrPXREmskseUBw1Mu4mBJIJF78pTvz4neRs2WMPRXYPySlMqhODE/1rRBlsQhH381RnQosQbJf+RmQiVPm4dBZPgPXrAW7xCPkiej2bNn6wcXpp1ARaUb/bAyp9VjYWfpQSimrRqBgva9WmbnZjCeA5Wk7JxqdBnJ4bSng895pMJOW5V6I3iPX4YDQ674qBqE39kfJ7zwoeTqlkmVS5pG+hW4uRK7WeZ13ExkbT0kTaSi7L4mMFg/mlImJBW3J9nXjPeF+SqeibbLM91/RAbCmhr0tZ1uezG7hcAARBcG+ne5T4UWz5wSbLgU2imW1ZDfvY+Wwq49lc6AYqjG9qaxGo8VOag4w8LHJ4odnxdVNTaYa14tPDavYtBLbMnVDK0V2V3CNn/Wryx20g6ttZZlG8BAAS9gzHMAXKt+ntZgNVc9+lgg2FTLP16+zNIMIAudIuYMWbBeITZcepl+TF9jgy4WB8dnis6M9B6uuYr/cNP8/ZRt/7RBD68wNtMM+J0sgq+e8MjktMYdXKg7uQlfgpeAKgVYu7tfIJv2j/PyNGpG10/gz7OV0v299MCo718I1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm/huge_memory: RFC reviewer question placed above Signed-off-by
- [Low] mm: redundant guard on dead start branch in
  vma_adjust_trans_huge()
--

commit 65cccda86a7fed9f54869e1a3a54928a6ebace6a
Author: Offihito <gserdar734@gmail.com>

mm/huge_memory: skip huge leaf check at unchanged VMA start

This commit adds a start > vma->vm_start check before calling
split_huge_leaf() for the start boundary in vma_adjust_trans_huge().

> Would this shortcut be useful as a cleanup, or would you prefer
> stronger performance evidence before considering the change?
>
> Signed-off-by: Offihito <gserdar734@gmail.com>

[Severity: Low]
This question for reviewers sits above Signed-off-by, so git am will
include it in the permanent commit changelog.  Per
Documentation/process/submitting-patches.rst, commentary meant only for
reviewers belongs below the --- tearline.

> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> index d065b26a94dfa..cb3ba35fd45f0 100644
> --- a/mm/huge_memory.c
> +++ b/mm/huge_memory.c
> @@ -3607,8 +3607,9 @@ void vma_adjust_trans_huge(struct vm_area_struct *v=
ma,
>  			   unsigned long end,
>  			   struct vm_area_struct *next)
>  {
> -	/* Check if we need to split start first. */
> -	split_huge_leaf(vma, start);
> +	/* A huge leaf crossing start must begin within the old VMA. */
> +	if (start > vma->vm_start)
> +		split_huge_leaf(vma, start);
> =20
>  	/* Check if we need to split end next. */
>  	split_huge_leaf(vma, end);

[Severity: Low]
Is this start > vma->vm_start guard needed when split_huge_leaf() already
short-circuits and no caller ever passes start > vma->vm_start?

Inside split_huge_leaf(), pud_split_required() and pmd_split_required()
already reject address <=3D vma->vm_start via IS_ALIGNED() and range_in_vma=
()
before walking page tables.

All three callers of vma_adjust_trans_huge() (__split_vma(), vma_shrink(),
and commit_merge()) pass start <=3D vma->vm_start, making the guarded branch
dead code.  At the same time, split_huge_leaf(vma, end) stays unguarded
even though commit_merge() routinely passes end >=3D vma->vm_end.

Either dropping this asymmetric guard or removing the unused start
parameter and split_huge_leaf(vma, start) call altogether would be cleaner.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214151843.2923=
18-1-gserdar734@gmail.com?part=3D1

