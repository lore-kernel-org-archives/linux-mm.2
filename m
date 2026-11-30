Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 653AA606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 02:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=2P2ODwUh
Received: by kanga.kvack.org (Postfix)
	id E06106B05B3; Sun, 29 Nov 2026 21:35:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DDF876B05B4; Sun, 29 Nov 2026 21:35:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCBCD6B05B5; Sun, 29 Nov 2026 21:35:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 991976B05B3
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:35:43 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1FCBD16091C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:35:38 +0000 (UTC)
X-FDA: 85490219556.04.DC79623
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	by imf13.hostedemail.com (Postfix) with ESMTP id 78C0320002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:35:35 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=2P2ODwUh;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf13.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.223 as permitted sender) smtp.mailfrom=longwei27@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796006136;
	b=HuAiwkt9XGBqX5x6D+jLUwFrQGPR7nJ9HFH3eww05aTFgv6svlfgeDRtshL0rbYscTC0ZS
	0dOWlYlQHYIqLGV3KliNja2dO/gypcGP3CK8Xs3ESxWE9Xk5zItokiFvPEpGjmADRRzCTk
	g5NwKyWdIUCZlm+tIQH48fPpQjJtyBQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796006136;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+WVXZ6L1lJwDMNtPb0Fx5MDcr0JewDFS4VWbs2LS8Hw=;
	b=KwDgDPuUp0XpgFXDEJZJZmYTZViZ0JXIjg4Buuh0Ug0ZnDOc3B3gkZPYjAr/4zfCBxO8+V
	b8Dc100byl0RC7F7YMikRXocrFVkDAiExFHzDEjA655dGDwRDfXS3/nyTN8so6UN92qG7z
	2uy4wb/7wPRae1ZrsS1NWGKL/QlFi+s=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=2P2ODwUh;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf13.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.223 as permitted sender) smtp.mailfrom=longwei27@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=+WVXZ6L1lJwDMNtPb0Fx5MDcr0JewDFS4VWbs2LS8Hw=;
	b=2P2ODwUhtXcjGANc0sJwuDGb1UXRRBiIgLr3AyWnmBNaEZAkjboiPRyBeqNYamFjamYpVSsz3
	wHKS7tYx7BFwzJhE5N6zNsyXtKBGWUaZT+XzHVDuf/Cboe8u+UrNzFjyQGvV6bmXy4ppU++UU48
	mdrtxqVDr0mLkUOc87lEUsA=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jd7Qw1hQpzmV7D;
	Mon, 30 Nov 2026 10:35:04 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id E813640578;
	Mon, 30 Nov 2026 10:35:30 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Mon, 30 Nov 2026 10:35:30 +0800
From: Long Wei <longwei27@huawei.com>
To: <rppt@kernel.org>, <pasha.tatashin@soleen.com>, <pratyush@kernel.org>
CC: <shuah@kernel.org>, <akpm@linux-foundation.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>, Long Wei
	<longwei27@huawei.com>
Subject: [PATCH v2 2/2] selftests/liveupdate: add seal-after-preserve kexec test
Date: Mon, 30 Nov 2026 10:32:47 +0800
Message-ID: <20261130023247.2728481-3-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130023247.2728481-1-longwei27@huawei.com>
References: <20261130023247.2728481-1-longwei27@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 78C0320002
X-Stat-Signature: oqhqd8entc55gjwfwf77937hczwem56x
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796006135-234745
X-HE-Meta: U2FsdGVkX19VQ8p81Qp2pG5x6Eqam8li4z7gPsINyUUFDSWie/0jSYxz2rq7gmnHBulnmhkPPArs1JgYZt+GDEuSpeFOfGkXJ2YujPMML1+IYw4gp5JPGfn94vJyvfyZxXbJXWTTV0TVfJ3A0ugA3qFsL1nRafxOdh7pQAoca9ftM9XgtqciI9L5B7AhmHDlofhYEkAVZwdnmcaMK2kxFdCprVYwlwZWzCmcgFQPFhoWQKSIfylx5ALmX2uO9aCuMPaX9cIVwfLq7VKk+jsTY5ATl4xucd+/Yc+H0zbCC4+T7v6VCs7CkQNeDySbgP+1OsZap8uWyqyOYAQ5h5Ymj1YLG2n62KiTRiHGmr3z0lS+N7CvCHISi76Zplv8A7IR/qti8gJSDju3LiVkla9vsxP5xY9jOuReQULa/a397Ii6OYJvczzCkQZHdnEP0xBRRRMk1dSvP7VHlorObLFtdBXgxSpWTYt/RPrF++7R6Mtxpe0CxkbaoM55fz+Ynw+jd24MM+SLUvDxO+YzZNYktq+U7kg3JoUVdp96fu8+rhofQoQo4FTRMeOhbHAW3BaGzfqtC5UaYPpyQFNuyMBqSHYgo3bOAD1mzUDXios5rDYncBaw1P3eqFE7HUggP1BHbpwpbbJREbfOAHZK3mV0pl5Q4qbhkMswDob8kf4q6JAt2VSu1lo0b4tfKMPVovva406QLhCt0iLf4qePFSkphquAir8x8564zDvZzjoxXn/M2ESAh4niezKbdbkKRt/8HOmg22PA4chcffIOWpG/SIFdbvuYQDwqTaC4SRbQPtjkGS4jpWuWBV6q23siTc5WwmQgsFi48dCDAuctmgmSIHp8QSS4YZGQBwa59CopwNWDQx8tki1SX3zRKHhcRlP/KhXOKtp64S6oqeuJp7awVymBWSFWvSIymUbIFNzCSZffA5s0ekbTQe0eMfZEw34QK9eOLHEV3o4bJw6QYO6
 OLBWksWe
 tfu0qa2vtvEwBo5lUkjB1025STkIhbf7RXWnAzos7DDKgsbUNbjLtumWMtgAYy4BnvBbM2eMggMlFwntpqmqNuPUvVnsdf3F/CpwVNouOjAe7CARnMIunmOU1WJ0/Bm7ElQV6zHLHl64L44Ujfsffg9FcMOmuXYhq1pOubT25PIn3WwCb70h0gGlgR7JKEg0y9q1RfPKO4nBiNKsHryf8HyZg5Yi0SDB9AwDzoW7GLefKU/Ng4/4vZ5Ow0fmw3Yvea1h4jiJNbrFHYX3RIGBFR9US2sZ/kFBsUrIAHLgDPWlYq8fy67E5scHtyo3TMXCMtQh66HXo5f6W8vENaIeIWqzeh55AfuOskm6g8NZvsgOSUoPibI1W2/kOiHIXBTfAIILKYSaxP++6DDhz7JlUlpm21ipYKgb92hQP4zezM8d7EaJJElO1bL/t2CKQZHAWaX4V7/dsaegs5+zdbhMlinF6yQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add luo_seal_after_preserve, a kexec test that preserves an unsealed
memfd, adds F_SEAL_GROW *after* the preserve (which used to be silently
lost across the handover), and verifies after the kexec reboot that
both the data and the seal survived.

The test creates its own memfd instead of using the
create_and_preserve_memfd() helper because the helper creates the memfd
without MFD_ALLOW_SEALING, which makes it unsealable forever.  It is
registered in TEST_GEN_PROGS_EXTENDED and TEST_NAMES so it runs in the
vmtest CI.

Signed-off-by: Long Wei <longwei27@huawei.com>
---
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 .../liveupdate/luo_seal_after_preserve.c      | 170 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 3 files changed, 172 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/luo_seal_after_preserve.c

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 634211c66652..03bb09bb9867 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -6,6 +6,7 @@ TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
 TEST_GEN_PROGS_EXTENDED += luo_multi_session
 TEST_GEN_PROGS_EXTENDED += luo_stress_sessions
 TEST_GEN_PROGS_EXTENDED += luo_stress_files
+TEST_GEN_PROGS_EXTENDED += luo_seal_after_preserve
 
 TEST_FILES += do_kexec.sh
 
diff --git a/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
new file mode 100644
index 000000000000..19239a55ca37
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/luo_seal_after_preserve.c
@@ -0,0 +1,170 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/*
+ * Copyright (c) 2026, Huawei.
+ * Long Wei <longwei27@huawei.com>
+ *
+ * A selftest to validate that a seal added to a memfd with F_ADD_SEALS
+ * after the memfd is preserved is transferred across a kexec reboot.
+ *
+ * Note: the create_and_preserve_memfd() helper cannot be used here because
+ * it creates the memfd without MFD_ALLOW_SEALING, which makes the memfd
+ * unsealable forever.
+ */
+
+#include <errno.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <string.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+#include <libliveupdate.h>
+
+#ifndef F_ADD_SEALS
+#define F_ADD_SEALS 1033
+#endif
+#ifndef F_GET_SEALS
+#define F_GET_SEALS 1034
+#endif
+#ifndef F_SEAL_GROW
+#define F_SEAL_GROW 0x0004
+#endif
+#ifndef MFD_ALLOW_SEALING
+#define MFD_ALLOW_SEALING 0x0002U
+#endif
+
+/*
+ * 32-bit architectures using the generic syscall table only have
+ * __NR_fcntl64; 64-bit ones only have __NR_fcntl.
+ */
+#ifdef __NR_fcntl64
+#define LUO_FCNTL_NR __NR_fcntl64
+#else
+#define LUO_FCNTL_NR __NR_fcntl
+#endif
+
+#define STATE_SESSION_NAME "seal_after_preserve_state"
+#define STATE_MEMFD_TOKEN  0x1000
+
+#define TEST_SESSION_NAME  "seal_after_preserve_session"
+#define TEST_MEMFD_DATA    "seal-after-preserve"
+#define TEST_MEMFD_TOKEN   0x1001
+
+/* Unsealed, non-empty memfd open for sealing. */
+static int create_sealable_memfd(void)
+{
+	long page_size = getpagesize();
+	void *map = MAP_FAILED;
+	int mfd = -1, ret = -1;
+
+	mfd = memfd_create("seal_test", MFD_ALLOW_SEALING);
+	if (mfd < 0)
+		return -errno;
+
+	if (ftruncate(mfd, page_size)) {
+		ret = -errno;
+		close(mfd);
+		return ret;
+	}
+
+	map = mmap(NULL, page_size, PROT_WRITE, MAP_SHARED, mfd, 0);
+	if (map == MAP_FAILED) {
+		ret = -errno;
+		close(mfd);
+		return ret;
+	}
+	snprintf(map, page_size, "%s", TEST_MEMFD_DATA);
+	munmap(map, page_size);
+
+	return mfd;
+}
+
+/* Stage 1: Executed before the kexec reboot. */
+static void run_stage_1(int luo_fd)
+{
+	int session_fd, mfd, seals;
+
+	ksft_print_msg("[STAGE 1] Creating state file for next stage (2)...\n");
+	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
+
+	ksft_print_msg("[STAGE 1] Creating test session '%s'...\n",
+		       TEST_SESSION_NAME);
+	session_fd = luo_create_session(luo_fd, TEST_SESSION_NAME);
+	if (session_fd < 0)
+		fail_exit("luo_create_session");
+
+	ksft_print_msg("[STAGE 1] Preserving unsealed test memfd...\n");
+	mfd = create_sealable_memfd();
+	if (mfd < 0)
+		fail_exit("create unsealed sealable memfd");
+
+	if (luo_session_preserve_fd(session_fd, mfd, TEST_MEMFD_TOKEN))
+		fail_exit("preserve unsealed memfd");
+
+	if (syscall(LUO_FCNTL_NR, mfd, F_ADD_SEALS, F_SEAL_GROW) < 0)
+		fail_exit("F_ADD_SEALS(F_SEAL_GROW) after preserve");
+
+	seals = syscall(LUO_FCNTL_NR, mfd, F_GET_SEALS, 0);
+	if (seals < 0)
+		fail_exit("F_GET_SEALS");
+	if (!(seals & F_SEAL_GROW))
+		fail_exit("F_SEAL_GROW missing (F_GET_SEALS=0x%x)", seals);
+
+	ksft_print_msg("[STAGE 1] F_SEAL_GROW added after preserve (seals=0x%x).\n", seals);
+
+	close(luo_fd);
+	daemonize_and_wait();
+}
+
+/* Stage 2: Executed after the kexec reboot. */
+static void run_stage_2(int luo_fd, int state_session_fd)
+{
+	int session_fd, mfd, seals, stage;
+
+	ksft_print_msg("[STAGE 2] Starting post-kexec verification...\n");
+
+	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
+	if (stage != 2)
+		fail_exit("Expected stage 2, but state file contains %d", stage);
+
+	session_fd = luo_retrieve_session(luo_fd, TEST_SESSION_NAME);
+	if (session_fd < 0)
+		fail_exit("luo_retrieve_session");
+
+	ksft_print_msg("[STAGE 2] Restoring and verifying test memfd (token=%d)...\n",
+		       TEST_MEMFD_TOKEN);
+	mfd = restore_and_verify_memfd(session_fd, TEST_MEMFD_TOKEN,
+				       TEST_MEMFD_DATA);
+	if (mfd < 0)
+		fail_exit("restore_and_verify_memfd for test memfd");
+
+	seals = syscall(LUO_FCNTL_NR, mfd, F_GET_SEALS, 0);
+	if (seals < 0)
+		fail_exit("F_GET_SEALS");
+	if (!(seals & F_SEAL_GROW))
+		fail_exit("F_SEAL_GROW silently lost across kexec (seals=0x%x, expected 0x%x)",
+			  seals, F_SEAL_GROW);
+
+	ksft_print_msg("[STAGE 2] F_SEAL_GROW survived the kexec (seals=0x%x).\n", seals);
+
+	close(mfd);
+
+	if (luo_session_finish(session_fd) < 0)
+		fail_exit("luo_session_finish for test session");
+	close(session_fd);
+
+	ksft_print_msg("[STAGE 2] Finalizing state session...\n");
+	if (luo_session_finish(state_session_fd) < 0)
+		fail_exit("luo_session_finish for state session");
+	close(state_session_fd);
+
+	ksft_print_msg("\n--- SEAL-AFTER-PRESERVE KEXEC TEST PASSED ---\n");
+}
+
+int main(int argc, char *argv[])
+{
+	return luo_test(argc, argv, STATE_SESSION_NAME,
+			run_stage_1, run_stage_2);
+}
diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index c3d828cfd63b..fbc853d981db 100755
--- a/tools/testing/selftests/liveupdate/run-vmtests.sh
+++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
@@ -20,6 +20,7 @@ TEST_NAMES=(
 	"luo_multi_session"
 	"luo_stress_files"
 	"luo_stress_sessions"
+	"luo_seal_after_preserve"
 )
 
 function usage() {
-- 
2.43.0


