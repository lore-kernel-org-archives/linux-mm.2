Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96A2B606A6B7
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oBHj/beM
Received: by kanga.kvack.org (Postfix)
	id 98E0E6B05B7; Sat, 28 Nov 2026 13:27:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9659B6B05B8; Sat, 28 Nov 2026 13:27:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 854AB6B05B9; Sat, 28 Nov 2026 13:27:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DA02E6B05B7
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:27:41 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4E12F1206C0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:41 +0000 (UTC)
X-FDA: 85485361122.28.DA6FB3B
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	by imf31.hostedemail.com (Postfix) with ESMTP id 5F40E20004
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:39 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="oBHj/beM";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795890459;
	b=uS5Wbt0B23sDQ4cMfigyoamnop08lQ1x4VckCuPMAkDBwVOr28SWJ4E1FbxExM/wWUWL7W
	cJcgRYeOZU8Xf+ntc1rG5aR5i3yJXbhorunMzA59CckKerYCzLv4UGOuCv44gg4YHn5MlL
	v5UivMt3j54wNLInJ2xdo40LLDFgjT4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795890459;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kawPKo9GOsn7ib1uspphdvgJjD4iB3eiUmekg6Ai9Qk=;
	b=6tkzGPJjYsqzg9DL59lRLHyLJ39mbn50gk52dBKWmDBDowRPJ1B8jNm9xOZvWwY50wwT6X
	bdue/FluPr5ajOB9QX8CfIx3+gNzIjyxOA5ZTgr3SG8YALoH1Skw7EjPd1qOqSu9Y742+J
	eqh6mElD5mLDwgNcJlbE6bUBJ/wX/xY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="oBHj/beM";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf31.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4e2ec4b42so47198597b3.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890458; x=1796495258; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kawPKo9GOsn7ib1uspphdvgJjD4iB3eiUmekg6Ai9Qk=;
        b=oBHj/beMvyRkk60pYaEHLk/pU4/VQONnze2ZJHME3yelPMhF1eZ52L4wtF3zCywmpW
         E5xvh6hm6URjnLZG2dPMIM5ehEb8JeIBgOXLjkbr9ybB3WYfZt8G+jw3/UBb96dPThka
         zoxFtQZWKBEp09pFIKKbJkgYjGpRt5EvGjN1c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890458; x=1796495258;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kawPKo9GOsn7ib1uspphdvgJjD4iB3eiUmekg6Ai9Qk=;
        b=QERDToCJIUo/av5w4nZQ5RGeeBuiFzUCtUY035EhoJ7hi3EMvD0ouoz+/YpW7s0ggl
         mIgUQKh5tiX4VFr7LErNd3S7axdX9CDZQDmEw6CktgAILTMPFwNtZh5ihTl+ut/ojc1K
         +Z6n6DcqEBn8rhr1r0UKWRAWSveoIRMq/rYN3vJ40ajyFYncygu0fnNZO4gwJoreexwV
         d1OrGuAnTU/4f0ISLM23wA3e+w6BzHGTwhgEmu5eOB2YUOV23AtjaSwXN6kn4g8mU6bn
         Q+Eunp+I3dfs5hM5/fWS5WuT3mCgHXOtxCwjIxcIK30QYdFIQOvRsbPLpjTW/9lzR05t
         BMYw==
X-Forwarded-Encrypted: i=1; AL+hErF4gu78f3Baq9Q02FOppUp1dQLc3AmczTeV/ZexUbmtzthAkUwVjJmbkNqQJ/SjEV/1vd7S0KhNqQ==@kvack.org
X-Gm-Message-State: APuU4Z8OASTWuQy8hg/dd3Fm+rlvBbzl81GjIu1tcV1dhA3eZMWs+gOB
	FPdIoXPR3N6ZmtrMWM5FCSm+OQQgInVa7FQUWQonwcGDkT/AkBdEcmJgwTWSs67sK8Q=
X-Gm-Gg: AZFdTZcTCYVoZnpCdtUE71KaH3aKAVKq6Nn0ncK8U8FXT8mhRjB1E4OTSqAbbPKOY0a
	pHsTZ3fRWEN6MytsDhauz2O2BzusAiQEs0QXQ9WKGWhdsR1Gw1v7Y8NUDvIIEwidx6UxVXlxnum
	qN6GPe8wZelF2zYwcUwf49GS0nJ5qR5azFhreXdSuwKw4DDsNxfA3amKQr1FVorCOcCpHpB0BCe
	kcfFQqF6SyQnfVpDed4ElQ/mqXIOQ8lMJftCZW3zelSQ6gRk2iZ7SOm3DWtAMyIHY11CLyjShkS
	X/4sKQe4ZllQHV8puXa1GGo8CpbvyLRMIby9z2OBsQtsud+iV64MASQLyXwf7DvaGcqNf8/UbqM
	KrXjT50pXIOX6Ioj3eqkd3Vk3AQ5lXuaLN1tWZj7wrX3dtlc/GxgJKIXZDVMZUTgwZYTRrnBE6F
	CdZQ00xpX9bTmA+nDs1SK6i3ABm2KeYcTH3Vocump/ejmOctcqHgoJ8h8j0DDePCxj9260kDyei
	B2cNDSbwczMfhx+jdRdrhszW4UICSsyBcmCY0BpltXygGWi8+5SzicqQeCbV7+bHRSM5uiPYzwv
	ugHbTlUfyEGmO0mf9kqzhjNyGaEta21uPby3synVgR/ZgwX9PGe6WG2ORai3LtSYcTyS3YpfsV6
	JdUWBOjI3m3dFWamDlU3tSnykmIEXECLVdfhHWRZQyx44CXozbjs4p7KjrvpLWwiI+4hwRE3Zsq
	qeBBljs+nzZNIQCJcSbYlalacZP5N72qsHiFPLbVNdUY0CYrSg5w6gI5YvrZxzY7jcA1JkZTZlH
	4huJTAMMK2BjIA4QuruDcU=
X-Received: by 2002:a05:690c:c107:b0:8b5:4cff:d81f with SMTP id 00721157ae682-8b54cffe423mr67544027b3.42.1795890458520;
        Sat, 28 Nov 2026 10:27:38 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5201b8563sm107704837b3.5.2026.11.28.10.27.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:37 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:35 -0800
Message-ID: <d8ac1080dd0929e4dc31f9f60d9b5118dd587ec4.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 3/7] selftests/liveupdate: Catch incorrect file accounting
 across kexec
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    kernel-team@meta.com,
    Breno Leitao <leitao@debian.org>,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 5F40E20004
X-Stat-Signature: bxjzirphkrthxrfyzuyxqi1jxxek9h9q
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1795890459-40020
X-HE-Meta: U2FsdGVkX198WkQ1X2Xy3l+4fjly8WS8eub8a50BOx3WTEkJYAEBw4p3l1LBpsU13jO845uVP7uODwAD5JX4F03CJ1rI9UiJoAygrkuSvLmRh2CYKkSx4EHirg5kac03SPHhCvVQ3pFRXbxLYH0/fY+E0lZFmN6Kx6XeIGQk5bATuIjbu9byQJh67IU+AmFAVh99BSLzPI2YZdN97k0AFrZq8LgDe9iOND/1MrZmF6t4dqzBNpNMeG7orh/AxKlr4ljapIXiPWPx2qQk9QPgGNjpVjEpH4Qn/tVrAue86BupHMI2qaZMwEqwWKa5xrmJPtH5rFVH8ZEQZRcjUir/4YfOtR+paKVTeB07aSnbfbB2o3Cuy1CNWFQdTZb7FLV90zOS6ntB/hCSm+FtXZsNupng44CBxuYDjPlmw8/ZOO+IedSgDerrFic0QbLfv8oIo3q1qszs0u4ykh/KkdpJa/XFPBMoPGCdfGiRq5vy21Skpbl8ASjlGlUoZo986qVGo9HeefD1JjU7q9z4VLjP2LlOFcD46ezurcTbuVa436JATKo+fMHeFq+znxxDklnbXEwqQcy+b5G23pHC8ARm9ZbP7xcGLjYuHb/hydXCWGQT3ZSvh3xxPaWvdjK3tEpmKwW196ib8MRYU5w9mlMV2XzXXAuSRdpdX71/zCAcU+GQk1PsxE3eaCSETcVMtVQXqzmPdtdIBBore2nSFz744AKLh7WtclcS/heHlGJvQ9TOmoOzI7mk6l1O2dh0pTl8xtl7HiMfekBaznAnx/n0BnDHb+HHHEwsCxmci5B2lbs7QMsKW9sOWBaMotKd13LA5FMjOuKI8VDYPEwjC2g6iiZEspZK1xAlhX9U21T3hzP19DlWJB2idUggV0oEpduDUu1NuRfXix2E3FBiic4xCjmWtgg5uva7/YSRu1fppS/TenwAVEGxIRVyM/zhnULtiBUFMW43pRVuv+o+MdW
 VYY10Yx7
 Rr/QTaDBuz4KbysJRoEOgNZXwgp8YRey1ESw5IStDsuFqJtgw5SQ07uq+ikutfYOKBaseWqmAsLzXUdp3m5chOLkKJCNIeUykZgnVoaNPRz9BaELg1vWkNRqwkc1zpB70KTe9TgffNGCfcpt4G5klmdqsIcUyumsCeg50zoNt1F6u19t9ROM74+DYaCkuq2dGUds8TiJYWZtwTENSifAVfMNYRFFwGjOOhdpc3OrRAB90Ryc0rhsXA4MyBQl8lLmtRRno+FXOd+XWZ7QX8QRsQOn5ckG2xdQaxPPvzX2Z4b2BnZqoaoRQ9cSyRfwTz9dPdeUUnMKuUEPMFvYnUuNi1dHgBeTQDynW5x77epQ6Mar9v4OtEktAMbTdj28t+aAFZt7LwChxKFbpHHMsXJ00dv9X1HCpR31XBYrL8J+Xkad+SQP1E0QZa//xXxWLUs2Xyw3s4PttDG2JYeU3Bsdc168t6E2xdb4+BHRlkv5KF/ovtxHVWTVCoVwQQgVRgVymOh2lapAdMl09JZ3zm/Ywj/l+J2ZuUrxmPjg94RQcIbcU0pZmwz8uGCceuZ52+t2mslkSMNvBhxSCG7JBp540h9DqNLj2ThEtK0DFrhetnRPP9SS5ysIMJO761ed2MH4HFHGBIiY4QBIF04M=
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
index 000000000000..f18df79dda55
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
+#define INCOMING_DIR "/sys/class/misc/liveupdate/incoming/"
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
+static void read_incoming(const char *name, char *buf, size_t len)
+{
+	char path[128];
+	ssize_t n;
+	int fd;
+
+	snprintf(path, sizeof(path), INCOMING_DIR "%s", name);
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
+	read_incoming(name, buf, sizeof(buf));
+	for (p = buf; *p >= '0' && *p <= '9'; p++) {
+		if (val > (ULLONG_MAX - (*p - '0')) / 10)
+			break;
+		val = val * 10 + (*p - '0');
+	}
+	if (p == buf || *p)
+		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
+				   INCOMING_DIR, name, buf);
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
+	read_incoming("state", state, sizeof(state));
+	expect_state(state, "deserialized");
+
+	/* Three sessions, including the one carrying the test stage. */
+	expect_count("sessions", 3);
+	expect_count("files", 4);
+	expect_count("files_retrieved", retrieved);
+	expect_count("files_failed", 0);
+	expect_count("files_dropped", dropped);
+}
+
+static void run_stage_1(int luo_fd)
+{
+	int claimed_fd, unclaimed_fd;
+
+	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
+	expect_state(state_before_open, "none");
+	expect_count("sessions", 0);
+	expect_count("files", 0);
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
+	read_incoming("state", state_before_open, sizeof(state_before_open));
+
+	return luo_test(argc, argv, STATE_SESSION_NAME,
+			run_stage_1, run_stage_2);
+}
diff --git a/tools/testing/selftests/liveupdate/run-vmtests.sh b/tools/testing/selftests/liveupdate/run-vmtests.sh
index c3d828cfd63b..b2f38d694664 100755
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


