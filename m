Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C390606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HXf8410A
Received: by kanga.kvack.org (Postfix)
	id D0F2E6B06A0; Fri, 18 Dec 2026 14:55:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE7986B06A2; Fri, 18 Dec 2026 14:55:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFCAB6B06A3; Fri, 18 Dec 2026 14:55:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 981316B06A0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:55:12 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 617BD160905
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:55:11 +0000 (UTC)
X-FDA: 85558157622.25.C00CB70
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id B0AED80002
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:55:09 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HXf8410A;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797623709;
	b=8Wkczu+I1VJ5FaU9ENradQNUfq5wLpiJHWGWt/34LpS7l3RLyiUlJE48lLjkQ3KLCp3Y2c
	dbm26+Th1NOwXXDMTyjisi/DjwxEHk0sgUSOMUem0+9+eC4ndPpwmpaglC3dZngurkhaCV
	r/ROeZyP49Et/RQ5PXUNfctDXKZ/X7c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797623709;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F6Mhmo2FpTVBZztRTvqCy8tGZYUX59Vfk9GccVXMmFM=;
	b=Y7DOR2skR68Xv4XgFQRmugbcl3WGpRR5YWYADGGNH/8mwC8jrz9kbVleCcp0qSkTGbCfL/
	j27zU+4Ogk695bU8BkAa2Oa/ZKpLhGJciAmoilN7ABCqdRWsmleiikazBMTz4myxksYkZE
	/sjHe/9YS60s+0A4LEkpBpTf9H0Iq5c=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HXf8410A;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2DBD56124E;
	Fri, 18 Dec 2026 19:55:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9CF1F000D9;
	Fri, 18 Dec 2026 19:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623708;
	bh=F6Mhmo2FpTVBZztRTvqCy8tGZYUX59Vfk9GccVXMmFM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HXf8410AUKsf6CeypHHx2VznZcvgVjUYNPxB8AhKl1KJj22KpLjJ7wndAxlWc6/wI
	 LhRIHs8dyzzC+Yz5hemCn0fvocFrX+4yPu/2Ng2rtWM3abr26VozAfiq3ISLclugpN
	 ttzZnZ1f55n2F4yiTWB1ljCiNyl/1FXgJeXQhPmikqre5LE7wVPeTQ2JQ6fqniKcxA
	 EOoThS/rniQeCT70v/4IisSElV+SzMas2cU0hXuhShH621VVy9HjNEEIQNVv6X2A3R
	 uQ8wiXI8Z7ADoQ3LpxGg+tmP7bkzRXJkSs+GW/l4BNK2O1WsgOj+gNW8zzIquSbmZ0
	 BtcUr90Fuus3Q==
Message-ID: <sashiko-outbox-278589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 62/83] watch_queue: allocate before locking the pipe
 in watch_queue_set_size()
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-62-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-62-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:55:07 +0000
X-Stat-Signature: 85jtz45k3rguwhs85fw4krim64ey5gm5
X-Rspam-User:
X-Rspamd-Queue-Id: B0AED80002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797623709-700835
X-HE-Meta: U2FsdGVkX181Yw7epADZLs/VxKfFmSD0rceL8gLTc60u3L+7jlyZoZ5FBj9awekoUbcxOVKZ+zJt6ROlx9JnTRWUZnrcVssgWV0eFgUAQEU2BeHudDSwW8jrl+v9yd3eoWyB94+uJmAoCGlKRwPgyXfcPCUqB+hXKG1mtouNKg24bXkKfSZmFsMnXwctElvtdRD1E10bjkKH4pQDCosSbGeyveXIhOGMW6xPnzBfIRUNtxNA1Jx0QPZbncki6/P9CofJjV5WA76wWF9tMSlOjfk4CkqU2pXJxEidpD9Ski6ZBCMzV3teLU+KSX6TFyCZ4NITaJhff8locaiBn7R8Hifg+SBJ8oG77pFfJ7EIiQZ3WjjS5PwVprVEhgKNOQoLEZeY94A63j/7Io3ofm8RNd+dbnmia5+BbZk9UdkKRHSB0K2VKjX53fWBOgFI38wen8zS6HrReG7Kd6fRi+lg78bA2RyxbQ6teQMwS3c6pqyc7Cd94Mp89PmW8ItdYQP8xN+z4qjwPBtjlZpYX+OnmLHv8GlnHc7gk9tPXtqVnZOazkCmZLoLz2IW5/6HHzjSJS75brzddMIlHxtjtOVlA1HvHRkCqNKYZ2ffpO/7V1RJ+5mwuKP6LCr1LmODghY8vZ95ffF+LbyBPtB7WMIgiq5t1eefzRAKmUPGPSxwrGP1pJ/rlEHEaHB5yIbt7POmq7ktPQVNkO9Ht8MbUe5MptVxVBQgI+K969PA75kb6odWkV9tl1xP+GyJWD7qythSoifFwbWgApd+Qt0RsqRsEiqFGIeY8WuNL2jdJ8FMI4mai71FQ4h5NVwfUCsCgvrn+ABIRYe3cffwv6lq3IpqQlaFCFCE89BEth6eI4XL8/z6scD4p7jX4Ag1974Qg+KXRF3oUjNSRW11vK28GVa09TThDTccxjCPMzgyBnzcEct0sCAHKzORr5wOxmmjbO4JR7kp3egii9QXYa6luS8
 Yn1S4xek
 8AS9g/X4V+JqUJqKq8ZsEzdi1WGx9LlscuWRS1U1/nRQxcdWLYF8894B7NiJjxIqmu9omdWJF5cC1mdohPWnTmZzv0KxDiIHUEUkagecc1VPKTJspg5gkvb86QliDxru8NCcYPkPdtHQWbolsY714FS6HDfLEA8NkebjuL4zVl3VSdKBmmC30bpta3D66+i+TNgP0dR8n2kmucxfbuzbbg8TOOcqAoRFd6MwGDDVLJV4jSZPj7YZWU0Wcc3VYd6CWxiqJe86krD62LYv+mH6GCL9kauY+E6VAUK2Tl3ll2vmk66rhDhb/yHOGx3NKGy/WIVPa2PZgXIkobAtL9JRkrUDwBsd2xiMwUKHCI+61153gVEDKihnUy+iUdCMd59S4UvQborPlBfmaxpoCAbtmAxSp9xlyS+6q/5haI6pjgwNxRProjFkXNwXkZ5i/S44wyPMDAQJ0NLoA21aeiTs5+gjc9qyGULu7BcIl6zzzMa+36k4MVeNFg5ccRRbZHjeFWa4nnBLAN+ozcauhwEXjFgGmIE/v0yGp+j++yZdKhawunSNQ25kqfqxl68xjsn+3DZliPEoFznfaHBEayXZCJ/ko7c1tsuFlKSs8pOrH5b+fMfbxz3TUNOO+LGFQY+32ubxwsnp6OKQ+ujo3CdvyLkP/5bk1v6vBpiCSAk5IaZMuBwj2IkgNMuVdFHK18tRqWdlWgikl/S7B3S6ZFQxoK3qhMP1tZn2APt2JMezzpD+09tAllIFb3TR8v/lOih7PaV5QCUYONUImZYIw0qrX4Q7O33GOceXrXn2mlSj7EPh0wkV1wAz/IaQ3+10E3nr3cG/o
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] watch_queue: allocate buffers before quota checks in
  watch_queue_set_size()
- [Low] watch_queue: unmarked write to wqueue->notes races with
  READ_ONCE()
- [Low] watch_queue: keep allocating after OOM in watch_queue_set_size()
--

commit be14f37744484a9ac0754b982a9f72696ec63bda
Author: Christian Brauner <brauner@kernel.org>

watch_queue: allocate before locking the pipe in watch_queue_set_size()

This commit moves the ring, bitmap, and note-page allocations in
watch_queue_set_size() ahead of acquiring pipe->mutex so that pipe_ioctl()
no longer holds the pipe lock across allocations.

> diff --git a/kernel/watch_queue.c b/kernel/watch_queue.c
> index ffb28b9ba69be..9ed5e47c5fb6b 100644
> --- a/kernel/watch_queue.c
> +++ b/kernel/watch_queue.c

[ ... ]

> @@ -252,6 +253,33 @@ long watch_queue_set_size(struct pipe_inode_info *pi=
pe, unsigned int nr_notes)
> =20
>  	nr_pages =3D (nr_notes + WATCH_QUEUE_NOTES_PER_PAGE - 1);
>  	nr_pages /=3D WATCH_QUEUE_NOTES_PER_PAGE;
> +	nr_notes =3D nr_pages * WATCH_QUEUE_NOTES_PER_PAGE;
> +
> +	/*
> +	 * Allocate without the pipe lock. A failure only counts after the
> +	 * checks.
> +	 */
> +	bufs =3D pipe_alloc_ring(roundup_pow_of_two(nr_notes));
> +	bitmap =3D bitmap_alloc(nr_notes, GFP_KERNEL);
> +	pages =3D kzalloc_objs(struct page *, nr_pages);
> +	for (i =3D 0; pages && i < nr_pages; i++) {
> +		pages[i] =3D alloc_page(GFP_KERNEL);
> +		if (!pages[i]) {
> +			while (--i >=3D 0)
> +				__free_page(pages[i]);
> +			kfree(pages);
> +			pages =3D NULL;
> +			break;
> +		}
> +		pages[i]->private =3D i * WATCH_QUEUE_NOTES_PER_PAGE;
> +	}

[Severity: Low]
Should the later allocations be skipped if pipe_alloc_ring() or
bitmap_alloc() fails?

pipe_alloc_ring() uses GFP_KERNEL_ACCOUNT | __GFP_NOWARN for an order-3
allocation, so it can fail on memcg limits or fragmentation while the
unaccounted GFP_KERNEL allocations for bitmap and pages still run, adding
reclaim churn and possible allocation warnings for buffers that will only
be freed.  Initializing bitmap and pages to NULL and gating each step on
the previous one keeps the same -EBUSY and -EPERM precedence.

> +
> +	pipe_lock(pipe);
> +
> +	ret =3D -EBUSY;
> +	if (wqueue->notes)
> +		goto out_unlock;
> +
>  	user_bufs =3D account_pipe_buffers(pipe->user, pipe->nr_accounted, nr_p=
ages);

[Severity: Medium]
Can an unprivileged caller transiently bypass pipe_user_pages_soft and
pipe_user_pages_hard by issuing IOC_WATCH_QUEUE_SET_SIZE before
account_pipe_buffers() runs?

When a user is already over quota, the check fails with -EPERM and leaves
wqueue->notes NULL, so concurrent threads on one uninitialized
notification pipe can repeatedly allocate the ring and up to 16
memcg-unaccounted GFP_KERNEL pages each before being serialized by
pipe_lock().

[ ... ]

>  	bitmap_fill(bitmap, nr_notes);
>  	wqueue->notes =3D pages;

[Severity: Low]
Should this store use WRITE_ONCE(wqueue->notes, pages) to pair with the
lockless READ_ONCE(wqueue->notes) at the top of watch_queue_set_size()?

Two threads calling IOC_WATCH_QUEUE_SET_SIZE concurrently on the same
notification pipe can execute this plain store and that unlocked read at
the same time, which is a data race under KCSAN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D62

