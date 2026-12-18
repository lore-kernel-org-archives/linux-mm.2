Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85D31606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWRhc81I
Received: by kanga.kvack.org (Postfix)
	id 4626F6B06B2; Fri, 18 Dec 2026 14:57:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43A036B06B4; Fri, 18 Dec 2026 14:57:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 378B46B06B5; Fri, 18 Dec 2026 14:57:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E60116B06B2
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:57:41 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7240D1C43A7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:57:41 +0000 (UTC)
X-FDA: 85558163922.29.D914FF0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id C3835A0007
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:57:39 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mWRhc81I;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623859;
	b=ZNwGmIP9+DsfS1Mydkqt6SRNMmJyi97RBjSunNPNUxLCUXAMB+JCGFq5qdPydcmwldSj24
	Sg4Mn32rn3Yd1ktL6tU65VHdFm2A265kQoL1z0eBeBzklrhmv0g4iA9ni/KrpcrgjUpIj1
	hyTvjb4ldPgAI7MxOD+NuScKNEFQunA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623859;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Vf93KcNVYXNrn5DkubNOBeSo4RuJlwTO0BIdfi2g/cc=;
	b=yZEaaC5FC8mGF4UgTXOruIVzG4/Gh48acLkh+0rQ7+1Q32ubNcjOb0HJmDgDdv+YN9OO+8
	1cjoN3raBbi0r3W7FE/fU0nuvH1R+hwo8/0ehglB9DFzl4ZW44MFcxQvE+MkkEtzcy9hI6
	mQsvBk794OnwQtRYROaXjuS5V5Rt7qo=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mWRhc81I;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D91B41142;
	Fri, 18 Dec 2026 19:57:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34DE51F000D9;
	Fri, 18 Dec 2026 19:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623859;
	bh=Vf93KcNVYXNrn5DkubNOBeSo4RuJlwTO0BIdfi2g/cc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mWRhc81ISFiRtTrK/SnJvegV3lZV/r182rm6SxgQz0tfyGbfNowVTVxiUTzz3bpwK
	 3uvhsCcWEiZmcFJCQdWZZ3ARCJpM9GFfWGLxL+vjrR9HdW2TLi4d07kGTgkXvWfKoW
	 kjOUTljP0BeGiDGCCmlUiOknBbWmois+H6Wly3JsxFixIpZQ/u9cOsHcM21Q1K2ksx
	 ERMHjR9G2EhiwxjxZmNsN23L4JQuBoxCsnVO+soEa7+XczopKahGen5xo5VqK48PzD
	 V6FCf8Z3ckkXAcyMBTKkmv8ftotLiHzHV7NB+P6mmrC2+IZQ6Qz1r4rvhzU7ChpHzo
	 tW29Tp7RlWAGA==
Message-ID: <sashiko-outbox-278600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 51/83] pipe: don't take page faults with the pipe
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-51-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-51-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:57:37 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: gghyhygky73977tfyfh8typ91zcy4d1h
X-Rspamd-Queue-Id: C3835A0007
X-HE-Tag: 1797623859-345386
X-HE-Meta: U2FsdGVkX1+NZsJCCcOOwhi+JiUQzCSCQ2KvIqcLUYKH0tUpugeKzYVBkqogVGvMuSS/jLTkv09MJad1YfDRqGtqyiIMEZk7ezjC4LlaCDz4T1yqbapFFaRGWHYvkBJiIP0TJphU/e3TOCIr+YoN0eULaB3e1YKSsjPKeqXt129wa2UAw+aIbpvaJpxqzpw05tZtssCY6qlkvGzbzCCooYLb07YBl4zJ/1ic73tW4uaYnLVQ5/jVtY/8sVfZ5p03qsCfJ4ErlhVTdHtRwWn/tVNCYIcRTdMsaGsdmwkYLbr4XyKKTc8FFpwOsueREVTwBlq0/2M4wP8I0lGw8HGBK33YGysN7plrm8+qKwV04zW7CIP1deeTUByq1VuZqzHyAuPB0zQmk1FO9YQmOOwMQaDOigT0Yl0YNTzrKIo95usVstXH/sCb+639BPUrNbyxkWW/NkqVlSCdvRQ/I0Sg5ZtqTTPqo0DXzRk1sHky0OFQXUzZcPjz9GcBNLuuQ/9Vxjhi1/SxIkHR4tBNl6yQ9Ty3v9+SZoJj3/CQ+AYfEleAwMM2XvNI6KsdOluTAgJDWqd7RYZRBbps5TExUi4HNhnumRABi49iAQi/zWoDLgyju49r6iDRW9q0Wql6y78Y2iMSoEsNPhf1e4udpIa5BH/ABnHYIuABiPLinOcs/nWo5azTF3FELyJHm4S84jhFRdLwrn2cUERTffJO1IDHcKkOfHOsqRyvUSUp/aImNnrG3b2stP1rrK1QWnzyhNn8b4+yx00ZWWJ/ff24Keu+TZCSHzqT4aBZRQJK23rsneur/Sl1+/GvrmqLyiIphCHGJmL2zHCsRCYH50tS4e6RxdKe7TTS6NiDFcHahm5bKN1XONgF7QO+HjCt8wUHSgCtbECK4apNtYTzVi6gFE7sXy0Smt8tp1a2wS5o9hXVFcPWN3xODXVACrzXJ/fMBg/3/a5sq+mBBHUEMrTRok+
 sJhZr2aG
 n9WasroeChly4/3KL4dN17xhEwNLoA2ueUk6ljZHQJ6DMeCEuYuMxtkkF1MjAyWy628TAu/shBd1pU2KbPp+CiZ7GnIvVX4V6gVDjtemn2G5MACy7t7JVP9yHkuxzl05x5ard+poom0FJcX9Uh8dh/Tf6V8OAJyYfOlk+U/5n21005M2V3x1NwobcuS743U/uo0rXWcLnsuUp+bAWJmJ+kDzDtk5UXtZ0z42jAQ8PHvhs4AyPeheiW6/gVtu9x/joiCR/mh5kxDcaN5XEAyJTQPTpC1L8vaY4EVQ6Fgh2iLD21/QTD8r3r2ECE/JqPYvVdQT5mMVuhck+TrQTnWGb92QE6GeixhQkDLLZI0SVmM6iu57hb1v6EPVLKo3AKjnjfqAoajDOd7vp9YgBOmdlOB0KwJDszshlxmn6kixJmPUe+mmKspQw5YNW9FqwA1oTR9PlunOiNuCgsYCX14D4kTVoqC6bIGVAu7juU5dPQNnVNO0FLB84kjlh74kXUAQJol6VmCk5n/f6OcF7Wqekba50tk2l9neexYCHNnvfPJ0XvWuUfo3gifE7wNmZ5aZ090lZiyaSRLrXzHImPWp9h1KLAKlzIb3daMe6YZniwv6EQwnF8LJqo5k3+QxrcwtFVErM5OrEDV6Xg6nkOFcR2/uaouCI4i2B3eFO2k22qAZjTsPkO9O5dRtz97c9ungqfSg6ANYmHKzjygIyOcP2PDwult/fbVCCyRl8/ENfaaNzSgp6qrOPDS7L9b+FQZz7ph4LQFAnEapRNaItZJlIhZl1Og==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] pipe: anon_pipe_write() bypasses signal_pending() when pipe
  stays non-full
--

commit e0d844cd08bf7d2d4099570672b96abeb6456568
Author: Christian Brauner <brauner@kernel.org>

pipe: don't take page faults with the pipe locked when writing

This commit changes anon_pipe_write() to copy from user memory with page
faults disabled while holding pipe->mutex, falling back to reserving pipe
slots and copying without the lock when a fault or allocation is needed.

> diff --git a/fs/pipe.c b/fs/pipe.c
> index ac388526c8ed9..ced7239ca1bc4 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c

[ ... ]

> @@ -1231,60 +1511,27 @@ anon_pipe_write(struct kiocb *iocb, struct iov_it=
er *from)

[ ... ]

> +		if (unlikely(!anon_pipe_write_locked(&wr, mbuf, merge)))
> +			error =3D anon_pipe_write_unlocked(&wr, merge);
> +		mbuf =3D NULL;
> +		merge =3D 0;
> +		if (error || !iov_iter_count(from))
> +			break;
> +		/* Readers can make space while a write copies without the lock. */
> +		if (!pipe_is_full(pipe))
>  			continue;

[Severity: Medium]
Can this continue skip signal_pending() checks for the entire write?

Before this patch, anon_pipe_write() held pipe->mutex until the pipe filled,
so signal_pending(current) below ran at least every pipe->max_usage pages.
Because anon_pipe_write_unlocked() drops pipe->mutex while copying, a reader
can drain the pipe so !pipe_is_full(pipe) stays true after every batch.

For a large write (up to MAX_RW_COUNT) from faulting memory such as a
disk-backed or FUSE mmap, the loop then bypasses signal_pending(current) for
the whole write instead of returning a partial write.  Kernel-mode faults in
copy_page_from_iter() ignore non-fatal signals in fault_signal_pending().

Checking signal_pending(current) before continuing when !pipe_is_full(pipe)
would preserve the previous interruptibility.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D51

