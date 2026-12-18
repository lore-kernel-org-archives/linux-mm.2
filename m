Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B0E2606A333
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 19:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ty+Q6s08
Received: by kanga.kvack.org (Postfix)
	id A33A86B06C7; Fri, 18 Dec 2026 14:25:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0AFB6B06C9; Fri, 18 Dec 2026 14:25:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F98F6B06CA; Fri, 18 Dec 2026 14:25:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 26EC56B06C7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 14:25:39 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A540C8096C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:25:38 +0000 (UTC)
X-FDA: 85558083156.18.538F835
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id C86B5140005
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 19:25:36 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ty+Q6s08;
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797621937;
	b=8iaSUEchUNwkGLHx/8F5ImNzfXlvTqkPQJSXlSWR4aVo2iSkjdd8byzmEq0EmLEcCKEa8M
	8DeeKtYvZEQ4fgL8yK3508nBu1Oh2y9h/Kvr4Ojut1nTMNxklaS9gxvSkXh7OtQFf8MuZS
	ALcx4Y8gyvHW6fOTw69HwmNdmaxp7rc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797621937;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xVQtOgTR/GjnuapoLS2DtgZseAsbUVTf6auXgwIUZwc=;
	b=3RLZ1+oRs7q4cVXEqkZwx1QvcOm2uk88Y5uP/dSwtIPfNmZGKzlwlZLB1YVmXUWJSGh7Gx
	rE6i30Uh/8ZH3zRIXWnUFZKzvMd7pbXeKFTGFTcdFOqmNuBEdtE+tiwaQyOH6COjOsMvmy
	gIBRpq0KgW3WSs1XTzcFzScFfXxvEbs=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ty+Q6s08;
	spf=pass (imf26.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 22F4A40203;
	Fri, 18 Dec 2026 19:25:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAE851F000D9;
	Fri, 18 Dec 2026 19:25:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621936;
	bh=xVQtOgTR/GjnuapoLS2DtgZseAsbUVTf6auXgwIUZwc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Ty+Q6s08pCxsHlosyWB0NZR7kzd/iBJsdgYljrqE0hnmKV35mivj1AAa8htUEgTeP
	 qRUztSpJpn/6DR/GIcueKFDmGvQm8f3oGeU1C/0boqDjpQUlX3q23OUxMkJvu55Xot
	 ga2XI/PqHf0bF1Fl0g/86ACvmvvnDm7j9oXUbrUq7bHWYl1j5+In8R1X2HCF3250nM
	 OQC4c2TfCwawPu8K8ZtgMKfW7CVzFecBtxUBFYfzm5IKmIZA0eDwJY5F7CHuDjjJ8w
	 JwWyqwryMWCBAoVg1uxcE+xv+NvVS6GzY7C15gPVuJY/JVu4yk9NN3vtfgr+psubyl
	 NDAa7ezgLpqsw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:18 +0100
Subject: [PATCH RFC 80/83] selftests/pipe: test the limits on the pipes of
 a user
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-80-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8822; i=brauner@kernel.org;
 h=from:subject:message-id; bh=le/nQPxUIBXgp8STboEq2othR0tVC+HlZy4qJnAJQAE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcfRg6J9jnArXPgM9YTSmfqJe3w0YCxnPdaA
 e0hGK5sR8SJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHHwAKCRCOsFbVPuyx
 LVXZEADTgDAO6yeOCMQQG8Jyv7Avda/r6UbG9Kkvqwch6S6yslrtS8zAKwwt7GT3Z5VaW/10e+R
 1rr9+31hPansAZ56Mflse7GZORubmXum04KHNLhl4d6YwT6Vn62ajonhMLhLtiLO94mLQhWNz1r
 cvygSxicgosIzLfkTLbSFEgkfu0sG+dU3JyFXaMadOGshZWIq3MLCdPnj+4aSLLqvobDnOoEs+D
 5p55ZGWrdlVrL4tpXqHTNBUCu1zF+pEtXLzKvPYGGiKj2LSST+Yi3PD0uwsNF/CXFiXE10o1AL0
 igkK7CdcXp9F5UtQdIJ/pdv33TWywqFX0v+CfFCudhzpSXGfr2drE+RDM0UZuhgXHvFSme9RMky
 OolBEPjwsuukfQqWO1Bi9ezVHPXNZz+uNHENzBtTA/EXVbEYLsnkl84sOSW63vWb1bgZ6jznbhk
 Zg346RYA8GoPDfjFcDKGT4kpT0KAS3Ej9fXz98UucurZpMEq32aWmu2r9YBtbNgRNDJuarvcF1o
 /V3MaB2kny/je1aROUmJqDIsOckfnmk1h/65kq7Mmf9opJfjNf6Zc60e0oXFpiIbuqRbPl4RV2N
 x21/5VCiCMTCgtzA1/qV6N1j7oHB7zLSUT03PZS5peRoTOdi7+fexP00gdvJQCEvZSA/BxfngT/
 Vn187mnfVAL3MqA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C86B5140005
X-Rspam-User:
X-Stat-Signature: 7ank5xc9qkm4bt75jowyh5sd7jo8gwj1
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797621936-3859
X-HE-Meta: U2FsdGVkX1/jIQCw595n/mjKAZ6eki1kgC/DKthTM4lNngL2lhp55Ge754dRm/YDFoHBvQodpgEj/BbWLREWFpdm1ddQMeMAYu4I9P9YKo6StmKlTIYG4PFwa+nvZKQUomvy+oPsMWcnrNdeLHMoCreidNhi3JzqN7yDwYD5S9jU5oMds2DS3R0L3wYdTTXDSo3NhkwuQBmjD+dj/ObixtSYqg26zLumwmcOgY5RdmIGjqrdxtge5Zc/8z43i0+eRTGos6U/Tt04cFbCy9vaKJlePSLOed3B7/jUF77rqsl4N3TDfs+7WIYI9l72N44ssQP12kDgz5WFfk6lj5dGWilyNmSmzxB4THe8gsAI1G6j2gzrq5juK68y57xgj01//9KeSXZuNMW3IvWTnh9+XZ5oYYt5vLKGP9++kCJ0ARUiSIC0JT2354Ymv72Me7pFXhy0Udyv0vTHo5t/swRjSUjFL1DGv5ViQODH7SqdK0JAM+cd3jzaXmAPyv7l9v06Rft0OPxde5kyWQHBo8XKnI+b3vPZlLRQmud661ov1/K1HtQYFEPg2hmV3LzYKeA19hHlKy8jXxuHigRCA93zI4Jp62BygY13xQpYTjStwWEwc6L7zfFKV0NoweCFYvMMYvtpiEzj5Sg9F8sMig7Q57OHtbQ8snhwxTncll5tTsMxzpwsV+XEjlJ+0520z0CzjzfvyA/eBgUA2oUCfGgYDvbE6pRNIDCg6YN/72szueUX3eEJJR/WEdYtehGj6lwYqrb3TeEmW69LJSbkomgkeF+BY311Y5VH2eX4s+yhl+frPS8NqoewqzMnTGTsUjBNVFdd0RYpdc4CKPXgXtBwl7SMZ71f590YP1RDrWRn+tAqZsdjb1/8L+ssIm3f4GqGkW4G6avbD5S7Qx6C2wLALaFXQQ5IaB2ycbZiAw5Mr9gIvkuZlxUTkMOJKoZEoptvZ4oqJD5gr/VO2MjqVio
 Jh1O3USn
 yCcwpmiPsfwoyShrvE7qPNNh55IjGHOl2cNEspQPTpWgQyFzUU6KT6eF6I6ft6VFoScnDI8YOwsSEXzEOLSMY2UG/8myuwbaZpQ43JT6YXA7Hjv11558fuXI39fQP4XtfJeuquOMFSXSxpEC9Z+AvFhsgnaYea/HG3QRbrj3aRPdQVQaR3B7gwLPUf6mTX2B1o20k3PIhgDnth2E5aERJuf9khYJca7J1sq3vRzXzd3G5LpPva4xIgS0SPaf7N3tWi8p4BwB5m82kdJV+el2T1VuzU3vJmgmPBEkLvL4fpsvRLWl8Bh1a6AgWVhutoqF0iJBnfJSIJwCZa2eFrYn5pcOMqh9cE+R/J0UzVp6SZ/cVm7y+ELmzCY7pm13+k+0WrSjfLX3tWm1jERwMjwZdHPoBBQcrWAg1LExtsL8y8gIja0zX1BiQvf0RhAdn/0cwHf9+atjBFBrUJ0Z6N1wF6yrwq35AYNNsi2zXt6rCw0i1sCoUzn5/7eVH20VkzcSVW/nY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pipe that a task splices through when it wasn't given one doesn't
count against the limits on the pipes of a user. Check as a user that is
at fs.pipe-user-pages-hard or over fs.pipe-user-pages-soft that:

- splice() and sendfile() from a file into a pipe work
- sendfile() between two files works
- a task that has spliced doesn't use up any of what the user may have

The test needs root to set the limits and to become that user.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/pipe/.gitignore         |   1 +
 tools/testing/selftests/pipe/Makefile           |   3 +-
 tools/testing/selftests/pipe/pipe_user_limits.c | 257 ++++++++++++++++++++++++
 3 files changed, 260 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/pipe/.gitignore b/tools/testing/selftests/pipe/.gitignore
index 0e76a99b7c23..4396dd6946ce 100644
--- a/tools/testing/selftests/pipe/.gitignore
+++ b/tools/testing/selftests/pipe/.gitignore
@@ -3,3 +3,4 @@ pipe_fault
 pipe_fuse
 pipe_integrity
 pipe_splice_users
+pipe_user_limits
diff --git a/tools/testing/selftests/pipe/Makefile b/tools/testing/selftests/pipe/Makefile
index 9a73116d8107..9c3d97381bdc 100644
--- a/tools/testing/selftests/pipe/Makefile
+++ b/tools/testing/selftests/pipe/Makefile
@@ -4,7 +4,8 @@
 
 CFLAGS += -O2 -Wall -pthread $(KHDR_INCLUDES)
 
-TEST_GEN_PROGS := pipe_bench pipe_fault pipe_fuse pipe_integrity pipe_splice_users
+TEST_GEN_PROGS := pipe_bench pipe_fault pipe_fuse pipe_integrity
+TEST_GEN_PROGS += pipe_splice_users pipe_user_limits
 LOCAL_HDRS += pipe_util.h
 LOCAL_HDRS += fuse_stall.h
 
diff --git a/tools/testing/selftests/pipe/pipe_user_limits.c b/tools/testing/selftests/pipe/pipe_user_limits.c
new file mode 100644
index 000000000000..a05763e24f9b
--- /dev/null
+++ b/tools/testing/selftests/pipe/pipe_user_limits.c
@@ -0,0 +1,257 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * fs.pipe-user-pages-hard and fs.pipe-user-pages-soft limit the pages that
+ * the pipes of an unprivileged user may hold. The pipe that a task splices
+ * through when it wasn't given one is empty between any two splices. Test
+ * that it isn't charged to the user and that it doesn't make a splice() or
+ * a sendfile() fail.
+ *
+ * The test needs root to set the limits. The checks run as an unprivileged
+ * user.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <grp.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/sendfile.h>
+#include <sys/stat.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+
+#include "../kselftest_harness.h"
+
+#define HARD_LIMIT	"/proc/sys/fs/pipe-user-pages-hard"
+#define SOFT_LIMIT	"/proc/sys/fs/pipe-user-pages-soft"
+/* A user that has no pipes. */
+#define TEST_UID	54321
+#define FILE_SIZE	100
+/* A pipe has 16 buffers, or 2 once its user is above the soft limit. */
+#define PIPE_PAGES	16
+#define PIPE_MIN_PAGES	2
+
+static int read_limit(const char *path, char *val, size_t size)
+{
+	ssize_t n;
+	int fd;
+
+	fd = open(path, O_RDONLY);
+	if (fd < 0)
+		return -1;
+	n = read(fd, val, size - 1);
+	close(fd);
+	if (n <= 0)
+		return -1;
+	val[n] = 0;
+	return 0;
+}
+
+static int write_limit(const char *path, const char *val)
+{
+	ssize_t n;
+	int fd;
+
+	fd = open(path, O_WRONLY);
+	if (fd < 0)
+		return -1;
+	n = write(fd, val, strlen(val));
+	close(fd);
+	return n == (ssize_t)strlen(val) ? 0 : -1;
+}
+
+FIXTURE(limits)
+{
+	char hard[32], soft[32];
+	char in[64], out[64];
+	bool saved;
+};
+
+FIXTURE_SETUP(limits)
+{
+	char data[FILE_SIZE];
+	int fd;
+
+	if (geteuid())
+		SKIP(return, "needs root");
+	if (read_limit(HARD_LIMIT, self->hard, sizeof(self->hard)) ||
+	    read_limit(SOFT_LIMIT, self->soft, sizeof(self->soft)))
+		SKIP(return, "no pipe-user-pages limits");
+	self->saved = true;
+
+	snprintf(self->in, sizeof(self->in), "/tmp/pipe_user_limits.in.%d", getpid());
+	snprintf(self->out, sizeof(self->out), "/tmp/pipe_user_limits.out.%d", getpid());
+	memset(data, 'l', sizeof(data));
+	fd = open(self->in, O_WRONLY | O_CREAT | O_TRUNC, 0644);
+	ASSERT_GE(fd, 0);
+	ASSERT_EQ(write(fd, data, sizeof(data)), sizeof(data));
+	close(fd);
+	fd = open(self->out, O_WRONLY | O_CREAT | O_TRUNC, 0666);
+	ASSERT_GE(fd, 0);
+	ASSERT_EQ(fchmod(fd, 0666), 0);
+	close(fd);
+}
+
+FIXTURE_TEARDOWN(limits)
+{
+	if (!self->saved)
+		return;
+	write_limit(HARD_LIMIT, self->hard);
+	write_limit(SOFT_LIMIT, self->soft);
+	unlink(self->in);
+	unlink(self->out);
+}
+
+/* Run @fn as the unprivileged user. Returns what it returned. */
+static int as_user(int (*fn)(const char *in, const char *out),
+		   const char *in, const char *out)
+{
+	int status;
+	pid_t pid;
+
+	pid = fork();
+	if (pid < 0)
+		return -1;
+	if (!pid) {
+		if (setgroups(0, NULL) || setresgid(TEST_UID, TEST_UID, TEST_UID) ||
+		    setresuid(TEST_UID, TEST_UID, TEST_UID))
+			_exit(100);
+		_exit(fn(in, out));
+	}
+	if (waitpid(pid, &status, 0) != pid || !WIFEXITED(status))
+		return -1;
+	return WEXITSTATUS(status);
+}
+
+/* The user's one pipe is all the hard limit allows. Splicing into it works. */
+static int hard_into_pipe(const char *in, const char *out)
+{
+	int p[2], q[2], file;
+	char c;
+
+	if (pipe(p))
+		return 1;
+	/* The limit is in force so there is no second pipe. */
+	if (pipe(q) != -1 || errno != ENFILE)
+		return 2;
+	file = open(in, O_RDONLY);
+	if (file < 0)
+		return 3;
+	if (splice(file, NULL, p[1], NULL, FILE_SIZE, 0) != FILE_SIZE)
+		return 4;
+	if (lseek(file, 0, SEEK_SET))
+		return 5;
+	if (sendfile(p[1], file, NULL, FILE_SIZE) != FILE_SIZE)
+		return 6;
+	if (read(p[0], &c, 1) != 1 || c != 'l')
+		return 7;
+	return 0;
+}
+
+static int hard_into_pipe_twice(const char *in, const char *out)
+{
+	int p[2], file, status;
+	pid_t pid;
+
+	if (pipe(p))
+		return 1;
+	/* Another task of the user with its own private pipe. */
+	pid = fork();
+	if (pid < 0)
+		return 2;
+	if (!pid) {
+		file = open(in, O_RDONLY);
+		if (file < 0)
+			_exit(3);
+		_exit(splice(file, NULL, p[1], NULL, FILE_SIZE, 0) == FILE_SIZE ? 0 : 4);
+	}
+	if (waitpid(pid, &status, 0) != pid || !WIFEXITED(status))
+		return 5;
+	if (WEXITSTATUS(status))
+		return WEXITSTATUS(status);
+	file = open(in, O_RDONLY);
+	if (file < 0)
+		return 6;
+	return splice(file, NULL, p[1], NULL, FILE_SIZE, 0) == FILE_SIZE ? 0 : 7;
+}
+
+TEST_F(limits, hard_splice_into_pipe)
+{
+	char val[32];
+
+	if (!self->saved)
+		SKIP(return, "not set up");
+	snprintf(val, sizeof(val), "%d", PIPE_PAGES);
+	ASSERT_EQ(write_limit(SOFT_LIMIT, "0"), 0);
+	ASSERT_EQ(write_limit(HARD_LIMIT, val), 0);
+	ASSERT_EQ(as_user(hard_into_pipe, self->in, self->out), 0);
+	ASSERT_EQ(as_user(hard_into_pipe_twice, self->in, self->out), 0);
+}
+
+/* sendfile() between two files doesn't need space under the limit either. */
+static int hard_between_files(const char *in, const char *out)
+{
+	int p[2], src, dst;
+
+	if (pipe(p))
+		return 1;
+	src = open(in, O_RDONLY);
+	dst = open(out, O_WRONLY);
+	if (src < 0 || dst < 0)
+		return 2;
+	if (sendfile(dst, src, NULL, FILE_SIZE) != FILE_SIZE)
+		return errno == ENOMEM ? 3 : 4;
+	return 0;
+}
+
+TEST_F(limits, hard_sendfile_between_files)
+{
+	char val[32];
+
+	if (!self->saved)
+		SKIP(return, "not set up");
+	snprintf(val, sizeof(val), "%d", PIPE_PAGES);
+	ASSERT_EQ(write_limit(SOFT_LIMIT, "0"), 0);
+	ASSERT_EQ(write_limit(HARD_LIMIT, val), 0);
+	ASSERT_EQ(as_user(hard_between_files, self->in, self->out), 0);
+}
+
+/* A splice doesn't use up any of what the soft limit leaves for new pipes. */
+static int soft_budget(const char *in, const char *out)
+{
+	int p[2], q[2], r[2], s[2], file;
+
+	if (pipe(p) || pipe(q))
+		return 1;
+	if (fcntl(q[1], F_GETPIPE_SZ) != PIPE_PAGES * getpagesize())
+		return 2;
+	file = open(in, O_RDONLY);
+	if (file < 0)
+		return 3;
+	if (splice(file, NULL, p[1], NULL, FILE_SIZE, 0) != FILE_SIZE)
+		return 4;
+	/* Three pipes are within the limit, the fourth one isn't. */
+	if (pipe(r) || pipe(s))
+		return 5;
+	if (fcntl(r[1], F_GETPIPE_SZ) != PIPE_PAGES * getpagesize())
+		return 6;
+	if (fcntl(s[1], F_GETPIPE_SZ) != PIPE_MIN_PAGES * getpagesize())
+		return 7;
+	return 0;
+}
+
+TEST_F(limits, soft_budget)
+{
+	char val[32];
+
+	if (!self->saved)
+		SKIP(return, "not set up");
+	snprintf(val, sizeof(val), "%d", 3 * PIPE_PAGES);
+	ASSERT_EQ(write_limit(HARD_LIMIT, "0"), 0);
+	ASSERT_EQ(write_limit(SOFT_LIMIT, val), 0);
+	ASSERT_EQ(as_user(soft_budget, self->in, self->out), 0);
+}
+
+TEST_HARNESS_MAIN

-- 
2.53.0


