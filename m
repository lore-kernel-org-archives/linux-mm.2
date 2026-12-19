Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B97B9606A336
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1awbMKR
Received: by kanga.kvack.org (Postfix)
	id 9C47E6B05E0; Sat, 19 Dec 2026 08:08:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99C736B05E1; Sat, 19 Dec 2026 08:08:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D9916B05E2; Sat, 19 Dec 2026 08:08:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6E29A6B05E0
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:08:32 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DB7D3C0D04
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:08:31 +0000 (UTC)
X-FDA: 85560761622.30.F9E414D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 34F2F2001D
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:08:30 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l1awbMKR;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685710;
	b=nq+FNnjLe69MOvpaR/swVOCn6PvPwiX9DHL/A2ZhOQX8iITGPvPEkeqNcjxDn+GD/heiL5
	w+I/0+yeFLk5tKIV5qk707qTkLQ7vmG/Y1+TQByaZJPewJJ25ZdDcVWpMOHhlta7L0OdHl
	OzDVxcDT9GnW58Z+5Cf62IbMxLNrGug=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685710;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ROkZdx4TPim+m0SaDekxTUVfdJaFSD7c02ogDI+poKk=;
	b=logFqkPGE6dlEb4pzeNVI6ITJD7vyIo9HJeNveNR1V1M0Hy4qhq+sYvpjZQsnneSYmM9RN
	9FOhivhu8/rYlLEc8wMXHpwf+p5ut0bqLXVdr309G6VgFy+EN1Pj8kpalNFUYzEMD2M0tO
	t2IbmInjeWWxiJIAVSxKi4YCA1HptiM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=l1awbMKR;
	spf=pass (imf03.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7FDEB4349D;
	Sat, 19 Dec 2026 13:08:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D0AC1F000D9;
	Sat, 19 Dec 2026 13:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685709;
	bh=ROkZdx4TPim+m0SaDekxTUVfdJaFSD7c02ogDI+poKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l1awbMKR3IShQIPXfEOCXKEkXmLFGz/suz0n2J/UhpuYZmP/gvErm6e5PZnf4Q1La
	 Dq/izpp1SvYl06iRvOeSOLpphX3zuiQ7E1Cw0KNGxmHI3ULWFcTypy62Zd4tSooJup
	 BjA4YSzddOEbr+O3JsCIUtbuwj4OTF8F+2vKupKWMio5IuIVpH/+WmD8jvDGr3KGYx
	 SuXSwyhnuTm9Hbi9whXiy2fUCOgPpqGL+nuE9R17rUgDssjJEOw8YQje5CwG97SmK8
	 Rc4oy41+z7RmDlQhsGwN3WOwchNb+y6w1JeeIGMgAReJkIRjPzlYc2SKO02VvL46ev
	 Nlkb5+cgvVnMQ==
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
Subject: Re: [PATCH RFC 52/83] pipe: don't sleep for pages with the pipe locked when writing
Date: Sat, 19 Dec 2026 14:08:19 +0100
Message-ID: <20261219-leitung-braten-pendant-50ec399ea3b1@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278584@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-52-363587629cf2@kernel.org> <sashiko-outbox-278584@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=627; i=brauner@kernel.org; h=from:subject:message-id; bh=ROkZdx4TPim+m0SaDekxTUVfdJaFSD7c02ogDI+poKk=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoHEcffDFLVsrkG6WYEIUyOd1kFIahnqbt5kq HqTgPTGKmWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaBxAAKCRCOsFbVPuyx LVE3D/9P9YGYyHfk/UaBETMpXhVYEkvbu+lEJXewABSUAkDuZ7DRuwpdLwcchZtyB4Ofnfrkx1B gjin8gPpivMapj2PrgnNAEt/hXjcv9fTfKZUf2+jhIJWwdQXSyXY4dqgJeiSiAV60BCac72a/MD ir4YhzuFU5qG7BbZDHbMi5V1QAEGqAni87poBM3Wl0yuFfCHcqeheASFuJliir6zLlXqyUXTOyp M9vHCbgUvhQCbBI8C8BEv2RLCUthxYlzgCx78TjQiArk3tDz8eOkfKIqvuOlWYCn1Y7p20wNuGB 85dFd9LY43mbXwZmOHtDbIBeLmWhkAIgFqrLhKqJ4z+bAmcqSoWbf5wb5xUmK67SWgU1akbSYLD oMnVTFc7hsMFAeW5ErYV73v7BTS8EQ/cFEr11OdCF1/ordpJghNAiBomb/rEHfI2fdQMM2wgSbm wOJql39qrZrXvyFZw68+T427ZQznc+ylTKvpn2hQcdyJ3WZUX41d7IcDehKeu3fNMrVJehEF458 KDswdDdC58JS1j+yWxYOzzzgb4bH6NI4ESzoFKOWFrTC8l3k0IJvBQBiuMxDzKm/R/19GkiEK2T 3FqdVoo0wYrOmIBjyI+Si8BthL22EGkqqJ3dsS9HRdOp7dk14lXmYJFZiSt8FxjTKDGf0GxvRm9 C+Q
 G4XRDhX8
 sjnA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 34F2F2001D
X-Rspam-User:
X-Stat-Signature: ahu7mc93ptrxybptbiqa3eqx6uqgowto
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685710-891625
X-HE-Meta: U2FsdGVkX18jj7nOzntaezcxuCwI9Zh4gmhYdk2ayreLDs13Cmr8tq+1/SPJ6JRiwTcvbHVgmnKRMXq0amOAsfWCBtar5susvc+qwctBqtVue68HkvYx0MwB10mQgpOhNykMphyYCd8z+VHKUTI72VJ8Ot45vwA4BR+ni9yH5mG39SHL5uuDJVJ4YmXaMGLCKHkU+oGYsRVis7qUroUH0YotDHYz5DjdOE6bzedvqeU9dfEczdJflYMM7FI4NqqShw3SnLTqavx4AlR33SgVwYok42nET5o3rvOHXeszK6m3XfcHgo0a1ymy84oJc62nHXLYynhWrs3R+lBzLmGS171EzV5TsXeBUDjsncbdROYvZpwpE4cfAt9VymOEq+QdzRtBSNwVk0b7G0auVy6A1QvZpNVmPrYqFq2F6WOfpLG4AkDinL+8r3Wb9mEvxpiR/8wo2tx3PchcYTxmf2cZMTs8xWSpZdP5MunD06/NfvuyxwuJmpb4oDo3UM0HCLTxEooOOzVvAn3yoc3DOGB7ixAslaGZuJG5yp7U5rZ/sJfuUlaeYPVuGfalYX16Q2JFXa7aU8P16qvTxwk50NLJj7VoQmwXsBH8oFvGeO8epjdAIK4wTl+17Gj9D4uSYyjn1BobZZt5gRZ3QqmGb5iekn8uXKYrif4quzZkP6+mQsVNlM02CODH978ur7WjIUPKqfQshfF1hwBOSW94lr2jGRv/YE4k3+3jijyANuYhfrkr+UQaNAHOeK5QsnzxRCgW3/lIMev0GpAQogNvR35HyiSehKCnUL9e5H9d176fpIxwzOBMy92Vg9JgVIuIQ5sir00hydMhsddiw3xT9mVUYe6SZYxs8OxQG9eTxMDsOIjyXWbpPx82H7PXG92yAr6AxEUNkHm6ZDG/KC33jibyWtRCOUaaBhg19J5yKz6U15rWMH79AjySHm7ajACOmiSiuEdsa8U484Iw0QmomEs
 md5Byb1H
 oPbgdoYr2o2iCcK8CYIGf5Fk/RJTq9EYLfhCkd6Q2R7/7mNnO9HaRVNJDDsIZghhYabs/gbg3/0/dJi3IVbe7QrE6DLfGMmGgC9cZylMW2JUF1GJnDpR0PJIWIcV2yE9K0YkzAy1qhBKeFMxaGeWpGtZ4jnIJ0le+w1OMy+mH52h0t7XvcgruSW4QeWx1TNwShdk7b8f0FxbRur/79lRC66STLc21grFgHNOUbhSVAphf9P/2MLovwUPDPR4SXU9Ga7nwINvXjNYy+1TIkyl703y9ReBWTk91uGqfrjFoUJx+Cn4pSa9OL33ErMW9aAO1S/IUyJqaY4n9Ox1HqfaMUJ6AkMOZbucsWeOx2oe2cxHQfDGV8v9zX8KJEsshtZOfYbOiCpIk1MzkwC4X/W6Ay2sBr985jw6uGIpjXImRDVhRHdzZU4U6H1TrgfRxn4m1RWE2am4VNJn0v/AkwBmb8AhjjWO8rAbkXCayjj9o5s0/oSca5ALvkMsT0vNIozydIJwS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:52:57PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can clearing __GFP_DIRECT_RECLAIM here let a single large write() or
> writev() overrun a cgroup's memory.high until syscall exit?

Intentional. memory.high is enforced when the write returns to userspace
and memory.max still holds.

> [Severity: Medium]
> Can jumping to undo here cause repeated double copies and page churn for
> writes larger than PIPE_PREALLOC_MAX (8) pages under a tight memory.max?

Yes, and then the write does direct reclaim without the pipe lock.
Copying the batch again doesn't matter then.

