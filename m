Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFE17606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AAdJyx9i
Received: by kanga.kvack.org (Postfix)
	id A570D6B05E7; Sun, 13 Dec 2026 22:05:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A2F2E6B05E8; Sun, 13 Dec 2026 22:05:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 944656B05E9; Sun, 13 Dec 2026 22:05:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 519036B05E7
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:05:02 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C1A26160242
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:05:01 +0000 (UTC)
X-FDA: 85541096802.21.9D5A537
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by imf15.hostedemail.com (Postfix) with ESMTP id 02A08A0003
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:04:59 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AAdJyx9i;
	spf=pass (imf15.hostedemail.com: domain of 32lwfawsKCHEhdjgPkePcSPVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--souravpanda.bounces.google.com designates 209.85.161.70 as permitted sender) smtp.mailfrom=32lwfawsKCHEhdjgPkePcSPVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--souravpanda.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797217500;
	b=jPMhIcnE9+PtOdYJfhSaFCTwMG3qWKIuSng3Sw0F1fIztRok4m2kck9b63FwrPfZ92tkl2
	OOYntHgi8yxJAp9m8GhRZsm8QyBDQRSmJvb6/mX2A/pu6CJxHQ8rJfQsj4eYtPxsWssgp/
	ZrJNLwlg+dHdwCDpi7E3uNCYDmRGcLw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797217500;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O/ddfc0P32atjTMFLobnUqgHqXx9l5erdVH7ln2K8rk=;
	b=WyOVoW0nBnFWmmd1RT9oFGvzfIMKjbXCvyHdoUdFSNlxp3uH/NtcaSWCKHrq7neM0QBw1c
	qGgACc7GKdjcIruYVKOYb0iGev1ZsYDkxwg4xNcJQA/Y8yhJxFF9/EXBDl3jsnQrFWtij/
	X8LvvkYk4zPmqrGRMjqQ+GLc948O3D0=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AAdJyx9i;
	spf=pass (imf15.hostedemail.com: domain of 32lwfawsKCHEhdjgPkePcSPVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--souravpanda.bounces.google.com designates 209.85.161.70 as permitted sender) smtp.mailfrom=32lwfawsKCHEhdjgPkePcSPVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--souravpanda.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-7044b48537dso2575459eaf.2
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217499; x=1797822299; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O/ddfc0P32atjTMFLobnUqgHqXx9l5erdVH7ln2K8rk=;
        b=AAdJyx9iMQHHBiYLqYX0LctQBaBf0VzDYpjsBumVpLD0zwUnyBH+ZADgQr74oNnrdm
         pxwCEQd9+r7uCiamZYNRntEHAeB5uWFlJ7XzuCBY5OgHGbZW9plJN9aBTlxF5PI18pLL
         APT1KP3kS5lHAVkFF6jVgRedOWXiys3msD0o2HOt8NTj2iRjc3bxomUTedV4ziwwsV5S
         GC8e2aMT0AIJ0ZbS2Qvr6LpDRWYdAYr9DvY/cT3qnOxeaO5zvHJnN3VC6TeiH9+ADwJI
         rMdYMU1qn46gZbK+AkM0hwqIiTgfrcdk1BQxhFbyAjc8wSeNMWgpCBy6W6cejq9OZ4BG
         27xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217499; x=1797822299;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/ddfc0P32atjTMFLobnUqgHqXx9l5erdVH7ln2K8rk=;
        b=ZI5iYbDQnteAvoXFqFEO4lrLtTpArIgo2iQk1CrjQxjr1V+de7tRAMUcprdgtWB0AY
         HQ+6A5hIu5QA7imCjweGsUV8wOJ70Yf00KbK04o/4HRcushW/kXEUTHHEBajgcdBq8L4
         QHm2hg8Q3IAaBwfuoeL2fIBW7643+eEtZ7PIzBQ5H18USbO0o8Vb4SSG++AP9Mkvgb+8
         og+U/5MvdEAW0ldVWiTVxnIVDk78mMsLQNjv1zqAeKzoPlxjZJrPUgyUfeoBvmrwsDmB
         jBHOXBHZvbz0T2D1zOYKFOKRCyMdLZui5K8XEEUZ2CZdE4Tr/LpKVg5f8Fd0SP+QYWvf
         kcIA==
X-Forwarded-Encrypted: i=1; AL+hErEVEsq6sC4mzMUYh86uH3AhMNUmt7Kz3GAHva2+5wpu1GvaSJrLZ2diSal5x3Rw8VlkjDuSJMiO/w==@kvack.org
X-Gm-Message-State: APuU4Z/VvoUAX2FeAj5aJJnWQ7IyDeE53l5D4DrJIPA9dkOLqz1rKZr9
	lEHyzIlhN+zOb/tIE3MYwsIQHMwLWq6OSehQAOejr/e2ggKMTNbbh3K+i9L9VwEcuvlUOpu634l
	rBFCd97xmTPXb2SMDI44Ev6w5tQ==
X-Received: from iofi19-n2.prod.google.com ([2002:a05:6602:7053:20b0:9e9:e318:2af9])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:308c:b0:71a:df61:2f8 with SMTP id 006d021491bc7-71c5fc6444fmr5503794eaf.85.1797217498925;
 Sun, 13 Dec 2026 19:04:58 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:48 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-8-souravpanda@google.com>
Subject: [PATCH 7/7] selftests/dax: add devdax_discard tests
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 02A08A0003
X-Rspam-User:
X-Stat-Signature: xpiyy4odhzzcwaa49dqgt15u8tytmp59
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797217499-947468
X-HE-Meta: U2FsdGVkX19TJmD1hu8TxnbIhLL7k4VAQzn2M7Jw1fIvK9oYL18cRW9RH1EzzQ+qGG+DmPjx6Rux5TpCQHzcshm5KYhPzKEWHiCx29SR/vlwNSD6ld/645nU5FdeqiQvs1q88aL/AkmmjwUYD3W0vPLK5tWpEI+PFyGdSZNdwBCupISOSNClgdRoasgFh26IAX47lfWmoh7k4CANFOLSQFUZ0L0SK7pvuGGJM7R1KFUgiITKJJMmXNye+Pr+XyZ8r/RsWuN3QRZwSjBT09VPfME4B92EPKmlGgrnCpym8QUuHtIcnVzzsxU4/cwWtBeJar4E98qvBH1IHq5KjWZNB0fMA4YEBsk5Z7dU6a5iD2a9xHy4kETthqV+zPLvtYAvIC0Av4TVZtZEJsnrIac2mEm3TZzIE2KWvvw/Exh+mLLzhxmOBFWCiCpeJxUPYIhEa76sGYtFxITcwJA9QLmwFvLCC/3RzRi0+3C7Md0GDB3EwQmlMN/zSN6Eh3wyCxNIbS6puQi/1j8RWBi96Grq8I1wbDkS0I9PmSOHmkDexL49zTwYWgTt9uPKncjouxaBr04FRJF71UyC8TAfT0+D6nW/2K1N6NafQDfynoMXhbki1/VOxJJIbG2KQkzvl8OPLh9ZDc9YVnMIJTMsaB/ZtwUmmatQGf0CPzH2APBPakuqI7/px7MVbF6kLlhcrCDJqrphXJX63ghdRB34xb2RDnK9MqWkb4u8BQimYT9xocjg/lxrgkdMogAqIDqPN/YdxQBrHr8NHLLdl3ai380t4xqUBV1PpZTIbsMfYuVcnkYfZYjFcZ9D3rKyL0ccxQiCmS+OxpB4ZRaSHotMh/TZLD+p7jp26cx0NlbjoQM4t7iMFRG82CnSWVmBL8KmQkl5pohzwZFQPuKnp+0nJa891idHH1rMpaIz5w6togcDMy1c2S88y8zHVaWFnGlOiq2NJUWQhPncHaPPjnJpVm2
 8trtDyKW
 uo0pVwTlSEO6ubwTOi+6gyvDD8zjZpHdb1uwHOfXw2WhkDnVzaXOzEvTrv+pG15rHn4CNmX4LL0C/jQjcc2R1dXPFajAEFqbJrGoRAJjImGmE9h7vm1vUFl9sa/tgnKTz4q8Si1jPTX04nh1AMPLHPCaq2T3aTZb2QxDPfpn23ZY5w/moxqWn8aOoHBda9P+5HDPrGFnSLmbtnc1fSpMtTMoVe/frB3616Vp6LuLr74ZrP2bijyEk5RXX97ZY1U9YHSIzMmQtFiAg5//Kdw5Y6vPL6nnN87pP9wkcDMwt8ZZwsgiYnHGEj5pB22KoOZnVkcYpiNz8xaQyzxG7LIUfTseKgMXYh8XOS49AFjv0lNcD0+OHi9LzqaZnzG9eLdNWN+psR9YUcYf7Fmj0C30vfDNy4UEV/f3p+c9k0knAGuz/9U+DUcKwKdmMyBQuE+dUsy4EiUO3ppAOAk4TGhKI18HT1VP6t1Ijum85XHTdS4UAeb1mZIhvstep3nXEW7PIbNiCRF6XbTe/qpLPWt8cJfP2qcenuO+uy3Z87fMLRsKVPpJvcltIOJG8digdnQjaiLpyMBaS4utuy+OASRuBfCfjnJkHTvf5zTYDvEAk9uAAGAxc++AnLYv73cUglmBg7QgMu0h0kjpIbHLeap95UlZDJyjGfXAjw2Iu1hgaRsK6eMBhQ6AExX8NSbtIeiS1pG6S6lNZOsRZZ+cByapcEPFwwXyaC2RPs7wgOrxDGdlEBkFK5UQStpn7iqTdWmPF3d2I2OpALhXPh4KQI2YrhQiiP9e8//+m6zQEJ97Cj7a+7nPGxj5Hqa3+hZG83bCHh1yqQtoEGAk0t5BG8Di0ZOtrWX02awNgQXraXWzDSOMlToNTHtwdwE1zeYEGQlQi+avKn8XuvWzfsiBN9nCdmy22gs9c0XtLK8nslsLGG9vslD0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a kselftest for hole punching on device-dax.  It needs a device
whose provider supports discard.

The test overwrites and discards data at the start of the device, so it
only runs when the device is named with DAXDEV=/dev/daxX.Y.  Without
DAXDEV it skips, as it does when the device cannot discard.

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
 tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
 3 files changed, 263 insertions(+), 1 deletion(-)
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
index 0000000000000..42ce10663bb76
--- /dev/null
+++ b/tools/testing/selftests/dax/devdax_discard.c
@@ -0,0 +1,259 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Selftests for device-dax fallocate() discard (drivers/dax/device.c).
+ *
+ * Requires a discard-capable device-dax instance (for example, a virtio-pmem
+ * backed device-dax instance with VIRTIO_PMEM_F_DISCARD negotiated).
+ *
+ * The tests overwrite and discard data at the start of the device, so they
+ * only run when the device is named explicitly with DAXDEV=/dev/daxX.Y.  They
+ * skip when DAXDEV is unset, when the device cannot be opened, or when it
+ * reports discard_granularity == 0.
+ *
+ * Semantics under test:
+ *   fallocate(fd, PUNCH_HOLE|KEEP_SIZE, off, len)  discard
+ *   madvise(MADV_REMOVE)                           discard through a mapping
+ *   close() / munmap()                             preserves data (PMEM)
+ */
+#define _GNU_SOURCE
+#define _FILE_OFFSET_BITS 64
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
+#define DISCARD		(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE)
+
+static const char *daxdev(void)
+{
+	const char *p = getenv("DAXDEV");
+
+	return p && *p ? p : NULL;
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
+	uint64_t size;		/* device size */
+	size_t align;		/* device mapping alignment */
+	size_t granularity;	/* provider discard granularity */
+	size_t region;		/* test window: >= align and >= 4 * granularity */
+};
+
+FIXTURE_SETUP(dax)
+{
+	long long gran, sz, al;
+	uint64_t region;
+
+	if (!daxdev())
+		SKIP(return, "set DAXDEV=/dev/daxX.Y to opt in (overwrites device data)");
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
+	self->size = (uint64_t)sz;
+	if ((uint64_t)gran > self->size / 4 || (uint64_t)al > self->size)
+		SKIP(return, "%s: device too small for the test", daxdev());
+	region = 4 * (uint64_t)gran;
+	if (region < (uint64_t)al)
+		region = al;
+	region = (region + al - 1) / al * al;
+	if (region > self->size || (size_t)region != region)
+		SKIP(return, "%s: device too small for the test", daxdev());
+	self->granularity = (size_t)gran;
+	self->align = (size_t)al;
+	self->region = (size_t)region;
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
2.98.0.rc1.278.g4ba0cf19fe-goog


