Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2FD40606A333
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NYbMTx2S
Received: by kanga.kvack.org (Postfix)
	id 06FB76B06C9; Fri, 18 Dec 2026 14:25:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 047626B06CB; Fri, 18 Dec 2026 14:25:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E51826B06CC; Fri, 18 Dec 2026 14:25:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5678A6B06C9
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:25:45 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A39AA1608EC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:25:43 +0000 (UTC)
X-FDA: 85558083366.24.050F4B1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id CF72CC0006
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:25:41 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NYbMTx2S;
	spf=pass (imf22.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621942;
	b=L34BfwUYLN5eHBRc6vgaYdLN3wez6g/06um7Q19CoCBkCc0kQpFwk+tQ1IDrg4bgMmWkMJ
	NwxOR9dUrqh7UziConRoLTFoSXMdpEwFGbMrB5iDOe4fRszTCm83vXzxjoXAQzodBAQh+H
	dcFAHE0Dredv3uFplx5rgF5J6VfSM+8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621942;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GxYdWJEdHQWyT8jxte2DxWUVt2/Gw6F9uOk7tOxpf0o=;
	b=fqq1LQD/ZoJB/FqiwLZDOJ5qxbgTtVFwh3BfEGuFbvk/Q7hNbcQpH+BWT5gygJYa6XlsZ8
	wVagaM31KojpxHTEBx2F3fbedR1pxvDCggjdp8Q4UrZT03bulPDzrHiLl+pbbLsf0CliDX
	417mLAgyttqVmyd0IUZJZgCcf1uLfhM=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NYbMTx2S;
	spf=pass (imf22.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 284E840203;
	Fri, 18 Dec 2026 19:25:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 800D91F000D9;
	Fri, 18 Dec 2026 19:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621941;
	bh=GxYdWJEdHQWyT8jxte2DxWUVt2/Gw6F9uOk7tOxpf0o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NYbMTx2SPaqwTJNcOLj9vacXvnXNk/fEuhFbvOf9Uf0HiJY6r39FqAP2L//VoXnHg
	 L9jzDRwN8Y9uk8b42Y6H4KwLG5FF5jAoYjmhTAqLC8TETm8CjpurPxGra2jZvMAaD7
	 OE/p8LF3z6/IO1yV/gVcUoCNjtnMbkUFntX3FnZXl6Z3XJEqXLW6VeIrM+Nz1myNYP
	 wHDU7e78kEj7GO/KdNQMCHZ/1RmSEtb2zyZgLjXtUeAV3IkLYWrc5zgRWprgbE49kl
	 f+18p30jlT0f4Hcn6BXm0uFCvFESz8HPOKFxzrfaIIjwYPbY+VAtIO5lK0fRvqFstU
	 j9kc9SXOMGuSw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:19 +0100
Subject: [PATCH RFC 81/83] selftests/pipe: test the bounds of a lock hold
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-81-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Jeff Layton <jlayton@kernel.org>, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, David Hildenbrand <david@kernel.org>, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Jan Kara <jack@suse.cz>, fuse-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-unionfs@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, linux-mm@kvack.org, 
 Jens Axboe <axboe@kernel.dk>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=15274; i=brauner@kernel.org;
 h=from:subject:message-id; bh=f28iTm0YSSAR3pSOMBGcg+ERcI0TkOSW6imu4gDYN/I=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYchgXHpGNuQufNPSAL/34TOJP3mhHwHgGE8t
 XKVnPHuqKyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHIQAKCRCOsFbVPuyx
 LUmKD/4oJoBN9HSh/k+uHkYCl1H+LIdzDhHYEBjc9iAYC3KoJ7tB0jE0k4Go8s2k7XSJZIc18s9
 8bH9RhdtV29OEFjXTZ0Eb9V2I24LYMVgmAgey91aUzxSIMAZQczVojRYezu/9mfEbismGI/bztZ
 DC/9IwOB/KvOO5CfQn+4ZSsUOcJiDFUIzKx+V3u2/JwEBbCbV6VGOwKwSwq1c0i9em3IouXa5uQ
 jGTNbz8kyUNRnA7WPm0NuHCySvop+1CMr/0dMafW0pkoGik7klEpJLNKnXLnd325y8d+ffI5Ci0
 FMIsoX2bp5FNFe2G4p6XlcldPyXdXxz9KLHEuCSg4x+in0P6tB8ghEzbKuHi1HMOVGnzhxzXud0
 K0apxC+MUFOhIgKYxNS42wdcpvww8TjsMbKSrp1iKHmgzl8up7vV6VOvvQPWF+d/zzdbTKKT3qx
 6CV0Se9RzmBS4oxXj5ORO/haXK0nyp1YWeSJWU6r1Tsq6MiYaGRV07n6fBAj3k778Zu+bmJoYJn
 SCFcATFQeIYi/zK0w68JXH0W54bEUIEPS3UJuzFIRy0HyAtTNVFQV+d3N4jlPzTIQEutwc3IQ20
 pbfnUQ0O4GyF69J8W6Dsp3YCqbFkqmiTgzfmUvtZeMZpIqwQ5o9x+CKRqLhnJRugFj2lRGeK/V1
 8qn1gZSarbjSLyQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: CF72CC0006
X-Stat-Signature: mkkzwpcqqf1agmud8b56y7cx35f4ip9w
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621941-449963
X-HE-Meta: U2FsdGVkX1+SteY+Ry8gKt+B9Y775J8l4rQM5JMevcu7f35waWwhZP7a8CHsOiRsXqf2pe6T2zv2P3i4Ecyx9lJ/GRj7lgFa7F1V/PBO6k/KZPuPdJKjmJygx/jgdlBuM/3C2Ml8k/EeeC3In8LQBDtHUo6TtvosiG0k60XIUCbuDYnhzRAg+5EVpE+dWQBlNTGw54ycvn90P0cW0NLTZ+15axoOVnkWemFRTqI0g7SKp3CXTQS8Xhk8oqfiupmil7ikr80FMS7FaL5Nmz2yoy/8t+Ws+WD0l7EU4Ety3WlT2K5vOizCA5oafU9/VAp7VTHdFh+W4WnN0IX1tcyc7kfsZ4BXkv1Yt/54ynwsrZc2BqY0lpEfkJBidwY1lWW3CMRcefgvej8+vBRirx+PijEuHi5Qxmk0n3KQRelNWi/YPdRUSbUvFP0ZKm87h5VGGmuh2OmRloQ4if9rg+tRP6eNGyqiNfqQUmKiUJL/QZ5NBcdvPa4j4+6ZF71GAU0X6NYRBkZyi17ih5ZA0bSI7911k1Plf9nE2LWGoPAuJLLhDfCdsJOByzRuB4n+ZQ2rYHudAltFCAVRMtVYFJX5jg6T31pKWihKAwvdMzKAVaz7Hjm8mgy9ZjjleB2giT3xXAKYZWhNWFvjpW86+nahuxFtKQVevu90oHYSA/Zk7RyFO6gkCw3OBEtLjIoXYfSP/2GXtOT4hauNqbjsgGZqLvhs6qk6Cu4nrhSsWBxeITVYXlNRlw8GQtYMbq1aaTie3O8LgF7eyCsaSFBCeY/CHEWw8PllAhgvTAfHRTG4P87wM68ydeZ9rTircYHNW036lEwS2mYo4w2NZNwH+WzSYH7RrOfo6MNoAe5UHkc4yRZjFFyY8EfSh5Uymktnt0tDwpDLVFpISbIV2gfb6NxrgYk7cLwftmXilJZtQsAE9d2A87pbVy12KPoEcMzA+Y6LnBCkPfhZElofvPgny36
 acJ1BozS
 7K46Sr3cgVyvQ38Q2RSWNc5iktDGkCUgoNoILN3Ovw2ja2rsqBXwVJKdrMcbZdOJul3xdZMwGxO0v9wzAKy7nfOLYaHZZct/u3pYl2YM1vXNMuxfygphYeP/glDbj3snlfH0BkE2O97gbBZmZJp+5FWt7PcbYfDj3kOft9WHF2KREXFukiEQoVD/pbzvPnuA6cjsKFzf9zHfPeDA0DDujGmUGksRELit6WHMN5xBII2FQ7EM1No2fuzbCxMno1qQqASUtwqCr3pzEqR6kfd9y529PTA3qK8PiDvsGxDvU24tesE0vbeQTMyTYiavrYeIsqc84EuXxcLNJKKf99kjhMHe8RS7SM0LoZtbL4TylWMjmXSbA4ks5lxZyFMNhFbHL4ssTiSocpzK1plRWDSeWwPVWlI+c6rVt4Lrh5cm1B8o4uzmdr9+UcIhVVetFu17v6di+AQaXYx+uu/3dKfnem1ix20tTLPKLUlEiM8Ol/iLFb6LVvZjVoq2KCR9uCsrZBOvvKsBE86eRbPOjNEFLYHqtHg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test what userspace sees of calls that take more than one lock hold:

- a read() of more than 64 KiB with another reader next to it
- a write() of more than 64 KiB that fits, showing up whole
- a write() that needs more pages than the pool of the pipe has, showing
  up whole and still adding to the last buffer
- a write() of more than 256 pages into a bigger pipe, showing up
  256 pages at a time
- a splice() out of a full pipe with a writer that waits for space,
  taking only what the pipe held
- tee() and splice() between two pipes with more than 256 slots
- RWF_NOWAIT on a pipe after splice() and vmsplice()

The tests with big pipes need CAP_SYS_RESOURCE.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/pipe/.gitignore  |   1 +
 tools/testing/selftests/pipe/Makefile    |   2 +-
 tools/testing/selftests/pipe/pipe_hold.c | 446 +++++++++++++++++++++++++++++++
 tools/testing/selftests/pipe/pipe_util.h |   6 +
 4 files changed, 454 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/pipe/.gitignore b/tools/testing/selftests/pipe/.gitignore
index 4396dd6946ce..a4241fa6c916 100644
--- a/tools/testing/selftests/pipe/.gitignore
+++ b/tools/testing/selftests/pipe/.gitignore
@@ -1,6 +1,7 @@
 pipe_bench
 pipe_fault
 pipe_fuse
+pipe_hold
 pipe_integrity
 pipe_splice_users
 pipe_user_limits
diff --git a/tools/testing/selftests/pipe/Makefile b/tools/testing/selftests/pipe/Makefile
index 9c3d97381bdc..dac3793030e4 100644
--- a/tools/testing/selftests/pipe/Makefile
+++ b/tools/testing/selftests/pipe/Makefile
@@ -4,7 +4,7 @@
 
 CFLAGS += -O2 -Wall -pthread $(KHDR_INCLUDES)
 
-TEST_GEN_PROGS := pipe_bench pipe_fault pipe_fuse pipe_integrity
+TEST_GEN_PROGS := pipe_bench pipe_fault pipe_fuse pipe_hold pipe_integrity
 TEST_GEN_PROGS += pipe_splice_users pipe_user_limits
 LOCAL_HDRS += pipe_util.h
 LOCAL_HDRS += fuse_stall.h
diff --git a/tools/testing/selftests/pipe/pipe_hold.c b/tools/testing/selftests/pipe/pipe_hold.c
new file mode 100644
index 000000000000..088493282d14
--- /dev/null
+++ b/tools/testing/selftests/pipe/pipe_hold.c
@@ -0,0 +1,446 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * The pipe lock is a spinlock and what is done under one lock hold is
+ * bounded. Up to 64 KiB are copied and up to 256 buffers are walked. What is
+ * longer than that is done in pieces and userspace must not see more of that
+ * than it is told:
+ *
+ * - a read() of more than 64 KiB still gets one piece of the stream even
+ *   with another reader next to it
+ * - a write() of more than 64 KiB that fits still shows up as a whole
+ * - so does a write() that needs more pages than the pool of the pipe has
+ *   and its first bytes still go behind the data in the last buffer
+ * - a splice() out of a pipe drops the pipe lock after 32 buffers and still
+ *   only takes what the pipe held when it started
+ * - on a pipe with more than 256 slots tee() and splice() between two pipes
+ *   return after 256 pages and a write() of more shows up in pieces of 256
+ *   pages
+ * - RWF_NOWAIT works on a pipe that splice() or vmsplice() was used on
+ *
+ * The big pipes need CAP_SYS_RESOURCE. With 4 KiB pages one with 256 slots
+ * doesn't.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <poll.h>
+#include <pthread.h>
+#include <signal.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/types.h>
+#include <sys/uio.h>
+#include <sys/wait.h>
+
+#include "../kselftest_harness.h"
+#include "pipe_util.h"
+
+#ifndef RWF_NOWAIT
+#define RWF_NOWAIT 0x00000008
+#endif
+
+/* A pipe of the default size */
+#define PIPE_BYTES	(16 * page_size)
+/* Maximum number of buffers that one lock hold walks */
+#define HOLD_PAGES	256UL
+#define HOLD_BYTES	(HOLD_PAGES * page_size)
+
+/* A pipe of @size bytes, -1 if we may not have one that big. */
+static int big_pipe(int p[2], size_t size)
+{
+	if (pipe(p))
+		return -1;
+	if (fcntl(p[1], F_SETPIPE_SZ, size) == (int)size)
+		return 0;
+	close(p[0]);
+	close(p[1]);
+	return -1;
+}
+
+/* Word @i of the stream is @i. */
+static void stream_fill(uint64_t *buf, size_t words, uint64_t first)
+{
+	size_t i;
+
+	for (i = 0; i < words; i++)
+		buf[i] = first + i;
+}
+
+struct reader {
+	int fd;
+	size_t size;
+	uint64_t bytes;
+	int torn;
+};
+
+/* Read until EOF. Each read() needs to return one piece of the stream. */
+static void *long_reader(void *arg)
+{
+	struct reader *r = arg;
+	uint64_t *buf = malloc(r->size);
+	ssize_t n;
+	size_t i;
+
+	if (!buf) {
+		r->torn = -1;
+		return NULL;
+	}
+	while ((n = read(r->fd, buf, r->size)) > 0) {
+		if (n % sizeof(*buf))
+			r->torn++;
+		for (i = 1; i < n / sizeof(*buf); i++) {
+			if (buf[i] != buf[i - 1] + 1) {
+				r->torn++;
+				break;
+			}
+		}
+		r->bytes += n;
+	}
+	free(buf);
+	return NULL;
+}
+
+/*
+ * Two readers take 64 pages at a time out of a pipe of 256 pages that a writer
+ * keeps full. Make sure that what each read() returns is in one piece.
+ */
+TEST(read_long_contiguous)
+{
+	const size_t chunk = 32 * page_size, total = 16384 * page_size;
+	struct reader r[2] = {};
+	pthread_t th[2];
+	uint64_t *buf;
+	size_t done;
+	int p[2], i;
+
+	if (big_pipe(p, HOLD_BYTES))
+		SKIP(return, "no pipe of 256 pages: needs CAP_SYS_RESOURCE");
+	buf = malloc(chunk);
+	ASSERT_NE(buf, NULL);
+
+	for (i = 0; i < 2; i++) {
+		r[i].fd = p[0];
+		r[i].size = 64 * page_size;
+		ASSERT_EQ(pthread_create(&th[i], NULL, long_reader, &r[i]), 0);
+	}
+	for (done = 0; done < total; done += chunk) {
+		stream_fill(buf, chunk / sizeof(*buf), done / sizeof(*buf));
+		ASSERT_EQ(write(p[1], buf, chunk), chunk);
+	}
+	close(p[1]);
+	for (i = 0; i < 2; i++)
+		pthread_join(th[i], NULL);
+
+	EXPECT_EQ(r[0].torn, 0);
+	EXPECT_EQ(r[1].torn, 0);
+	EXPECT_EQ(r[0].bytes + r[1].bytes, total);
+	free(buf);
+	close(p[0]);
+}
+
+struct sampler {
+	int fd;
+	int stop;
+	unsigned int seq;	/* odd while a write() into the empty pipe runs */
+	unsigned long step;
+	unsigned long odd;
+	unsigned long seen;
+};
+
+/*
+ * Call FIONREAD over and over while a write() runs. Only multiples of @step
+ * may be in the pipe then.
+ */
+static void *fionread_sampler(void *arg)
+{
+	struct sampler *s = arg;
+	unsigned int seq;
+	int count;
+
+	while (!__atomic_load_n(&s->stop, __ATOMIC_RELAXED)) {
+		seq = __atomic_load_n(&s->seq, __ATOMIC_ACQUIRE);
+		if (!(seq & 1) || ioctl(s->fd, FIONREAD, &count))
+			continue;
+		if (__atomic_load_n(&s->seq, __ATOMIC_ACQUIRE) != seq)
+			continue;
+		s->seen++;
+		if (count % s->step)
+			s->odd++;
+	}
+	return NULL;
+}
+
+/* Write @size bytes @rounds times into the empty pipe and take them out. */
+static int write_and_drain(struct sampler *s, int rd, int wr, char *buf,
+			   size_t size, int rounds)
+{
+	size_t left;
+	ssize_t n;
+
+	while (rounds--) {
+		__atomic_add_fetch(&s->seq, 1, __ATOMIC_RELEASE);
+		n = write(wr, buf, size);
+		__atomic_add_fetch(&s->seq, 1, __ATOMIC_RELEASE);
+		if (n != size)
+			return -1;
+		for (left = size; left; left -= n) {
+			n = read(rd, buf, left);
+			if (n <= 0)
+				return -1;
+		}
+	}
+	return 0;
+}
+
+/*
+ * A write() of 128 pages into an empty pipe of 256 pages fits. Make sure
+ * that we see either all or nothing of it in the pipe.
+ */
+TEST(write_long_whole)
+{
+	const size_t size = 128 * page_size;
+	struct sampler s = { .step = size };
+	pthread_t th;
+	char *buf;
+	int p[2];
+
+	if (big_pipe(p, HOLD_BYTES))
+		SKIP(return, "no pipe of 256 pages: needs CAP_SYS_RESOURCE");
+	buf = malloc(size);
+	ASSERT_NE(buf, NULL);
+	memset(buf, 'w', size);
+
+	s.fd = p[0];
+	ASSERT_EQ(pthread_create(&th, NULL, fionread_sampler, &s), 0);
+	EXPECT_EQ(write_and_drain(&s, p[0], p[1], buf, size, page_rounds(2000)), 0);
+	__atomic_store_n(&s.stop, 1, __ATOMIC_RELAXED);
+	pthread_join(th, NULL);
+
+	EXPECT_GT(s.seen, 0);
+	EXPECT_EQ(s.odd, 0);
+	free(buf);
+	close(p[0]);
+	close(p[1]);
+}
+
+/*
+ * Writes of 9 and 16 pages into an empty pipe of 16 pages need more pages
+ * than the pool of the pipe has. Make sure that we see either all or nothing
+ * of each write in the pipe.
+ */
+TEST(write_past_pool_whole)
+{
+	const size_t sizes[] = { 9 * page_size, 16 * page_size };
+	unsigned int i;
+	char *buf;
+	int p[2];
+
+	ASSERT_EQ(pipe(p), 0);
+	ASSERT_EQ(fcntl(p[1], F_SETPIPE_SZ, PIPE_BYTES), PIPE_BYTES);
+	buf = malloc(PIPE_BYTES);
+	ASSERT_NE(buf, NULL);
+	memset(buf, 'w', PIPE_BYTES);
+
+	for (i = 0; i < sizeof(sizes) / sizeof(sizes[0]); i++) {
+		struct sampler s = { .fd = p[0], .step = sizes[i] };
+		pthread_t th;
+
+		ASSERT_EQ(pthread_create(&th, NULL, fionread_sampler, &s), 0);
+		EXPECT_EQ(write_and_drain(&s, p[0], p[1], buf, sizes[i],
+					  page_rounds(10000)), 0);
+		__atomic_store_n(&s.stop, 1, __ATOMIC_RELAXED);
+		pthread_join(th, NULL);
+
+		EXPECT_GT(s.seen, 0);
+		EXPECT_EQ(s.odd, 0);
+	}
+	free(buf);
+	close(p[0]);
+	close(p[1]);
+}
+
+/*
+ * A write() of 15 pages and 100 bytes behind 100 bytes in a pipe of 16 pages
+ * only fits if those 100 bytes go to the last buffer. Make sure that it
+ * still goes in whole even though it needs more pages than the pool has.
+ */
+TEST(write_past_pool_merges)
+{
+	const size_t len = 15 * page_size + 100;
+	uint64_t *buf, *in;
+	int p[2], count;
+
+	ASSERT_EQ(pipe(p), 0);
+	ASSERT_EQ(fcntl(p[1], F_SETPIPE_SZ, PIPE_BYTES), PIPE_BYTES);
+	ASSERT_EQ(fcntl(p[1], F_SETFL, O_NONBLOCK), 0);
+	buf = malloc(PIPE_BYTES);
+	in = malloc(PIPE_BYTES);
+	ASSERT_NE(buf, NULL);
+	ASSERT_NE(in, NULL);
+	stream_fill(buf, PIPE_BYTES / sizeof(*buf), 0);
+
+	ASSERT_EQ(write(p[1], buf, 100), 100);
+	ASSERT_EQ(write(p[1], (char *)buf + 100, len), len);
+	ASSERT_EQ(ioctl(p[0], FIONREAD, &count), 0);
+	ASSERT_EQ(count, len + 100);
+	ASSERT_EQ(write(p[1], buf, page_size), -1);
+	ASSERT_EQ(errno, EAGAIN);
+
+	ASSERT_EQ(read(p[0], in, len + 100), len + 100);
+	ASSERT_EQ(memcmp(in, buf, len + 100), 0);
+	free(in);
+	free(buf);
+	close(p[0]);
+	close(p[1]);
+}
+
+/*
+ * Test that a write() of 512 pages into an empty pipe of 1024 shows up 256
+ * pages at a time because one lock hold doesn't add more.
+ */
+TEST(write_bigger_in_pieces)
+{
+	const size_t size = 2 * HOLD_BYTES;
+	struct sampler s = { .step = HOLD_BYTES };
+	pthread_t th;
+	char *buf;
+	int p[2];
+
+	if (big_pipe(p, 4 * HOLD_BYTES))
+		SKIP(return, "no pipe of 1024 pages: needs CAP_SYS_RESOURCE");
+	buf = malloc(size);
+	ASSERT_NE(buf, NULL);
+	memset(buf, 'w', size);
+
+	s.fd = p[0];
+	ASSERT_EQ(pthread_create(&th, NULL, fionread_sampler, &s), 0);
+	EXPECT_EQ(write_and_drain(&s, p[0], p[1], buf, size, page_rounds(500)), 0);
+	__atomic_store_n(&s.stop, 1, __ATOMIC_RELAXED);
+	pthread_join(th, NULL);
+
+	EXPECT_GT(s.seen, 0);
+	EXPECT_EQ(s.odd, 0);
+	free(buf);
+	close(p[0]);
+	close(p[1]);
+}
+
+/*
+ * tee() and splice() between two pipes of 1024 pages keep both locked. So
+ * they stop after 256 pages and the caller comes back for the rest.
+ */
+TEST(two_pipes_bound)
+{
+	const size_t size = 2 * HOLD_BYTES, bound = HOLD_BYTES;
+	int a[2], b[2], c[2], count;
+	char *buf;
+
+	if (big_pipe(a, 4 * HOLD_BYTES))
+		SKIP(return, "no pipe of 1024 pages: needs CAP_SYS_RESOURCE");
+	ASSERT_EQ(big_pipe(b, 4 * HOLD_BYTES), 0);
+	ASSERT_EQ(big_pipe(c, 4 * HOLD_BYTES), 0);
+	buf = malloc(size);
+	ASSERT_NE(buf, NULL);
+	memset(buf, 't', size);
+	ASSERT_EQ(write(a[1], buf, size), size);
+
+	EXPECT_EQ(tee(a[0], b[1], size, SPLICE_F_NONBLOCK), bound);
+	ASSERT_EQ(ioctl(a[0], FIONREAD, &count), 0);
+	EXPECT_EQ(count, size);
+
+	EXPECT_EQ(splice(a[0], NULL, c[1], NULL, size, SPLICE_F_NONBLOCK), bound);
+	EXPECT_EQ(splice(a[0], NULL, c[1], NULL, size, SPLICE_F_NONBLOCK), bound);
+	ASSERT_EQ(ioctl(a[0], FIONREAD, &count), 0);
+	EXPECT_EQ(count, 0);
+	ASSERT_EQ(ioctl(c[0], FIONREAD, &count), 0);
+	EXPECT_EQ(count, size);
+
+	free(buf);
+	close(a[0]); close(a[1]);
+	close(b[0]); close(b[1]);
+	close(c[0]); close(c[1]);
+}
+
+/* Keep the pipe full until its read end is closed. */
+static void *page_writer(void *arg)
+{
+	char *buf = calloc(1, PIPE_BYTES);
+	int fd = *(int *)arg;
+
+	while (buf && write(fd, buf, PIPE_BYTES) > 0)
+		;
+	free(buf);
+	return NULL;
+}
+
+/*
+ * A splice() out of a full pipe of 256 pages drops the pipe lock after every 32
+ * buffers and the writer that waits for space gets to add every time. Make sure
+ * that no splice() takes more than the pipe held when it started, i.e., never
+ * more than 256 pages.
+ */
+TEST(splice_takes_what_was_there)
+{
+	ssize_t n, most = 0;
+	pthread_t th;
+	int p[2], null, count, i;
+
+	signal(SIGPIPE, SIG_IGN);
+	if (big_pipe(p, HOLD_BYTES))
+		SKIP(return, "no pipe of 256 pages: needs CAP_SYS_RESOURCE");
+	null = open("/dev/null", O_WRONLY);
+	ASSERT_GE(null, 0);
+	ASSERT_EQ(pthread_create(&th, NULL, page_writer, &p[1]), 0);
+
+	for (i = 0; i < page_rounds(1000) && most <= (ssize_t)HOLD_BYTES; i++) {
+		do {
+			ASSERT_EQ(ioctl(p[0], FIONREAD, &count), 0);
+		} while (count < HOLD_BYTES);
+		n = splice(p[0], NULL, null, NULL, 64 * HOLD_BYTES, 0);
+		ASSERT_GT(n, 0);
+		if (n > most)
+			most = n;
+	}
+	EXPECT_LE(most, (ssize_t)HOLD_BYTES);
+
+	close(p[0]);
+	pthread_join(th, NULL);
+	close(p[1]);
+	close(null);
+}
+
+/*
+ * splice() and vmsplice() used to take FMODE_NOWAIT away from a pipe because
+ * they could sleep with it locked. Nothing does anymore.
+ */
+TEST(nowait_after_splice)
+{
+	static char page[4096];
+	struct iovec iov = { .iov_base = page, .iov_len = sizeof(page) };
+	int p[2], null;
+
+	ASSERT_EQ(pipe(p), 0);
+	null = open("/dev/null", O_WRONLY);
+	ASSERT_GE(null, 0);
+
+	ASSERT_EQ(write(p[1], page, sizeof(page)), sizeof(page));
+	ASSERT_EQ(splice(p[0], NULL, null, NULL, sizeof(page), 0), sizeof(page));
+	ASSERT_EQ(vmsplice(p[1], &iov, 1, 0), sizeof(page));
+	ASSERT_EQ(vmsplice(p[0], &iov, 1, 0), sizeof(page));
+
+	EXPECT_EQ(preadv2(p[0], &iov, 1, -1, RWF_NOWAIT), -1);
+	EXPECT_EQ(errno, EAGAIN);
+	EXPECT_EQ(pwritev2(p[1], &iov, 1, -1, RWF_NOWAIT), sizeof(page));
+	EXPECT_EQ(preadv2(p[0], &iov, 1, -1, RWF_NOWAIT), sizeof(page));
+
+	close(null);
+	close(p[0]);
+	close(p[1]);
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/pipe/pipe_util.h b/tools/testing/selftests/pipe/pipe_util.h
index f64caf05de95..dfe0fa6c8288 100644
--- a/tools/testing/selftests/pipe/pipe_util.h
+++ b/tools/testing/selftests/pipe/pipe_util.h
@@ -33,6 +33,12 @@ static void __attribute__((constructor)) init_page_size(void)
 	page_size = sysconf(_SC_PAGESIZE);
 }
 
+/* Return how many rounds move as much data as @nr rounds with 4 KiB pages. */
+static inline int page_rounds(int nr)
+{
+	return nr * 4096UL / page_size;
+}
+
 static inline long long now_ms(void)
 {
 	struct timespec ts;

-- 
2.53.0


