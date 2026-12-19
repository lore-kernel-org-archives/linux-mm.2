Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57527606A32F
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmLI35kT
Received: by kanga.kvack.org (Postfix)
	id E99A06B05B4; Sat, 19 Dec 2026 08:02:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E70C96B05CA; Sat, 19 Dec 2026 08:02:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D869B6B05CB; Sat, 19 Dec 2026 08:02:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B24A76B05B4
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:02:33 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 34B5AC0D66
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:02:33 +0000 (UTC)
X-FDA: 85560746586.08.8FCC0E5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 57C214001F
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:02:31 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GmLI35kT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685351;
	b=dCJASOzqeAsSrE8o3KSCTwq81X4/XeeZ1F4eOjuQ3WTfZLWIHWSbWv3R24vG2fDATwy6Y7
	IRM9yEHek9z22rypCQQ0GbvK/Z1lnWxZzjpHl0eL5M6//2uHEdnCh4T5pCBLXBPXAkCjEn
	lHF0SuQIEt8GnmERsFbqzmilPnS6v7Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685351;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ws9djrK/viHqHk2TSqT1NvKKDKyNapXI4YLlwbwEclk=;
	b=0Jgnsu49EL1poUyaW+g3UNbeVdxS4gwZJvibxWpOCaK8XrEXGm/VRzbq3VmdeJUJUrHkxy
	1b1+iNDiBEnUKd8VX2nj+pisOiLKgY6zy1zCttuiPzBbp2YiTJ6ZYdoIHaRQByrT2eld8W
	UlYufbOP87sJRVUKfqmPU3eyDMMsOrc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GmLI35kT;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8D0DC42A6D;
	Sat, 19 Dec 2026 13:02:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F30B1F000D9;
	Sat, 19 Dec 2026 13:02:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685350;
	bh=Ws9djrK/viHqHk2TSqT1NvKKDKyNapXI4YLlwbwEclk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GmLI35kThv3ydjX8kPZ56GSkHZU+we1bSyda/CebEBKUVzG9yTYWqMsqvO3R3YJUR
	 Dq6fRNwgZFBVOX+mzeu+2QZwTTsDTqT2BIB3fRc9lxh4O46qYUs2OMjjtAhNgPxbMF
	 WbvFPmCJtB8A5NFpBXI4I9pukEvmiuI3gsZKdaWO0ReD2zsF8Kqr0i6mPFA0RGdEbS
	 I9VOBvCw5weOdbGc6EZwIWYCWb6lgdwuERRXbB60+v0+jEMLaCcqN+SvX6f9sfXZjx
	 AoDa89M9VopYsltzqfYtRRIaLNFbnSrfY8c05Kg8uSnWvmKfdNLW9gkGGAALKKcLXO
	 ynfQ87ID6FDDg==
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
Subject: Re: [PATCH RFC 28/83] pipe: let a splice reserve slots in a pipe
Date: Sat, 19 Dec 2026 14:02:21 +0100
Message-ID: <20261219-information-zeitumstellung-armer-3f1b000b26c3@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278569@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-28-363587629cf2@kernel.org> <sashiko-outbox-278569@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1110; i=brauner@kernel.org; h=from:subject:message-id; bh=Ws9djrK/viHqHk2TSqT1NvKKDKyNapXI4YLlwbwEclk=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoBdwXWsRoh+aqrq6Ldz7fh//8TbB7DECi/aP RVzRlEcKOmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaAXQAKCRCOsFbVPuyx LXSjD/9Akl2iwJhHErgvFtrlCi96p9GcuO7ilUilpxI26hYMbivhmtcgNQhwx37dvLOviQMHwO3 6F1eca9zX6esbtczGmpxfKsa5YPyNNpkaSgmEQNXGe3HeV/qrABLIwC8GGEKdZQ6ZXKI9FBkc3O aPf91DI5hPd3MhNBrHviBZGDHWF4txGV6ScMc+w/55kAZOTRKteK4rTX47QleL8PG4Vp2AyJJ1Z UkhQDxHlEGWX4ucVBdQkC8r/xcCBFQ8rXWgGnBoU4gxI6ATkItvaGySiAvg42bafUcjGoMbtIpH 6ERPRNwlUOQ7ID8GVBGxAJVwZN5UxiNS8mnjZ+km4QCWPnKKZAHsX/3H9/RNBoM6Hj/EJC21csJ wOt7RHrZuNCcYDSJx8W5RH7UjMX0ZnpMu6EerVJ1g4n3Iqz/Mb3giKeCFifoTWNjqrwQFaRaPhe 59u/SfWp04zE+VuwwSwe76ZzgzDquaQff7W0lR6OMKx2ECMU5OJdWhAJdkJzlIP9bvEeqrBfAjP 3LkE+WJ3eUTmMWKYR5+I3pPhMpam+UlQqZ4/4H1m1wXBLBcvtqYBcq9ZKJ5keimfffKoZVkD4+w p5kNtUIzNkRftO+V/YKJhXTueowZ8d/HNGUuFwe+9F0A9VeTBXGH7OTaJLputlzwQdtuA1oyLyF 38
 cEnKFyg7
 6ZXtg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 57C214001F
X-Stat-Signature: c5grpbu1pbu514ocmubomthssq7gkcrt
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685351-533915
X-HE-Meta: U2FsdGVkX1+EDMnuB/CjXgfmGQGhGJaEMuw7AQlGB5PEjUxFTDm4f9vcDJJ9HlvQdpKQAcYlMGE+viDY8wOprFYT3+MQgehreM7gwDrFcmVHbplZ4gEDY+G2WJfE7QG5AX2zRrs4820X7VJ0WM/fjZeSwFmzmORmnJKrcsLPndgk1LYc21wRRc/TwRHpgiGs7Aj0QfWz/3BwyFObxchThmoTDUt/sFFUBbMEID8DXgTYTxd7LHySfbZ5hXaC/VYB678my2D+QJe03vpFE7FKqO0p5iApgyF3PKth67Hxwq8O9qqjO9AV353VUxoQRqhEEvjvxsRSGBYC0tM7pHGw/CQY5aR2Nt+61Le5s5Jm0b3obwZdU/kfFVrga4vQWWkonv1Qdcy9u7RIWZi8oF7pNOrDwFhcLnFqJeEiCQf4b082LvZDDJdn2rI41CZ84HBPfLnFxuYU7/hXt44TxZ84O/ZjaKTszIpp4joIiyGynUtQuCltzMAtQAegGqoLvKpXFHClX4USNxKPzQT3gbEGEhaFOVpw5f/qO6aEsB3NYbysTTU4hJ7I2q1jEUXh4ppHThXBw3fFD/1ZNcgq4jzgEFQP44YskwRfm16YjqOD4RDem+xURQZFjn8VGCBGGxW6AGVP8AiTvbHAI1Uf+6WSDho7wxJglfet2NZlcrGMgQn772793QhEtq8RlqzsF4WYUfJ+ic4GjpxyVnzVh1TOYCyzA1DfSQX6bkKaf0vGdOq1+zEeSyGK+TMZ0HnPJgv4QALRPg84GrncKETZXj6G/Naipx6Sb8UlwUHq1LE2VLKUAisUZGAZq3QUrduZ0BXOIdFWTJKJ/NbheigeCpTXBMzl7y9NvSe5uGo07vL4fvctw/AJS6Ym0/uFX5/vI14eckBPWVrVqXXQTSvMwbOKjI5bBtX9ZiJfM/M92pfntBUPQxdugqr/OU+ddDfbEVbVcl/k2gd+2ozn92qqnmm
 4B9f0eOT
 CZf2WAVNYYaNYzXziyR9pmpSFmvNygOrQn+87RpFIdjAMqLQ51xRXx/+ULsUK9/149OdAO+B9mdIx8/rfgb94abejs/ww2mqe8M+nI80Hpcie3UX5uYWrgWcU0NnHUnXMF4b2jFbZxBYzB+mwSC39Ti9hQELug5R2yEQvP0TYwdM56JN87UKhM6mFQv9Lmobpg7H07y1Cj5TjuGB381MdMkqnWYbbteROZftr65puV2c9JbTUyTmVmcmCh8vzwNt8Pz520P3Qm9nkEXDYUNF9S1vQ4moz/by0BI24/9236poM3ApfI1g7v/7n7NExUejIP6OAwmrrTMei5X116si2S6yEfX6AeueyCS7jASYJTu3EJA3dYeZ+gepIi7r9b0m6caVhgerKbD1+DjvUVge1pQnSOhM+gV7QkzYuc03ZrP4Nito+myopdCivTF4pi9Up+0hMdJcsyBy13mNdpMaX2OqPn1l5RaMmYn70DNTte5Z5rsMQn/oZM7V8LVca52ybqrmF59dCm9UpcLw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 07:45:34PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can wake_up_all(&pipe->wr_wait) cause a thundering herd of blocked writers?

That only happens while an F_SETPIPE_SZ waits for a reservation to end.
Not worth optimizing.

> [Severity: Medium]
> Can sharing the single PIPE_RESERVE_WAITERS bit as the wait condition lose
> a wakeup and hang a shrinking F_SETPIPE_SZ caller?

This is correct. Will fix.

> Also, if a reader drains buffers or a writer adds them while a single
> shrink waiter sleeps here, neither anon_pipe_read() nor anon_pipe_write()
> clears PIPE_RESERVE_WAITERS, so the waiter stays blocked until the
> reservation ends even when its target now fits or should immediately return
> -EBUSY.

Intentional. It waits for the reservation to end and then checks again.

> [Severity: Low]
> Can pipe_resize_ring() transiently publish an unadjusted pipe->max_usage
> and race with lockless readers?

The first store is only ever larger than the second one. So a lockless
reader can only see space a bit too early which is harmless.

