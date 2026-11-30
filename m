Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0016F606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 01:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T9OLCNS5
Received: by kanga.kvack.org (Postfix)
	id AF3626B05B5; Sun, 29 Nov 2026 20:24:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A7C7B6B05B6; Sun, 29 Nov 2026 20:24:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 96B8E6B05B7; Sun, 29 Nov 2026 20:24:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 69FCF6B05B5
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:24:04 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BAD7412094A
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:24:03 +0000 (UTC)
X-FDA: 85490039166.28.4DD23CE
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by imf15.hostedemail.com (Postfix) with ESMTP id F402DA000D
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 01:24:01 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=T9OLCNS5;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of 3MNAMawsKCGMTPVSBWQBOEBHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--souravpanda.bounces.google.com designates 209.85.210.200 as permitted sender) smtp.mailfrom=3MNAMawsKCGMTPVSBWQBOEBHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--souravpanda.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796001842;
	b=vH+S62KydtWqG5DSQunj5AvKSzJfWBucwOcVI/ydkedEHtS1uOtIUAmTWpQ/G8G2ZUzUyD
	cD01wJkXe5Ckz1XQGHM9Yx3jWUjjH/oAhF5jcUIpwJq8RjIGHNfWo0sHQAlPhJ+InYXeRj
	q3eZF1F5TaS3BcUy9oqg7+FAkZMq4Z8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796001842;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=krk9h7pt6iHtpmvHA/L1FOayaEekEooRHyyg1iZ1mwg=;
	b=za4miJ0ChalU4vou+VFQzQd6yJpSS4TsLdyYuGHFnqJEjbGbVGraR5G0H13dtcItGhhQBI
	fgnacuVdZAQij2PQb+UFYPBTuun4GayCqhotq84nSN4aCs49yyMBAkZNAf447eDQzyaGhb
	BHIoutb4YEfm37qH4e1Y6Ua2RdavVHI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=T9OLCNS5;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf15.hostedemail.com: domain of 3MNAMawsKCGMTPVSBWQBOEBHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--souravpanda.bounces.google.com designates 209.85.210.200 as permitted sender) smtp.mailfrom=3MNAMawsKCGMTPVSBWQBOEBHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--souravpanda.bounces.google.com
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a0592d4539so11380609b3a.3
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 17:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796001841; x=1796606641; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=krk9h7pt6iHtpmvHA/L1FOayaEekEooRHyyg1iZ1mwg=;
        b=T9OLCNS5bKwLgoMC++nsLsy5Y5KP7cty5KfAEKwnvQzBKhpHySFAKv/RSCBahuU9NF
         AX1hA6sxjoDApRxU4JV3KtwqhpdnAI7vQeo32G2BxPQ6P7g/j8ibAODqQHlAAZ66s9ft
         z/8gr/mhGNB91Z8E52IpIoZ6lfxJnW/8c41/QLiO8MvpaLRiiq7//TTOyjuC2D5191Km
         EY8aK3AKWIuFrIYhMAzuBWOK8jcoNy2qkItP2SUhmzd/cILirD9Mcst1YWwZ5sd+BCtR
         iV2ZhU12tKaVa1n4+J/PV6BZGa/dlNKSU2RGvILABGXi4LQO4X/o1oSTVUlYhxyM5P74
         Pjjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001841; x=1796606641;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krk9h7pt6iHtpmvHA/L1FOayaEekEooRHyyg1iZ1mwg=;
        b=ddWSmW90bleZrZrtqSuQaAKH2EPIBAfRBEGo7XrNPpMvZ+CjYaBxp6FVla9yfGB1y6
         2WN8o3Ezsyv0Sb7B1gEBn1/IcgyY3TTm0Cq+R8ORElbCjG4jF3NdJ4LiMfD/FmHZti42
         PCIE70oxryjZsTpHifoXyIRXgX4dRQBkaQVJXHJYdEwNFas7BJrjCL7Aw8hXpgmjZ0V4
         CyeAtqgb74WWrQ5VTLR7ph9JBkX/NUmi+orUzPXQ1nuzEIrJ2q8vKZeqZocZt6/sDJXz
         zrerqoGmSGoe8zh220idCUrlcDSiJ4N7oxZxXEjyF4IeSYHeH56tkAGxswEKj4HgfE5Z
         QjYA==
X-Forwarded-Encrypted: i=1; AL+hErG391j9L43npB3uaj0b9lKaH7as5J30VrnlTsaFBSPH/v8YzLyhzrNxujpSoIPN61J5GKOAKX7WgA==@kvack.org
X-Gm-Message-State: APuU4Z8mBivWaNLopdyZ827HDrCHdxYh0xc9/FJAwG0l3E0GvkPPYbjo
	5FvfCnCwHTUmGH3JJYEDnouWkz7DX9hSaWPFKDrJjfBup2hG421gelM1IiudK1unYxcoV4R7W94
	O8kO6DkGpoCAxY9RQcT8iTwmm3g==
X-Received: from pfei7-n1.prod.google.com ([2002:a05:6a00:c047:10b0:89f:4f8e:282d])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4d8f:b0:870:c2db:da2c with SMTP id d2e1a72fcca58-8d7141cf1d8mr2735985b3a.25.1796001840462;
 Sun, 29 Nov 2026 17:24:00 -0800 (PST)
Date: Mon, 30 Nov 2026 01:23:54 +0000
In-Reply-To: <20261130012354.1894611-1-souravpanda@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130012354.1894611-6-souravpanda@google.com>
Subject: [RFC PATCH 5/5] selftests/dax: add devdax_discard tests
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Queue-Id: F402DA000D
X-Stat-Signature: q63anyhmnqhmdgtejjyxn98eh8yguczq
X-Rspam-User:
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796001841-805854
X-HE-Meta: U2FsdGVkX1+0eDkYZZJ03Vz2x5hEgoUZN7RECooqyT7SwrTS+r32wqqEh0hHac0nu17s1eB6JEhduMRAQOezQGR8LaEpFRn6uLGx/Wd1ZTJGynhB4M0X29b5xSt4seIEQV1YqOpbo8dthEQxeeHLtZaLYMIUPC+kwzvqh9D6Htl9/U0RF2ytpimlyTjVaMBqAQD8J6IbMZzXdDoMGgDizwl7YNY/0c4/wMcztfBOfDpl1n1brwBJ5Fx7Tn30QqO+a9vZ95TgWnb8uoIfDgqvdF9TJaZIVVUnPmR5iQHd2toqTbL4aOeIDLRz3CUsxXtAPGZIuI3HTcyTr5cx7t8oR3iB9+tGUwS9fyqwOfQFieleLiJY9V2XO85m303utc+UBdmWTbc3F0AlZb828mJPyc1iCABnI/POpaTn1F2N9av6ziAl6I/L4I8gJsyqS6fwuJ5KcR6VfFZf7pYq7SY2OObATYtkNhxF8zf4M74NILIG6HvilwAm62HQSPKVUtKWixnK2zU2PMRalqQGS24IBdqU9QHQ47y1VSFro13aFIKFNeP1LomXFA+ztsM3SRyTqPWwztG9dHaDyhLik2dSoFhJDeBLMpMkqjybJnUgXDMIU0qS/MbHMpllQdxmRogP0iEIAvaHIMJ72ugfXx+vRonYMeNH82Zj8Ve+d4+vINTn5OjneNyw2r2+v+0bAyA2gDy9E4UHsnWug+5uxjmvreps215uHL2xlhiJOehOQ2TCvSHAyV+GTRg/vuHI5VCg9CwSonoZgTzgSMtcn8P5dWksJSqiP0gi3YKEAlQvyOVvzf3apXlZr9q3fAgoCGXCrfKfndrfJdz3L4oG8p9QzbeRqBd9UPFrPZggQ9xN6ecmLD3k55LFvq+q33Md/IHlPDuM30Q2woEL5kC7a8BENjeqgYR7YAV1uObkdzvdL1oPLBEM6RGt+VElZj+fd3IW/Cqlnn6i8PeLy1E4cxf
 fmc5V0ie
 ec+GCgQi1fvNx7AMZvl7Uw6YyTciaOUP+6NSn/umMSKqHsW57KkblI1rAiecteNVDncwVvYMh3HC7kOiPUZKge4I0GR8yvY6DlJYbKel2qYxYM4As/G8OcsCESegcvZTZ6mJptcWx1zfc2iWh2tDjhf82t4KgMF+ZGBXeRXrDieRxYYFSCWVXQvBO7siVCZG2FVatb4hQAOy593nuXpq7MuQVQ6CjlrVuJynGKDNwtEieQLxS8Uc9QyeSO4F8A8qpMTKwwxVBJMx+blEFAuCNGB/o+qw8sgrJzx182RcgPYfgKeVY3hsaKJ5VzWLYlXLj9gckyuQdYoV9WNEL+BNhEv8zXrESXtWCpZxjONIGpZrh8QqaFdVUJc+2iEPei8KjnUtriFGkmJURVpWBCeu/U1X5Tl4Soys07jweW3qedSUcEYu+aXugu2+rgTTgGZlN/hcozRnBDrxKH4vBMfZXHWrmrPO+YbYzhUmmXyMLSUNl+0X4VzH+ii4UYbcFBr9ktRiTs5IOdJdyC64Aem/7Mld4Kb4Ey5vwZUW4bTqE3EKvR5pjjNqtu0QCOGyNK4bHvrGqr452vQfDRa6uQfiBnZaugdKlC1yLt0GyuuObGa1vSTljZ+wzexb0fUEhlnA+QAOHB1xlkGake1Fv7YxDAXA60tMK3f4vZ1E+NIu+qGlulOjDMfiTryxYRKvDygI+F4OlVT2IxFtw/5T328ELscifeM6jsgrIYlJE8EZnZi8/TQH07UaEDS81xkYXfNdht5gtwJzxoLALT9bpwRkcVzqKXoRYRR1OiJvx4+pALXvhedHGjS+FCWnipJ+9WUOieninRfZt1aW02g7xfncuMLrC2cj6p2lhX/N6Pl9BVoatwcopl/c4hwdFOC89kU3E6/xsWDYD0x0iIGl2yjxDcLEV+6ZK2AF/nHGU+1Et0PNYdgM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a kselftest for hole punching on device-dax.  It needs a device
whose provider supports discard and skips otherwise.  DAXDEV selects the
device and defaults to /dev/dax0.0.

The test checks that bad arguments are rejected (unaligned or
out-of-range offsets and lengths, and modes other than PUNCH_HOLE |
KEEP_SIZE), that mmap() refuses an offset that is not aligned to the
device, that fallocate() and madvise(MADV_REMOVE) zero exactly the
requested range and leave its neighbours alone, and that data survives
close() and munmap().

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 tools/testing/selftests/dax/.gitignore       |   2 +
 tools/testing/selftests/dax/Makefile         |   3 +-
 tools/testing/selftests/dax/devdax_discard.c | 250 +++++++++++++++++++
 3 files changed, 254 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/dax/.gitignore
 create mode 100644 tools/testing/selftests/dax/devdax_discard.c

diff --git a/tools/testing/selftests/dax/.gitignore b/tools/testing/selftests/dax/.gitignore
new file mode 100644
index 0000000000000..33e329fbff967
--- /dev/null
+++ b/tools/testing/selftests/dax/.gitignore
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+devdax_discard
diff --git a/tools/testing/selftests/dax/Makefile b/tools/testing/selftests/dax/Makefile
index 25a4f3d73a5ba..e218839319319 100644
--- a/tools/testing/selftests/dax/Makefile
+++ b/tools/testing/selftests/dax/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
-all:
+CFLAGS += -Wall -O2 $(KHDR_INCLUDES)
 
 TEST_PROGS := dax-kmem-hotplug.sh
+TEST_GEN_PROGS := devdax_discard
 
 include ../lib.mk
diff --git a/tools/testing/selftests/dax/devdax_discard.c b/tools/testing/selftests/dax/devdax_discard.c
new file mode 100644
index 0000000000000..4fae31b186d8d
--- /dev/null
+++ b/tools/testing/selftests/dax/devdax_discard.c
@@ -0,0 +1,250 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Selftests for device-dax fallocate() discard (drivers/dax/device.c).
+ *
+ * Requires a discard-capable device-dax instance (for example, a virtio-pmem
+ * backed device-dax instance with VIRTIO_PMEM_F_DISCARD negotiated).  Select
+ * the device via DAXDEV=/dev/daxX.Y (default /dev/dax0.0); the tests skip
+ * when the device is absent or reports discard_granularity == 0.
+ *
+ * Semantics under test:
+ *   fallocate(fd, PUNCH_HOLE|KEEP_SIZE, off, len)  discard
+ *   madvise(MADV_REMOVE)                           discard through a mapping
+ *   close() / munmap()                             preserves data (PMEM)
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/falloc.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/stat.h>
+#include <sys/sysmacros.h>
+#include <unistd.h>
+
+#include "../kselftest_harness.h"
+
+#define DEFAULT_DAXDEV	"/dev/dax0.0"
+#define DISCARD		(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE)
+
+static const char *daxdev(void)
+{
+	const char *p = getenv("DAXDEV");
+
+	return p && *p ? p : DEFAULT_DAXDEV;
+}
+
+static int sysfs_read(int fd, const char *attr, char *buf, size_t len)
+{
+	struct stat st;
+	char path[256];
+	ssize_t n;
+	int sfd;
+
+	if (fstat(fd, &st) || !S_ISCHR(st.st_mode))
+		return -1;
+	snprintf(path, sizeof(path), "/sys/dev/char/%u:%u/%s",
+		 major(st.st_rdev), minor(st.st_rdev), attr);
+	sfd = open(path, O_RDONLY);
+	if (sfd < 0)
+		return -1;
+	n = read(sfd, buf, len - 1);
+	close(sfd);
+	if (n < 0)
+		return -1;
+	buf[n] = '\0';
+	return 0;
+}
+
+static long long sysfs_num(int fd, const char *attr)
+{
+	char buf[64];
+
+	if (sysfs_read(fd, attr, buf, sizeof(buf)))
+		return -1;
+	return strtoll(buf, NULL, 0);
+}
+
+static int open_dev(void)
+{
+	return open(daxdev(), O_RDWR | O_CLOEXEC);
+}
+
+static int all_bytes(const unsigned char *p, size_t len, unsigned char v)
+{
+	size_t page = (size_t)sysconf(_SC_PAGESIZE);
+	size_t i;
+
+	for (i = 0; i < len; i += page)
+		if (p[i] != v || p[i + page - 1] != v)
+			return 0;
+	return 1;
+}
+
+FIXTURE(dax)
+{
+	int fd;
+	size_t size;		/* device size */
+	size_t align;		/* device mapping alignment */
+	size_t granularity;	/* provider discard granularity */
+	size_t region;		/* test window: >= align and >= 4 * granularity */
+};
+
+FIXTURE_SETUP(dax)
+{
+	long long gran, sz, al;
+
+	self->fd = open_dev();
+	if (self->fd < 0)
+		SKIP(return, "cannot open %s: %s", daxdev(), strerror(errno));
+	gran = sysfs_num(self->fd, "discard_granularity");
+	if (gran <= 0)
+		SKIP(return, "%s: discard_granularity <= 0", daxdev());
+	sz = sysfs_num(self->fd, "size");
+	al = sysfs_num(self->fd, "align");
+	ASSERT_GT(sz, 0LL);
+	ASSERT_GT(al, 0LL);
+	self->granularity = (size_t)gran;
+	self->size = (size_t)sz;
+	self->align = (size_t)al;
+	self->region = self->align > 4 * self->granularity ?
+		       self->align : 4 * self->granularity;
+	if (self->region % self->align)
+		self->region = ((self->region + self->align - 1) /
+				self->align) * self->align;
+	ASSERT_LE(self->region, self->size);
+}
+
+FIXTURE_TEARDOWN(dax)
+{
+	if (self->fd >= 0) {
+		close(self->fd);
+		self->fd = -1;
+	}
+}
+
+TEST_F(dax, invalid_arguments)
+{
+	size_t g = self->granularity;
+	size_t page = (size_t)sysconf(_SC_PAGESIZE);
+
+	EXPECT_EQ(fallocate(self->fd, 0, 0, g), -1);
+	EXPECT_EQ(errno, EOPNOTSUPP);
+	if (g > page) {
+		EXPECT_EQ(fallocate(self->fd, DISCARD, page, g), -1);
+		EXPECT_EQ(errno, EINVAL);
+		EXPECT_EQ(fallocate(self->fd, DISCARD, 0, g + page), -1);
+		EXPECT_EQ(errno, EINVAL);
+	}
+	EXPECT_EQ(fallocate(self->fd, DISCARD, self->size, g), -1);
+	EXPECT_EQ(errno, EINVAL);
+	EXPECT_EQ(fallocate(self->fd, DISCARD, self->size - g, 2 * g), -1);
+	EXPECT_EQ(errno, EINVAL);
+	EXPECT_EQ(fallocate(self->fd, FALLOC_FL_ZERO_RANGE, 0, g), -1);
+	EXPECT_EQ(errno, EOPNOTSUPP);
+	EXPECT_EQ(fallocate(self->fd, FALLOC_FL_PUNCH_HOLE, 0, g), -1);
+	EXPECT_EQ(errno, EOPNOTSUPP);
+}
+
+TEST_F(dax, mmap_rejects_unaligned_offset)
+{
+	size_t page = (size_t)sysconf(_SC_PAGESIZE);
+	void *res, *hint, *p;
+
+	if (self->align <= page || self->size < self->align + self->granularity)
+		SKIP(return, "device align/size too small for unaligned offset test");
+
+	/* Obtain an align-aligned VA hint without relying on kernel placement. */
+	res = mmap(NULL, 2 * self->align, PROT_NONE,
+		   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	ASSERT_NE(res, MAP_FAILED);
+	hint = (void *)(((uintptr_t)res + self->align - 1) &
+			~(self->align - 1));
+	ASSERT_EQ(munmap(res, 2 * self->align), 0);
+
+	/* Page-aligned but sub-align offset must fail even with aligned VA. */
+	p = mmap(hint, self->align, PROT_READ | PROT_WRITE, MAP_SHARED,
+		 self->fd, page);
+	EXPECT_EQ(p, MAP_FAILED);
+	EXPECT_EQ(errno, EINVAL);
+	if (p != MAP_FAILED)
+		munmap(p, self->align);
+
+	/*
+	 * On align > granularity (e.g. 1 GiB align with 2 MiB discard),
+	 * a granularity-aligned offset is still unaligned for the device's
+	 * compound folio size and must fail.
+	 */
+	if (self->align > self->granularity) {
+		p = mmap(hint, self->align, PROT_READ | PROT_WRITE, MAP_SHARED,
+			 self->fd, self->granularity);
+		EXPECT_EQ(p, MAP_FAILED);
+		EXPECT_EQ(errno, EINVAL);
+		if (p != MAP_FAILED)
+			munmap(p, self->align);
+	}
+}
+
+TEST_F(dax, discard_reads_zero)
+{
+	size_t g = self->granularity;
+	unsigned char *p;
+
+	p = mmap(NULL, self->region, PROT_READ | PROT_WRITE, MAP_SHARED,
+		 self->fd, 0);
+	ASSERT_NE(p, MAP_FAILED);
+
+	memset(p, 0xa5, 3 * g);
+	ASSERT_TRUE(all_bytes(p, 3 * g, 0xa5));
+
+	/* explicit discard of the first granularity unit */
+	ASSERT_EQ(fallocate(self->fd, DISCARD, 0, g), 0);
+	EXPECT_TRUE(all_bytes(p, g, 0));
+	EXPECT_TRUE(all_bytes(p + g, 2 * g, 0xa5));
+
+	/* madvise(MADV_REMOVE) of the second unit goes through the same path */
+	ASSERT_EQ(madvise(p + g, g, MADV_REMOVE), 0);
+	EXPECT_TRUE(all_bytes(p + g, g, 0));
+	EXPECT_TRUE(all_bytes(p + 2 * g, g, 0xa5));
+
+	/* the discarded range is still usable afterwards */
+	memset(p, 0x3c, g);
+	EXPECT_TRUE(all_bytes(p, g, 0x3c));
+
+	EXPECT_EQ(munmap(p, self->region), 0);
+}
+
+TEST_F(dax, close_preserves_data)
+{
+	size_t g = self->granularity;
+	unsigned char *p;
+	int fd2;
+
+	p = mmap(NULL, self->region, PROT_READ | PROT_WRITE, MAP_SHARED,
+		 self->fd, 0);
+	ASSERT_NE(p, MAP_FAILED);
+	memset(p + 2 * g, 0xee, g);
+
+	ASSERT_EQ(munmap(p, self->region), 0);
+	ASSERT_EQ(close(self->fd), 0);
+	self->fd = -1;
+
+	/* Reopening must observe previously written data until discarded. */
+	fd2 = open_dev();
+	ASSERT_GE(fd2, 0);
+	p = mmap(NULL, self->region, PROT_READ | PROT_WRITE, MAP_SHARED, fd2,
+		 0);
+	ASSERT_NE(p, MAP_FAILED);
+	EXPECT_TRUE(all_bytes(p + 2 * g, g, 0xee));
+
+	/* Clean up with an explicit discard. */
+	EXPECT_EQ(fallocate(fd2, DISCARD, 2 * g, g), 0);
+	EXPECT_TRUE(all_bytes(p + 2 * g, g, 0));
+	EXPECT_EQ(munmap(p, self->region), 0);
+	EXPECT_EQ(close(fd2), 0);
+}
+
+TEST_HARNESS_MAIN
-- 
2.56.1.839.g22a8290db9-goog


