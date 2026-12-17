Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C5EF606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cWwjK0cI
Received: by kanga.kvack.org (Postfix)
	id 363DD6B05C5; Thu, 17 Dec 2026 08:57:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33AAD6B05C8; Thu, 17 Dec 2026 08:57:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1DB296B05C9; Thu, 17 Dec 2026 08:57:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CD5D96B05C5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:57:13 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4CDB04027A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:57:13 +0000 (UTC)
X-FDA: 85553626746.01.B9CCB17
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf18.hostedemail.com (Postfix) with ESMTP id 596E41C001B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:57:11 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=cWwjK0cI;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf18.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797515831;
	b=bfwrrAJAoBSt11C/XEuGwVIKER98irP1o9tGZXyaxfZmIzrL0ojeGargT/PiTRQY0HYHO7
	f/D7SzCfHaTtJG252W1+332a4iuDfGfY/R/YBO/PpLIxFokFQ+yTlvlSz69MUIHBz3A/bp
	oc+kvy/HTyWceGHoCEyIqLioy+qvFKA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797515831;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cWwUnYABcCFGfLCcQyVehS5A4atbZe3spuS36DhgYxM=;
	b=Uadaxw9iChpmwZBUhE4w78MvHYTwRbRD5+FBfm6p0+Ovh+DVDL51whXbwD2/vtbdZw3Ug+
	M9Qq+Gw2EFm8+jYuH9iVW7Sm6vejA6FKMxLeLki8y5SugdfHMmLCkCYoyQXQsDt2WI45rL
	O3j54OWSipCjZ41MxPCyDVK62m6GG7s=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=cWwjK0cI;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf18.hostedemail.com: domain of yeoreum.yun@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=yeoreum.yun@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C80551AC1;
	Thu, 17 Dec 2026 05:57:07 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5118E3F632;
	Thu, 17 Dec 2026 05:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797515830; bh=OEyBWq5lbf0pQp50iwuX+Txyx9jZUkGYkaJXjnKlFGM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=cWwjK0cIS90pebeayGA1CGtLmxhzCtLWjGWaklCJhCVtCJj3NEdeJcF5LQ1Q5nT5r
	 sHS/PnPd73611CbT8ljtjZQ0V5FPNep6Cp6E1la/B5bfMAokCgs92pjCyWOqFWj+bC
	 /gmlDWcyJ9Eb5fGofQSCyT1H8mSXsuWJiOWzzvYc=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Thu, 17 Dec 2026 13:56:46 +0000
Subject: [PATCH v3 5/5] selftests/mm: add a test for populating a page that
 cannot be read
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-infinite_mm_populate-v3-5-240e400d76e4@arm.com>
References: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
In-Reply-To: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Harrison Crosse <harrison@crosse.dev>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=14943; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=Xkyx4/4r+8Ab9TDZ+yq1y61gxhnoZBmZ9s0iAR6r61I=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrI+om3WfIBKaDFxuDDN/0iNjVqmQBKA+LjkQai
 IzYwmNLS8WJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCayPqJgAKCRBt1cPRWsUx
 M+jLDADD5VP7/EAmUvXGt2W5X7GnOD+D6OiZ+VrLIWZkmtdKQrYyUoCzKoQjRMj4fhq0TbSqJ0i
 m6UytNKlLZApVsK8DkB9Colr7m9US0umFk2VjZtOX7hbK6cg5atOnRomME6IMl4sQCilBtrCD+F
 MAcTS4kMogLAGKqPV0zkOzVHhGZrE3QKI5LiPStBV2keA7joRyKdlAZog2NuRR4tv9nL6Ai3BtI
 JPLVE5I4O4955xb+Hfn2u+5JvL0D11+rH18WkzenZmeIXl04UUGpwHzwcI7KTqiVlVVSQOURHOX
 9TaGWGlGeBp+k3ZlLsMXWF39VuBJK762MCD4mSkr+/ngCSHXy4yUfLvECxR0kpc7F/EQsXzx+vo
 3AfrKLis2+hVTRlE28r+JEigT0TVB0TOXY5A+YyzAq9k9Rec4pdHjwRJDw4gj6KgMxPavV0rBSE
 MePQkcgGMrzn0M3apJSlMPnHKjUFXDhgE6w93FHkWkog/g4ci0D4OpLgm10QI2w7Uu51A=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: y4wdr5p5n9hkh1fzqxca5dzxa8ug5mhj
X-Rspamd-Queue-Id: 596E41C001B
X-HE-Tag: 1797515831-38847
X-HE-Meta: U2FsdGVkX1+yx91GN8eZ0p/Gr3l79ehbGB2Su0SF6OSPhZ1Qwl6f+07cfG+9iXCdmaRhGtDkfaxh2lFyusS8LAMZYFKhaMAhgb2U7KMPH6rr4wAWPfwWHnP93R5EZrBhciHiHLg2suSGZDav1Fy7vmLI5G3+FvKLNPVyVYprg0Nq/GrTLsB6Tea+501pKIvJBWHdpZu/8xr8GhpR/Jd/2fh6a2/k9Ja4CNGs3AZg/5Sd4xm2g+kNm3kiWvpZXTNjvkmka/uoVy3G0AhPetYqDM0jONxcnKwWVoqkImXnviLtQWNF8br/GLnHXpHKUFW5iQMRYVqtCq5YsHbRm0QZWSai3G9NL+6kN+eOSWiOQ7uF5WcaHakScZcxCkbl4ZJ9QMvzSjdj9Kk8GVsAmd3jsqrzJViYYyu2P7gBhb6LgAVGBwYIpy187ZRfal0rvXnJv/gnOF0cKcOXyiMBhOe2xbzsVSN/WCrrbSyL9R68XqPGJe63YwQH+NJciJAIJTWdupg3x3rv0wBJnYk4DQMS56fC5lGBgqeAY6uwfco+m7lQ/URXltI2U1dEGsznZNnKhIcqFObcKg3lxPgEN6HtGzmyNPLUUfri7xR1b2XYPWK8HTyAQbXvW6H9dqBPNFHb+OQ4+Xh4h3srHSpqBk6tuVOS7MdAjO0JuqrL24jHNAQXWXsAsBfzz+tsPNjjrpBZmNmzFY52xSnN/dR94D9+gbi2MNwv5DTQOVjipC3UhRNwGVdgWjbVOKyMKghTivg9GazQ0rAn9puIojiCBI71VDb7lvrPhSnxbQg1jbVVCsE8SdlMsrcZM0dAMPLrB+TKoOkq4PiCrXGRaABpOZwdN/HdcmLOBldZaluVfVV4eS11141QwaulEthPrBqGlbKz/LxEnWTl0MvFuA9FhlVH8gqL33BjM9FfHAzcicRl5nxx0G+U28KoArPXmIoXIMZ70MxhSN9iM+inATZkSMS
 v4PrXENR
 tQWKCUFGx48iABdFVBRPdC0d3iqDGUNY4W8yCtJd34qf2v3tXWEX9QfD5z8Ur5gr0AqcIweVy/9esenLkV3owGUPl2Xtw9WWxltLq5PdpWG2MXtAQBemRXhhVcd7X11Kev/YMYj5ghVPbe5VYuroiBRlb941o3pW5p7GXc5I6NxbAo3/cVL7mg0WyfgBSdBiOFVHBmWqtcr3CWLNOOrQrLxteYv6ulWPB6kM+SWuvMcKEDfwMncbmeFVeWJYk6guJkWvAuHOGN6xw6kI4V04LbGBciGS1l2r/35c+ZMFHEMmkM2XgwQ1wzcfb/0x7DpCmEec5xegcJJoUY7DXfo/1+9iXAGsG8UonzEcYn1id15jq8RZocPY59wFVVS+TBIdBATZHBRxUti/2EDfdkbFAWEmpbJYM7AsNeuAoJgouAe5HDUThnCCdcqOxZgVUVQ0C9BvufoB1b/lycmUVuH+nQ/vFEPb24OmlaU06zf2RGf40gyjjtzNkwSFpVRK4BmptfUmy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Harrison Crosse <harrison@crosse.dev>

Add populate_eio, which serves a FUSE file system from the test itself
on /dev/fuse, without libfuse. Its one file has a page whose reads
always fail with -EIO. FUSE handles faults on mapped files with
filemap_fault(), so a fault on that page releases the mmap_lock for the
read and, on a first attempt, returns VM_FAULT_RETRY whatever the
result.

The test checks that MADV_POPULATE_READ fails with EFAULT, that
mmap(MAP_POPULATE) returns the mapping and that mlock() fails with
ENOMEM. Each call runs in a child with a timeout, so a kernel that
retries the read endlessly fails the test instead of hanging it.
Without "mm: gup: handle fault retries in __mm_populate",
the mmap(MAP_POPULATE) and mlock() checks fail this way.

The mlock() check is skipped if the test cannot lock an anonymous
mapping of the same size, and the whole test is skipped if /dev/fuse
cannot be opened or the file system cannot be created, for example
without CAP_SYS_ADMIN. The file system is created with fsmount() and
never attached to a mount point, so it goes away with the test's
processes. If a child does not exit after SIGKILL because the server
read its request and stopped, the test kills the server, which aborts
the connection. CONFIG_FUSE_FS is added to the mm selftest config.

This test and its changelog were prepared with the help of an AI coding
assistant (Claude).

Signed-off-by: Harrison Crosse <harrison@crosse.dev>
---
 tools/testing/selftests/mm/Makefile       |   1 +
 tools/testing/selftests/mm/config         |   1 +
 tools/testing/selftests/mm/populate_eio.c | 412 ++++++++++++++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh |   1 +
 4 files changed, 415 insertions(+)

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 0ea72e9979347..2efb61d51b3e6 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -71,6 +71,7 @@ TEST_GEN_FILES += khugepaged
 TEST_GEN_FILES += madv_populate
 TEST_GEN_FILES += map_fixed_noreplace
 TEST_GEN_FILES += map_populate
+TEST_GEN_FILES += populate_eio
 ifneq (,$(filter $(ARCH),arm64 riscv riscv64 x86 x86_64 loongarch32 loongarch64))
 TEST_GEN_FILES += memfd_secret
 endif
diff --git a/tools/testing/selftests/mm/config b/tools/testing/selftests/mm/config
index ff85b358d04cc..a5adbf247dc09 100644
--- a/tools/testing/selftests/mm/config
+++ b/tools/testing/selftests/mm/config
@@ -15,3 +15,4 @@ CONFIG_UPROBES=y
 CONFIG_MEMORY_FAILURE=y
 CONFIG_HWPOISON_INJECT=m
 CONFIG_PROC_MEM_ALWAYS_FORCE=y
+CONFIG_FUSE_FS=y
diff --git a/tools/testing/selftests/mm/populate_eio.c b/tools/testing/selftests/mm/populate_eio.c
new file mode 100644
index 0000000000000..8afa77002e255
--- /dev/null
+++ b/tools/testing/selftests/mm/populate_eio.c
@@ -0,0 +1,412 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Populate a file mapping with a page whose reads always fail.
+ *
+ * A minimal FUSE server on /dev/fuse serves one file and fails every
+ * read of one of its pages with -EIO. MADV_POPULATE_READ must fail with
+ * EFAULT, mmap(MAP_POPULATE) must return the mapping and mlock() must
+ * fail with ENOMEM, rather than retry the read until the task is killed.
+ *
+ * The file system is created with fsopen() and fsmount() and never
+ * attached to a mount point, so it goes away with the test's processes.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/fuse.h>
+#include <linux/mman.h>
+#include <linux/mount.h>
+#include <signal.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/prctl.h>
+#include <sys/resource.h>
+#include <sys/stat.h>
+#include <sys/syscall.h>
+#include <sys/uio.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include "kselftest.h"
+
+#define NR_PAGES	8
+#define BAD_PAGE	3
+#define FILE_INO	2
+#define TIMEOUT_S	5
+#define GRACE_S		2
+
+/*
+ * Kernels before FUSE 7.47 accept only this size of open reply; 7.47
+ * appended backing_id_64 and accepts the shorter reply as well.
+ */
+#define OPEN_OUT_SIZE	16
+
+/* child exit status: 0 if the call succeeded, its errno, or this */
+#define EXIT_SETUP	200
+
+/* run_call() results other than an exit status */
+#define RUN_TIMEOUT	-1
+#define RUN_SIGNALED	-2
+
+enum call { CALL_MADV_POPULATE_READ, CALL_MAP_POPULATE, CALL_MLOCK };
+
+static size_t page_size;
+static pid_t parent, server;
+
+static int sys_fsopen(const char *fsname, unsigned int flags)
+{
+	return syscall(__NR_fsopen, fsname, flags);
+}
+
+static int sys_fsconfig(int fd, unsigned int cmd, const char *key,
+			const char *value)
+{
+	return syscall(__NR_fsconfig, fd, cmd, key, value, 0);
+}
+
+static int sys_fsmount(int fd, unsigned int flags, unsigned int attr_flags)
+{
+	return syscall(__NR_fsmount, fd, flags, attr_flags);
+}
+
+/* Recheck getppid() in case parent exited before PR_SET_PDEATHSIG. */
+static void die_with_parent(void)
+{
+	if (prctl(PR_SET_PDEATHSIG, SIGKILL) || getppid() != parent)
+		_exit(EXIT_SETUP);
+}
+
+static void fuse_reply(int fd, uint64_t unique, int error,
+		       const void *arg, size_t len)
+{
+	struct fuse_out_header out = {
+		.len = sizeof(out) + len,
+		.error = error,
+		.unique = unique,
+	};
+	struct iovec iov[] = {
+		{ .iov_base = &out, .iov_len = sizeof(out) },
+		{ .iov_base = (void *)arg, .iov_len = len },
+	};
+
+	/* ENOENT: the request was interrupted or aborted */
+	if (writev(fd, iov, len ? 2 : 1) < 0 && errno != ENOENT)
+		ksft_print_msg("FUSE reply of %zu bytes rejected: %s\n",
+			       len, strerror(errno));
+}
+
+static void fill_attr(struct fuse_attr *attr, uint64_t ino)
+{
+	memset(attr, 0, sizeof(*attr));
+	attr->ino = ino;
+	attr->blksize = page_size;
+	if (ino == FUSE_ROOT_ID) {
+		attr->mode = S_IFDIR | 0755;
+		attr->nlink = 2;
+	} else {
+		attr->mode = S_IFREG | 0444;
+		attr->nlink = 1;
+		attr->size = NR_PAGES * page_size;
+		attr->blocks = attr->size / 512;
+	}
+}
+
+static void fuse_read(int fd, uint64_t unique, const struct fuse_read_in *read_in,
+		      const char *data)
+{
+	uint64_t size = NR_PAGES * page_size;
+	uint64_t bad = BAD_PAGE * page_size;
+	uint64_t start = read_in->offset;
+	uint64_t end = start + read_in->size;
+
+	if (start < bad + page_size && end > bad) {
+		fuse_reply(fd, unique, -EIO, NULL, 0);
+		return;
+	}
+	if (end > size)
+		end = size;
+	fuse_reply(fd, unique, 0, data, start < end ? end - start : 0);
+}
+
+static __noreturn void fuse_serve(int fd)
+{
+	size_t bufsize = FUSE_MIN_READ_BUFFER + page_size;
+	struct fuse_in_header *in;
+	char *data;
+	void *arg;
+
+	die_with_parent();
+	in = malloc(bufsize);
+	data = calloc(NR_PAGES, page_size);
+	if (!in || !data)
+		_exit(1);
+	arg = in + 1;
+
+	for (;;) {
+		ssize_t n = read(fd, in, bufsize);
+
+		if (n < 0 && (errno == EINTR || errno == ENOENT))
+			continue;
+		/* read() fails with ENODEV once the connection is gone */
+		if (n < (ssize_t)sizeof(*in))
+			_exit(0);
+
+		switch (in->opcode) {
+		case FUSE_INIT: {
+			const struct fuse_init_in *init_in = arg;
+			struct fuse_init_out init_out = {
+				.major = FUSE_KERNEL_VERSION,
+				.minor = FUSE_KERNEL_MINOR_VERSION,
+				.max_readahead = init_in->max_readahead,
+				.max_write = page_size,
+				.time_gran = 1,
+			};
+
+			if (init_in->minor < init_out.minor)
+				init_out.minor = init_in->minor;
+			fuse_reply(fd, in->unique, 0, &init_out, sizeof(init_out));
+			break;
+		}
+		case FUSE_LOOKUP: {
+			struct fuse_entry_out entry = {
+				.nodeid = FILE_INO,
+				.generation = 1,
+				.entry_valid = 3600,
+				.attr_valid = 3600,
+			};
+
+			if (in->nodeid != FUSE_ROOT_ID || strcmp(arg, "file")) {
+				fuse_reply(fd, in->unique, -ENOENT, NULL, 0);
+				break;
+			}
+			fill_attr(&entry.attr, FILE_INO);
+			fuse_reply(fd, in->unique, 0, &entry, sizeof(entry));
+			break;
+		}
+		case FUSE_GETATTR: {
+			struct fuse_attr_out attr_out = { .attr_valid = 3600 };
+
+			fill_attr(&attr_out.attr, in->nodeid);
+			fuse_reply(fd, in->unique, 0, &attr_out, sizeof(attr_out));
+			break;
+		}
+		case FUSE_OPEN: {
+			struct fuse_open_out open_out = { .fh = 1 };
+
+			fuse_reply(fd, in->unique, 0, &open_out, OPEN_OUT_SIZE);
+			break;
+		}
+		case FUSE_READ:
+			fuse_read(fd, in->unique, arg, data);
+			break;
+		case FUSE_FORGET:
+		case FUSE_BATCH_FORGET:
+			break;
+		default:
+			fuse_reply(fd, in->unique, -ENOSYS, NULL, 0);
+		}
+	}
+}
+
+/*
+ * do_mlock() can fail with ENOMEM from RLIMIT_MEMLOCK before reaching
+ * __mm_populate(), which would falsely pass CALL_MLOCK without CAP_IPC_LOCK.
+ */
+static bool can_mlock(size_t size)
+{
+	struct rlimit rlim;
+	bool locked;
+	void *p;
+
+	if (!getrlimit(RLIMIT_MEMLOCK, &rlim) && rlim.rlim_cur < size) {
+		rlim.rlim_cur = rlim.rlim_max;
+		setrlimit(RLIMIT_MEMLOCK, &rlim);
+	}
+	p = mmap(NULL, size, PROT_READ | PROT_WRITE,
+		 MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (p == MAP_FAILED)
+		return false;
+	locked = !mlock(p, size);
+	munmap(p, size);
+	return locked;
+}
+
+static __noreturn void do_call(enum call call, int mnt_fd)
+{
+	size_t size = NR_PAGES * page_size;
+	int flags = MAP_SHARED;
+	char *p;
+	int fd;
+
+	die_with_parent();
+	fd = openat(mnt_fd, "file", O_RDONLY);
+	if (fd < 0)
+		_exit(EXIT_SETUP);
+	if (call == CALL_MAP_POPULATE)
+		flags |= MAP_POPULATE;
+	p = mmap(NULL, size, PROT_READ, flags, fd, 0);
+	if (p == MAP_FAILED)
+		_exit(call == CALL_MAP_POPULATE ? errno : EXIT_SETUP);
+	if (call == CALL_MADV_POPULATE_READ && madvise(p, size, MADV_POPULATE_READ))
+		_exit(errno);
+	if (call == CALL_MLOCK && mlock(p, size))
+		_exit(errno);
+	_exit(0);
+}
+
+static bool reap(pid_t pid, int *status, int timeout_ms)
+{
+	int i;
+
+	for (i = 0; i < timeout_ms / 10; i++) {
+		pid_t ret = waitpid(pid, status, WNOHANG);
+
+		if (ret == pid)
+			return true;
+		if (ret < 0 && errno != EINTR)
+			ksft_exit_fail_perror("waitpid");
+		usleep(10000);
+	}
+	return false;
+}
+
+/*
+ * A caller whose request the server read but did not answer waits for
+ * the answer even after SIGKILL. Killing the server closes the last
+ * /dev/fuse file descriptor, which aborts the connection and ends such
+ * requests.
+ */
+static void stop_server(void)
+{
+	if (!server)
+		return;
+	kill(server, SIGKILL);
+	while (waitpid(server, NULL, 0) < 0 && errno == EINTR)
+		;
+	server = 0;
+}
+
+static int run_call(enum call call, int mnt_fd, int *sig)
+{
+	int status;
+	pid_t pid;
+
+	pid = fork();
+	if (pid < 0)
+		ksft_exit_fail_perror("fork");
+	if (!pid)
+		do_call(call, mnt_fd);
+
+	if (!reap(pid, &status, TIMEOUT_S * 1000)) {
+		kill(pid, SIGKILL);
+		if (!reap(pid, &status, GRACE_S * 1000)) {
+			ksft_print_msg("child alive %d s after SIGKILL, killing the server\n",
+				       GRACE_S);
+			stop_server();
+			while (waitpid(pid, &status, 0) < 0 && errno == EINTR)
+				;
+		}
+		return RUN_TIMEOUT;
+	}
+	if (WIFSIGNALED(status)) {
+		*sig = WTERMSIG(status);
+		return RUN_SIGNALED;
+	}
+	return WEXITSTATUS(status);
+}
+
+static void check(const char *name, enum call call, int mnt_fd, int expected)
+{
+	int sig = 0, ret;
+
+	if (!server) {
+		ksft_test_result_fail("%s: not run, the FUSE server was killed\n", name);
+		return;
+	}
+	ret = run_call(call, mnt_fd, &sig);
+	if (ret == RUN_TIMEOUT) {
+		ksft_print_msg("%s: no return within %d s\n", name, TIMEOUT_S);
+	} else if (ret == RUN_SIGNALED) {
+		ksft_print_msg("%s: killed by %s\n", name, strsignal(sig));
+	} else if (ret == EXIT_SETUP) {
+		ksft_test_result_error("%s: child setup failed\n", name);
+		return;
+	} else if (ret >= 0 && ret != expected) {
+		ksft_print_msg("%s: %s\n", name, ret ? strerror(ret) : "the call succeeded");
+	}
+	ksft_test_result(ret == expected, "%s\n", name);
+}
+
+static bool unavailable(int err)
+{
+	return err == ENOENT || err == ENODEV || err == ENXIO ||
+	       err == EPERM || err == EACCES || err == ENOSYS;
+}
+
+int main(void)
+{
+	char fd_str[16], uid_str[16], gid_str[16];
+	int fd, fs_fd, mnt_fd;
+
+	ksft_print_header();
+	page_size = getpagesize();
+	parent = getpid();
+
+	fd = open("/dev/fuse", O_RDWR | O_CLOEXEC);
+	if (fd < 0 && unavailable(errno))
+		ksft_exit_skip("cannot open /dev/fuse: %s\n", strerror(errno));
+	if (fd < 0)
+		ksft_exit_fail_perror("open /dev/fuse");
+	fs_fd = sys_fsopen("fuse", FSOPEN_CLOEXEC);
+	if (fs_fd < 0 && unavailable(errno))
+		ksft_exit_skip("cannot create a FUSE file system: %s\n", strerror(errno));
+	if (fs_fd < 0)
+		ksft_exit_fail_perror("fsopen");
+
+	snprintf(fd_str, sizeof(fd_str), "%d", fd);
+	snprintf(uid_str, sizeof(uid_str), "%u", getuid());
+	snprintf(gid_str, sizeof(gid_str), "%u", getgid());
+	if (sys_fsconfig(fs_fd, FSCONFIG_SET_STRING, "fd", fd_str) ||
+	    sys_fsconfig(fs_fd, FSCONFIG_SET_STRING, "rootmode", "40000") ||
+	    sys_fsconfig(fs_fd, FSCONFIG_SET_STRING, "user_id", uid_str) ||
+	    sys_fsconfig(fs_fd, FSCONFIG_SET_STRING, "group_id", gid_str))
+		ksft_exit_fail_perror("fsconfig");
+	if (sys_fsconfig(fs_fd, FSCONFIG_CMD_CREATE, NULL, NULL)) {
+		if (unavailable(errno))
+			ksft_exit_skip("cannot mount FUSE: %s\n", strerror(errno));
+		ksft_exit_fail_perror("fsconfig create");
+	}
+	mnt_fd = sys_fsmount(fs_fd, FSMOUNT_CLOEXEC,
+			     MOUNT_ATTR_NOSUID | MOUNT_ATTR_NODEV);
+	if (mnt_fd < 0 && unavailable(errno))
+		ksft_exit_skip("cannot mount FUSE: %s\n", strerror(errno));
+	if (mnt_fd < 0)
+		ksft_exit_fail_perror("fsmount");
+	close(fs_fd);
+
+	server = fork();
+	if (server < 0)
+		ksft_exit_fail_perror("fork");
+	if (!server) {
+		close(mnt_fd);
+		fuse_serve(fd);
+	}
+	close(fd);
+
+	ksft_set_plan(3);
+	check("MADV_POPULATE_READ fails with EFAULT", CALL_MADV_POPULATE_READ,
+	      mnt_fd, EFAULT);
+	check("mmap(MAP_POPULATE) returns the mapping", CALL_MAP_POPULATE,
+	      mnt_fd, 0);
+	if (can_mlock(NR_PAGES * page_size))
+		check("mlock() fails with ENOMEM", CALL_MLOCK, mnt_fd, ENOMEM);
+	else
+		ksft_test_result_skip("mlock() fails with ENOMEM: cannot mlock() %zu bytes\n",
+				      NR_PAGES * page_size);
+
+	close(mnt_fd);
+	stop_server();
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
index a1b45a3dedaee..3ac9f93369b87 100755
--- a/tools/testing/selftests/mm/run_vmtests.sh
+++ b/tools/testing/selftests/mm/run_vmtests.sh
@@ -291,6 +291,7 @@ else
 fi
 
 CATEGORY="mmap" run_test ./map_populate
+CATEGORY="mmap" run_test ./populate_eio
 CATEGORY="mmap" run_test ./droppable
 
 CATEGORY="mlock" run_test ./mlock-random-test

-- 
2.43.0


