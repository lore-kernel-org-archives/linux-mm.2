Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B37C606A333
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 13:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZnV43nFY
Received: by kanga.kvack.org (Postfix)
	id 33F246B05F7; Sat, 19 Dec 2026 08:12:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 316746B05F8; Sat, 19 Dec 2026 08:12:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 253706B05F9; Sat, 19 Dec 2026 08:12:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 019746B05F7
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 08:12:39 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 70533C0D5F
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:12:39 +0000 (UTC)
X-FDA: 85560772038.02.312C3E0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id B797F14000E
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 13:12:37 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZnV43nFY;
	spf=pass (imf23.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797685957;
	b=gGwu9sk6BQDHvZaCVE50OszneqybA0ih36HKVJqBSi5uaIBPQ/AZ99r72ExhOkClRpJHvB
	xR5zUGx+N7O8tIcICfmV/Up8xWMx76ut6UNMrFW4GYBe9ftghwIB0Qve56IxKCM5tY8Ehm
	/OwrtPVKR0TNmXSe+0g4Gitm88szzFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797685957;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h5d2f9KNcP6jgj2BqDO/tcbNVMTfdfJ2JhJV0WQgSrk=;
	b=3KmWWofrwvKX6fGbEkD/5QOUrlm5c1GVSToC2jz0pQ9dQBulT/IAaFggrYwfIne0yugNcD
	PgNmpMNwa6kkfiIsVKETCml5RZ2guXIBFFZnOEwfXn7S1YXdjcnRW3EoTV1jzSmvmq2h1M
	c0dIAcOSGkEG+KIFEC2JwxtUkVQpjwk=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZnV43nFY;
	spf=pass (imf23.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 410B160DCA;
	Sat, 19 Dec 2026 13:12:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C6A21F000D9;
	Sat, 19 Dec 2026 13:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685956;
	bh=h5d2f9KNcP6jgj2BqDO/tcbNVMTfdfJ2JhJV0WQgSrk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZnV43nFYOacTAxzk90PYEgId10LSH7L+ooTjoLR6BbH5b4NTinS+c6bxEhvbjJXye
	 R/eu/BmBW4PWxaL6C9fNveEcWZbVmSPQ3os8hKIIow/fRupikDja//vklGmUGINMGx
	 kHDEz0u10e1ZwxzkK8At6N3Gn9fC6c7OfXahAzMfNbvJf2EXjWB8A/nFaiAtOCOLdc
	 uNh0EYfqalmMLcE1l8LPW11wibj6g0elWc70ld/slaW6UTwyqc6s5b/0bsph17Pc9W
	 SIfJANtkpQHGqw2sMlzbkKzuLtZiHDEv6azzv5FhVJpLuRYX1A+Pn/F08XawjODEAD
	 CpFCrVmkkUcRQ==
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
Subject: Re: [PATCH RFC 67/83] pipe: turn the pipe lock into a spinlock
Date: Sat, 19 Dec 2026 14:12:27 +0100
Message-ID: <20261219-angleichen-teigwaren-wellen-839258e18f1d@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278609@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-67-363587629cf2@kernel.org> <sashiko-outbox-278609@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1521; i=brauner@kernel.org; h=from:subject:message-id; bh=h5d2f9KNcP6jgj2BqDO/tcbNVMTfdfJ2JhJV0WQgSrk=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoK899RipZP9BhmC4GQlrokKJCqg2wUFu8P3k HGnFJnE7EyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCvAAKCRCOsFbVPuyx LYb5EACOGM4vEjbEYQ+YI8diumNo1HnOY1j/7LE6fUIc/oInWGWMe+ekq2y5xOZ9oSJEnmSidi2 aAAtYv+tYvKL4Dmiq4kEAU5s7/gfLTu2X1td5li2P58/GqwN7ebnKr57Or38O1oOjrElYjtl8Iy 0/tWp6vOAckKe+R+M7DoVyA7FiFxc1FB05lA4XXSbm2VpqCp/tcG6UYS5H3xXkM/Qz/ea2Ra2Ky WmoCYLLQ2pXV+xwjutEMUEDHwPlPek9YOKLpvblyjqGmluSuXtIPIFMGKKB2fxnUodFrIVmC1lM DiJuydvCOpiFGPSQ94rmuZa/n6lCL95s2CSjJocBcClVeFxXmKs0axBcBwiKbiMzz9F/Yyk6Akh FeSKOfqSHSiUYO5z3GECwca/JRvHwxeaqVciPmXLPM+/w8FqGUv6axJqsmuyCt6FZo69mGALucI fTzn8bkVjmI0hRqg9V6LtRXW/xNg/scjh25j1stPg3+bd9swpllU2SEAl7AiZc8R2/GMfPJxmd3 hx2JHECNi+SjrygGgc0aHZbt/R2o+q+2IryW4mQjmhhtYLFygeQOdmnmEG+sN2eRzRfys/2yxLO MykWd0zm09pCwisCkiB+ASOGyIOhOglhSSdLibrZGVNoYDIA/arpjh/QYtlKPCpa4zGrL9yadx6 yg
 aulkI2If
 ZaaVA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B797F14000E
X-Rspam-User:
X-Stat-Signature: w3iucu9t9zys96dc3bbuewaycmus9se3
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797685957-910184
X-HE-Meta: U2FsdGVkX1+oPJPXjxew0uNnEjAX0UAKlY/CVk+CGixXOMu3toICACdUcAKTphJkx71mdEefw/UYlbD8q5fMcL+NL6ihxDUhjE8n/NfNzG1AnAgMdf6hK+JlUi2OZbgJd1ZzvcxeqqXKg2lPEArqgxMUezgzxskTWpkX0a5x2kWanG37SaDq/rlALy+/QqLaIEOIvXltRnrD4sAdRKzSBvvGo4OewIvpJp2ufHOKxDfQlG9Fd/lJ/Mw0hVMesPzl008psd0nu1tnHHq3wzpEv5MWelx5I1/dKbWRMzuBIMAdzeRTGnrqA4b8p6Vd6pVZO/OsUkMljzM/ysDsLpsg+2gB3HDDvyg33x/fh5UbK1wiLF2yKlILuDdSyBtS6MUj/OZFKtxKJenXY52PWWROE8oJN7FJtC8JzDZZ0I8L3RorPa5S1sxWgLevne1ZAkKI3oxry0sv6vmcjOC0o1RLZXXOz6zQq2iA3zUmA50DajmsFLRanlxoDzg1alHLTFsYHrk4nyndW3HAWpcTKxusAEK+0mVLZSFcFiR0N8k3BXpr7yfvfQr5ktU7tyPlYVtzJnaWWvo4Rp8E8T8gFYc0ve+QenIacNVQzY8tbQzbRm1NOJyUsApWXk6/LVQQbvjk1khi4Hn0MgjqxiefmkuQT3p+epm6LBxe2IOHL6ahI2BYK/Cfs/zf92hZhnxG2zbP9oNiEqH742tVqhstwEAMVhP5+S+CQRHaAmpSDE/kUREpa/vlpQqHipPc+w2agMxTkPaYAR3VWBSZ5NbxaM52YzSVIFv2aVM6bvmrLqAeKlMsdCnw/oof7RCxJeoqKbIo7ozy3N9pgpa6CRKDTZrWxiqfFrC1qBVOZU/tPf/+H7QXo1Gy4Do863PNmW+EoJXc7JovJA2fXkh5Tq4xbYiQQBZl3E3J/DXP1xkKGvxIjYEpap3Ka+tcR/vZlNAr0wsHP/opRPWhoDXLjiWNJk/
 nJy+x5a9
 bZ/CigzeF6ZIJ9XktgTUVWh9GFC9u/qm1NVN0+rgcA2UXiyX0Fss+aHeXX9Jqy+dbzgBpYKpiRzTB3p6gTPLwr8CDyc9zZVzHQ5mRa9aWI3UwXre18BcmRpKzvyiumHKUFLKpqbR9lFeov/nMGTABT5sya2m1HtwIP9m9ldiR8M/Fx3tQDFYonptUCbNE9xVwmSRmjwemQb9s3KIzsYuR9NeXfQQ3dsPEm5Sd+qUrbvobY6LDV+4yvl0BAbx+PoY7C2pBDtJ8KsAZYzc6qcu3TXRfuk5hFEyKEG6XppyAB2rxXyg8OjQGIR4e/0tD1uvDQKQNrLI1m0KkyIS6EsC0Hj2xi3hCywIel7H6azhmzMdP6GdjbmKxcu4PlTpEbaYjr6wf6N9h6yO36nF69R6b/CKNJabOtQpfuGcUY28Eh/kXsqRyGpR6Wx2WEhBr5BQEnxzLr+5ockH45HAifFQmdFMvhoTB8+8Mmu5WvMnpJSxTV1qdPWI6y32oZzW4TIgK4SBn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 08:04:35PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does non_block_start() in __pipe_buf_release_nosleep() trigger
> sleeping-in-atomic warnings on CONFIG_PREEMPT_RT?

Right, I'll skip the check on RT.

> [Severity: Medium]
> Can pipe_ioctl(FIONREAD) hold pipe->lock for an unbounded ring walk?

Yes, that's known. A pipe can't have more than 256 buffers without
CAP_SYS_RESOURCE or a raised pipe-max-size.

> [Severity: Medium]
> Can anon_pipe_read() and vmsplice_feed_user() copy and release far more
> than PIPE_HOLD_RELEASE buffers in one pipe->lock hold?

Yes, I'll bound the buffers they release too.

> [Severity: Medium]
> Can splice_pipe_to_pipe() and link_pipe() walk up to ring_size small
> buffers while holding both pipe spinlocks?

Yes, I'll count buffers in both loops.

> [Severity: Medium]
> Does port_fops_splice_write() in drivers/char/virtio_console.c copy up to
> 2 MiB under pipe->lock?

Right, I'll cap what one call takes at 64k.

> [Severity: Medium]
> Can rollback paths in vmsplice_link_fast() and anon_pipe_write_commit()
> free up to 257 pages while holding pipe->lock?

The vmsplice() one only drops references on pages that are still
mapped. And the write one needs a race with another writer.

> [Severity: Medium]
> Should splice_pipe_to_pipe() and link_pipe() bound the number of buffers
> processed per pipe_double_lock() hold rather than only the byte count?

Yes, I'll count buffers in both loops.

