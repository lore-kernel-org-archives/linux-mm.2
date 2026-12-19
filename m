Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C34A606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZDv80fZ5
Received: by kanga.kvack.org (Postfix)
	id BA70C6B0600; Sat, 19 Dec 2026 08:14:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B7E206B0601; Sat, 19 Dec 2026 08:14:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ABB516B0602; Sat, 19 Dec 2026 08:14:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8499F6B0600
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:14:13 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 134EE140D32
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:14:13 +0000 (UTC)
X-FDA: 85560775986.13.52D2505
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 60C681A0002
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:14:11 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZDv80fZ5;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797686051;
	b=lFia0of2zAdc6NvevQwdAxsLnHPWqhmxGFUqWoRh5N450IIju3o1YrEIgQr+1TxvmcAUhy
	KqdessBfF9QQNHDgqXk14Fkc7sENca65pr+IcibaZ6IIFJadrDw9n5HSfHo0XljRM4BLw1
	rYI8rfxOXkexDnzjWb6N5eZkGqD6uZM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797686051;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kUOQ28i28zPK5NAhu6+dZn5sY0WVUaTjYVWDsjIwIHc=;
	b=HtwOubiaJ+aGQEBZnFuZWdVCFHW2VLnA+sq/OPx9NJ4HgJAPSwMl0lAT7j8CX1gfdeN0Da
	F3TtHr/Udb0m3uu94D7SPwy/MhoUcwlgqpieYUppDAcDhGKnWtd3WXRG/fXVWtqp81pD+e
	9lHFJrZk5FtJk/QuNCSWJfYXJ0DIIL8=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZDv80fZ5;
	spf=pass (imf19.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DF6A360EE9;
	Sat, 19 Dec 2026 13:14:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A25F1F000D9;
	Sat, 19 Dec 2026 13:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686050;
	bh=kUOQ28i28zPK5NAhu6+dZn5sY0WVUaTjYVWDsjIwIHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZDv80fZ5USaekXTJXl3naQ7WbOEgmeNQImH6N63nZXdZb5ADwdeG8oT9VrSIoGjBb
	 tRevzBq8FrDg4eP1Fe+8okJdm4ZUOWwkflJZepLblfzzi5Oorlek+xkVeNsvM0lrHp
	 sL+ZyIjCCRKVTskJaIKEdIrDe01yVPa8s2P63gS0EqGfpOQQJ9Ucz+N4viyzRLO8lV
	 0zZr/BCpdyd1nd3KXumoH++lelod9BPSzGzL7fa9gFqeB57lrxMDmBGeHTJ6NcswAn
	 MwGDs2QT/uau1K1qcK6ZCBPjF8nlni83gAb4+uqHqi+Hk49yNL74AxH0d+EJrqT+F7
	 jtO/qAEcn9zzQ==
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>,
	"Linus Torvalds" <torvalds@linux-foundation.org>,
	"Jeff Layton" <jlayton@kernel.org>,
	"Chris Mason" <mason@kernel.org>,
	"Josef Bacik" <josef@toxicpanda.com>,
	"David Hildenbrand" <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	"Alexander Viro" <viro@zeniv.linux.org.uk>,
	"Jan Kara" <jack@suse.cz>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	"Jens Axboe" <axboe@kernel.dk>,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 74/83] selftests/splice: test splice() from a file into a pipe
Date: Sat, 19 Dec 2026 14:14:00 +0100
Message-ID: <20261219-bankverbindung-zutrauen-stirn-7d9f9eb2dadb@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278607@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-74-363587629cf2@kernel.org> <sashiko-outbox-278607@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1761; i=brauner@kernel.org; h=from:subject:message-id; bh=Lswf7LiDPNCSuZMnucdim0F/iqlV6NwCZ6TTXJWghlk=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoMZBr/py1MKutAcsyeKXAtLEOIUPuSeB/azF s18XIMYf/KJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaDGQAKCRCOsFbVPuyx LQ1eD/41dhW1br9+9wL/pMPpsec0v08X4pd17yUekMZoQ4wxTh5KNzWl4P9Skfy0q9ASz9JhR/E oVBGSfKZQQ9lsS1P+mMh/pbQ5mkTQG7tJFJw5sfNQT5m3SMW34bTk7JF4wF4n2xpkxWLobMO3n1 cfG3t8vM1L1eNKnGqfMhWYRIo24cmgIc3nP5Ke/GXM2WRtCtNnENh6qIvUyxN4sZQ/2tmGFz8VS xkHUDF8ux9CtEJ8vvjB0Q0KSwVKmNHp151CY18/QZ5ApV1mP6rztWSh7SFcUMj9t8mvXGE1H+HA yVE75qrUsS2115VtXfLpB4GMERPL2TI6l5HybcVJs0znCiGy2HWGXYS3W78EtpX1Em3YYINEaDk 1CziFX06j1mI4w3qTM8HdFoTRtKrz55aVPeTA0uhoFzMr2jAo0qnUS68PVSElvIuxaXe7l8qBZu 32J81DXLbd8xeRaTnHAH62Mkh7CiFeQArq11uvFsN+WAjJr+lng7F1d80XOcSAQkfqGz3BizHCl hlWyNgZozkwoNapc3a0yhUd/S5oaLYGDB1uPQhlt6YgqIjG1j3qlVV3sgjPeUjq3hFMHo1Afj+i RguiPyblsUGcJzbiQfEpNKAucHnDrrO2BALBWEzHoYUZIXG48424vWnUC+5TkObHmzZ/vWxmcx9 Xp
 uSeEEOzP
 7nJxw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 60C681A0002
X-Rspam-User:
X-Stat-Signature: npcskaz9x15e11bq6dj4k7skrum4otqr
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797686051-179767
X-HE-Meta: U2FsdGVkX18pygD/a1qMv+F7CrhqlRgcZO7vlZRdAZl8jk4SjwwkgR/ITPj40UBmrIge9pg3haifpq1BtGD2MvKT6wumudgJdefQXPx2TFBMUEHrlqQS5WjkJJ4oOeeGloyCgznM7FFNg2DTYOLG+mvwkCbnBIQMZSBz8CltM4riOeE5LRHWAR8EriXCTUepCbYEx4rcrSz+tnezJzrm5fuiFCAWGlKSlrvp7KniZFBowaKOHkBaFRjkJThtxRhwmulibqlEFzMOzxemTyoUTQroa68M4EfYQalkx7Y0Zp8NfX5ZPw4qvs9kvHp0QrTUsj/eqSiXfChzh/yE4X38BY4Rt81YCiFA2Y5JPYG3UPpzm10FqKs9z199+oMAfFo4TQ/SvEBIaKUiFqGKISfVg7cWG6vpoE3PsbddEKwHvTQsbRIUktW+nc2ZC7l85Ac18ns4e09Q7y/LPruLYxpUjCJ/pYiT4XVdUE2VwPAwHohkfDzgDDF/sCf6Y+tMiOp4TcGy82Mwh30XXUycSSgCv7xhhQCTG7sylsUmZShl5RXPWgP01EWrDhcVGH8Kf7tUWe0SZAHep3TZxjZF1zNUYlHomJFh+C7+xEUHrhvJxY0O2lQItUbGt9ldhtv4tELJCqFyGsBrZRqVmU6Bz94ORrgCVQoNzcO50/+5xR5/Qvs548v1FzYPQtdMPqfojDIuGASgn8kzQaLVx92ljVduvm7OkG8D19aKOMfX2Dd98kdVEjVPZXgw99pZEKKTE1p3szmcjNmy9bUpD7i41B1frNypENDYmZ6xDtOgdvcNDXyx3M3vQ3znangj69G5yHM57YA5xAcBUhqLFZnofutBJ4Kf/9z9FCPGa7nOVcp/Em3NwyrOZtwvqCgxyhQlyG5QrBk2FUpPiC+0Z5ssZ/7SAVJu22f4L3kumiTPJInv+yEWxIHVrJes1IwVrnvHUhvf8NzqJTJWJPF9P3rbb/z
 wXUU+HMg
 104srIvSAdrFafqxVw9G5z86g3D+Dd+pL1TTa94owcB7n9YMof2n+fsbzMjOdTkK7mithtkp+amLycukvZ2kIJywHg+qX+Gx78YJhNKSU7iiRrha7jMOFu5lJwkrDskfTWCaWqAvakP3gQP9kwNVCwHsHlh6IyQZKau02f3yhSj5FW8z7SiiF+ZGr+kRlRwmkHAruRn5ymiKI4YTaMpXF4cMkubCsDacTuk1gP34/dXzD7Q433/VjPGku3SuGL23aGcmqMY2KTYdNfb35VWxQaafUT4n11oq4BKwm9O3oEVzY07PtE3eQhpPzoCAKYipV32W+03r+PwsdYresD+OMJ6qgNf+c5KkKkRDm+NeoO8J1MIo83RkHKYOb0JUkIg/M788LtioIo9m3DPB8uLKBFQUHpUcLs1H0JJ+EI2/4gDaODXujNk7RSQtaSS4g5VexBixp5/s5EI9udRDA0LDdIBjbLB0LTgZJPucadotQKCFkmcOOPMqYMIwKJHGsDOK9p4I7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 08:02:44PM +0000, sashiko-bot@kernel.org wrote:
> - [Medium] selftests/splice: predictable /tmp paths allow symlink
>   clobbering as root

This is a selftest, not the actual code. It doesn't have to defend
against obvious abuse.

> - [Low] selftests/splice: missing -lutil in Makefile for openpty() in
>   splice_file

Will fix. The pipe selftests need it too.

> - [Low] selftests/splice: missing SKIP for optional PTY, inotify, and
>   pipe resize

UNIX98_PTYS is in the config and INOTIFY_USER defaults to y.

No for no_memory. It only gets to the resize after writing to debugfs
which takes root. And root can go past pipe-max-size.

> - [Low] selftests/splice: fixed 4 MiB FILE_SIZE breaks on 256 KiB page
>   kernels

Will fix.

> - [Low] selftests/splice: open-coded O_NONBLOCK fcntl instead of
>   set_nonblock()
> - [Low] selftests/splice: unaligned char buffer cast to struct
>   inotify_event *
> - [Low] selftests/splice: blocking FIFO O_WRONLY open before checking rd
>   in fsnotify

Meh, none of these are worth the churn.

> - [Low] selftests/splice: leak global failslab ignore-gfp-wait on ASSERT
>   in no_memory
> - [Low] selftests/splice: leak /tmp FIFO file on ASSERT failure in
>   fsnotify
> - [Low] selftests/splice: leak /tmp backing file when FIXTURE_SETUP()
>   fails
> - [Low] selftests/splice: one-shot setitimer() race hangs tty_signal()

Will fix. The signal tests in the other two files have the same timer
problem.

> - [Low] selftests/splice: leak and race on global failslab knob in
>   no_memory()

The leak is the same as above. The race needs two fault injection tests
running at the same time. It's a selftest and the callers just don't do
that.

