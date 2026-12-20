Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ABF3B606A337
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 21:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qR+j0MeN
Received: by kanga.kvack.org (Postfix)
	id 3066D6B05B5; Sun, 20 Dec 2026 16:41:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B5D06B05B6; Sun, 20 Dec 2026 16:41:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 157006B05B7; Sun, 20 Dec 2026 16:41:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D37AF6B05B5
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:41:33 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 43DAF8128C
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:33 +0000 (UTC)
X-FDA: 85565683266.03.9CFD5A9
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf12.hostedemail.com (Postfix) with ESMTP id 5CF7F40009
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:31 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=qR+j0MeN;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797802891;
	b=QwVkzr9WogWvmvYaeYj5lQjnfDkLcFIBQoaDOIp7LU61xQsGXZxWFaho/iXYId3+t/Fob9
	l7h0zic98Dw3elz8wdG3W6hOYeuETU8S2CaWooECK/Y4gt9swl+ZibOn5gZlA60G1W4e9w
	sW35mGDlfFXBDR9TOndMRpu545hUHQA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797802891;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UF4Z3uzsHJyt7kfedSE9CSsTtHMO6/xancBw6AMP9s4=;
	b=2U42e7taKuJISw90BTLwXLC0uT6eT4NK7KHY2DNgx6qiwlASUVnUUZ+Suyhdr4LIaic8Fu
	a2peLL0TpW5fIJW0zP/0ZZzOESixgekvds/eONekZGp7GFou+Qdx96lhElpuSJxDgwZ7uQ
	0nK9CD5ZB98ZP3YFIH+7qHS8Qun93LE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=qR+j0MeN;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so35773085e9.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802890; x=1798407690; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UF4Z3uzsHJyt7kfedSE9CSsTtHMO6/xancBw6AMP9s4=;
        b=qR+j0MeN7zObjp/ZfbzmknyBpIVOyhbnZux9LUYyp2Z69/oSF+p9Pn/qJbmn4i9erG
         JCGTMsEmyCurVdPrEQe4Jfre+xdGlB3tVe40rVxPSuRP/gRZBUodF7RpAoCK6S0eVIaY
         iV6MlM0IOlxNkF5Iyds9dTea3KZrZBrrpPnxM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802890; x=1798407690;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UF4Z3uzsHJyt7kfedSE9CSsTtHMO6/xancBw6AMP9s4=;
        b=1nyDRMEZ3R5NQlOHD5j8RgA7JkBPBe2XvKQiXeNxXtGdOKuYPdr/fNZXkvfXYkpG8j
         G1T3d4FMvokNTn/FaJxGrLw5SB5hWMQAn4UcqlgRwtxsraTGK1CVEpW66UNPEZoQ5tHY
         GYRTs52E9PFONmqo6tlJJvjCsAMxIEQDRlN+LdL/P30jEr/piWAskqPJ8c+0JTjyLwVr
         Pj9FAxYSmVL7stZOwbfc2P1fgayBYyztxyxBuGWuBz0zMS3DBtE+UnI/cv7gd9OjE8WT
         TwNmjJOlwaJevcVun3XOFh66s7TXObKSa2po3HYRYxH2Mv2ee1kDaqIfM566D6PA4f7+
         QDvg==
X-Forwarded-Encrypted: i=1; AL+hErHRC3ifDj5y2xD0mWT1E72re9UL6jqHo1rQQvNwG5duEQpkwK7Fu7lYSs8vsqFCMOjDRShos8c2tw==@kvack.org
X-Gm-Message-State: AB4q+uGXMweYeFvFjnTgbAZXqmsE7NPpJYgPTPJc+U+WWOIt6ZLQdTNs
	DCjttM9GAivN8VMI2iyfJeN1eLt+PUCPWGQPsPjrdPH1bKMgTZcFMgAvzB2m+G8KjtE=
X-Gm-Gg: AZFdTZezZdBsaUax4qInWsmP6dYgVJGbfZCGwm95lnrznNjr9ZuqkJBjFGttF6yBTCl
	G4wJIhG0XjCaIya+KP1qxuKtCjeWqqm6zFsFTG4MLwxGRq3ugYd/DyCbSxtz9JoqNcNd1uGIiMI
	5o9dfB6OXVFEQa7/LOm4+SnSIeEv7w+6hC4FfhpMDdk8LYau2mtviKsrxrERQojopgUc1frqiOm
	Cwj5IKHz6eCObzCAZrmhlyTPe4QIXs1G02qNg8kipCA38MoOoMRvZ/ihIVhkJD6mmYMWlfdU5Pn
	aQeGIW57Ttom7FuyHTo3iJXn2PbZHzp71UU/NcI6nDbtaEGCbAWbco7KG17lJ0Gg+ageazTNrsJ
	4E3Rv1pIfKhJO+dw1ipObUQ2n7nDrbi7YLpiw1mCWC+NtH6ax3+uCyIUUJqNKf9P46FdKXVky3d
	Y/EN+ON/eWWkqKriuJaVWZfS43BnG1IPCofY7g7WI4UAWqQKAUyeeGwBIBWSK4H+b9wj4k8pmPS
	UHlQ3HWlPVXFApaBzod4zTllgZ5y+NPfZdVi+3fRnlzEdp72Rl6Qcy/7LKWAlKE0b/16skloKrA
	gH0NGgJ+AqA1wtUMDDIRumb49XI5wUE6FoqH1eaJCPQFVI90zh1kIYmIxr6VCiflqqBHQrq+9RG
	ldBMglGTm0souhSUAe5MMDDqiJK1r05u9aDPuJEj2ldD9JJ550+0tV5Uu7HmvV27BPmPZ+2+/f5
	lVT+4jLzwN1RxjyDcy/HITe1Zu+rEOkVxwo+BSfZToJ8v/LgRoAkroivfAU22qpoub8miF/Afp2
	qFLUEm+WvfE04MNfz9+UukIHpl1KIBy3QgimTbkyjjrjiwWaO6LxhIeA9owvkUt
X-Received: by 2002:a05:600c:8508:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdb28d6774mr74026145e9.28.1797802889860;
        Sun, 20 Dec 2026 13:41:29 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm108785945e9.15.2026.12.20.13.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:27 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:25 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 4/8] selftests/liveupdate: catch incorrect file accounting
 across kexec
Message-ID: <2d32f03a657786e0bd80ac64b6723c9ec1b9a1f0.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 5CF7F40009
X-Rspam-User:
X-Stat-Signature: i7xme41m8z8zjwyb7g79it548t8ar7fh
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797802891-466589
X-HE-Meta: U2FsdGVkX1+/39PuFuKwE9qORvaoo/9o55ecLCL3C6Ql2MFu3sgFGESZWH1sNg1SgMlWLzQtD9hn8fzHlduYXtfbnN3DOSqkSem/20BQA4C7DtbBgnvKLXeFFbzm/d+lLJbHINQXhyFgrSy8LwnDmpSx9046k7MGf/K8o5u/2mtDYhrcNoIxOC9tOcyrYYmw4JXMoXhMHq9PtZ+D0ORwsAqmiqllvegAWUmIhL3zru9AI1fFY9U2D1pWgsVH2ZsQew1yKEm+ZIMgZCRtcmM0mDsIgjG33ur/UssTnZyvOqJIlHfq2VPs+X5JCtELQ6+xlH38Guamlo8f+uNh/1eUTD47sj0+1Kw3JD2fTOs47FqwwUwcy+laWz9ETy/xkpxsyr7vQus9xvReVjDoNexiSL+vhX1Uu1hr+IBmPi/XQVl/ebCIoKtbEcrJvNnIVNjcanmZrAqS/krVuDSaScItzBtMA4qnliIJP5M+snuQdxoBxZTBhZGSvt7FdPetdrADEneSlbOw4/rPKc6DK//NrwlZg6EzT8gbuhHt/uutfLivCVno2G11n/qFW0FMK6YmZ2etQELRPPq9v/yvyJZwatC7sI4tg6SYRKVhAAPwIB0zlCjN9TNpXvng/kg+mvQu8Ve4D6yRc4jSi0v343Je0vt4684zVu5rxtz9ztUv/ZMzEEiuxBfpxLbDMYN2Y3fuxTJcxiX+SM0mxFRdF5sQTJezRkspoBQiNg+Y+EMXe6IYNNxYZIbdSRRIm2+6qYXSuYF4WKVCyDllpvQA9Kit+7BsutebnTpip4hDWx/a+f8M8/Khs1TfwLc+1X3afY9rCG7fVfc7lkMkks279Yx4SpsPRpenb/yiJKf5stKauVmKyAcWJJxP34oylShl1M4h5iiBVyGhOoQtJLxp4Xo9tfE4XzDgEs1tLGP17gJA5mr1uP2uLriyIoMDgMYjt3A+X+zgzD0H4B9t34aae3c
 Ci9KEa36
 a63V/Fq0QPLdm0io5rucGVaYXByCHKU2PNVaBWUInR6SQbHfRfpdKToDyiMI7fWofan/TouONAqai9PBAT0txVOp3wKGLlEN1XlWcp8cRp+g5lh7au6o5PVKdQTuO8VUsNdic3dUN+yvlUs3x+xxsN4WLVtus2XIbKA7/pQto2ZtuYoIYteNW0J43+5QhPgxRIUf+6LFcRx+ZsJI1ib7yRudttWEF9USe0W0P1s9Am7pgW5NmJug5E82UszbLcgwpvL6Qa7hIeQRO4k+8HQZpKg8nSRLmQ9yXQLzo5wSUbZQJHFEe0Me+smHWpRLfMjU9PfzT+Za2/YgDUHSmckDOtYA3s+sH9Zyx0vqvbwMqLk0lboJjKhpXvQNCmBjY4JfpuD2fXjx0rcUoWop7l+bOm1l5p8q6EoodTJNgrED84BRTEy+wN6koMbnAfegrjUfhly69XI4v/oa2xj+kdWoODijtMd/U9kTRkXbIHrJcgvNtqBD8SKm9he+K5+gaGVOLv4ObVy564Uz0lHAN+T9/vBCWTnqaW0y8KYg6xR+da/27IHUPftu/emCV7ahy9Wp//q2j6sTV5/c2UXd6ZYLqd2fU/vhm1p9Ji7PUOroi2DJbNeKlBLQVD6zT8R8B2A0Els5kOsUaJ8O6y+o=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Check that each retrieve is counted while the session is still open.
Finishing the session should count its unretrieved file as dropped,
while a file in an unclaimed session should still be held.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 tools/testing/selftests/liveupdate/init.c     |   5 +
 .../selftests/liveupdate/luo_handover_stats.c | 198 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
 5 files changed, 207 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/luo_handover_stats.c

diff --git a/tools/testing/selftests/liveupdate/Makefile b/tools/testing/selftests/liveupdate/Makefile
index 634211c66652..78a4419ff610 100644
--- a/tools/testing/selftests/liveupdate/Makefile
+++ b/tools/testing/selftests/liveupdate/Makefile
@@ -2,6 +2,7 @@
 
 TEST_GEN_PROGS += liveupdate
 
+TEST_GEN_PROGS_EXTENDED += luo_handover_stats
 TEST_GEN_PROGS_EXTENDED += luo_kexec_simple
 TEST_GEN_PROGS_EXTENDED += luo_multi_session
 TEST_GEN_PROGS_EXTENDED += luo_stress_sessions
diff --git a/tools/testing/selftests/liveupdate/init.c b/tools/testing/selftests/liveupdate/init.c
index fb08bd58b9b9..31bd8f0ec3a9 100644
--- a/tools/testing/selftests/liveupdate/init.c
+++ b/tools/testing/selftests/liveupdate/init.c
@@ -37,6 +37,11 @@ static int mount_filesystems(void)
 		return -1;
 	}
 
+	if (mount("sysfs", "/sys", "sysfs", 0, NULL) < 0) {
+		fprintf(stderr, "INIT: Failed to mount sysfs\n");
+		return -1;
+	}
+
 	return 0;
 }
 
diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
new file mode 100644
index 000000000000..c465a938ec99
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -0,0 +1,198 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+
+#include <fcntl.h>
+#include <limits.h>
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+#include <libliveupdate.h>
+
+#define LUO_DIR "/sys/kernel/liveupdate/"
+
+#define SESSION_CLAIMED "stats-claimed"
+#define SESSION_UNCLAIMED "stats-unclaimed"
+
+#define MFD_RETRIEVED_TOKEN 0x51
+#define MFD_DROPPED_TOKEN 0x52
+#define MFD_UNCLAIMED_TOKEN 0x53
+
+#define MFD_RETRIEVED_DATA "retrieved before finish"
+#define MFD_DROPPED_DATA "never retrieved"
+#define MFD_UNCLAIMED_DATA "session never retrieved"
+
+#define STATE_SESSION_NAME "handover_stats_state"
+#define STATE_MEMFD_TOKEN 997
+
+/* The first open starts deserialization. */
+static char state_before_open[16];
+
+static void read_luo(const char *name, char *buf, size_t len)
+{
+	char path[128];
+	ssize_t n;
+	int fd;
+
+	snprintf(path, sizeof(path), LUO_DIR "%s", name);
+	fd = open(path, O_RDONLY);
+	if (fd < 0)
+		fail_exit("open %s", path);
+
+	n = read(fd, buf, len - 1);
+	if (n < 0)
+		fail_exit("read %s", path);
+	close(fd);
+
+	/* A full buffer could hide the rest of a malformed value */
+	if ((size_t)n == len - 1)
+		ksft_exit_fail_msg("%s is longer than %zu bytes\n", path,
+				   len - 2);
+
+	buf[n] = '\0';
+	if (n > 0 && buf[n - 1] == '\n')
+		buf[n - 1] = '\0';
+}
+
+static void expect_state(const char *state, const char *expected)
+{
+	if (strcmp(state, expected))
+		ksft_exit_fail_msg("state is '%s', expected '%s'\n", state,
+				   expected);
+}
+
+static unsigned long long read_number(const char *name)
+{
+	unsigned long long val = 0;
+	char buf[32];
+	char *p;
+
+	read_luo(name, buf, sizeof(buf));
+	for (p = buf; *p >= '0' && *p <= '9'; p++) {
+		if (val > (ULLONG_MAX - (*p - '0')) / 10)
+			break;
+		val = val * 10 + (*p - '0');
+	}
+	if (p == buf || *p)
+		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
+				   LUO_DIR, name, buf);
+	return val;
+}
+
+static void expect_count(const char *name, unsigned long long expected)
+{
+	unsigned long long val = read_number(name);
+
+	if (val != expected)
+		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
+				   expected);
+}
+
+static void expect_counts(long retrieved, long dropped)
+{
+	char state[16];
+
+	read_luo("incoming/state", state, sizeof(state));
+	expect_state(state, "deserialized");
+
+	/* Three sessions, including the one carrying the test stage. */
+	expect_count("incoming/sessions/count", 3);
+	expect_count("incoming/files/count", 4);
+	expect_count("incoming/files/retrieved", retrieved);
+	expect_count("incoming/files/failed", 0);
+	expect_count("incoming/files/dropped", dropped);
+}
+
+static void run_stage_1(int luo_fd)
+{
+	int claimed_fd, unclaimed_fd;
+
+	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
+	expect_state(state_before_open, "none");
+	expect_count("incoming/sessions/count", 0);
+	expect_count("incoming/files/count", 0);
+
+	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
+
+	ksft_print_msg("[STAGE 1] Preserving two memfds in '%s'...\n",
+		       SESSION_CLAIMED);
+	claimed_fd = luo_create_session(luo_fd, SESSION_CLAIMED);
+	if (claimed_fd < 0)
+		fail_exit("luo_create_session for '%s'", SESSION_CLAIMED);
+	if (create_and_preserve_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
+				      MFD_RETRIEVED_DATA) < 0)
+		fail_exit("create_and_preserve_memfd for token %#x",
+			  MFD_RETRIEVED_TOKEN);
+	if (create_and_preserve_memfd(claimed_fd, MFD_DROPPED_TOKEN,
+				      MFD_DROPPED_DATA) < 0)
+		fail_exit("create_and_preserve_memfd for token %#x",
+			  MFD_DROPPED_TOKEN);
+
+	ksft_print_msg("[STAGE 1] Preserving one memfd in '%s'...\n",
+		       SESSION_UNCLAIMED);
+	unclaimed_fd = luo_create_session(luo_fd, SESSION_UNCLAIMED);
+	if (unclaimed_fd < 0)
+		fail_exit("luo_create_session for '%s'", SESSION_UNCLAIMED);
+	if (create_and_preserve_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
+				      MFD_UNCLAIMED_DATA) < 0)
+		fail_exit("create_and_preserve_memfd for token %#x",
+			  MFD_UNCLAIMED_TOKEN);
+
+	close(luo_fd);
+	daemonize_and_wait();
+}
+
+static void run_stage_2(int luo_fd, int state_session_fd)
+{
+	int claimed_fd, mfd, stage;
+
+	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
+	expect_state(state_before_open, "pending");
+	expect_counts(0, 0);
+
+	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
+	if (stage != 2)
+		fail_exit("Expected stage 2, but state file contains %d", stage);
+
+	/* The retrieve must count before the session finishes. */
+	expect_counts(1, 0);
+
+	ksft_print_msg("[STAGE 2] Retrieving one of the two memfds in '%s'...\n",
+		       SESSION_CLAIMED);
+	claimed_fd = luo_retrieve_session(luo_fd, SESSION_CLAIMED);
+	if (claimed_fd < 0)
+		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
+
+	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
+				       MFD_RETRIEVED_DATA);
+	if (mfd < 0)
+		fail_exit("restore_and_verify_memfd for token %#x",
+			  MFD_RETRIEVED_TOKEN);
+	close(mfd);
+	expect_counts(2, 0);
+
+	ksft_print_msg("[STAGE 2] Finishing '%s'...\n", SESSION_CLAIMED);
+	if (luo_session_finish(claimed_fd) < 0)
+		fail_exit("luo_session_finish for '%s'", SESSION_CLAIMED);
+	close(claimed_fd);
+
+	expect_counts(2, 1);
+
+	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
+	if (luo_session_finish(state_session_fd) < 0)
+		fail_exit("luo_session_finish for state session");
+	close(state_session_fd);
+
+	/* Finishing the state session must not drop anything. */
+	expect_counts(2, 1);
+
+	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
+}
+
+int main(int argc, char *argv[])
+{
+	read_luo("incoming/state", state_before_open, sizeof(state_before_open));
+
+	return luo_test(argc, argv, STATE_SESSION_NAME,
+			run_stage_1, run_stage_2);
+}
diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index 834da0594fd7..4f99a8160c85 100755
--- a/tools/testing/selftests/liveupdate/run-vmtests.sh
+++ b/tools/testing/selftests/liveupdate/run-vmtests.sh
@@ -16,6 +16,7 @@ failed=0
 skipped=0
 
 TEST_NAMES=(
+	"luo_handover_stats"
 	"luo_kexec_simple"
 	"luo_multi_session"
 	"luo_stress_files"
diff --git a/tools/testing/selftests/liveupdate/vmtest.sh b/tools/testing/selftests/liveupdate/vmtest.sh
index 70a8d978077a..eaab277eb978 100755
--- a/tools/testing/selftests/liveupdate/vmtest.sh
+++ b/tools/testing/selftests/liveupdate/vmtest.sh
@@ -150,6 +150,7 @@ function mkinitrd() {
 	cat > "$workspace_dir/cpio_list_inner" <<EOF
 dir /dev 0755 0 0
 dir /proc 0755 0 0
+dir /sys 0755 0 0
 dir /debugfs 0755 0 0
 nod /dev/console 0600 0 0 c 5 1
 file /init $workspace_dir/init 0755 0 0
@@ -162,6 +163,7 @@ EOF
 	cat > "$workspace_dir/cpio_list" <<EOF
 dir /dev 0755 0 0
 dir /proc 0755 0 0
+dir /sys 0755 0 0
 dir /debugfs 0755 0 0
 nod /dev/console 0600 0 0 c 5 1
 file /init $workspace_dir/init 0755 0 0
-- 
2.56.1


