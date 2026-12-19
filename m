Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEEC0606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gH2hASCL
Received: by kanga.kvack.org (Postfix)
	id 6E4CB6B05EE; Sat, 19 Dec 2026 08:10:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BB5A6B05EF; Sat, 19 Dec 2026 08:10:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F8566B05F0; Sat, 19 Dec 2026 08:10:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3FCF36B05EE
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:10:46 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BF60D120CBA
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:10:45 +0000 (UTC)
X-FDA: 85560767250.01.724AD37
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 0F2EE1C000A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:10:43 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gH2hASCL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685844;
	b=rVT7T5J8pZf64co1iw7et2Cjf69HMS7rkuVNuQ/BaYtXRtvUtEWCE0+tlJV2dCZdiyTmGv
	/w3Srx8hIrLPDPByTYAPO46swi+8s447jYOruexjOvGDpLoT6ceByuJ4hQjq3jUPqc2z9j
	pd+FIFQI4to3Fj7OGceFvjZNL/UzLWc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685844;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sPjnOhS7dDBmBQUm23KVTzJs9K1lcSp0ELdjIRZVY+0=;
	b=2hT6Ry9aS0c0Yq1Rxut4ZvlVQ77yDqrwfKW7PJKGvXjiEhS9K0x4pBxUrWNOeO3mxMJnCY
	Dk0HylgG1euZh7T46l0F8Fz1C52TjvCbnH05zn+Bd2fNWM27ad4RKCx5O0bLyJL99i9SDe
	oPJaSKr+5NEnYoDNk92B0o6REbZbY8k=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gH2hASCL;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5CBF741AC8;
	Sat, 19 Dec 2026 13:10:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6AF61F000D9;
	Sat, 19 Dec 2026 13:10:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685843;
	bh=sPjnOhS7dDBmBQUm23KVTzJs9K1lcSp0ELdjIRZVY+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gH2hASCLQIy5Rkep8JI25VG1YKFk/vq3nvqX62+vTtTO/6STBblGu3h5Q+W51qZhf
	 kVOJQN+X9MVzOp/oHOUWbyzzdCGpGDUV2IA8MFR+7PD5UyX8awEo2nm2gOBg7THliF
	 miy4AEOkVa97dlKRYXBNhl/6TMki6Gda0d+RFU56IZb0pmjMwwTOHkQEqhcVDHElkp
	 10y8lzD4DLPY1gaolIuDUHNZ2QIrokyimQ7alWLxHKFMxBC/oM7lr4i4k9SyHuFKIt
	 JZ0oCH51pfcptz8005hCRnEb7s9IRh6Yfp3YA0q8aDGHUAafszZZa24yXVsE8fWxJ1
	 v2Rx5M/GA/2Rw==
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
Subject: Re: [PATCH RFC 62/83] watch_queue: allocate before locking the pipe in watch_queue_set_size()
Date: Sat, 19 Dec 2026 14:10:33 +0100
Message-ID: <20261219-schichten-geteilt-sandalen-6e071ec6c474@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278589@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-62-363587629cf2@kernel.org> <sashiko-outbox-278589@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=799; i=brauner@kernel.org; h=from:subject:message-id; bh=sPjnOhS7dDBmBQUm23KVTzJs9K1lcSp0ELdjIRZVY+0=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoJK6T0vTvLt3C+1RIgEdQu4yXWA2c+z5tW2e 1+F/JL+4JGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCSgAKCRCOsFbVPuyx LeOrD/9kC59NdEMX/EhLJf6+cVQYsEg5zX2Ps+NND1owuMfgzTmzk4gW71XkzZ+UVK2NtWuUrnl u8vUo2cdg1R1ihVoAjCWf8GkV1ZQ0bCioDAJ7jgQx2HRLf1dlb2q1AJnMn7JThkVEKmMZ0Jp91l H1X7/tV4x3WM5rw/bOVnfCTA3leWsy9M+Em3OV3EIZCGy5A0fONqrX+nIht/z8+0lDWxHSxu2gG R568lYuVLGfcTX4ANqLB96DTBemu8O8JKJGQGm5Kj5HujG1OpmjRV0XNGCNdl17sBKFTPMiH95r 5RVS4CWwdMyHgywue25tyQ8XL/oLxMzHkijiomR5bCgfjfIwzztwQYJcrDqyO8neiAmCzqUanPJ 1gwXomKeYiYKrh2EkD3X6Ds/ni+i+irsNact4bumZsdOzIUH7pZykm0rA+nsGqbZBIBj0T6mhIl 1XXRUs7vAm4bui4wwq/m6Ohki/VkXOs3M3qGA+2tflGZlDgizuID7sKS0i68MpdggDOYrGaLYVZ ghv6/dh4/3cXfeWDSfsMvFWSpB86nZwxbv8UXYVjKB+7XxOG7giU0NzflpOGUPQ201Q4mdecf31 RnKlTdUqBsDJ9lxi7+5BYTYS3l3tkMoj3PyYtQnEwYjiZp0KVhKC03e2yPTHn/9xT1oYJxGEioz tP7
 6dLh+pvQ
 w0Ug==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: cq7an813uxzbrihxmirgf9jzn5akqi6a
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0F2EE1C000A
X-HE-Tag: 1797685843-550340
X-HE-Meta: U2FsdGVkX1/Ja15BYcC36VEouT1E8R1QtJ9iNRBw9roRPbc473dXkedcRM+oEywxeAQHBlF7t62nJM7faht3yAIMJw3IAak/13kCHLcgplyqnvesvW+Gts7fEYUCp4BiAEqdruFsj1s9rCS7IEWqLlXuz/cTeKVVlNVKusrlqzrojjvTQkPUq6weeNnlOeVCJoWVQvC8roh+ewnrf1KbgZYJVG+P9RcjYx3zdx/Ytsiv6QMk2SFbK1CLgeMppY1r1YkAQekQNBH7fN6X63xwznbPeAC8ZPFfcC3wsfrOjsess9CVWxetIMDbxRj7eZO/NMniKHlPlaZd9QWGU78nUQ/TJAmMPGxlJZAVeQuKrytAzMAvLf+tviT2EUskASTRIEJ2XQXckcZ2T9yYLjL1YAwUatdxYeqID5N+MmoTYlRIqtO30SL5ZKLxCdYe1fgfaq56pT+dahJNJRBMPQw1pSuCOUC3wAPxaS6nN7347PR1dGbh7/SElLkKGGmxLTpOZCTCUP4md8tcca1dhxQehKZtQlY9LhIrzv/p6kzOVljohePK6KzgiO03bBF0o9mWlxT+rX9CqJC7xcs+Khcz88HqZ6NITmahyC0P0TFMRRi+0gewAbAsxum1R2cjmZQCKDRd6GUArDAC1KvvVvLgN7OpLZUZdb6Kg4Wv6T7gKsT4L6hg3P5v8BBeFCK1HcfbwbE+3NqMsG8FBLU3T5Wr/C/HKSchLjkPAYcyrvDuWivv/8CUtbIqKCtqIr7XDP4ngyhkN0gkJ61325HO2FpeTyvB56zfGYBl7j5Zz0qqJNsUEdpd4bqtRfia9KOk72FWc2m0A5XU9Us4eN0rqslSIFnzJlOlsJtb6XLCIGZN7frjReXw+Aewk40wWHp1KqvYtPikErzlBUBnsq1+gtIeAH4sADXyOw9/TNkY9Q6iRTVJxrTk0Q6NtgadG0Eh2pAgRk2rMoPu7s8NiAuOxUd
 h/bNfBt8
 vuGlIiU5PmNn9vNOkkTzDtrsHSQkGCsaoeRFTHP28F27ZR7IOIwzna98u3I+OVV1A8artrhlBGF7SYgPVVdVb4hmRIfe7eiNGTnebI1/xATMqaAE45IGXrV7XsvQjaSDWpwGwNGnz5aOR99QYyGHp/y5wJ1O5WBIL5nLqztKyC9M4N7zQBs+dVmfI7UW85rLfb0YFxkRqpLq+SmRC9iIEAdhqCRwIOjm/R/gx8RW2KvVPIWJOQ37EFB2cYdDztMDIPQ+K0qIKmW9v//09L27mS58FUpJRnsrZdgJjAZU4OKc+ZnLh0Scuj2Pxrcn9b8HLpwuHRoExSioXioY8w7urIqJRrdXsgroWMVIU+S54hh3+qPDWpgqCMDoGH26Fw11+EKAH06WJjJ0J80QpCW82MSWrGvF1LnaK4OlIzp5O6JiaRYX8O0XIaYSYiGV6tTcyIqKug3Aba9P3LcrNpHit1m5hndDrPu+Zjq+n0DDNd+qAkwnPmnW2smtPSQS6it8cLgSI59glu2t3YGoNAqAOUoJbBICMn+GwbQW6KWEqrN50rukKjPQKICqoEA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:55:07PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should the later allocations be skipped if pipe_alloc_ring() or
> bitmap_alloc() fails?

That only matters if an allocation already failed. Not worth the extra
checks.

> [Severity: Medium]
> Can an unprivileged caller transiently bypass pipe_user_pages_soft and
> pipe_user_pages_hard by issuing IOC_WATCH_QUEUE_SET_SIZE before
> account_pipe_buffers() runs?

No. The limits are about what a user keeps in pipes and everything that
isn't installed is freed before the ioctl returns.

> [Severity: Low]
> Should this store use WRITE_ONCE(wqueue->notes, pages) to pair with the
> lockless READ_ONCE(wqueue->notes) at the top of watch_queue_set_size()?

Yes, I'll make it a WRITE_ONCE().

