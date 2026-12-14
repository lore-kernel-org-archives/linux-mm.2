Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59BB9606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 22:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8+L5ufH
Received: by kanga.kvack.org (Postfix)
	id 2A09A6B05B6; Mon, 14 Dec 2026 17:56:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2781A6B05B7; Mon, 14 Dec 2026 17:56:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18EFE6B05B8; Mon, 14 Dec 2026 17:56:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E53986B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:56:35 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7E4EEA058C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:56:35 +0000 (UTC)
X-FDA: 85544099550.28.277C2C4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id B06E6100010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:56:33 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M8+L5ufH;
	spf=pass (imf14.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797288993;
	b=rLDtZ+kWBeph4jiWh5nIvv396mWJKFRpuI1hlBZECNAKwOYlQfEB924aDQ9W6771l6mttQ
	qW7hohThj0ubHptadZG8y9EpwnxxTvg6TcEsmyWBR2w1DtVtgnlIwi4jXFOjQzSmkPJLR0
	vEvbd2yEVn2pmMqOX6vgfa1/cs84afw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797288993;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ImcQoF61AvBcBSuGBjM2U33hEGFc94sPqwSKwB7TuI0=;
	b=x/RaBw63mcM52ldesvcU0n+9rWVreEeainH040qq4wCOaZD4O03367TUM4tyfmr+I5Hcxj
	hmE28sCpcnXu6EIccxzEFeV+0kxXBonfK+I5Pid93mM/cqbjcWFSYdfWg0zUkkRFnZx6RG
	Y0LC77BjfYhebdTWOh8LJ/qNy6p6J9Q=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M8+L5ufH;
	spf=pass (imf14.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1ABB941F20;
	Mon, 14 Dec 2026 22:56:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6390D1F00936;
	Mon, 14 Dec 2026 22:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288992;
	bh=ImcQoF61AvBcBSuGBjM2U33hEGFc94sPqwSKwB7TuI0=;
	h=From:Subject:Date:To:Cc;
	b=M8+L5ufHnrArUmH20KLqlYgACaZ1AfpPpKbgXHsetixRvn3448sDJ1oXgDRMxcWH4
	 pJ2VkVZE8HFeKQEI1Fw7QI2E6SnKBZDN7oidyQO/M2zpp6L1NUMIOaL7S7xn6IZj0m
	 UnueKLIPC09b9Znfbyl8SF3AANMawSm8KjsJVzMXfCjVU0T4oXmxHr4I6uqkq2/NWj
	 dlqER4c5bWYbaP3NM+4LbGMNCM8d+a1qAS0yYlaTQTzNv0KB+6e8ncnyIqON4BpDMk
	 yYaUczckdf8lOWT8Xw5TmWRdhmqWLx3+nUFpyLPKVpjdiC/Q+zcrzdIGSx29/NvT0k
	 Y/riPOh29UzkQ==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH 0/6] fs: free up FMODE_* bits
Date: Mon, 14 Dec 2026 23:56:04 +0100
Message-Id: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zXM3Q7CIAyG4VtZemzJII5Eb8V4AF1x+MMW6tRk2
 b0LMx6+zddnAeEcWeDYLJD5FSWOqYTeNUCDSxfG2JcG0xqrjd7je8w3DI+xZ6Q7uzRPgkyhPXS
 6I2sZyueUOcTPpp7Ov5bZX5melaoL74TRZ5doqKeKqg1Vf1TVCazrF5om6p2iAAAA
X-Change-ID: 20261214-work-fmode-cleanups-ecf09515c66e
To: linux-fsdevel@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Amir Goldstein <amir73il@gmail.com>, Jeff Layton <jlayton@kernel.org>, 
 Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-mm@kvack.org, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4088; i=brauner@kernel.org;
 h=from:subject:message-id; bh=v0+yfIdrlVqDzjuQAHcUT7v8gZIdBGUoqsHp/OLmcwA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIHQPqUgoneIGGbo+JaWs8zxkxeQFBl5G/ileQ
 MnJUPEyS/yJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayB0DwAKCRCOsFbVPuyx
 LTdNEACHXwCaxu1+a/IOnLSou43MYX2oHtK7bAdfWfElFy8oERnHxE2Zk8M9ZCDDgK0Glpb4+Io
 W25Xq2lDE/jROWxJNogdRX2/rePs9GQAf9Ng/1sm+DsSd69gA6gSWIVFKaLnGj8o7nMuyiz9eoM
 dhXDIi19JgtTONPgjBaOW/Xj0alGVT2rZS1GaMg2V3i+wmbCJvoYcMLicAQN7SZSDAGf4ws7pf+
 6nBuPHXH93f6YFJesjG6btM2i/h4OGhWWzjlcv/fpEKt2gh8sUkMw+F7adiPkmIMkhCKyyL063h
 qGysthA0mTWcE8LrJa7CPwmP06W0oDrn5HmdKP4DKyobylJnzCktCzGd6WGZwjz6jY5QhSceRJg
 OHGEd2oKMr4zu7cJC/UWUgThUj8Y3dzBWnvuzQJGlejcaiEOIuH7mOxHp16jjf+sVwuLg3rB7FN
 Mat4Vxw3b8aVX5bjpH3nKh4BjOv22dZXIBj/IdJVjZ5pfLZJRBhMz48TQnKCCAYmyACMNQjIQ4q
 Czdke/vHAtlVojtUgE8i/IeHrPCuRq0BMNp+Yt7mlCeHJ6l2G5vZ3gwGV2Vun9LIGRnUy0Wu1cj
 W7/8l1z9qh9N/prZ3OjpkvA1Fhb+9xztrBDmBudeW9H4ZbUuvttP6kXz8LBv4FuK9NAhIPa9Xct
 bikO/5epkv69fVA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B06E6100010
X-Stat-Signature: oa5ma11yd3p49djc6zbz9uap95sd5nib
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797288993-469986
X-HE-Meta: U2FsdGVkX1/FElXTh2eps8dBabXJdOnTFhKqqkBZZygzdK834KqlPCQkmM2q/cG2SiFI9roiOGMmhgDAJVY37Ac1r5/c83Jz01gEIIppCXeCYokI3AGXfKDFUsrk7IXCyveoNSZ5EpIoM7kva3qIZm9GG9+N9RtLflR1try3CzchMJ8HDafoRJehQHsriyt2bYkNexBBvpDCJDKjSUDUSg1agkr1bJA/QB2PLE+83Mg3WQIab/SWKr31wyt8WoToD3U/r3TLfnB8QNhKEoT00TG1/W3OH7Ge8CUDL84uFXzcHUWDJsSYsCkH0gEeKljQJbIsklHtVFVSNsJ3ZQ7apQYHmrDGOUw4/z5QOpWCis3TAe+kIL7F+XzYrSLKPqszapgkM7Rno4RmZ6qGSB7ZfeMhRMRZxcEYPZ/aeHCsn7LDGo1LMIrG65WlcJgy+HHcjcYP/kchHrGR2gfOm62FQ4tAXkqvMkbf1S2Y2aU36iRzXueFdDvgT1VSXaNXYHYgB4JxQ2/UQi4lT+jzf/0vcKJK/a5jn4ridebrx/1cSE/2QVKuy8Tk0gotmwgWZNYP9q6PXkMXB5o1lb+U3dKR1B1pQwbXCAbz7dXH1kYWiaPhuubs9bMvp7i/hy5GyIgMBq2fpV5un9h5jnI6ACfk2yN10FjxkOKgZ8+AEmr/bAGZKB05hr/SX+9fqZmklUTDM336EpD7LqK4pAgkTT5d34cc19Q3j10GqVQMNm2n4Xat9HcHdHDo5pYuJKCab42HzuhiB2MXd5UiwLLsPUxWaApFfOAeO4VQyRTuXJyslZ2i2pHgVLZUcdtYTzReTq9KgQLNLjR0OUiG1b4ndMsyCujkm5iV6onZCWH6pi4TFCBgU4dZBwmDR14ihxYnnRts7rspLOa1o0XHE+uugKCIIHSwhWPn30HQeCc4Mz64sZX06s4MkZrAi2LaOYrDxWU4RJI0+WpcghnOJNey5Cl
 HwVvPhHZ
 uo435buumPPR9u2A6y3xNj0pe0Pxu2utuIxmOSbCIbYl0saT+Oa8LDwQzNqEnoO32btKLbAfth02Tqzg2iZqWmWX13Lx5y2Wfn5qd/WD7hVUuo5meCWdldRGg35WlXm8Ar01T+KayYcglDbbQOzLdn23e2ihGNYsiDIiizYy7l4UcBBcvnEht70/w0Tl0kOaj2BqodzjZyvuLR6bCWoAXfaXWEuHhnfceSTykooi8YN2jE1sYUV8GQvRGNDjQs59xEWtDFbXTyKgxuZHQsgshgOQ2L665VxRBxCtWh14jlo4La0Ou1fgI0J4a44474dikbVC7B2UNXPBeqZtgv4UdCmeAU9vZzR6HKT9ZwtW1lz2oa1D0MBuJmjjzrR8KnDBhkZEoHgOe9mlpktScv3+bnWfMJH1oFQkAuFVhma0GgNzQUiCupQj6+iAHBo0ksrLCFbwxs1MTmeR+N2KqgYq2uO6zTSHs8dky+eWqdtCdqKBoTeW2Q3Bgt8w7WL6uJgngCePDGO10TPEN9zQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey,

Another year has passed (almost) and it's time for another round of
"Let's free up FMODE_* bits.". For 2027, the VFS will start requiring
expensive gifts, praise, and sacrifices to Cthulhu for anyone that wants
to use an FMODE_* bit.

We have three bits left 8, 30, and
31. Bits 30 and 31 were freed when FMODE_BUF_RASYNC and FMODE_BUF_WASYNC
moved to fop_flags in 2024 but we never added a comment for them so
they're easy to miss. And FMODE_EXEC is never raised in f_mode at all.
It only ever shows up as __FMODE_EXEC in the open flags.

This series frees up four precious more bits so we go from 3 free bits
to 7

(1) 5
(2) 8
(3) 12
(4) 13
(5) 23
(6) 30
(7) 31

struct file stays the same size. These are the pahole numbers from gcc
16 builds and they're the same before and after this series:

                    struct file   filp object   file_ra_state
    x86_64              176           192             32
    arm64               176           192             32
    i386                120           128             28
    x86_64 RT           216           256             32

* Fix the outdated cacheline comments in struct file and add the
  missing comment for bits 30 and 31.

* Free up FMODE_EXEC. NFS stashes the bit in nfs_open_context->mode so
  it gets its own NFS_FMODE_EXEC with the same value and nothing changes
  for NFS. __FMODE_EXEC becomes a plain kernel internal open flag next
  to __O_REGULAR.

* Move FMODE_HAS_METADATA to fop_flags. Whether ->read_iter() and
  ->write_iter() understand IOCB_HAS_METADATA is a property of
  def_blk_fops. Whether the disk has an integrity profile is now checked
  for each I/O and a disk without one still gets -EINVAL. Without
  O_DIRECT io_uring now returns -EOPNOTSUPP instead of -EINVAL and a
  disk that gets an integrity profile after it has been opened can use
  it without being reopened. I don't think either matters.

* Document where a new flag for an open file should go. None of the
  requests we got this year actually needed a bit in struct file:
  FMODE_RMAP_EXCLUDE is a property of the mapping and mm NAKed it,
  FMODE_CAN_DMABUF_IO is ->init_dma_buf_io_ctx() plus checks for each
  I/O, FMODE_SERVE_FILE is only needed during open, and Linus'
  FMODE_DIR_EOF ended up as FOP_DIR_EOF.

* Move FMODE_RANDOM and FMODE_NOREUSE into struct file_ra_state. Only
  readahead and reclaim look at them.

Thanks!
Christian

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (6):
      fs: update outdated struct file comments
      nfs: don't use FMODE_EXEC
      fs: free up FMODE_EXEC
      block: move FMODE_HAS_METADATA to fop_flags
      docs/vfs: document where flags of an open file go
      mm: move FMODE_RANDOM and FMODE_NOREUSE into f_ra

 Documentation/filesystems/vfs.rst  | 51 ++++++++++++++++++++++++++++++++++++++
 block/fops.c                       | 12 ++++++---
 fs/ceph/addr.c                     |  2 +-
 fs/f2fs/file.c                     |  2 +-
 fs/nfs/internal.h                  |  5 +++-
 fs/nfs/nfs4proc.c                  |  6 ++---
 fs/nfs/nfs4trace.h                 |  2 +-
 fs/nfs/nfstrace.h                  |  4 +--
 fs/notify/fanotify/fanotify_user.c |  2 +-
 fs/smb/server/vfs.c                |  4 +--
 include/linux/fcntl.h              | 11 ++++++++
 include/linux/fs.h                 | 32 ++++++++++++++----------
 include/linux/mm_inline.h          |  2 +-
 include/linux/nfs_fs.h             |  2 ++
 include/trace/misc/fs.h            |  3 +--
 include/trace/misc/nfs.h           |  7 ++++++
 include/uapi/asm-generic/fcntl.h   |  4 +--
 io_uring/rw.c                      |  2 +-
 mm/fadvise.c                       |  8 +++---
 mm/readahead.c                     |  3 ++-
 security/apparmor/lsm.c            |  2 +-
 security/tomoyo/tomoyo.c           |  2 +-
 22 files changed, 127 insertions(+), 41 deletions(-)
---
base-commit: 4ee2c390d71c910f9d981bd18b895e6b85f572b4
change-id: 20261214-work-fmode-cleanups-ecf09515c66e


