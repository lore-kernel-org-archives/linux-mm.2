Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D473606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYBKNn2n
Received: by kanga.kvack.org (Postfix)
	id 4D47E6B0638; Fri, 18 Dec 2026 14:39:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 485186B0639; Fri, 18 Dec 2026 14:39:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39AF86B063A; Fri, 18 Dec 2026 14:39:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C984E6B0638
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:39:22 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 417C11C3BED
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:39:22 +0000 (UTC)
X-FDA: 85558117764.19.DDA7E43
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 866CA140005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:39:20 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XYBKNn2n;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797622760;
	b=2ALlyBuu6Dlc3Hnjw+ehQ7jUUDGkR08NY9ppeBrL+hUtnHTX7hsvZuEmYcFE/6TEkNP9YN
	WESU5tO9nZU06qIly2MZnAdPnHcuOaONAqlHUpiWON7ItuJ7zSTgDVSBNEvy0/tKMh/JXf
	+OinZo19GMp+YrjPjNiBXKcqBc3xiuM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797622760;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OFbZkxtmoPLbEqQa7rsV++AmxGwDKnOS7ojcY6balUI=;
	b=0fMZGawqUirh/A+ulOqmfzar7UcZ0dtKJ2okI0tfDhEjwxUXrNUFZokaRgWvpLZkVf22ZU
	hNpbLyzpUtaw9e3y05EfGCtl/7GGJ057bf/iA92qF20/Y7mEnehedno2OXSToSzrR4QqUV
	BacrZldDatzaGSfWdP1HmiRCEY90A3E=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XYBKNn2n;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1A2944D65;
	Fri, 18 Dec 2026 19:39:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B37B21F000D9;
	Fri, 18 Dec 2026 19:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622759;
	bh=OFbZkxtmoPLbEqQa7rsV++AmxGwDKnOS7ojcY6balUI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XYBKNn2no1sqqxBtnwBMDchtSbZa1VEfykmRaqQ/2elwpzQib/2rGIxeKWqCStsSB
	 omc8MPNJjD/CdQzULRGd/Uypd1HOmLNowbdtqpZbYDgTvxWA3wNx4F36Gi+wcrAYmD
	 /KplF2+k7WArM8wDbZdTPNmdnNwBbIprkLe0WalTsQcBAZS/ALkWZu1o6Nu2davQL7
	 B0pDmRg7/WqjOY78YKLfOrz9hhFeS6Fvf1PQ7wPXKpHJJBqynydsCCKcNHOm61jn+u
	 yMIZ5jcEoSc9nhmu8ecJDGFgsb9IHR5DV6D2tZgy9lToTvaFpbj5h8chDxRbej8O5v
	 vWr8n4O3ihRJQ==
Message-ID: <sashiko-outbox-278544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 06/83] pipe: annotate racy checks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Linus Torvalds" <torvalds@linux-foundation.org>, "Jeff Layton" <jlayton@kernel.org>, "Chris
 Mason" <mason@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, "David
 Hildenbrand" <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, virtualization@lists.linux.dev, bpf@vger.kernel.org, linux-mm@kvack.org, "Jens
 Axboe" <axboe@kernel.dk>, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-6-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-6-363587629cf2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 19:39:18 +0000
X-Stat-Signature: z76jwpxwwkczuhzh8gka4rowmo3e7ck9
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 866CA140005
X-Rspamd-Server: rspam01
X-HE-Tag: 1797622760-518313
X-HE-Meta: U2FsdGVkX1/dPZnZ9FQv1H6BhRh8KdlU8b40C5cBk9PGjzsG6wa+iEOnJSGAX+2giCVM7R0mZ8ywjGwt4vvTRcdGq+UEHPnEgzzOGXoHxa/dRU74GK3i06t7xNgUphelGQqcbnOdhtJSCcY+BkAplF9f35EdN7x3kUoyY+GRr3wvR35npsDxI4ScTpE4FCDnqv9AxKHNOJ0fPfI9vH8DFQrta3bR2sjEjSaM2QMUCy3J2wT7w6tnKt/Sn0laVUw/etZTq95iqjd3UTU5vl6opLmaAKb7h1aUOA6xsmsSsh9XdJI/cH489h84LKaUvquSVPqPywnb7BJY0mmZ1CqoHDuf5p9gOjtO3mrTEy6k5VM4lZo9yfMpe5VpP9JAQJmsoAqDGwhTS6sEhoynQejgaWu8hD7EVy7iLgaFJ5DQ8NVHhgQa4w0pL4XQqPKpk7vvepYgK9W6A5JXtHyHHxcPlG+ENtE4XcoNW9njyYR0Wlw2kSpf5lh3bDdzFM65IFCl16SU3FjX93H1H+AmnxH5oj4lJWCuyljIvq+WLB9F734aQbAgXEaxUvtGRok1tZl9LPMEUl94lzO2OaGkhpO/164VQ0KRrajLBStzNttExJ7xuux2Fex/WP11XCxXN8+cJJcLoeX3YkWtpXXI7SSC29vF5KeA8/WQQ32uuHxKfsv1RLCaZV0rPETvL7LosYNoUUdilWw3+YbUD1KvWSQje52GxiZ644l/MIv0PhFiDIdWkPZN8Jrrb4tEi+JSssLp2TPCLF39bt8e5oRp8EEPFq/He3LF609/0O56b08OCJgF71JWczoPEkYFLBNOMtmanSvoFq+2WU6QC5VKzkGomjk3lWfH2HnZ2K6rQnPJQhdks7/ZrBttXeYKS9wozd9B/wGJFERuwyc2tX3JG3m/fTVH8pB0RWndoA12RXpUgKUHrVLSP24OFRMKA8qupOFo58OtL2tYEeiSMaTRMG0
 aA2/yxob
 up9o2B9fStFCzR9CUS673OiM0mMnIErzu8ETFB7IYDup0BvmkwFGaX9oXTAlBdlCzjxXNy0sbbQlnALSrTcc7ovNAddDw3vUTlSCUB+ezsuCzWYBY1qoyG02qg+m6A16RMJ7OpnsO0zZ5RLjYTZMvk8oKa3/ShJpYFaK2LHTfDpkd3G7kbsxC1Cdz2XxjGJQpwBxkNnjl/hzGJJ9+vOrDwlVLytYiPGD4024x24h1anNeWWw+9grqiqQFCzvT3YJSpx/pPyK8RSfZ56f9S2f+d+8SJAAdrif6LHl1EeY73PT3iijTUtp2yRXJwBg133ExJn69dnDxObc7mx8LAzHjteOfoJWudHemXzevWhJAysFJ2EVZDUfHrmD4Kh+afVNsjrdWTGxGXsbxExFzmDuVdU2LHqQVUGNw36SkIELTITiXx0sFjuNQoLe0TS6HbTy4dZHGhHTldNXpAqo+wAYMaCe54uRAEZWhFgQR/B4MxyCbneWzfg6KxW66NE9JNKIJBJreeJkBcWBDlahxPy83CgOlF87zFFVrxq0q3hatAlPymHuzMym5LsSnkwIfOtdQtQJ7CifeaNrR5O4WrZAdH7EQ7jXYSO+/c4ZDkN9sfo+OCIdapxx4KG2v8yfmyPgo7w9ZkpsOU2JdYXj9SXHdCsOnLT2a8CLNQlQjRjOXmySZDSIz5QeXe27pWLqpK+xSHvKuAqQC/cVqtN4zD44/+q4CBE3hinYUBfFwYmesW3TVepDyGpxpIqpXfWDSR7J++n2krGo8Xj6tlAfpl9nk8BtsO3Vm++rxPCUOyJYmSp4aGYzqF7gykKerXzbHI2Vz+5CsSy8wOqVTuc2uD/gp9R5ux6hulMweBtuCPr7sD3kb53XmE0TTX026zbV9dRDMRBztNQFdBMtotDIwqiLV73U4gpaXcyPj/xheAX5H0YpUEjQOexyb1Fbtcr5kVLPjjVZgakanspNXLBKXRUYDA3MvDg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pipe: unmarked writes race with READ_ONCE() in pipe_poll() and
  coredump
--

commit 6922deec6a8019f3bf03910fd6d53ba8d425ff86
Author: Christian Brauner <brauner@kernel.org>

pipe: annotate racy checks

This commit wraps lockless reads of pipe->readers, pipe->writers,
pipe->w_counter, and pipe->max_usage in pipe_poll() and
wait_for_dump_helpers() with READ_ONCE().

Link: https://lore.kernel.org/r/20220308025820.2077261-1-lv.ruyi@zte.com.cn

> diff --git a/fs/coredump.c b/fs/coredump.c
> index 82ef9d115999a..f3d7f2b584029 100644
> --- a/fs/coredump.c
> +++ b/fs/coredump.c
> @@ -607,7 +607,7 @@ static void wait_for_dump_helpers(struct file *file)
>  	 * We actually want wait_event_freezable() but then we need
>  	 * to clear TIF_SIGPENDING and improve dump_interrupted().
>  	 */
> -	wait_event_interruptible(pipe->rd_wait, pipe->readers =3D=3D 1);
> +	wait_event_interruptible(pipe->rd_wait, READ_ONCE(pipe->readers) =3D=3D=
 1);
> =20
>  	pipe_lock(pipe);
>  	pipe->readers--;
> diff --git a/fs/pipe.c b/fs/pipe.c
> index 4c1122597a3c3..b5eea3a991c9d 100644
> --- a/fs/pipe.c
> +++ b/fs/pipe.c
> @@ -728,18 +728,19 @@ pipe_poll(struct file *filp, poll_table *wait)
>  	if (filp->f_mode & FMODE_READ) {
>  		if (!pipe_empty(idx.head, idx.tail))
>  			mask |=3D EPOLLIN | EPOLLRDNORM;
> -		if (!pipe->writers && filp->f_pipe !=3D pipe->w_counter)
> +		if (!READ_ONCE(pipe->writers) &&
> +		    filp->f_pipe !=3D READ_ONCE(pipe->w_counter))
>  			mask |=3D EPOLLHUP;
>  	}
> =20
>  	if (filp->f_mode & FMODE_WRITE) {
> -		if (!pipe_full(idx.head, idx.tail, pipe->max_usage))
> +		if (!pipe_full(idx.head, idx.tail, READ_ONCE(pipe->max_usage)))
>  			mask |=3D EPOLLOUT | EPOLLWRNORM;
>  		/*
>  		 * Most Unices do not set EPOLLERR for FIFOs but on Linux they
>  		 * behave exactly like pipes for poll().
>  		 */
> -		if (!pipe->readers)
> +		if (!READ_ONCE(pipe->readers))
>  			mask |=3D EPOLLERR;
>  	}

[Severity: Low]
Should the concurrent writers to pipe->readers, pipe->writers,
pipe->w_counter, and pipe->max_usage also be marked with WRITE_ONCE()?

These fields are still updated with unmarked plain writes and compound
increments/decrements in wait_for_dump_helpers(), pipe_release(),
fifo_open(), pipe_resize_ring(), and watch_queue_set_size().

KCSAN does not treat compound plain RMWs (++/--) as atomic, and under
CONFIG_KCSAN_STRICT=3Dy it still reports data races against these READ_ONCE=
()
checks unless the matching writer sites are marked (or the fields use
__data_racy).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-work-pipe-=
mutex-legible-spinlock-v1-0-363587629cf2@kernel.org?part=3D6

