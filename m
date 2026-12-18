Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32621606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lBTBSJTF
Received: by kanga.kvack.org (Postfix)
	id 0396A6B062F; Fri, 18 Dec 2026 14:53:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00FE06B0631; Fri, 18 Dec 2026 14:53:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E8FA96B066D; Fri, 18 Dec 2026 14:53:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id B64846B062F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:53:02 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 25BE6120937
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:53:02 +0000 (UTC)
X-FDA: 85558152204.11.EAB106F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 6468C40010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:53:00 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lBTBSJTF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623580;
	b=Am/f2lfxK5+e/ClUSkQFj518MoJMypg9Ko7sfbS9DSo4rIOoOrJ8Y7hMK/W506i6HlelpF
	IWfTmTIMFMZDA97c4VffbX452BWixuI3XEflZpaNSxe0tKoMvg60ZLq0K/P9g5M4KihwfN
	CAYtkJJsVgb9bpL4mG/Uf7L3g4vN4as=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623580;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BUzv8e1OhkCxolJEfDM99Vqsz0IdFigWXZJLuzoARhU=;
	b=I8yyz3vgkNp8UJF4AzK20yz4FcesrO+ahbdSFD3LExGzItsvYKX6mWngRjstrmfkvLnO6l
	qz/5qUzvHFxo+yfT/HB0PVTeoatdCzvJpCed8WX/vTSSLdavn+yFTXhnBkCReQNDyL9MMe
	+nl2HyYZzS7MBAXE+KouGUSAVqgy+5A=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lBTBSJTF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 93F4A41B48;
	Fri, 18 Dec 2026 19:52:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265121F000D9;
	Fri, 18 Dec 2026 19:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623579;
	bh=BUzv8e1OhkCxolJEfDM99Vqsz0IdFigWXZJLuzoARhU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lBTBSJTFmcfuJP5Ljo/Al5G06JNBVySCM7l3ClRx0z+dYcIVcnCqApGUvHrHtEgeQ
	 JJm29A9c/XOVJtuR6KFveGaY+QmdWvwJm3GHwNF32I4XEtABk7mMpdbYOWRPMUeXPw
	 aNRet+2OBq5yxXZdtt93bomRt2n3T0f98xLIyMAPziNWjT78a9rrk+53RjV7uRnd7p
	 PagcfBHFCCDz01rPGvO1vxqvOaDevLLEYaE7AqbETuglfn++fpid8J7f2nwScQ7B2m
	 pfhXyxvvNgOMAgNOHj1ELrMjoS2HunQaPhhK/KtWjhwDNMOXsSvLYN52RAHCOqfUSV
	 0k0rTYjUTOykA==
Message-ID: <sashiko-outbox-278584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 52/83] pipe: don't sleep for pages with the pipe
 locked when writing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-52-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-52-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:52:57 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: yifcewiqjtxpkzqx5b5hh4h1ssdmowem
X-Rspamd-Queue-Id: 6468C40010
X-HE-Tag: 1797623580-652541
X-HE-Meta: U2FsdGVkX1+8UHpvZZQTIqKuZL93/jDqonondzTu0O/epu1QtWuIMZB0q4dkn2+8VPQ7vWiG66VJP13RmED2XvpNdW0rb8TkmRCVkrlSbbelR4l18WGC/gtoBGvqVmYtkT/UYpGDDhBoPNrrxzoMJXpiChEoXlQaqStwJRisks3796gNdBaxwyswu3mLx1iLxPzo35j3824kzO7ZQZ/QfK0sfmBxYwSQg69/x+wI5Uy/whQ7UGISY6fsCm5u0GAjd/VbVm2NuM8OLFNorxpKKgVZSS4kpnUdycb56TB18n08GYEfMqmOBRwGahuoMOoioF7wXspbrC/67SZTVgmwKIKSCBiWTtgYuvk2U4SrsvzSPLsKCvEbC9C56rGTVp5JlksFw9f6B3c+ry99XYUWNuOk04/2dcH064wx6UQqCsbnIp1VWyl6rgWq3lK6Rjztk6ie2ysDpTa0VqcuO8XTRwXtUrgF6tUlXDRlhXIjFrEduVCvn9mBPjiNXoBSG8M24sdsG3tfLCCSBu4iRGfA+1sYvCT0zm/+8inpjbrtiLHQ3dyZH5bXd7chKT+g3Va0bZ+Tbt5zk0YXed42qzGI91ozH0+IPWfYjRZQn7vsFnEuldQTePr+hcIiy+9PYDmxKPgWOV7+4cHTJB0nc7S3OnT03jp2NhoXL/BvwfjA3Lc+gPjtuzG7ZrgiPLYKvSFQdsPy93HwyGOVTgLkPWQ2gCCkQ+Ro9g34fxlS0Wcj83S7AkIITcyMDmXdlhO3s+foF40JjtSof6cZwnRbJNm9E4Vbokl1ahkAwkAqZB8jEpRe4rMcNM+iCN+pAJ9nXsUV5dTl/uGex7V38aaHkpCGv3W5OnWqqKB6b3330hJ1B+Xt+5IACD2y8kUtIFrCylQvl+Rst7my2aXYxfwvUbK1+N9L++Y46cp2N/FS7Ww14ps2oopyhW8mCxu832oTFKPgMEnzBocnQw9lhsRN4i5
 4ilgOfIe
 ajyzkXte1MnoJLWpGvaDag0GCs3SYso5UqKbPhuMjUw4RnxnHOV5BADGEo6q9ihMEm6vhamildAqgUGFezd2kFWEeJpoBs/ebEdshfNV9nE2qx/KJKZXBjU9ffNR5e4TLSWkmrEK2ekdr1ru++96kuwdhO/d2sH9Bgu1Op+gpBsWjBB+/XAACSLuhr+WLBxTcP/hFEmswlNwAiL2/LTJeJ6Cz+xxWSsLF1WbACxjnj/8zVQGOswy9ZT/m7J6DHuwBvoJqCawEr08ngOrWIbKPbhQ60yQyAT4E6EYB4CTl5tUiTlLSLa/KYslWUapJHYZ6ARDwYeXw7OIqzvmIn8fL5+HbX4+sq5lx0GPCYq5HRLwt0Tp6BwWixX9Xdo7QIXOIcv92pl+tdCP5URQtnHtPsEglfEhJ44V03aEE3yuaHzhMHqT1Iv6CqK8DRMaOkNVBvIh6mgFMP9bdvzKRE/BPhGYPkoalKfIvwb+ahjvHDb+47ZhuiSMBlkIrV64B/dhmHd9zr4BwiA1ylSuGBM/3SKApYoUL0vgkjKVBSVNe6VgHmWWko8/NekGVHSKzXr5FrNjQedNM5r8ZD0WSPi+TNpNwcdILBj7+eBeBNKRun18cxP78Cw2ZnVVaVDv73gvRqU7vZzw6X+JVuhJgqwkCfOfj1mWpQbMkAfIBa3VSFxM7VyYu/Su0Hy1Nj9DqPb2nZkDaHAxn+9yuyqa+weiDFxc4pHY/oV1SbsCoVDgzJaJihbtMsjSv4LENsKAgR2tCBtLEu+89+YvJvmbhtI/7wgfPZA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pipe: PIPE_PAGE_GFP_NOWAIT bypasses synchronous memcg
  memory.high throttling
- [Medium] pipe: double copy and page churn on PIPE_PAGE_GFP_NOWAIT
  failure
--

commit 021d4973fc5ea37b16ed50e6629814f1070d67fd
Author: Christian Brauner <brauner@kernel.org>

pipe: don't sleep for pages with the pipe locked when writing

This commit switches page allocations inside anon_pipe_write_locked() to use
PIPE_PAGE_GFP_NOWAIT (clearing __GFP_DIRECT_RECLAIM) so writes do not sleep
in reclaim or memcg throttling while holding the pipe lock, falling back to
anon_pipe_write_unlocked() when an allocation fails.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index ced7239ca1bc4..4c3da5eb24166 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -50,8 +50,10 @@
>   */
>  #define PIPE_MIN_DEF_BUFFERS 2
> =20
> -/* The pages of a write(). */
> +/* The pages of a write(). With the pipe locked we don't do direct recla=
im. */
>  #define PIPE_PAGE_GFP		(GFP_HIGHUSER | __GFP_ACCOUNT)
> +#define PIPE_PAGE_GFP_NOWAIT	((PIPE_PAGE_GFP & ~__GFP_DIRECT_RECLAIM) | \
> +				 __GFP_NOWARN)

[Severity: Medium]
Can clearing __GFP_DIRECT_RECLAIM here let a single large write() or
writev() overrun a cgroup's memory.high until syscall exit?

Without __GFP_DIRECT_RECLAIM, try_charge_memcg() skips synchronous
__mem_cgroup_handle_over_high() and defers throttling until return to
userspace.

When anon_pipe_write() drops the pipe lock to wait for space, a reader
can read PIPE_PREALLOC_MAX (8) pages to refill pipe->prealloc (which
anon_pipe_trim_and_unlock() keeps while pipe->space_waiters > 0) and
splice the rest into other pipes via splice_pipe_to_pipe().

anon_pipe_prefill_and_lock() then sees need =3D=3D 0 and skips blocking
alloc_page(PIPE_PAGE_GFP), so the writer keeps allocating with
PIPE_PAGE_GFP_NOWAIT across iterations up to MAX_RW_COUNT without
throttling.

Calling mem_cgroup_handle_over_high(GFP_KERNEL) when dropping the pipe
lock between iterations would bound this.

[ ... ]

> @@ -1265,10 +1253,20 @@ static __always_inline bool anon_pipe_write_locke=
d(struct pipe_write_state *wr,
>  	}
>  	while (iov_iter_count(from) &&
>  	       !pipe_full(head, pipe->tail, pipe->max_usage)) {
> -		struct page *page =3D anon_pipe_get_page(pipe);
> +		struct page *page =3D anon_pipe_prealloc_pop(&pipe->prealloc);
> =20
> -		if (unlikely(!page))
> -			goto undo;
> +		if (unlikely(!page)) {
> +			/*
> +			 * The pool is empty. Allocate with the pipe lock held
> +			 * but don't sleep for it, like xas_alloc() does with
> +			 * the xa_lock held. If that fails the write goes on
> +			 * by reservation where it may sleep for the memory,
> +			 * like xas_nomem() does once the lock is dropped.
> +			 */
> +			page =3D alloc_page(PIPE_PAGE_GFP_NOWAIT);
> +			if (unlikely(!page))
> +				goto undo;
> +		}

[Severity: Medium]
Can jumping to undo here cause repeated double copies and page churn for
writes larger than PIPE_PREALLOC_MAX (8) pages under a tight memory.max?

Without __GFP_DIRECT_RECLAIM, try_charge_memcg() fails immediately before
reclaim or drain_all_stock() and records a spurious MEMCG_MAX event, so
writes over 32 KiB into a default 16-page pipe will routinely fail
mid-batch in a cgroup at steady-state memory.max with reclaimable cache.

On failure, undo reverts all already-copied bytes and releases the
allocated pages; anything beyond the 8-page prealloc pool is freed via
put_page() under the pipe lock and uncharged, only for
anon_pipe_write_unlocked() to re-allocate and copy the whole batch again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D52

