Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6B0F606A324
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 04:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqdodIYK
Received: by kanga.kvack.org (Postfix)
	id 23C5E6B05D7; Sun,  6 Dec 2026 23:42:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C6466B05D8; Sun,  6 Dec 2026 23:42:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F332B6B05D9; Sun,  6 Dec 2026 23:42:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A5A016B05D7
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:42:50 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E278EA7EE9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:49 +0000 (UTC)
X-FDA: 85515941658.01.A35CFF3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 43EE4C0002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:48 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iqdodIYK;
	spf=pass (imf22.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796618568;
	b=ecjEXX6QKRVjvs7t7KcQ5PlLCxUkJ60qwYauNvH+d0W0blm5UyCz1PlTkrWrjCaC02P47F
	ihRSKUV0RBXD5BqHuS6jZ716AN7W+Kv4vN+XSqAUidtrFgwsywwbgrj6aHnL6Bvua+Za/D
	4mo5KFbuCR4BB1Vj/IDMeGIsLiItCRI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796618568;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bESCIwxwx/F2j1uRu7oW24uuLRvWGVTyU/4Y6ePa0ZA=;
	b=NTBlF5PGqW72lxH5ne66/+4g5wtsOsaKIqgf5AzvsNK48730+a5LLjThvlxdie2sKevN06
	RjjxQ6pcFF2BVuQuyJoQiUjzXsYAz/RiInFwL8eeotMWGzlfFnSKlAkn+KRx7LA6Nw+KRD
	XsMO6qKiAql0ZHAiRjlmsp6fydBonIQ=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iqdodIYK;
	spf=pass (imf22.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id A4C3861C64;
	Mon,  7 Dec 2026 04:42:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9FA0E1F0093B;
	Mon,  7 Dec 2026 04:42:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796618567;
	bh=bESCIwxwx/F2j1uRu7oW24uuLRvWGVTyU/4Y6ePa0ZA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iqdodIYKOFdxFL12PSfrWn9yMXnOm9co7KbhEkcWwb5Cn005PyawRo1WBN6/cnOjW
	 0iRJUzW1Txt2OsV+wE4yAqmtFoX+Rj6Yn6pGGihsPsA99AlMYmIK+rsSpsvdLticI8
	 OZb94FGfaQn+fhrhpYoZcGVsPg9vcNtRg+w4Pti+ofjoTOT5mds2NP+5lM8DWs2Oqf
	 k1xHtTTtT837UnnsYE2EWto3edXHgnpI1sUPTTgzbKGjjbqWikyr0ACBR16pSIRmK3
	 XV8S+CHcpOTi+G8U0Jtid9yhg3QBQwf/47zWCNiQ6kfRuQwW7E5/f5zDMmuRgmEfgT
	 Xz+Vjiv5r0dPg==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: Jarkko Sakkinen <jarkko@kernel.org>,
	bpf@vger.kernel.org,
	containers@lists.linux.dev,
	linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>,
	Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: [RFC PATCH v11 28/29] docs: Include runfd kernel-doc in the userspace API manual
Date: Mon,  7 Dec 2026 06:40:41 +0200
Message-ID: <20261207044042.3902629-29-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207044042.3902629-1-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: cb31w5mizhxzg6xd9zzfxtjdz7mer5yt
X-Rspam-User:
X-Rspamd-Queue-Id: 43EE4C0002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796618568-926256
X-HE-Meta: U2FsdGVkX19QPpcHKHi67vuVlisUKZZ6w4+ggN1FgUdL0D1GiItGVnPP8Nl8az8BTbkiIQuU2sk6wEN4HZ/WOYKwLfxEqhRhC2hY16nWjSnHGlQZEmQo5/+7sPSWJC4nNVZgerXZCgY8b2nkT/14SjV7MJHMKq6FFDlygvlfxmaq9y92NInS5e9/ilnEGmp4tkOSuaHZ3ASAIf81vAycMRWyIojzDvmv2djrnO8D9VMOklg09cbxj7tcHRS4CttomAxydASpnhG5auErcYPmGqGKWjV9y/034WHd/56OfCUIMDphn4g5SlWpJsh0GbpT+SM3nbNaEgViMy7hoRVefX0ec54B00b8jateSbPlKC/RbnNbePU4HAMMiUN/ED56dL4eMfXzYqrJmv/Hskh+sN8++D9k2xxfwJ4Ni8zLpkYi60B+SspP42FwOZxXzZmRSpV/4VRHv4bewUk8/UP7PqE2dT+DNBZ/VJnqadEC3asZW+hPO7MoODZzph617wX0I/HXJ2U1op6vQWYzYFlr0cRjbLcjlpFDjxVDSHneN5K331Uj4mzVIXV/IkbxZgmfde/qtFZNIVRqegwvzBK/l3T7pmeu6COew4ZCtkjg38IZnbSXYeanevGpORee8KGnP6TS3VXok/VnuTIaoZyep12mwlcOEHqkwv1P6P+f36R1eowtnMLVuLvn6Xk0fmbEBLsIxyMupQ4+HcaMvwJnGwOUD6IdjGhwec3a+xKh3lllkxxKWhoTYeu1nPEyHZQc+sNq+H1wbdCTiieM7xgzjB9a/rdRP4mZhnPAOD9d2HvWX0XJIZ1Ko3NhS/xi7W+wIz9EpIeXSY0p3KNHyv0M+i7IWw2vbQJKF0n7vzgCEA3EnSEp/8aQyMXzyWUFPDt7inwnQbKYRF+cuJaopNcPXJj433e/i/44cqg1uRm+tuB4kOqATb27Bllij1X2NkoOXtqr6IivQisXII9SmW+
 Sbvpj9Zb
 7AkSIxOEwb8aEEWPz2dcUZonkWXj64RW7SIb+zXVfPDcCjrm+iwXDztmf9iai+8eIY/VDjYQ0Q8sW+Rqk98C5wKaTm8wWB6yK3Btx5dHrq9vMBRkmnh8WGn2q2jqrYs4N7/8n1RMx5BF9olbiq04jEhoNnbwC2KHGBq9K3LB9eNX2NviJtIOP4oS/8yt0BlP/O0EPH+Ii1XKAJ5R/rH0KHOb92IRwR1kHvoIfnkJBojdzcd43txjXrQrVBXThF0VHuLp1DZsDaxHJCkCWB2eJ6yqHxC0kH90CDM0VBJR9l0BX6/ppkUSJT6LzrdpADh43ZqAPB0Q2T4CCPY2VpgZ22V0ua62uzhe+p4pEYUOdvqhv17GoeCwIlzvmsEOdPk5cY5DtKnzguA4c0HVMi53MkQjiGtCxPHdRvsI0bDzNltYKsiJ8/6eRL7nosAX5DSZH7PNGt4IXgbRsGZLbFtvsEvRM+Hoozig1NYo0UP41IO9YJvVjjcaW82qjucXND7+sknjY7OFsiygLxAadqPgfpGncKYRbRWUG4MbUEuG+KEP1BOs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a page that pulls in the existing runfd kernel-doc, describes how
NS_SET_IDMAP, FSCONFIG_SET_RUNFD and MOVE_MOUNT_T_MNTNS are used to set
up a run, and link it from the userspace API index.

Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
 Documentation/userspace-api/index.rst       |   1 +
 Documentation/userspace-api/runfd-example.c | 128 ++++++++
 Documentation/userspace-api/runfd.rst       | 336 ++++++++++++++++++++
 3 files changed, 465 insertions(+)
 create mode 100644 Documentation/userspace-api/runfd-example.c
 create mode 100644 Documentation/userspace-api/runfd.rst

diff --git a/Documentation/userspace-api/index.rst b/Documentation/userspace-api/index.rst
index a68b1bea57a8..01972f764ffc 100644
--- a/Documentation/userspace-api/index.rst
+++ b/Documentation/userspace-api/index.rst
@@ -17,6 +17,7 @@ System calls
    :maxdepth: 1
 
    unshare
+   runfd
    futex2
    ebpf/index
    ioctl/index
diff --git a/Documentation/userspace-api/runfd-example.c b/Documentation/userspace-api/runfd-example.c
new file mode 100644
index 000000000000..3810e2f87858
--- /dev/null
+++ b/Documentation/userspace-api/runfd-example.c
@@ -0,0 +1,128 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/mount.h>
+#include <linux/nsfs.h>
+#include <linux/runfd.h>
+#include <linux/sched.h>
+#include <signal.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/sendfile.h>
+#include <sys/syscall.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+/* <linux/wait.h> conflicts with the libc wait flags. */
+#ifndef P_RUNFD
+#define P_RUNFD 4
+#endif
+
+static long check(long ret, const char *what)
+{
+	if (ret < 0) {
+		perror(what);
+		exit(EXIT_FAILURE);
+	}
+	return ret;
+}
+
+static void install_init(int root_fd)
+{
+	int src = check(open("/proc/self/exe", O_RDONLY | O_CLOEXEC), "open self");
+	int dst = check(openat(root_fd, "init", O_WRONLY | O_CREAT | O_EXCL |
+			     O_CLOEXEC, 0755), "create /init");
+	ssize_t n;
+
+	do {
+		n = sendfile(dst, src, NULL, 1 << 20);
+	} while (n > 0 || (n < 0 && errno == EINTR));
+	check(n, "copy /init");
+	check(close(dst), "close /init");
+	check(close(src), "close self");
+}
+
+int main(int argc, char **argv)
+{
+	struct userns_idmap_extent uid = {
+		.lower_first = geteuid(),
+		.count = 1,
+	};
+	struct userns_idmap_extent gid = {
+		.lower_first = getegid(),
+		.count = 1,
+	};
+	struct userns_idmap ids = {
+		.nr_uid_extents = 1,
+		.nr_gid_extents = 1,
+		.uid_extents = (uintptr_t)&uid,
+		.gid_extents = (uintptr_t)&gid,
+	};
+	struct clone_args args = {
+		.flags = CLONE_INTO_RUNFD,
+		.exit_signal = SIGCHLD,
+	};
+	int run_fd, user_fd, mnt_fd, fs_fd, root_fd;
+	siginfo_t info = {};
+	int status;
+	pid_t pid;
+	long ret;
+
+	if (argc == 2 && !strcmp(argv[1], "--init")) {
+		if (getpid() != 1)
+			return EXIT_FAILURE;
+		puts("Hello from PID 1");
+		return EXIT_SUCCESS;
+	}
+
+	run_fd = check(syscall(__NR_runfd, RUNFD_AUTOKILL), "runfd");
+	user_fd = check(ioctl(run_fd, RUNFD_GET_NSFD, CLONE_NEWUSER), "user ns");
+	check(ioctl(user_fd, NS_SET_IDMAP, &ids), "NS_SET_IDMAP");
+	check(close(user_fd), "close user ns");
+
+	fs_fd = check(syscall(__NR_fsopen, "tmpfs", FSOPEN_CLOEXEC), "fsopen");
+	check(syscall(__NR_fsconfig, fs_fd, FSCONFIG_SET_RUNFD, NULL, NULL,
+		      run_fd), "FSCONFIG_SET_RUNFD");
+	check(syscall(__NR_fsconfig, fs_fd, FSCONFIG_CMD_CREATE, NULL, NULL, 0),
+	      "FSCONFIG_CMD_CREATE");
+	root_fd = check(syscall(__NR_fsmount, fs_fd, FSMOUNT_CLOEXEC, 0),
+			"fsmount");
+	check(close(fs_fd), "close fs context");
+	install_init(root_fd);
+	mnt_fd = check(ioctl(run_fd, RUNFD_GET_NSFD, CLONE_NEWNS), "mount ns");
+	check(syscall(__NR_move_mount, root_fd, "", mnt_fd, "/",
+		      MOVE_MOUNT_F_EMPTY_PATH | MOVE_MOUNT_T_MNTNS), "move_mount");
+	check(close(root_fd), "close root mount");
+	check(close(mnt_fd), "close mount ns");
+
+	args.runfd = run_fd;
+	pid = check(syscall(__NR_clone3, &args, sizeof(args)), "clone3");
+	if (!pid) {
+		execl("/init", "init", "--init", (char *)NULL);
+		perror("exec /init");
+		_exit(127);
+	}
+
+	do {
+		ret = syscall(__NR_waitid, P_RUNFD, run_fd, &info, WEXITED, NULL);
+	} while (ret < 0 && errno == EINTR);
+	check(ret, "waitid(P_RUNFD)");
+	do {
+		ret = waitpid(pid, &status, 0);
+	} while (ret < 0 && errno == EINTR);
+	check(ret, "reap init");
+	check(close(run_fd), "close runfd");
+
+	if (info.si_pid != pid || info.si_code != CLD_EXITED ||
+	    !WIFEXITED(status) || info.si_status != WEXITSTATUS(status)) {
+		fputs("Unexpected init status\n", stderr);
+		return EXIT_FAILURE;
+	}
+	printf("Run exited with status %d; init reaped\n", info.si_status);
+	return info.si_status;
+}
diff --git a/Documentation/userspace-api/runfd.rst b/Documentation/userspace-api/runfd.rst
new file mode 100644
index 000000000000..a00f8b29a704
--- /dev/null
+++ b/Documentation/userspace-api/runfd.rst
@@ -0,0 +1,336 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+===========
+runfd uAPI
+===========
+
+Overview
+========
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: Overview
+
+The manager sets up the run from the outside. Its own credentials, root
+directory and namespaces never change, so a multi-threaded manager can drive
+the whole setup without helper processes.
+
+runfd(2) allocates the following namespaces for each run:
+
+=========  ========================================  ===========
+Namespace  Initial state                             Replaceable
+=========  ========================================  ===========
+user       owned by the caller, no ID mappings       no
+mount      empty                                     no
+PID        new, no processes                         no
+UTS        new                                       yes
+IPC        new                                       yes
+network    new                                       yes
+cgroup     new                                       yes
+time       new, if ``CONFIG_TIME_NS`` is enabled     yes
+=========  ========================================  ===========
+
+Replaceable namespaces can be swapped for existing ones with
+``RUNFD_SHARE_NSFD`` before the run starts. It fails with ``-EBUSY`` while
+``FSCONFIG_SET_RUNFD`` is binding a filesystem context to the run.
+
+Lifecycle
+=========
+
+A run moves through four states:
+
+==================  =====================================================
+State               Meaning
+==================  =====================================================
+``RUNFD_NEW``       Being set up. No process has entered the run.
+``RUNFD_STARTING``  The first clone3(2) is creating init.
+``RUNFD_RUNNING``   Init is running. Other processes can join.
+``RUNFD_DEAD``      Init has exited and the PID namespace has been reaped.
+==================  =====================================================
+
+A run returns from ``RUNFD_STARTING`` to ``RUNFD_NEW`` only if creating init
+fails. The operations on a run depend on its state:
+
+============================  ===========  ========  ========  ============
+Operation                     NEW          STARTING  RUNNING   DEAD
+============================  ===========  ========  ========  ============
+``RUNFD_SHARE_NSFD``          yes          -EBUSY    -EBUSY    -EBUSY
+``RUNFD_GET_NSFD``, PID       -ESRCH       -ESRCH    yes       -ESRCH
+``RUNFD_GET_NSFD``, others    yes          yes       yes       yes
+``clone3(CLONE_INTO_RUNFD)``  starts init  waits     joins     -ESRCH
+``pidfd_send_signal()``       -ESRCH       -ESRCH    yes       -ESRCH
+``waitid(P_RUNFD)``           -ECHILD      waits     waits     exit status
+``poll()``                    none         none      none      ``EPOLLHUP``
+============================  ===========  ========  ========  ============
+
+Setting up a run
+================
+
+A run is set up and started in the following steps:
+
+1. Create the run with runfd(2).
+2. Optionally, replace namespaces with ``RUNFD_SHARE_NSFD``.
+3. Install ID mappings with ``NS_SET_IDMAP``.
+4. Create filesystems with ``FSCONFIG_SET_RUNFD`` and fsmount(2).
+5. Install the root mount and other mounts with ``MOVE_MOUNT_T_MNTNS``.
+6. Start init with ``clone3(CLONE_INTO_RUNFD)``.
+
+ID mappings
+-----------
+
+The user namespace of a new run has no ID mappings. Instead of writing
+``/proc/<pid>/uid_map`` and ``/proc/<pid>/gid_map`` of a helper task, the
+manager installs them on the user namespace descriptor::
+
+    run_fd = runfd(RUNFD_AUTOKILL);
+    userns_fd = ioctl(run_fd, RUNFD_GET_NSFD, CLONE_NEWUSER);
+
+    struct userns_idmap_extent ext = {
+            .first = 0,
+            .lower_first = 1000,
+            .count = 1,
+    };
+    struct userns_idmap map = {
+            .nr_uid_extents = 1,
+            .nr_gid_extents = 1,
+            .uid_extents = (__u64)(uintptr_t)&ext,
+            .gid_extents = (__u64)(uintptr_t)&ext,
+    };
+
+    ioctl(userns_fd, NS_SET_IDMAP, &map);
+
+``NS_SET_IDMAP`` works as follows:
+
+- All requested UID, GID and project ID mappings are validated before any
+  changes are made. If any mapping fails, no mapping or setgroups policy
+  changes. Each type of mapping can be set only once; omitted types are
+  left unchanged.
+- Installing a GID mapping denies setgroups(2) unless the request includes
+  ``USERNS_SETGROUPS_ALLOWED`` and setgroups(2) has not already been denied.
+- The caller must be in the run's user namespace or its parent, and must have
+  ``CAP_SYS_ADMIN`` in the run's user namespace. The normal user namespace
+  mapping restrictions, including authorization of the parent IDs, apply.
+
+An unprivileged manager can therefore pass ``userns_fd`` over ``SCM_RIGHTS``
+to a privileged helper in the parent user namespace, which installs mappings
+the manager is not allowed to install itself.
+
+Filesystems
+-----------
+
+A filesystem context is bound to a run with ``FSCONFIG_SET_RUNFD``. The
+superblock is then created for the run, even though the manager has not
+entered it::
+
+    fs_fd = fsopen("tmpfs", FSOPEN_CLOEXEC);
+    fsconfig(fs_fd, FSCONFIG_SET_RUNFD, NULL, NULL, run_fd);
+    fsconfig(fs_fd, FSCONFIG_CMD_CREATE, NULL, NULL, 0);
+    root_fd = fsmount(fs_fd, FSMOUNT_CLOEXEC, 0);
+
+A bound context uses the user and network namespaces of the run. The
+following filesystems can be bound:
+
+==========  ==========================================================
+Filesystem  Notes
+==========  ==========================================================
+tmpfs
+ramfs
+devpts      Never reserves ptys for the host. ``ptmx`` is owned by root
+            of the run, if mapped. ``uid=`` and ``gid=`` must be mapped
+            in the run.
+proc        Uses the run's PID namespace, which must be a descendant of
+            the caller's PID namespace. ``pidns=`` is rejected.
+mqueue      Uses the run's IPC namespace.
+==========  ==========================================================
+
+For proc and mqueue, the user namespace owning the PID or IPC namespace
+becomes the user namespace of the context, and the caller must also have
+``CAP_SYS_ADMIN`` in it.
+
+A caller with ``CAP_SYS_ADMIN`` in its own mount namespace can also bind
+filesystems that support being mounted into a user namespace from outside
+it, such as nfs.
+
+``FSCONFIG_SET_RUNFD`` is only accepted on a fresh fsopen(2) context. Pass
+``NULL`` for both key and value, and the run fd as the last argument. Once
+parameter parsing has begun, even if the filesystem rejected the parameter,
+or the context has left the creation phase, it is too late to bind it.
+A successful bind also prevents rebinding.
+
+===============  ==========================================================
+Error            Cause
+===============  ==========================================================
+``-EBADF``       Either nonnegative fd is not open.
+``-EBUSY``       The context is no longer in a phase that allows binding.
+``-EINVAL``      Invalid arguments or descriptor types, or a proc PID
+                 namespace outside the caller's PID namespace subtree.
+``-EPERM``       No ``CAP_SYS_ADMIN`` in the run's user namespace or in
+                 the different user namespace selected by the filesystem.
+``-EOPNOTSUPP``  The kernel or filesystem does not support binding to a run,
+                 or the filesystem cannot be rebound to the run.
+===============  ==========================================================
+
+If validation fails before the kernel resets the context, the context is
+unchanged. If filesystem initialization or namespace selection fails after
+that reset, discard the context and start again with fsopen(2).
+
+A caller without ``CAP_SYS_ADMIN`` in its own mount namespace is restricted:
+
+- fsopen(2) succeeds only for filesystems in the table above and does not
+  load filesystem modules.
+- The context rejects every command other than ``FSCONFIG_SET_RUNFD`` with
+  ``-EPERM`` until the context is bound.
+
+fsmount(2) on a bound context works as follows:
+
+- The caller must have ``CAP_SYS_ADMIN`` in the user namespace of the
+  context.
+- ``FSMOUNT_NAMESPACE`` is rejected with ``-EINVAL``.
+- The detached mount is owned by the user namespace of the context and
+  records the run's mount namespace as its origin. Ordinary move_mount(2)
+  can attach it in the caller's current mount namespace, even outside the
+  run, subject to the usual mount permission checks. With
+  ``MOVE_MOUNT_T_MNTNS``, the origin must match either the destination
+  or the caller's current mount namespace. The caller must have
+  ``CAP_SYS_ADMIN`` in the user namespace owning the destination mount
+  namespace.
+
+Mounts
+------
+
+The mount namespace of a new run is empty. move_mount(2) with
+``MOVE_MOUNT_T_MNTNS`` takes the mount namespace descriptor as ``to_dfd`` and
+populates it without entering it::
+
+    mntns_fd = ioctl(run_fd, RUNFD_GET_NSFD, CLONE_NEWNS);
+
+    move_mount(root_fd, "", mntns_fd, "/",
+               MOVE_MOUNT_F_EMPTY_PATH | MOVE_MOUNT_T_MNTNS);
+    move_mount(AT_FDCWD, "/usr", mntns_fd, "usr",
+               MOVE_MOUNT_T_MNTNS | MOVE_MOUNT_CLONE);
+
+``to_pathname`` selects where the mount is attached:
+
+=================  =========================================================
+``to_pathname``    Effect
+=================  =========================================================
+``"/"``            Installs the root mount of the run. Fails with ``-EBUSY``
+                   once the root mount is installed, and with ``-EINVAL``
+                   together with ``MOVE_MOUNT_BENEATH``.
+relative path      Resolved beneath the root mount of the run. Fails with
+                   ``-ENOENT`` until the root mount is installed.
+absolute path      Fails with ``-EINVAL``.
+=================  =========================================================
+
+``MOVE_MOUNT_CLONE`` selects the source:
+
+- Without it, the source must be a detached mount tree, such as one returned
+  by fsmount(2) or by open_tree(2) with ``OPEN_TREE_CLONE``.
+- With it, the source is a path in the caller's mount namespace. The tree is
+  cloned recursively into the run, without requiring ``CAP_SYS_ADMIN`` in the
+  caller's mount namespace.
+
+``MOVE_MOUNT_CLONE`` is valid only together with ``MOVE_MOUNT_T_MNTNS``.
+
+Further rules:
+
+- The caller must have ``CAP_SYS_ADMIN`` in the user namespace of the run.
+- ``MOVE_MOUNT_T_EMPTY_PATH`` and ``MOVE_MOUNT_SET_GROUP`` are rejected with
+  ``-EINVAL``.
+- A source mount namespace owned by an ancestor or unrelated user namespace
+  is treated as foreign. The attached tree's mount flags are locked as in a
+  less privileged mount namespace. Individual locked mounts cannot be
+  unmounted inside the run. With ``MOVE_MOUNT_CLONE``, clones of shared
+  mounts in a foreign source tree become slaves of their source.
+- ``MOVE_MOUNT_T_MNTNS`` remains available after the run has started, so
+  mounts can be added to a running run.
+
+Starting and supervising a run
+==============================
+
+Once the root mount is installed, ``clone3(CLONE_INTO_RUNFD)`` starts init as
+PID 1 of the run. Before that, it fails with ``-ENOENT``. Later calls create
+additional processes in the running run.
+
+The following example uses itself as a static init program. It copies the
+executable from ``/proc/self/exe`` into a detached tmpfs, installs that mount
+as the run's root, then starts and reaps init. With procfs mounted on the host,
+build it against the headers from this kernel and run it::
+
+    make headers_install INSTALL_HDR_PATH=/tmp/runfd-uapi
+    cc -static -Wall -Wextra -I/tmp/runfd-uapi/include \
+        Documentation/userspace-api/runfd-example.c -o /tmp/runfd-example
+    /tmp/runfd-example
+
+.. literalinclude:: runfd-example.c
+   :language: c
+
+``waitid(P_RUNFD)`` reports the run's exit status without reaping init. To
+reap init, its parent must still wait for the child separately. For any
+later children started from outside the run, their parents must reap them
+without waiting for run exit or poll hangup first: PID namespace teardown
+waits for them to be reaped. Use ``CLONE_AUTOREAP`` for those children if
+their individual exit status is not needed.
+
+The run fd supports the following operations:
+
+==============================  ============================================
+Operation                       Effect
+==============================  ============================================
+``clone3(CLONE_INTO_RUNFD)``    Starts init, or creates a process in the
+                                running run.
+``waitid(P_RUNFD)``             Reports the exit status of init without
+                                consuming it.
+``pidfd_send_signal()``         Attempts delivery once per thread group.
+                                Success may mean only partial delivery.
+``poll()``                      Reports ``EPOLLHUP`` once the run is dead.
+``close()``                     Kills init on the final close, if the run
+                                was created with ``RUNFD_AUTOKILL``.
+==============================  ============================================
+
+API reference
+=============
+
+runfd()
+-------
+
+.. kernel-doc:: kernel/runfd.c
+   :identifiers: sys_runfd
+
+.. kernel-doc:: include/uapi/linux/runfd.h
+   :identifiers: runfd_flags
+
+Lifecycle states
+----------------
+
+.. kernel-doc:: kernel/runfd.c
+   :identifiers: runfd_state
+
+RUNFD_GET_NSFD
+--------------
+
+.. kernel-doc:: include/uapi/linux/runfd.h
+   :doc: RUNFD_GET_NSFD
+
+RUNFD_SHARE_NSFD
+----------------
+
+.. kernel-doc:: include/uapi/linux/runfd.h
+   :doc: RUNFD_SHARE_NSFD
+
+CLONE_INTO_RUNFD
+----------------
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: CLONE_INTO_RUNFD
+
+P_RUNFD
+-------
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: P_RUNFD
+
+pidfd_send_signal()
+-------------------
+
+.. kernel-doc:: kernel/runfd.c
+   :doc: pidfd_send_signal
-- 
2.47.3


