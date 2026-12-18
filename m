Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C09DE606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 20:13:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJkw8c4R
Received: by kanga.kvack.org (Postfix)
	id 4B1426B06DB; Fri, 18 Dec 2026 15:13:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4626D6B06DD; Fri, 18 Dec 2026 15:13:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 34EA46B06DE; Fri, 18 Dec 2026 15:13:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9DE936B06DB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 15:13:51 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E29151C417C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:13:50 +0000 (UTC)
X-FDA: 85558204620.07.75D88C3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 2FADF40010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 20:13:48 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mJkw8c4R;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797624829;
	b=U1Izbo6RQ0DiIMEVM7nhGX/JuTDaRAnrrCb9+cJGLwBDkaWj10hLotZNBieJicUcsptHB1
	X9cR4xxvX4RpYHmWs8Q31O86UpOJRGcWIQ2Aa9+lb/lKIjSXW6UlwGZf/78zreEpaULHCG
	xNJoacNKH6PP6C7zLSqZ0KdUsAu9mCA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797624829;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7mKz8ESQm6Z9V9blJB+gLFT/SfJGj3ff5zSAUsoPwgc=;
	b=CHx0VFtScJ/Qu/gJJGKC/I3423bD2i63sHq4HbTCEhEbn0ojxJ1Lig+FNXbkZnwkLYvusA
	LkyigkXBBfkR+jMlHAdRRndFDzB6+2vVpUXeMbavK5L/ylwh4zK8OQDhM7A3AoZs+ibZvK
	nWXfivJUm01J83ua3sil+D5+iPM6Fyc=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mJkw8c4R;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 99FA362263;
	Fri, 18 Dec 2026 20:13:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B4091F000DA;
	Fri, 18 Dec 2026 20:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797624828;
	bh=7mKz8ESQm6Z9V9blJB+gLFT/SfJGj3ff5zSAUsoPwgc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mJkw8c4RBDvYF1dVQfgDtvWy8BzxJCDz1ytvtIgmUV2lXApJjLxbshJjoWH0hBcle
	 +O6cEef5DohSQAk71k5/qh3QdxBQzaJnHhKwDhIawrrmCiXE4rNNffswFb4jSFK6Md
	 ncjWAQg5iHo30MlOnie/wcL2HbVsd9VD7W8hva7+sbLvXytplT6NPAqJh8GTvnY/v8
	 CYkcJmIReVrv4Yv0JfOgIr9W9a+qw+7d/r1IzIATQzrAceBkaxu0sZOSaAIdNK3Ps4
	 7IRjEMkYPBD8NHjF574BuenbgZbPLOULVtGDC/B+m+0ujSxd3oGppUuCjeIOab4rD6
	 323V5QMgMKq4A==
Message-ID: <sashiko-outbox-278623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 72/83] Documentation: document how pipes are locked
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-72-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-72-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 20:13:47 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 369gfwzjjoxdbngrk3541khoxm4qy8mp
X-Rspamd-Queue-Id: 2FADF40010
X-HE-Tag: 1797624828-278806
X-HE-Meta: U2FsdGVkX18H/x5nMECqI0yZPzico0W98x5Odp0spkPGsM02s7Ry6IuRZQ6vpTW9Gl2mt6tnvtNUr7bPss6Yf8PlB1Og4bGNZhsUg8FafqBObX5TNuwh7Wcl8uSDNikBzWi2HMl/xEcDMMWOhL5YxEgNVipWOFy5UZrbuFQCzuohUQXa0QgjIsbvN/mi46H8RhQ8yf6mCdGDO98bV+Up5vLL3ek2dNZOQFs+fmpn7OTZI60ziMIQS5QeDCCAPk8kOP6orNqiJa9O/Mam3xVUOn5lbZuT1IAI5GbIhUbe/l9iUrHMDf1bR3xElJFKQd4VFXaz5xhbK3MNg4cduLxSLu1DJWMt2tpeF2LT07de7eoJsMhpi2qGlc08UTv5iyUsIDZk6h2W7M7TmF8CNvyUwPpyT7L6Lg/JNpofpI41PUAUJ6YOepNU1h6HBArzVcdrwPlw+YY9/GmGYxBhCQNxkGLJwieB1EmIbK2k91V1vRtuK321/fWlvZR4Usro97/VUtA+KfT1EJoEJ52iJ+cipvMXnO7dRq8Oh/YxJyO7FVS56SjkVi0MZmPDxmO+oo29NnsH6UqCZrh6Qyet65dLYYA4sXck8eImKC1/gSKPlGpF4nH8AxISKos9KsNSvBRFJM1Vnp9O8M1en4sRzWW71gqEzL/QcW1j7wCLxRjlYWjrnV4mjsQ0YbwD8j80J4wTylgrTXciPVi9qOuK9drlbqf49XXBVohqvpv3Xr7PUdwk7s1oD6/CfKNcdxfeiLbD+nYlnKKDrvl9ogwM0UzB9oelsmgGuFsMSiCj0ez/qYcvYu5IXI81kDOu4gSPvEk7B70w4xTroRZeMnTS9mrbrVsR619TbaaPqmrDDUmy6Q/OxAsG6RZ7zntdKmcJ/Zpqn2GWDw0CcKocMI8FO1/WLmP5gvk/J4B0gYyAGtmDsSf+al3Pm1B6oXb8ykBN+/DW4oFdq0DyGfPeG/mCCaU
 9h0LZOxZ
 iA5iSE1YB1SGFZO2ElrCzkKUDlFFWwWovMpN0Qhup85SC7qgFkarCDuMLL6eJsGiYwae9XXId648NWd3UtkmmjLEw8znoWGlu5FcGJezsBvSw/UpN0SBdVuvdBata2eLL0HeA1URrTPmUeCpB6fuy7Y9rIks3AgNSSunlS/o1eLWV+PzEcALP4k4FrdWCdbAZ2Vk7SmfNEJcLLcmQYkRAcBv8KFAIRuV+20f4kuR4j9tMp4HMN994IMKia2JadlkOZ8raOO5QHXtv5AY89VuV6WCTSexP0pvj98MA+t2jADxNFGKRtqaL4I9bdvlXavrXuhOfnjKz6MuORm/aA1dMv67o/tH0SAh5rcY4tl02ZUDf9XLnIRCsxZQ+43B1RNP5ME9o4jeYU1i0br7/aRItYYi1EhWZLyRAzgENx25c424aTYO2BdC/bSKLwxu2Xsj363yq4qVTtSll0BeQUWXxNFqWEfxRzeODVTVMSpQvJTCHiZpmdLh6y9/yZ0Uf4sgl+x04dEVo9+aoHRaK9WLzuTV2Ktnuv/oL2bvbJ+jc6De+59BRVUMhzSagE2zWRl2FeLUR4yRoBmDjU9v2FfAHnwayxI/+3cbZNjWtCOI/eH3VgVMshBBHyKKx8PAyiSWF/ZbGbrmNDAfLYkvEDmnGu4pwDBClOUVFkLwJ+NRamB7EHPGsE1cEMU5MrkL4qHUI6cf0Gxxa5AsPZRltQJ1HtOBDW1EZHlejbUpfNU60+jlnCL2ByIqCpltlFqXjY/OF+pW8ApV7Q8dtPVo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] pipe: unbounded buffer count under pipe->lock in read and
  vmsplice
- [Medium] splice: splice_pipe_to_pipe() and link_pipe() lack
  buffer-count bound
- [Low] docs: splice.rst wrongly says pipe_clear_nospace() checks
  space_waiters
- [Low] docs: splice.rst misstates PIPE_HOLD_BUFS cap for tee() and pipe
  splice()
--

commit b8fa33901ba47d09cc6a8f2f80a32c34aef75560
Author: Christian Brauner <brauner@kernel.org>

Documentation: document how pipes are locked

This commit adds a section to Documentation/filesystems/splice.rst
documenting pipe spinlock locking, reservations, claims, handoff, page
faults, lock-hold bounds, and signal handling, and adds a reference to it
in fs/pipe.c.

> diff --git a/Documentation/filesystems/splice.rst b/Documentation/filesys=
tems/splice.rst
> index edd8748084726..b25172dc56ba7 100644
> --- a/Documentation/filesystems/splice.rst
> +++ b/Documentation/filesystems/splice.rst
> @@ -20,3 +20,251 @@ exported for use by modules.

[ ... ]

> +Tasks that sleep for space are counted in pipe->space_waiters. A task th=
at finds
> +no space and doesn't sleep (-EAGAIN, a short count because the space ran=
 out,
> +poll()) calls pipe_set_nospace(). pipe_clear_nospace() looks at both wit=
h the
> +pipe locked and clears the marks.

[Severity: Low]
Does pipe_clear_nospace() actually inspect pipe->space_waiters?

In fs/pipe.c, pipe_clear_nospace() only tests and clears PIPE_NOSPACE and
PIPE_ASYNC_NOSPACE in pipe->flags.  The callers pipe_end_reserve() and
pipe_read_made_space() check pipe->space_waiters separately.

[ ... ]

> +What one lock hold does
> +-----------------------
> +
> +The pipe lock is held with preemption disabled. So what is done under on=
e lock
> +hold is bounded, however big the pipe is:
> +
> +- It copies up to PIPE_HOLD_BYTES. That is 64 KiB on every page size, wh=
ich is
> +  what a pipe of the default size holds with 4 KiB pages. A read() or a
> +  vmsplice() to user memory that has copied that much claims what is beh=
ind it
> +  and copies it without the pipe lock, like after a page fault. A write(=
) that
> +  has space for more reserves it and copies without the pipe lock, like =
after a
> +  page fault.

[Severity: Medium]
Can anon_pipe_read() and vmsplice_feed_user() release an unbounded number of
buffers under pipe->lock when only bytes copied are capped at PIPE_HOLD_BYT=
ES?

In fs/pipe.c, anon_pipe_read() guards its locked fast path with
rd.ret < PIPE_HOLD_BYTES, and vmsplice_feed_user() in fs/splice.c checks
sd->num_spliced < PIPE_HOLD_BYTES, with no cap on the number of buffers
passed to pipe_buf_release().  On a pipe populated with 1-byte unmerged
buffers (for example via vmsplice()), a single read or vmsplice into
faulted-in memory can iterate over and release up to 256 buffers under the
default pipe_max_size, or up to 65,536 buffers on a resized pipe, causing
long preemption-disabled spinlock holds.

[ ... ]

> +- tee() and splice() between two pipes return after PIPE_HOLD_BUFS pages=
 and a
> +  splice() to a file writes that many buffers at once.

[Severity: Low]
Is this accurate about tee() and pipe-to-pipe splice() returning after
PIPE_HOLD_BUFS pages?

Both splice_pipe_to_pipe() and link_pipe() in fs/splice.c clamp len in bytes
to PIPE_HOLD_BUFS * PAGE_SIZE rather than capping the number of pipe buffers
or pages processed, so a pipe holding partial buffers can iterate over more
than PIPE_HOLD_BUFS entries in one call.

[Severity: Medium]
Because splice_pipe_to_pipe() and link_pipe() only clamp len to
PIPE_HOLD_BUFS * PAGE_SIZE, can they hold both pipe spinlocks across far mo=
re
than PIPE_HOLD_BUFS buffers?

With two pipes resized above PIPE_HOLD_BUFS slots (up to 65,536 slots via
CAP_SYS_RESOURCE or a raised fs.pipe-max-size) and filled with 1-byte
unmerged buffers, a single splice() or tee() processes up to 65,536 buffers
(and 65,536 pipe_buf_get() calls in link_pipe()) while holding ipipe->lock
and opipe->lock with preemption disabled.  Adding a PIPE_HOLD_BUFS
buffer-count cap to both loops would bound the double-spinlock hold time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D72

