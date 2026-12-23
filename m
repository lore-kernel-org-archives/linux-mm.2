Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B0FDF606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 17:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=knSrpJ47
Received: by kanga.kvack.org (Postfix)
	id E0FB36B05BB; Wed, 23 Dec 2026 12:14:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC1196B05BC; Wed, 23 Dec 2026 12:14:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD6E16B05BD; Wed, 23 Dec 2026 12:14:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4E9066B05BB
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 12:14:27 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 7C67E1A0641
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:14:26 +0000 (UTC)
X-FDA: 85575896532.21.D82203E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id CA8651C0012
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:14:24 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=knSrpJ47;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798046065;
	b=78CVpbaRvnL2nd+hQvN51asrfkjEdXgurryFn9nRZAOnMQvnVHTVBITliaxjmVgQiwGCf5
	gQfFtWr83zNLCA3KbSrcx85w5zQmx0GVrl69uBbjC6okSQCmbJ99/pnKXA6tCaluUAqlvW
	n0bRtGRNVJi/5oLBM6uV3fQmsUlBELg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798046065;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AtXrN4E8NjhvRSVC5z1O6d0vUSEYsfct57MMXjKQRNw=;
	b=NQpAooh0Gt1UAAhkuOcYJX/9SumPjH6y0ZF04IL/S+DCx0j53yMv389QYZM8iI17d5lRjv
	vCckKldLQ6cqUCbRl+vve4anzDpA/Oa1vXrffTqBbiji3uiufsFvdRNMNSzFKMZyfqRb0U
	00av1R8CHef8C1sJ5WnwVI301k65Q1A=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=knSrpJ47;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A221544F54;
	Wed, 23 Dec 2026 17:14:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 899891F00AE7;
	Wed, 23 Dec 2026 17:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046064;
	bh=AtXrN4E8NjhvRSVC5z1O6d0vUSEYsfct57MMXjKQRNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=knSrpJ4761vK5mVGa/fXvM0ZeIOL/FGY7X2vFfv9Mxsom/acEebco/clqrpiCGiYp
	 eBCHZheosnw6Mg9uph394M0+oEe6li0maZEygE9b89YGzcBCdnAs5LVe+S1DYN9gfi
	 FzKuVHElQ5TG2UU+uIfl48HZ6wVLAu9mIq7Dct1ATHyM1GsrsSaLqzqn+KjIruRJLl
	 1lt/yk96jzQrsaJxD+tutAzJ1I+p/NmsU++SyIGOdraAeD/0MX/F1om15I/JzGr2+r
	 hb7cwe9FxkEq/7e0FUJ61bbx+aDwnl7L+KuS9B/5yR8P5lp+5ol2voVgAbFtRXjR+B
	 Ehu+mdjucSghQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	corbet@lwn.net,
	linux-api@vger.kernel.org,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org
Cc: graf@amazon.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: [PATCH v7 6/6] selftests: liveupdate: Test LIVEUPDATE_SESSION_FREEZE across kexec
Date: Wed, 23 Dec 2026 12:14:00 -0500
Message-ID: <20261223171414.2923988-7-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223171414.2923988-1-tatashin@kernel.org>
References: <20261223171414.2923988-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CA8651C0012
X-Stat-Signature: uzxf9yuhuxe17w5dp5fctifxaef1mh9s
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798046064-251971
X-HE-Meta: U2FsdGVkX1/8HtlW5Cp+szFgROwc5IM55By8PFadKu0NuyGs+/6znbjFD6tcnAdK7ywgT4Ue7OaVomK/y1rabHoF1294C7jmJ/ARF/CjZgds7v0OjZhO8u5thv+ZwOVH4Eo5ZTCnlqH8IA5c6B//eLSakAz0IXBU2uVHaq2jvln+THrJwo/AnXT6M2whODyBO/ataSBmGKO9wkYchFIn0OdDDPnXCytVzSuoCCOj077vYV93MTveIIEF59H4sGkNKB5VIE2DYkmeiQzYcNLnIx1G1wno+OVBOBc0Uq37qKzMj5H3iNX0ZxSXv+V/s6CxhlvWjTuoeVKxXhZidWv9pWInWNDG31Anv7UNeUZykZ8n5ExZYPs/+AIZENbCGTplxVpBF3dL5Jgt5MAV0O5VDmG9qQfCtIvBPUCT/LSxMqr6Qa6Q6EtAlfb5FVJN2D1qkm087JzZFqCXVKMXQ6vxxKtonxSfvGC4iYAIH0TCwbiVNcO/dsJpXSIy2DUdDn8VXxhOFadyVEd+5QhjHVwYnzzTe0q1xbW4gv+zjRJ0F0TGRmpaD/jjeh748DJ2Zv4vqxyQ+yla0jSyOH+I+aWCfQvMGZKl/SUT/0nZDwTDFgMqxHRAq6mPzER9oJyx77sOAQrfGdm4OdsDSpHIsGWMQFy3K7Fl8KLtOVXiERj9mQodw96eDts0MQB4x020pX4CRU0C9Pi83eoEvyDRhWmaiq+eyuQBgzBEZSFKdZUdWRIly4brC4ynf1AByMb0SB7ynqFlnzYf+k+MjtckwuJCH0IDhjIVi19+xtlj+vWQ+k0HVBZEdrhLp4C8bmAGZ/BetF9NWgzFtVS3VkpbgQjWjlz2UdZP54YLATRrsVpWVwwVCFs1iOzWPHnqWx4LqBJT/26Un6wg7HmYiAKiuFXwYEb35kh5AehRyHfvNbW0R/YHsrl0Mm6KBtxfWjH9H/lxnRBLaJon1Rt3Q1e1utb
 LNP09YuL
 m4EwopatwXsywRBGnmhl0pZTlFih8uDV/IC8XBcEPbLrIOtaw4nT7sXzIM8CKUZlnnsK0pz7AedsOTUhBsBfipIkcZ5ZHQbLRMe27tY/sO+DVByvcAQ0TkS9ssVnj3BJnp3IEUn5+ISfTVop7GI9uZaNpI8JTGflpeyLvVvkO5gD5fXAOjrvUsZJ4mRdAeoTVmsEs9pOc5Y3PjEinHmAZm8jTAbljppbirK9gHfKGmD5JO4kVi8/0gs0n41yEk0lgSFkMf7yJuUTE5WH+95+Rf2WsOpJd1KIXgfx/UuDR3tGDzM65Jv2OqSLCEkGWDX4Y0ECxxFlu+Xi8IxaeGGlhRh2WlwH8jpWzHI2MKQfWKQ48H1kfLqsCtLsCbqDysBVuUdcD9Y/to5kEsi6ct6yvpKm9fIz5O9Uw8aLiNTjglyCiRujXmONJIwGGrzBIIJiL7pbUdPOxeIy/ODgq1fhvs+6OmlFmC6IPQjWFboF0H7zWGspiVckLfBjvFBSt+QxdIGps
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Exercise both one-step and two-step commit in the multi-session VM
test. Check that a committed session rejects further freezes and new
files, and that closing it releases neither its name nor its memfds.

Change a memfd's position between FREEZE and COMMIT and check that
kexec restores the position captured by FREEZE, not the later one.

Verify across kexec that committed sessions and frozen sessions left
open are restored alongside automatically frozen sessions, while a
closed uncommitted session is not. Check that freezing an incoming
session returns -EINVAL.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../selftests/liveupdate/luo_multi_session.c  | 150 +++++++++++++++++-
 1 file changed, 148 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/luo_multi_session.c b/tools/testing/selftests/liveupdate/luo_multi_session.c
index aac24a5f5ce3..9fb16d2d456b 100644
--- a/tools/testing/selftests/liveupdate/luo_multi_session.c
+++ b/tools/testing/selftests/liveupdate/luo_multi_session.c
@@ -9,28 +9,103 @@
  * files.
  */
 
+#include <errno.h>
+#include <stdbool.h>
+#include <sys/mman.h>
+#include <unistd.h>
+
 #include <libliveupdate.h>
 
 #define SESSION_EMPTY_1 "multi-test-empty-1"
 #define SESSION_EMPTY_2 "multi-test-empty-2"
 #define SESSION_FILES_1 "multi-test-files-1"
 #define SESSION_FILES_2 "multi-test-files-2"
+#define SESSION_FROZEN_COMMIT "multi-test-frozen-commit"
+#define SESSION_CLOSED "multi-test-closed"
 
 #define MFD1_TOKEN 0x1001
 #define MFD2_TOKEN 0x2002
 #define MFD3_TOKEN 0x3003
+#define MFD_CLOSED_TOKEN 0x4004
+#define MFD_FROZEN_COMMIT_TOKEN 0x5005
+#define MFD_CHECK_TOKEN 0x6006
+#define MFD_EXTRA_TOKEN 0x7007
+
+#define MFD_FREEZE_POS 111
+#define MFD_COMMIT_POS 222
 
 #define MFD1_DATA "Data for session files 1"
 #define MFD2_DATA "First file for session files 2"
 #define MFD3_DATA "Second file for session files 2"
+#define MFD_CLOSED_DATA "Closed session data"
+#define MFD_FROZEN_COMMIT_DATA "Two-step frozen then committed data"
 
 #define STATE_SESSION_NAME "kexec_multi_state"
 #define STATE_MEMFD_TOKEN 998
 
+static void expect_error(int ret, int expected, const char *op, const char *name)
+{
+	if (ret != expected)
+		ksft_exit_fail_msg("%s '%s': expected %d, got %d\n",
+				   op, name, expected, ret);
+}
+
+/* COMMIT retains the session until reboot, so only test it in the VM. */
+static void commit_and_check(int luo_fd, int session_fd, const char *name,
+			     bool freeze_first)
+{
+	int mfd, extra_fd, check_fd;
+
+	/* Keep this memfd open to check ownership after closing the session. */
+	mfd = memfd_create("commit-check", 0);
+	if (mfd < 0 || luo_session_preserve_fd(session_fd, mfd, MFD_CHECK_TOKEN))
+		fail_exit("Failed to preserve check memfd for '%s'", name);
+
+	if (freeze_first) {
+		if (lseek(mfd, MFD_FREEZE_POS, SEEK_SET) != MFD_FREEZE_POS)
+			fail_exit("Set position before freezing '%s'", name);
+		if (luo_session_freeze(session_fd, 0))
+			fail_exit("Failed to freeze '%s'", name);
+		expect_error(luo_session_freeze(session_fd, 0), -EBUSY,
+			     "repeat freeze on", name);
+
+		/* COMMIT must not take a second snapshot. */
+		if (lseek(mfd, MFD_COMMIT_POS, SEEK_SET) != MFD_COMMIT_POS)
+			fail_exit("Change position after freezing '%s'", name);
+	}
+
+	if (luo_session_freeze(session_fd, LIVEUPDATE_SESSION_FREEZE_COMMIT))
+		fail_exit("Failed to commit '%s'", name);
+	expect_error(luo_session_freeze(session_fd, 0), -EBUSY,
+		     "freeze committed session", name);
+	expect_error(luo_session_freeze(session_fd, LIVEUPDATE_SESSION_FREEZE_COMMIT),
+		     -EBUSY, "repeat commit on", name);
+
+	extra_fd = memfd_create("extra", 0);
+	if (extra_fd < 0)
+		fail_exit("Failed to create extra memfd for '%s'", name);
+	expect_error(luo_session_preserve_fd(session_fd, extra_fd, MFD_EXTRA_TOKEN),
+		     -EBUSY, "add file to committed session", name);
+	close(extra_fd);
+	if (close(session_fd))
+		fail_exit("Failed to close committed session '%s'", name);
+
+	expect_error(luo_create_session(luo_fd, name), -EEXIST,
+		     "reuse session name", name);
+	check_fd = luo_create_session(luo_fd, "commit-check");
+	if (check_fd < 0)
+		fail_exit("Failed to create check session for '%s'", name);
+	expect_error(luo_session_preserve_fd(check_fd, mfd, MFD_CHECK_TOKEN),
+		     -EBUSY, "reuse memfd from committed session", name);
+	close(check_fd);
+	close(mfd);
+}
+
 /* Stage 1: Executed before the kexec reboot. */
 static void run_stage_1(int luo_fd)
 {
 	int s_empty1_fd, s_empty2_fd, s_files1_fd, s_files2_fd;
+	int s_frozen_commit_fd, s_closed_fd;
 
 	ksft_print_msg("[STAGE 1] Starting pre-kexec setup for multi-session test...\n");
 
@@ -57,8 +132,10 @@ static void run_stage_1(int luo_fd)
 		fail_exit("create_and_preserve_memfd for token %#x",
 			  MFD1_TOKEN);
 	}
+	if (luo_session_freeze(s_files1_fd, 0) < 0)
+		fail_exit("luo_session_freeze for '%s'", SESSION_FILES_1);
 
-	ksft_print_msg("[STAGE 1] Creating session '%s' with two memfds...\n",
+	ksft_print_msg("[STAGE 1] Creating session '%s' for single-step commit...\n",
 		       SESSION_FILES_2);
 
 	s_files2_fd = luo_create_session(luo_fd, SESSION_FILES_2);
@@ -72,6 +149,34 @@ static void run_stage_1(int luo_fd)
 		fail_exit("create_and_preserve_memfd for token %#x",
 			  MFD3_TOKEN);
 	}
+	commit_and_check(luo_fd, s_files2_fd, SESSION_FILES_2, false);
+
+	ksft_print_msg("[STAGE 1] Creating session '%s' for two-step freeze and commit...\n",
+		       SESSION_FROZEN_COMMIT);
+	s_frozen_commit_fd = luo_create_session(luo_fd, SESSION_FROZEN_COMMIT);
+	if (s_frozen_commit_fd < 0)
+		fail_exit("luo_create_session for '%s'", SESSION_FROZEN_COMMIT);
+	if (create_and_preserve_memfd(s_frozen_commit_fd,
+				      MFD_FROZEN_COMMIT_TOKEN,
+				      MFD_FROZEN_COMMIT_DATA) < 0) {
+		fail_exit("create_and_preserve_memfd for token %#x",
+			  MFD_FROZEN_COMMIT_TOKEN);
+	}
+	commit_and_check(luo_fd, s_frozen_commit_fd, SESSION_FROZEN_COMMIT, true);
+
+	ksft_print_msg("[STAGE 1] Creating frozen uncommitted session '%s' and closing FD...\n",
+		       SESSION_CLOSED);
+	s_closed_fd = luo_create_session(luo_fd, SESSION_CLOSED);
+	if (s_closed_fd < 0)
+		fail_exit("luo_create_session for '%s'", SESSION_CLOSED);
+	if (create_and_preserve_memfd(s_closed_fd, MFD_CLOSED_TOKEN,
+				      MFD_CLOSED_DATA) < 0) {
+		fail_exit("create_and_preserve_memfd for token %#x",
+			  MFD_CLOSED_TOKEN);
+	}
+	if (luo_session_freeze(s_closed_fd, 0) < 0)
+		fail_exit("luo_session_freeze for '%s'", SESSION_CLOSED);
+	close(s_closed_fd);
 
 	close(luo_fd);
 	daemonize_and_wait();
@@ -81,7 +186,9 @@ static void run_stage_1(int luo_fd)
 static void run_stage_2(int luo_fd, int state_session_fd)
 {
 	int s_empty1_fd, s_empty2_fd, s_files1_fd, s_files2_fd;
-	int mfd1, mfd2, mfd3, stage;
+	int s_frozen_commit_fd;
+	int mfd1, mfd2, mfd3, mfd_fc, stage;
+	off_t pos;
 
 	ksft_print_msg("[STAGE 2] Starting post-kexec verification...\n");
 
@@ -91,6 +198,11 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 			  stage);
 	}
 
+	ksft_print_msg("[STAGE 2] Verifying closed uncommitted session '%s' was not preserved...\n",
+		       SESSION_CLOSED);
+	expect_error(luo_retrieve_session(luo_fd, SESSION_CLOSED), -ENOENT,
+		     "retrieve closed uncommitted session", SESSION_CLOSED);
+
 	ksft_print_msg("[STAGE 2] Retrieving all sessions...\n");
 	s_empty1_fd = luo_retrieve_session(luo_fd, SESSION_EMPTY_1);
 	if (s_empty1_fd < 0)
@@ -108,6 +220,15 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	if (s_files2_fd < 0)
 		fail_exit("luo_retrieve_session for '%s'", SESSION_FILES_2);
 
+	s_frozen_commit_fd = luo_retrieve_session(luo_fd,
+						  SESSION_FROZEN_COMMIT);
+	if (s_frozen_commit_fd < 0)
+		fail_exit("luo_retrieve_session for '%s'",
+			  SESSION_FROZEN_COMMIT);
+
+	expect_error(luo_session_freeze(s_files2_fd, 0), -EINVAL,
+		     "freeze incoming session", SESSION_FILES_2);
+
 	ksft_print_msg("[STAGE 2] Verifying contents of session '%s'...\n",
 		       SESSION_FILES_1);
 	mfd1 = restore_and_verify_memfd(s_files1_fd, MFD1_TOKEN, MFD1_DATA);
@@ -128,6 +249,27 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 		fail_exit("restore_and_verify_memfd for token %#x", MFD3_TOKEN);
 	close(mfd3);
 
+	ksft_print_msg("[STAGE 2] Verifying contents of session '%s'...\n",
+		       SESSION_FROZEN_COMMIT);
+	mfd_fc = restore_and_verify_memfd(s_frozen_commit_fd,
+					  MFD_FROZEN_COMMIT_TOKEN,
+					  MFD_FROZEN_COMMIT_DATA);
+	if (mfd_fc < 0)
+		fail_exit("restore_and_verify_memfd for token %#x",
+			  MFD_FROZEN_COMMIT_TOKEN);
+	close(mfd_fc);
+
+	mfd_fc = luo_session_retrieve_fd(s_frozen_commit_fd, MFD_CHECK_TOKEN);
+	if (mfd_fc < 0)
+		fail_exit("Retrieve check memfd for '%s'", SESSION_FROZEN_COMMIT);
+	pos = lseek(mfd_fc, 0, SEEK_CUR);
+	if (pos < 0)
+		fail_exit("Read restored position");
+	if (pos != MFD_FREEZE_POS)
+		ksft_exit_fail_msg("Expected freeze position %d, got %lld\n",
+				   MFD_FREEZE_POS, (long long)pos);
+	close(mfd_fc);
+
 	ksft_print_msg("[STAGE 2] Test data verified successfully.\n");
 
 	ksft_print_msg("[STAGE 2] Finalizing all test sessions...\n");
@@ -147,6 +289,10 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 		fail_exit("luo_session_finish for '%s'", SESSION_FILES_2);
 	close(s_files2_fd);
 
+	if (luo_session_finish(s_frozen_commit_fd) < 0)
+		fail_exit("luo_session_finish for '%s'", SESSION_FROZEN_COMMIT);
+	close(s_frozen_commit_fd);
+
 	ksft_print_msg("[STAGE 2] Finalizing state session...\n");
 	if (luo_session_finish(state_session_fd) < 0)
 		fail_exit("luo_session_finish for state session");
-- 
2.98.0.rc2.307.g244b56dba8-goog


