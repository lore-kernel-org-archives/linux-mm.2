Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9604606A325
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 15:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULG2HpQL
Received: by kanga.kvack.org (Postfix)
	id 854066B05B4; Sat, 12 Dec 2026 10:09:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7DD956B05B5; Sat, 12 Dec 2026 10:09:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 657116B05B6; Sat, 12 Dec 2026 10:09:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 046E96B05B4
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:09:52 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E6E7C80CF7
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:09:50 +0000 (UTC)
X-FDA: 85535665740.03.3440926
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	by imf27.hostedemail.com (Postfix) with ESMTP id 1C3434000E
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:09:48 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ULG2HpQL;
	spf=pass (imf27.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797088189;
	b=bUULwkRqefKKfkihOCiCXyuj0YT5YMXtSIkpPOPn1LxPpOr7MpE3YOwCZaBJgsOQ74Oz7P
	LJVOwnogkzs+JmKw1JrRdxcUuYtcCclrdV16Sw++XGYhVf1gwZ3YIx4yeBMIqRq5ZHa+5+
	U4hyAUKU3CsAesNX6HjvoTTc7oiEqUI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797088189;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=L5DOPFRwSUIQgCzDuW7tgFtguVqCEXmhg7gh5v/5wOI=;
	b=TrmvMdUiWyxXnHr3TwLmW8whQ6A1T3M5cBmgEDXqtelH5cCrF0PEAuOXp1ooQcK0hB7cHZ
	9G2wcSIeUS5WuIrqEXyZX57tViAQgSL1QZQm2xxc0LNsa4oQLxBvBxA4g4NZSiMRWs0ONg
	bX2AxDMsC4O4Qp8oWQNWxyADBngCuT4=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ULG2HpQL;
	spf=pass (imf27.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso10363685ad.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 07:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088188; x=1797692988; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L5DOPFRwSUIQgCzDuW7tgFtguVqCEXmhg7gh5v/5wOI=;
        b=ULG2HpQLkLQWSCNJSUq+ox0hVYJ1vbTkIt/sMdUAFLve+5+imBhkTfh+DcMmUR6TKy
         UlWkAJKjjKKIJCFsuInAVqSu2QKSbZN8cR4/t4EMZ0EJxyrmrcW22xX2sziNXA7L9Bis
         dQv3ONxkE4y0W0UnsvFc/cBRLYtMeXj5bxyoaPDRVQWFwNccuQcZJcY/v8mLqEHmbeVF
         54QVeTrD2Fs2SnnV8X7ajUvMhoqi0YYDQvWKKQGyDrgURb3PcbZDm4E30+JGHKxZ7n8o
         1zAXijie6OtLMJIjh+UGDOSH3EBl6tJ+7witH4mbAkTIIly/uRiCbwzHQAixJc0rHDjg
         MwCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088188; x=1797692988;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L5DOPFRwSUIQgCzDuW7tgFtguVqCEXmhg7gh5v/5wOI=;
        b=ifFNB1L2DPSMDML+sC/DcOy4JvtCIqZrZFxyJPBG159g+G50aMzVwF/n4ianBSZSPn
         mHjQNTILUpjoRdqY/ZFVrugu0rVvPoxuwlyCzxTlSA9U1FQcRMjTohHKu1LFxXmHkuEe
         cuLUQN/O4/7imd0K0pb169oJYjiVZP6Tz0wDBiQbMYOXpkjDaqb10nvLuMDw0FdLebI7
         NLQtovCL1lRmHvQJ1uvTFVX9xDE4AYuH9X6vDpYmpQudM5DRh1CbFIK8+EzgDyDhBKlt
         8iv94H0U+1JWwtRGQkewHRwnBLF+bQlIJvo0IvtPdMU3ofApn2RvW/7tQ09Xfz7s0HHM
         1jRw==
X-Forwarded-Encrypted: i=1; AL+hErG/s4uAmFRCuPksZ9xpRn/fvcELs4U5ss9I8L70gTiC+5sRuSYiX2pmHiUxChJm1lAccq7S7D9miw==@kvack.org
X-Gm-Message-State: AB4q+uH3S68OG9tyZtVycFzwKJodQrEsKGJtNYd9EFSUeUK8L/57TpWt
	6un4cilbxk30AkTyCyd42dGHAr5u1pAQZT/6wv6sHzDFIXKH6hmU7tiB
X-Gm-Gg: AZFdTZesPxpgA4CuKgPCQYpclVK0Orbd9kpFA9dJFzmBfkn8lreskeum3dLnBmphUEJ
	92MRg0EP2MFyhVy3gF6XYJj5tZiDYhhcohf4LtLiN3iXNLu7kZGMdUZgXfhhj3vvYJ7fd3di2ml
	nMU8WpGjVwRq8g4ysiGu7SFVdpI7slrM+LYTLsvszgb3rxgb4VkuncIaFFeAMi7mahs15BAbEwS
	Kgfb1Ljwd3WAdLvxSh/j7L/G9XofDT3Vvy9/YiPuga3GNSFxloPEF7SyaH9xmaL/QdE5TuCLf1F
	2zDMUNr8Jl2np/wsoUYmNMA+UrBV+jthDBRBymbBDbTyNB2eRDMi0gPrMt6lmfZj7xq66MPvGf/
	21Wm7h5pSooJtaDreTxB8gKQTNujOvpvE+yRU11ajyDnPWagEPYF2Fn6xyQsNSnmwekWd6wUzOv
	pAAgMmm62s2crt7Dvzg+lxnY8eAemBh752pyVvqj0EMq+rNtxGmS0H2oiaRnCUs2g145peqDi1Y
	2CduGe8yoiFeIpRGpIDmjEzTBYZ4I3lpj0SKjAfQNeLiIfgTqvcO7NbHSbZcmOhNLmV0Yk0wGkC
	BaQ2HV0PIlWhc23Nm5upayjuwQqRx0AQNtGVNLDngboqKst6zjA=
X-Received: by 2002:a17:903:2441:b0:2ed:1cb7:79a2 with SMTP id d9443c01a7336-2f49acc62a5mr16873675ad.25.1797088187606;
        Sat, 12 Dec 2026 07:09:47 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61598sm4694005ad.6.2026.12.12.07.09.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 07:09:47 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: linux-fsdevel@vger.kernel.org
Cc: Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>,
	Jens Axboe <axboe@kernel.dk>,
	Benjamin LaHaise <bcrl@kvack.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	Tyler Hicks <code@tyhicks.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-nfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-block@vger.kernel.org,
	io-uring@vger.kernel.org,
	linux-aio@kvack.org,
	linux-mm@kvack.org,
	nvdimm@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: [RFC PATCH] fs: report writeback errors to fsync after a synchronous write
Date: Sat, 12 Dec 2026 23:08:17 +0800
Message-ID: <20261212150819.32498-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 1C3434000E
X-Rspam-User:
X-Stat-Signature: eqy1qowec6gsxxqco38y76x1jq5dbrsz
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797088188-272859
X-HE-Meta: U2FsdGVkX1+cjiE3uGpRJNvQavUMTcbcP7b9m+DrQJWQWSEoRE1LGdU5Q5YXepnUWRx7axE3S/Xo0s3m6rP4NqvAM/hDwReEiI/IdQYr3FtSLu052crDdpHa2vFuxDglWjbNV66Cgh8iOab1NIQBhrF2QSU0pXuhamyC07TVSOTa7d99ZcdSOVBSwK7N7qYj7LclqzL/+komNFLjr+RzTSQcz550oNGvtcc3O5Rq9VACBrujykVlwvHlXS6/6uHeXE+uY0Xj1VyZLAAkPtoExezNFlU11pdcboJLS9EvOv2XwvnjmT5XCluhZmNMKz/krC/2iRsrditZiDxM+ccp0X0856si83BH3w1kdDeKYwgkAgtgDEDgujhSTT8/Sbw/ScRA8LEiBfKJhPGZ3RziLMLW32mF/iTvVH6faYOotl6vhSAoFfy9ltA4qCK5Q/BCvkg+7Oa8JQSu1ODgCsY/TL5byO9cTa+lpSXaeBabljeSb6rU1aEwgHkaqnfA1nsWvpLyg5Sg/YZLGfFYSf156iScwHXDR/YrrGUO+siofMgGtsVfIC6R74DhU5q0TiLVzQ90eJD23pmGQHnK4Kv6d4ZFG1uvfN7KQ5JOJaMuDrHjggdm7vfc2rRc+6304xP/F+l8LlpsrDehkb2UtmKBy7CRlUSBGHjepdpaGj059sQGyNcRPsuIOLeimsTVdx/7aSUyq76g2tEzCIBMf8C3SXg3nrGaDLizW88Q/iNToJMzze+QUX7lRYunyrg5aZB3tyJojqLOimOV7GZ+AqYE5bn///H3WA4A0bLyXOb7YOS3K0UrV6/ZLvDIu4GHxhVeyPmoGpvnZ7xtDbi9VzRl8X4pYJ6vW3Fe1CEeEPX1N8q9V53EidFrvU1atMeCRvcX5DyFdhn8xYRa6mNLjttuNguaGm8WNvhW6USiSAg72m9Uvl+JSyNz86laO2sxSdef3QsNhQchrVT7/AfXK/I
 HFiKnHkP
 DWnvMcKsout9p5S2XsKTSIt78kUpWNlq0L+OAhf/cz8lbG3x+KvQP5hBtPX5TuqagfR4w3bUMxMymecUr0qdeORoxDEgG5nmjOc/qh6qbUX79FIdikRlusBwOfn4f05nlNmkfnc41es9pXOJFyCRA4eJUcblpaLdrODG4qoUKTOqGUI8EVrufVjvgiEdYaEK3CZE+ndZUS1G7SbcxBaPEIjvpSlefETLLS0Ul8TB2VB2Siz5o2vmEuD4swDfXGbtr+8IHeSwKQjgZWPHrBHrXr+nyIWWQ/ROULcieCmSYOtY/4Smn8flQaE2Jf8abjlFMUqexXLCR5undVQcXqpn4liLGQYGd719O0rz8qvEtRD071oHc5IL4hw5gtTfhCMOeL0z/Fj5sLkeTFs9OLm8dmU/Kwpur52Cs5T//WN14r77k2C/v1PNIVB6OzQ5OjVbvqCgnXWZd4lwU/SAvwlLUqhgzd9z4D8QJqY3Lfffh59h17JAkMjHO0U3eo0jEFX7MOYtfpp0U00HcpeQief16KEwQCuu+xHuOwtDDi/MG4e2l84jgRGmUZYUAxse4X0+9qBTsXq2zq5ZYeNxM2rCGUGQGg4vNUgE/W8xzHbmXIMvdkgY9DsO8CGbXg8ZZU+BN7VCoie2rRTn3hMztp7u8tQTCWh9TwMk7+lSs6UOKD3cQ4CKvyvgx6WZNgVRKpVffFBEdkm3/kL6dup0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A synchronous write (O_SYNC, O_DSYNC, RWF_SYNC, RWF_DSYNC, or any write on
a sync mount or file) ends in the filesystem's ->fsync(), which advances
file->f_wb_err. A later fsync() on the same open file then returns 0, even
when the error belongs to an older write elsewhere in the file. The
application blames the synchronous write and is told by fsync() that all
data is safe, while the older data is lost.

write(2) promises that writeback errors "will be reported by a subsequent
fsync(2) (whether or not they were also reported by write())". Commit
e6005436f6cc ("NFS: Don't report ENOSPC write errors twice") states the
same rule for EIO.

Add a second errseq cursor, f_fsync_err: the value of f_wb_err that the
last file sync request reported. The next request returns the error if
f_wb_err has moved on since, whoever moved it. The requests are fsync,
fdatasync, msync, sync_file_range, and fsync through aio and io_uring.
vfs_fsync_range() returns the same as before to its in-kernel callers.

fsync() cannot tell whose data was lost, so it also fails once after a
synchronous write that failed and was then retried with success. Two
concurrent fsync() calls on one open file may both return the error.

An NFS client still does not repeat ENOSPC, EDQUOT and EFBIG in fsync()
after write() has reported them. As before, such an error can also hide an
EIO.

msync() on overlayfs and Coda syncs the underlying file directly, so their
->fsync() marks an error that it returns as reported on that file too.

Found with the help of our verification tool and the AI coding assistant
Claude. Claude was also used to write the patch, the tests and this text.

Link: https://lore.kernel.org/r/87fub75xxr.fsf@notabene.neil.brown.name
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
RFC because of the second cursor. In April 2017 [1] Jeff wrote "My feeling
here is that fsync should still report an error after a failed write, but
maybe that's wrong?". Neil found that a "well defined error-return point in
fsync feels like a nice design", but saw two ways to get it: write() fails
until fsync() is called ("probably bad"), or two counters in struct file ("I
don't like that much"), and went back to "Once is enough". In September, in
the thread in the Link, Jeff wrote that "write(2) should never advance your
errseq_t cursor, so only an fsync will 'clear' an earlier error", and Neil
wrote the text that is now in write(2). This patch is the two counters. If
once is enough after all, I can send a fix for write(2) instead.

No Fixes tag: before errseq_t, in v4.12, a synchronous write already cleared
AS_EIO for the next fsync(). The promise in write(2) came with v4.13.

A flag set by generic_write_sync() would be smaller, but an fsync() that runs
between the advance of f_wb_err and the setting of the flag would return 0.

struct file grows from 176 to 184 bytes in my x86_64 config, within the 192
bytes of its cache-aligned slab object.

Not fixed:
- fsync() on overlayfs: a synchronous write reports the error through the
  real file, and ovl_fsync() cannot tell an fsync() from an nfsd COMMIT.
  Only the first should repeat the error: when I let COMMIT repeat the error
  of a WRITE, the client dropped data that it now sends again. Should
  overlayfs record the error in its own file when the write fails?
- fsync() on eCryptfs: a synchronous write ends in ecryptfs_fsync() too.
- fsync() on Coda, if its cache is on a sync mount.
- In-kernel servers that sync a write and later flush the same file: ksmbd
  and the nvmet and target file backends.
- Errors that are not in wb_err, such as a failed flush of the disk cache, or
  a failed FSYNC reply from a FUSE server.

Tested on v7.4-rc5 in QEMU. On ext4, blkdebug fails every write to the first
block of a 32 KiB file. After a plain write to that block, sync(), and an
RWF_DSYNC write to another block that returns EIO, the next call returns:

                              before   after
  fsync                       0        EIO
  fdatasync                   0        EIO
  msync                       0        EIO
  sync_file_range             0        EIO
  aio fsync                   0        EIO
  io_uring fsync              0        EIO
  fsync through overlayfs     0        0

and the call after that returns 0. A raw block device gives the same for
fsync. One thread repeating a write to the bad block and fsync(), against
another repeating RWF_DSYNC writes on the same descriptor: fsync() returned
0 after hundreds of 3000 failed writes before, and after none with the patch.

Unchanged on ext4: a healthy file, fsync() with no synchronous write, a
second open file, a file opened after the error was reported, and repeated
RWF_DSYNC writes with no fsync().

On NFSv3, 11 sequences of plain, synchronous and direct writes to a server
with a bad block and a full disk, with default, write=eager, write=wait and
sync mounts, 13 runs on each kernel. fsync() now also returns the error after
write() returned EIO, unless ENOSPC hides it, and after a synchronous
O_DIRECT write, which returns success because nfs_file_direct_write() ignores
the error. No error that fsync() returned before is lost; with write=eager,
timing decides on both kernels whether write() or fsync() returns ENOSPC, and
whether ENOSPC hides an EIO. COMMIT after another client's failed stable
WRITE is unchanged, with ext4 and with overlayfs exported.

Also new:
- fsync() returns an error that was only reported to a loop device set up on
  the same open file.
- msync() on overlayfs returns EIO after a synchronous write that failed. An
  msync() after an fsync() that returned the error still returns 0.
- msync() over two files stops at the first one if it has such an error, as
  it does for any other error.

Not tested: other local filesystems, NFSv4 and DAX. Coda is only compiled.

The patch applies to v7.4-rc6.

[1] https://groups.google.com/g/linux.kernel/c/VN0zMe8swlw

Reproducer, on two existing 32 KiB files whose first block cannot be
written. Before the patch it prints:

  /tmp/bad-older-fsync: fsync: Input/output error
  /tmp/bad-older-write: RWF_DSYNC write at 16384: Input/output error; fsync: ok

  #define _GNU_SOURCE
  #include <errno.h>
  #include <fcntl.h>
  #include <stdio.h>
  #include <string.h>
  #include <sys/uio.h>
  #include <unistd.h>

  static void run(const char *path, int dsync_write)
  {
  	struct iovec iov = { "BBBBBBBB", 8 };
  	int fd = open(path, O_RDWR);

  	pwrite(fd, "AAAAAAAA", 8, 0);	/* the disk fails this block */
  	sync();
  	printf("%s:", path);
  	if (dsync_write)
  		printf(" RWF_DSYNC write at 16384: %s;",
  		       pwritev2(fd, &iov, 1, 16384, RWF_DSYNC) < 0 ?
  		       strerror(errno) : "ok");
  	printf(" fsync: %s\n", fsync(fd) < 0 ? strerror(errno) : "ok");
  	close(fd);
  }

  int main(void)
  {
  	run("/tmp/bad-older-fsync", 0);
  	run("/tmp/bad-older-write", 1);
  }

 Documentation/filesystems/vfs.rst |  6 +++++
 block/bdev.c                      |  1 +
 drivers/dax/device.c              |  1 +
 fs/aio.c                          |  3 ++-
 fs/coda/file.c                    |  3 +++
 fs/file_table.c                   |  2 ++
 fs/nfs/file.c                     | 12 ++++++++-
 fs/open.c                         |  1 +
 fs/overlayfs/file.c               |  6 ++++-
 fs/sync.c                         | 56 ++++++++++++++++++++++++++++++++++++---
 include/linux/fs.h                |  7 ++++-
 io_uring/sync.c                   |  2 +-
 mm/msync.c                        |  2 +-
 13 files changed, 93 insertions(+), 9 deletions(-)

diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
index 1824462..54f58a3 100644
--- a/Documentation/filesystems/vfs.rst
+++ b/Documentation/filesystems/vfs.rst
@@ -720,6 +720,12 @@ request, subsequent requests on the same file descriptor should return
 0, unless further writeback errors have occurred since the previous file
 synchronization.
 
+A synchronous write (O_SYNC, O_DSYNC, RWF_SYNC, RWF_DSYNC, or any write on a
+sync mount or file) may also report a writeback error, possibly one of an
+earlier write.  It is not a file sync request, so the next file sync request
+should report the error again.
+fsync on a stacked filesystem does not do so yet.
+
 Ideally, the kernel would report errors only on file descriptions on
 which writes were done that subsequently failed to be written back.  The
 generic pagecache infrastructure does not track the file descriptions
diff --git a/block/bdev.c b/block/bdev.c
index f20f91b..ab1fba7 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -1033,6 +1033,7 @@ int bdev_open(struct block_device *bdev, blk_mode_t mode, void *holder,
 		bdev_file->f_mode |= FMODE_WRITE_RESTRICTED;
 	bdev_file->f_mapping = bdev->bd_mapping;
 	bdev_file->f_wb_err = filemap_sample_wb_err(bdev_file->f_mapping);
+	bdev_file->f_fsync_err = bdev_file->f_wb_err;
 	bdev_file->private_data = holder;
 
 	return 0;
diff --git a/drivers/dax/device.c b/drivers/dax/device.c
index e52f488..978fad5 100644
--- a/drivers/dax/device.c
+++ b/drivers/dax/device.c
@@ -343,6 +343,7 @@ static int dax_open(struct inode *inode, struct file *filp)
 	filp->f_mapping = inode->i_mapping;
 	filp->f_wb_err = filemap_sample_wb_err(filp->f_mapping);
 	filp->f_sb_err = file_sample_sb_err(filp);
+	filp->f_fsync_err = filp->f_wb_err;
 	filp->private_data = dev_dax;
 	inode->i_flags = S_DAX;
 
diff --git a/fs/aio.c b/fs/aio.c
index 8cf0287..e73896f 100644
--- a/fs/aio.c
+++ b/fs/aio.c
@@ -1705,7 +1705,8 @@ static void aio_fsync_work(struct work_struct *work)
 	struct aio_kiocb *iocb = container_of(work, struct aio_kiocb, fsync.work);
 
 	scoped_with_creds(iocb->fsync.creds)
-		iocb->ki_res.res = vfs_fsync(iocb->fsync.file, iocb->fsync.datasync);
+		iocb->ki_res.res = vfs_fsync_request(iocb->fsync.file, 0,
+						     LLONG_MAX, iocb->fsync.datasync);
 
 	put_cred(iocb->fsync.creds);
 	iocb_put(iocb);
diff --git a/fs/coda/file.c b/fs/coda/file.c
index c9fba41..786a081 100644
--- a/fs/coda/file.c
+++ b/fs/coda/file.c
@@ -313,6 +313,9 @@ int coda_fsync(struct file *coda_file, loff_t start, loff_t end, int datasync)
 	host_file = cfi->cfi_container;
 
 	err = vfs_fsync(host_file, datasync);
+	/* msync() syncs host_file directly and must not repeat the error. */
+	if (err)
+		file_check_and_advance_fsync_err(host_file);
 	if (!err && !datasync)
 		err = venus_fsync(coda_inode->i_sb, coda_i2f(coda_inode));
 	inode_unlock(coda_inode);
diff --git a/fs/file_table.c b/fs/file_table.c
index 666104f..1e1841d 100644
--- a/fs/file_table.c
+++ b/fs/file_table.c
@@ -220,6 +220,7 @@ static int init_file(struct file *f, int flags, const struct cred *cred)
 	f->f_pos	= 0;
 	f->f_wb_err	= 0;
 	f->f_sb_err	= 0;
+	f->f_fsync_err	= 0;
 
 	/*
 	 * We're SLAB_TYPESAFE_BY_RCU so initialize f_ref last. While
@@ -366,6 +367,7 @@ static void file_init_path(struct file *file, const struct path *path,
 	file->f_mapping = path->dentry->d_inode->i_mapping;
 	file->f_wb_err = filemap_sample_wb_err(file->f_mapping);
 	file->f_sb_err = file_sample_sb_err(file);
+	file->f_fsync_err = file->f_wb_err;
 	if (fop->llseek)
 		file->f_mode |= FMODE_LSEEK;
 	if ((file->f_mode & FMODE_READ) &&
diff --git a/fs/nfs/file.c b/fs/nfs/file.c
index 38f830a..3004c12 100644
--- a/fs/nfs/file.c
+++ b/fs/nfs/file.c
@@ -734,6 +734,13 @@ static const struct vm_operations_struct nfs_file_vm_ops = {
 	.page_mkwrite = nfs_vm_page_mkwrite,
 };
 
+/* fsync() does not repeat these errors after write() has reported them. */
+static void nfs_write_reported(struct file *file, int error)
+{
+	if (error == -EDQUOT || error == -EFBIG || error == -ENOSPC)
+		file_check_and_advance_fsync_err(file);
+}
+
 ssize_t nfs_file_write(struct kiocb *iocb, struct iov_iter *from)
 {
 	struct file *file = iocb->ki_filp;
@@ -801,8 +808,10 @@ ssize_t nfs_file_write(struct kiocb *iocb, struct iov_iter *from)
 					iocb->ki_pos - 1);
 	}
 	result = generic_write_sync(iocb, written);
-	if (result < 0)
+	if (result < 0) {
+		nfs_write_reported(file, result);
 		return result;
+	}
 
 out:
 	/* Return error values */
@@ -815,6 +824,7 @@ out:
 	case -ENOSPC:
 		nfs_wb_all(inode);
 		error = file_check_and_advance_wb_err(file);
+		nfs_write_reported(file, error);
 		if (error < 0)
 			result = error;
 	}
diff --git a/fs/open.c b/fs/open.c
index bb484b0..c39aab6 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -947,6 +947,7 @@ static int do_dentry_open(struct file *f,
 	f->f_mapping = inode->i_mapping;
 	f->f_wb_err = filemap_sample_wb_err(f->f_mapping);
 	f->f_sb_err = file_sample_sb_err(f);
+	f->f_fsync_err = f->f_wb_err;
 
 	if (unlikely(f->f_flags & O_PATH)) {
 		f->f_mode = FMODE_PATH | FMODE_OPENED;
diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
index 7433220..4eb5f06 100644
--- a/fs/overlayfs/file.c
+++ b/fs/overlayfs/file.c
@@ -462,7 +462,11 @@ static int ovl_fsync(struct file *file, loff_t start, loff_t end, int datasync)
 		return PTR_ERR(upperfile);
 
 	with_ovl_creds(file_inode(file)->i_sb)
-		return vfs_fsync_range(upperfile, start, end, datasync);
+		ret = vfs_fsync_range(upperfile, start, end, datasync);
+	/* msync() syncs upperfile directly and must not repeat the error. */
+	if (ret)
+		file_check_and_advance_fsync_err(upperfile);
+	return ret;
 }
 
 static int ovl_mmap(struct file *file, struct vm_area_struct *vma)
diff --git a/fs/sync.c b/fs/sync.c
index 4a84dd8..8931ac0 100644
--- a/fs/sync.c
+++ b/fs/sync.c
@@ -201,6 +201,49 @@ int vfs_fsync(struct file *file, int datasync)
 }
 EXPORT_SYMBOL(vfs_fsync);
 
+/**
+ * file_check_and_advance_fsync_err - get the error fsync still has to report
+ * @file:		file to check
+ *
+ * A synchronous write reports writeback errors through @file too, and the
+ * error may belong to an older write.  Find the error that was last reported
+ * through @file, and mark it as reported by a file sync request.
+ *
+ * Return: that error, or 0 if a file sync request has reported it before.
+ */
+int file_check_and_advance_fsync_err(struct file *file)
+{
+	int err;
+
+	if (READ_ONCE(file->f_fsync_err) == READ_ONCE(file->f_wb_err))
+		return 0;
+
+	spin_lock(&file->f_lock);
+	err = errseq_check(&file->f_wb_err, file->f_fsync_err);
+	file->f_fsync_err = file->f_wb_err;
+	spin_unlock(&file->f_lock);
+	return err;
+}
+EXPORT_SYMBOL(file_check_and_advance_fsync_err);
+
+/**
+ * vfs_fsync_request - vfs_fsync_range() for a file sync request of user space
+ * @file:		file to sync
+ * @start:		offset in bytes of the beginning of data range to sync
+ * @end:		offset in bytes of the end of data range (inclusive)
+ * @datasync:		perform only datasync
+ *
+ * Return: a writeback error that no file sync request has reported yet, or the
+ * result of vfs_fsync_range().
+ */
+int vfs_fsync_request(struct file *file, loff_t start, loff_t end, int datasync)
+{
+	int ret = vfs_fsync_range(file, start, end, datasync);
+	int err = file_check_and_advance_fsync_err(file);
+
+	return err ? err : ret;
+}
+
 static int do_fsync(unsigned int fd, int datasync)
 {
 	CLASS(fd, f)(fd);
@@ -208,7 +251,7 @@ static int do_fsync(unsigned int fd, int datasync)
 	if (fd_empty(f))
 		return -EBADF;
 
-	return vfs_fsync(fd_file(f), datasync);
+	return vfs_fsync_request(fd_file(f), 0, LLONG_MAX, datasync);
 }
 
 SYSCALL_DEFINE1(fsync, unsigned int, fd)
@@ -274,7 +317,7 @@ int sync_file_range(struct file *file, loff_t offset, loff_t nbytes,
 	if (flags & SYNC_FILE_RANGE_WAIT_BEFORE) {
 		ret = file_fdatawait_range(file, offset, endbyte);
 		if (ret < 0)
-			goto out;
+			goto report;
 	}
 
 	if (flags & SYNC_FILE_RANGE_WRITE) {
@@ -285,12 +328,19 @@ int sync_file_range(struct file *file, loff_t offset, loff_t nbytes,
 		else
 			ret = filemap_flush_range(mapping, offset, endbyte);
 		if (ret < 0)
-			goto out;
+			goto report;
 	}
 
 	if (flags & SYNC_FILE_RANGE_WAIT_AFTER)
 		ret = file_fdatawait_range(file, offset, endbyte);
 
+report:
+	if (flags & (SYNC_FILE_RANGE_WAIT_BEFORE | SYNC_FILE_RANGE_WAIT_AFTER)) {
+		int err = file_check_and_advance_fsync_err(file);
+
+		if (err)
+			ret = err;
+	}
 out:
 	return ret;
 }
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 5b3a100..1b3d79d 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1246,8 +1246,9 @@ static inline int ra_has_index(struct file_ra_state *ra, pgoff_t index)
  * @f_pipe: specific to pipes
  * @f_pos: file position
  * @f_security: LSM security context of this file
- * @f_wb_err: writeback error
+ * @f_wb_err: writeback error last reported through this file
  * @f_sb_err: per sb writeback errors
+ * @f_fsync_err: value of @f_wb_err last reported by a file sync request
  * @f_ep: link of all epoll hooks for this file
  * @f_task_work: task work entry point
  * @f_llist: work queue entrypoint
@@ -1284,6 +1285,7 @@ struct file {
 	/* --- cacheline 2 boundary (128 bytes) --- */
 	errseq_t			f_wb_err;
 	errseq_t			f_sb_err;
+	errseq_t			f_fsync_err;
 #ifdef CONFIG_EPOLL
 	struct hlist_head		*f_ep;
 #endif
@@ -2677,6 +2679,9 @@ static inline int file_write_and_wait(struct file *file)
 extern int vfs_fsync_range(struct file *file, loff_t start, loff_t end,
 			   int datasync);
 extern int vfs_fsync(struct file *file, int datasync);
+int file_check_and_advance_fsync_err(struct file *file);
+int vfs_fsync_request(struct file *file, loff_t start, loff_t end,
+		      int datasync);
 
 extern int sync_file_range(struct file *file, loff_t offset, loff_t nbytes,
 				unsigned int flags);
diff --git a/io_uring/sync.c b/io_uring/sync.c
index ab7fa1c..dd8034e 100644
--- a/io_uring/sync.c
+++ b/io_uring/sync.c
@@ -78,7 +78,7 @@ int io_fsync(struct io_kiocb *req, unsigned int issue_flags)
 	/* fsync always requires a blocking context */
 	WARN_ON_ONCE(issue_flags & IO_URING_F_NONBLOCK);
 
-	ret = vfs_fsync_range(req->file, sync->off, end > 0 ? end : LLONG_MAX,
+	ret = vfs_fsync_request(req->file, sync->off, end > 0 ? end : LLONG_MAX,
 				sync->flags & IORING_FSYNC_DATASYNC);
 	io_req_set_res(req, ret, 0);
 	return IOU_COMPLETE;
diff --git a/mm/msync.c b/mm/msync.c
index 90b491a..775b18a 100644
--- a/mm/msync.c
+++ b/mm/msync.c
@@ -93,7 +93,7 @@ SYSCALL_DEFINE3(msync, unsigned long, start, size_t, len, int, flags)
 				(vma->vm_flags & VM_SHARED)) {
 			get_file(file);
 			mmap_read_unlock(mm);
-			error = vfs_fsync_range(file, fstart, fend, 1);
+			error = vfs_fsync_request(file, fstart, fend, 1);
 			fput(file);
 			if (error || start >= end)
 				goto out;

