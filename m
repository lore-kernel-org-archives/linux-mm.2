Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99250606A333
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2KH3I9L
Received: by kanga.kvack.org (Postfix)
	id 768B26B069F; Fri, 18 Dec 2026 14:54:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 740B16B06A0; Fri, 18 Dec 2026 14:54:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 67D6E6B06A1; Fri, 18 Dec 2026 14:54:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 34EB96B069F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:54:50 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 712261A098D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:54:49 +0000 (UTC)
X-FDA: 85558156698.29.9AB49C7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id ABF4F140011
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:54:47 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L2KH3I9L;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623687;
	b=HAvaH9072PU77nVuwtwmvcR4/EHhKiJ6idKuzcj0cSWxjXcQ5Tz0uLL43o6SMcTgbLy2Dx
	IPuSfxzV1ZxtdUs1QqB4C0753I/9DiWMo5xjee5JXZsZ9mR6coz8DX6EuJMRZsFxHKBSnh
	ED240kRQdMT9ifJ8oxa7VMj4to0OpUo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623687;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lHhdzHYKHco7R0W60hy3JX638z32oioaD9JCQ+K+7bQ=;
	b=5pYL/3EF/W4GW+mZ4iAJwCj2yWUPwRv+7j2c0/IFh/miq5tdq4NdgLQ99ywIDFKOkE7eR7
	JGH8qqvi0DSQAVvlKXq9mU2D4tl+lUniF/02Iq0h2+xj6j/+XLtQzzABf6Blkv1TqoU4YO
	SL8NtztjgOelfr8bnxK3S+2BTjmBY2g=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=L2KH3I9L;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CF89C40502;
	Fri, 18 Dec 2026 19:54:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB3F11F000D9;
	Fri, 18 Dec 2026 19:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623686;
	bh=lHhdzHYKHco7R0W60hy3JX638z32oioaD9JCQ+K+7bQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L2KH3I9L/HkPYMdDdtO5rwt2Ajw80SboMLpsAHlmIpAfvj2QKJnTgabsFlCg8YxOm
	 AFalApNBeFqP3Kaywflk1d7bS/THRMZsJJ/Yst8iuN5wJsHAw05m6LZLb2TFTbzD29
	 ocXZtE79JyGDKZ3ndPofoHO44l8ELG3Qeax9HRTUu36bqCGxtLoVgq60P8I/1znGDN
	 /U2TFgG5cnutu+VpEkK089elewiMYePKm+lbPUAt4jsnei/x/npZKFlgD/o0AVYbjc
	 dsDiL7fEli0+n3tiT8hiG7/NoCfIY7sXI6KkOklzkVWOHBYCctnZ6zkye9zDcf37Um
	 F0yAciL8O0dYQ==
Message-ID: <sashiko-outbox-278587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 60/83] fuse: allocate the buffers of a splice
 without the pipe lock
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-60-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-60-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:54:45 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: ABF4F140011
X-Rspam-User:
X-Stat-Signature: oiz8877pb67m6xr674pyat9sgafaf5u1
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797623687-163932
X-HE-Meta: U2FsdGVkX1+2E1rXwK1mEFvQ5r1Scvj/3TVBY8esGY8dYqZ032GnvOVrmQJMBAutg1tCoCJ2r1dplx8LHYnSlk+T7SHWLGVaAbQHj4LcQI4DTSpp7tO305IW6UQaZ3D4Ok/fHqHNIkbH53V7HaMEFpQ8TfDXiIQP/6KBZmohXaXoqr1eMhCM9h69xP66p/oCpOlP+HFv+EWyBpykyIPXC+ci/wtowqhaP9XTL0wP5EXcorGI3RL+GLbQGXc2mOOnpYnW00vAntFuhRUFBBb8NFyxpxhoay6IjAewVHrbPVCTHqGVuK9PoNCWrI3HFWfm8tMM+syzus0lIF1g1Mygir7sDCanrVimpNPqvpZ35etZ8uPYJ42LKhp39aeWWEL0FYryorb1OFYQtZCY2rkLQD7sbUqgIqdsaQYg+Wsvp/st97n2X5FTQL1JMbIarT/YzzZvv/5gimhX+mp6dUJfvkpzIm5pjGNHGtvRuJXHBuS2o0cD6ekUGbh5b8ctW12QJse0DEvTvZAc4IV/P+atpJlM8QY7lCYXmQtOa8fhJRJRlIH3Uc8EOQ1P+ruJ+V3PKF1wFVKLTWZJGvywgwU9UJxq1j0aLcEZZcclvpLy18MkYINV7OXJG35v5uYx0zfJdUsHT0J32EhHzTeY6pUsinNcf7sXf4pMqQnsoLLduMXT0ORFeWfwqxCw0c2MzSBSWiPhh8mHBTDZWxX/qnsyCN1T0VTaRwGW93r/vO6HX5fJUO7p6DTx6vBglmyNgUFeTJoZg2WMmkr3ssJ7XtyuwimIJeP68buzXMNFXUMYJfzrfkzT5SLLH+tetgZi7IfaLOCh+YERyH+Wv/xQhQReZ5h9AbRYc2w6OferPIkKo4EOSlFTPT2QfiFl9cxAhuUznskHeBluELa+WFmVc1e8NlUijTvnwpiBYj0UWGEaO0oAT8xkJxPbLTBgdINnfxIu2PjaNxtyLKlpITdHVPG
 Bd/X0icl
 nnH01kS3mrNemxfyzzAhZjygZ+51m1yuVbIb+DEWAXqlb2rGZAgfzQ60y3O2LZm4AF/7eZA+6rNU3mVKDalZaDrP4Jl8rEdzhXOwqWhA2OSHOqTgTr6r2hturmBj6+JxSgAOqAfdf1iqwYzT/BVDXDg6t9P9n1827AC0pDo+T436frVAwfRslkHR/MQ1oc8bc21t3PEzIk66bNp8OmXC6roTeQLpfuHuL0X6CI5H/NBZmGBN+VVZdCUiELUAJFqS7ZRge+6+mn6M8z/vvvCfVF6DV2HyuFxivk5od8kYQXZRS9hmkYWQ4Xe/vpi9bUM14qnxlqYrjvmZeDUMF8mCDZ0PyysAgq+nF/B7rgPjhpdqT0bwUszRLjumhAsUDqcMtPfaXhTg8+qpgtYVICbOybGfZ1tBlKcR1CZIC1yhV/1oHrbPUTNgZLqrIlbLxlid7NbxHLt9lryWS4E0p2qEN9mE5MOa0B6bo6EhSGHsxxLMakN3yTIEhKHtlu5fS0QV1vq1w4xRA6KqR9fDAeAKhnU7lfqE2BXiCuIARkvQ9cm2oF6Q2FJFHaL120IyzMK9ATWsGbYqnGG4hJWs6BUOpPhW2bd8t5rsd+Vys6HndM7oWel0NhfNg0Hilp7AMIaIYbV3fc5N7R+d9QZ6NjKSA3IQE2WUTLEx/dAyJ4Hs5enOzqwiPh7fa/rQewmi3xNHuEyRlZb3B87MoIyL9HIQa5UHrH3Wsdk4kXYYhLIc4pK/FAdcvCaz6gIhE+FlwpNn/Bdf/26ntd/B5qblR2Llf798aKw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fuse: linear retry growth in fuse_dev_splice_write() causes
  allocator churn
- [Low] fuse: speculative allocation before pipe_wait_unclaimed() wastes
  allocs
--

commit 18492d303ed9d2ade7b3ea037917360d44ba3505
Author: Christian Brauner <brauner@kernel.org>

fuse: allocate the buffers of a splice without the pipe lock

This commit moves the pipe_buffer array allocation in
fuse_dev_splice_write() outside pipe_lock(), using a new
pipe_buf_usage_lockless() helper to estimate the initial size and
retrying if the pipe grew while unlocked.

> diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
> index a93dd7f6fa882..aa67a16c62242 100644
> --- a/fs/fuse/dev.c
> +++ b/fs/fuse/dev.c
> @@ -1903,28 +1903,41 @@ static ssize_t fuse_dev_splice_write(struct pipe_=
inode_info *pipe,
>  	if (!fud)
>  		return -EPERM;
> =20
> -	pipe_lock(pipe);
> +	/* For what is in the pipe now, allocated without the pipe lock. */
> +	count =3D pipe_buf_usage_lockless(pipe);
> +	bufs =3D kvmalloc_objs(struct pipe_buffer, count);
> =20
> -	/*
> -	 * This doesn't wait for data but another task may still be at
> -	 * the tail.
> -	 */
> -	ret =3D pipe_wait_unclaimed(pipe, flags & SPLICE_F_NONBLOCK);
> -	if (ret)
> -		return ret;
> +	for (;;) {
> +		pipe_lock(pipe);
> =20
> -	head =3D pipe->head;
> -	tail =3D pipe->tail;
> -	count =3D pipe_occupancy(head, tail);
> -	/* Writers only wait for space if the pipe is full. */
> -	was_full =3D pipe_full(head, tail, pipe->max_usage);
> +		/*
> +		 * This doesn't wait for data but another task may still be at
> +		 * the tail.
> +		 */
> +		ret =3D pipe_wait_unclaimed(pipe, flags & SPLICE_F_NONBLOCK);
> +		if (ret)
> +			goto out_unlocked;

[Severity: Low]
Does allocating bufs before pipe_wait_unclaimed() waste allocations on
contended non-blocking splices?

When the pipe tail is claimed and SPLICE_F_NONBLOCK is set,
pipe_wait_unclaimed() returns -EAGAIN right away, so every poll pays for
a full kvmalloc_objs() and kvfree() of the buffer array.

Also, if this initial kvmalloc_objs() returns NULL under memory pressure,
the !bufs check below drops the lock and runs a second full GFP_KERNEL
kvmalloc_objs() even when occupancy has not shrunk, doubling reclaim
stalls before returning -ENOMEM.

> =20
> -	bufs =3D kvmalloc_objs(struct pipe_buffer, count);
> -	if (!bufs) {
> +		head =3D pipe->head;
> +		tail =3D pipe->tail;
> +		if (bufs && pipe_occupancy(head, tail) <=3D count)
> +			break;
> +
> +		/*
> +		 * It filled up in the meantime so allocate a bigger one and
> +		 * check again.
> +		 */
> +		count =3D pipe_occupancy(head, tail);
>  		pipe_unlock(pipe);
> -		return -ENOMEM;
> +		kvfree(bufs);
> +		bufs =3D kvmalloc_objs(struct pipe_buffer, count);
> +		if (!bufs)
> +			return -ENOMEM;
>  	}

[Severity: Medium]
Can linear growth of count here cause excessive lock bouncing and
allocator churn under concurrent writers?

If a writer keeps adding buffers while fuse_dev_splice_write() is
unlocked in kvfree() and kvmalloc_objs(), pipe_occupancy(head, tail) can
exceed count on every iteration.  That allows up to O(pipe->max_usage)
lock cycles and O(pipe->max_usage^2) bytes of allocation churn per
splice(), crossing into vmalloc/vfree above 102 buffers on 64-bit.

Growing count geometrically (capped at pipe->max_usage) or sizing
retries directly to pipe->max_usage would bound the retries without
holding pipe_lock() longer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D60

