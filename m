Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCCCA606AEB1
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 16:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CSxODxMX
Received: by kanga.kvack.org (Postfix)
	id 03E2C6B05B7; Tue, 29 Dec 2026 11:20:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F30776B05B8; Tue, 29 Dec 2026 11:20:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D83876B05B9; Tue, 29 Dec 2026 11:20:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3CDA86B05B7
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:20:51 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 766B3409A4
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:20:50 +0000 (UTC)
X-FDA: 85597534260.24.6205D9D
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	by imf01.hostedemail.com (Postfix) with ESMTP id 7EF3540009
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:20:48 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=CSxODxMX;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798561248;
	b=bstYUl/+hr4ic2MxfMCAbitJGGqBeSfbmSlfLX65iKj2gZzCJ/piGIMVJ4ZVeB0kp4pYp0
	XkdxE0AaQw70kdSNhfXxkIE4mksA9WQcSKG0XmQLCG0B+Wd/gh6QuxPW14IAfcroYX8m6W
	QZGpW8qp6qCOQLQJHER615gOXovptyk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798561248;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qa3BuO4okpnWQlrch5RzilS6Q/65SIl//quX/D1CU+I=;
	b=kJtuv7RoweLH66+gK3KqjScTrsgaEGU/FgCC19JFwS7NUkBsLY1vmQF9g9q+B3kOtqowBz
	6XANMvAOBq6i1zRhBvuaS5np+kRPyltbnH1XgToIYp3JLSMqR+cDsoNNwn0agXSZoI1huE
	VradESzUIhJqCfHquf88jYcGfTAxfQc=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=CSxODxMX;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so45379145e9.0
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561247; x=1799166047; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Qa3BuO4okpnWQlrch5RzilS6Q/65SIl//quX/D1CU+I=;
        b=CSxODxMXL3c/lCS5bejmOlMez60q1pgR0AM5TxR6RicMeJDeMfvu9nb2T1ak7sum/B
         JUIy/g8VIeqwa0ik5qrwvO//lTZIZG82/zksHiC34fedxEpSUTGjJW38QtVlEW25A9Aj
         RujXDEajrlE+AqJN0JskSt6uMEcKjHckVTTv4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561247; x=1799166047;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qa3BuO4okpnWQlrch5RzilS6Q/65SIl//quX/D1CU+I=;
        b=lAW8/Z9nuTAxwYt7b9eK5Qz8I+0dYZOWLbGr/WOGSz0uIJ8J9R3EKbwBl42Jf0fiRm
         l2seLxP9iNlTS28dTOyTG8Q5XPjvEB6jJxwoeQp7cWec/am/TWPvHMFveEjUF6Bqn5QD
         XrMP1jEHv2cRsDdJW39t8Sq2YwoDGYYOQfD2K2OlcL7F4i1PeYUWkvy0SEInfSbYrNJu
         MgAoLz6ZL+NnngL9sbn5/pfsqDT6kLveQpD2uUJV+e6B90MW//XQyhNayPqz7PWBBW/P
         6G3cM09HIkpe9mA50AVsmHW1WqIXgkMQBBvzCmTuSyPOkkK9T6TEGrc3pmnMZ4jC5aXc
         CMNA==
X-Forwarded-Encrypted: i=1; AL+hErFJGMqaoTXWuT3+WF9GrL2cnUlciIoPqdhbWFPAJqyHal12U8tvtv41JOcUWA2RE9LmBofTHQPRbg==@kvack.org
X-Gm-Message-State: AB4q+uHGSZ6hqHrDmHpjvB7OIUq7+M3LVyrc7/XiyRT8uGPsfzLPV0/S
	kgqtOBlQtsZ9InsikfnLH1GQkbQVDv6a24z2n0cj1ppTZLLJ+hullLjBSg+W3jro6wo=
X-Gm-Gg: AZFdTZfSAzgtkm0mDGWHCN2HhN6kV7jyIJS2pPzynMF01IHbX+Ay8hDQ0zw0cheSKHq
	nYYlDTL2L4XfWANVmpaBd9ViLZJoSoDhbO8Stl/hvx0iKkTJvBhOdxaJJ3uYT9uQ6VK5ztfP8FJ
	rooiiyAfggYSQxplq6eH1lJFfQVpsiIeDSSk5OzePc/sAwh3946szopZiD9DStGi15r4iOYO/AX
	m3a2wYQJ2gy554QSeQZn6hDHo04COPnlx9nhsKAq+Ws8j+BR+Csyu6ilqNswT7QZbU6Oum5KqYb
	YL+RBJtunEmkO1/zcqol7bpWazJ/p85Z/fxhuMEPcUO9ET+vl1K5Xr5hnDP4y5EY5j5dD3qyi9h
	GSyv2YGI/YlkhRC4YVGM4rQ9U/W4dV+FgzmmnlCyZieivRMj9O20ayOvqPP2ZYTJrZnJ/GzZ45+
	hiNA19ONU93TmPW3GPW62YvXUyZvd5BFpc5TROEb+ZUTl7ij4SqqOr8BoTi/eUV8osmdAXg3iIK
	clgRbZMJ/avI+Hqlj4DUSm8YTh5FPe8TRUWEkv4E+wDkk6qr4781HLFI913ScNwAMoNxm3LITDa
	6JF6qzowPRCnlLTPmwjBxKxbG3nZatD9uFP/nQi+M4bI9hA4m4/zna2/QwPXHJMyhQV4R/h0uTD
	q2VgjZYfuCQ9Iev0GOGMXCysIjBjvZMZgcmhWSU2xZpuTHmMshLvmCBjoG6BjlWc8O/jIzsO1MM
	8Qm5McnJWZk5WjDQE6j3OQtFF6hGPSvzm61Enu069p8G5uVaTSeem3HeiVnn+8Q3jtASYmUKavR
	OIoRI8rwV1UhkHbTCXlCnAG5+BTiV39uA==
X-Received: by 2002:a05:600c:638f:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bdcf8e76fbmr370214495e9.32.1798561247209;
        Tue, 29 Dec 2026 08:20:47 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm793495135e9.5.2026.12.29.08.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:20:46 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:38 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
	liveupdate@lists.linux.dev, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v4 4/8] selftests/liveupdate: catch incorrect file accounting
 across kexec
Message-ID: <b1db9f8c2ad58a54b0729b61b99fbb0e88e32c66.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: a9asks8ycu6qbmq176b6jzns8ru5ezes
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 7EF3540009
X-HE-Tag: 1798561248-552171
X-HE-Meta: U2FsdGVkX19wAcSCJaHs3VASNmIS4ynXrGhm2HVgrwO1EVJ0gTC7Dx7Z5RKR1+cE00wxWFOU6ybk6T/J1EMthrq+8Zekc95KUwA2YFbcOI/+osJc29lbTPX+2kAVpZq4UWsVYThcDZwgOK7z5i1IrtRYREYIiYLCnFfLjyGBOe8adP9lnPNYmylSyZX7GTJ8rLbAbrIrphsDRr3TNf9UmIW+g7oFdf0t8+VMDv7RIOda8zE4emFjaNVfxxUb7nYeNDdsHm5Un9Cp/MbE1A8XV9qO5F/46at0SA3NM5Aq4qbgvYss2gqCJrWmjpZv42xMV2hKzt47tUbrqIqW0nsQWK04OQKmGDoykMBqcVUri396YPbKAI1qa+tPrhBpy/5JcBDmuOX29+5jhfT4qvZpZirCU52ZciWD13kLYSEU7ytknaTjRIEoAMl2wNUFSIJRUilUDaFgmA/CJ1IFWwDdEWCps20yv9LUmRXbEteOAMsNdpkcSSgSCSlW0HTseU63M4M8TuFMETiJ3/fGGws9J6vuTY+lM5XXPROvQz8Fha5aqzK/gyyo3devcRimqA2NvqIdf+SElcCwQRwj4ywgBqwG1iOKcUxCAEQTK0d/bc+mY524xBSWes2WOCSdzSyf8MNEPOJEHQlqEZnQz+fiygRAgJiMbh7V2VIWEVT6xkkBaDGo+NTJe9Jm/+WQEPtslkJwi1+zQSoWR36wPwfaJuFiUybxAHDbv3hRyNI5MzLZjQa9sMTD1ka5UyqagwmMrGhatMHIC5HndYRDWKbxMmlbnX0H2KgQx6hQ5ujzHsB2SV//k3cuazQzNN/7JdJIKtiq0XDjS9mMYBErCdJkI477W91PQkuhkY5Va0DGJi/qZ+qEtW3a1+pGuZ8ktqRM+erZAIaUGGcDbv8cVMu7VTujnE0XieiMwURol5gTpYS+qP8rpwHRzVAIL3EDcfSA+7Yzl8/4OrNEGby/97r
 5oCZgY5/
 fMesb5hw0yh5R82KXAz6W8zCbLywvrOutfqK+FHIs2r7Jq391gZOIKR+C3d/DVVtbDvHkA4MzIlREEil5mIKXR/A/rxOc4KuKkGPU5DOx+lxbgTnoLUg1GI/LGmVwhB2AkpqTISiR835hmYpGpZfkqe5ydRT0Pvk6O9Pb9Ibj86QEu3U53pq3oDQ4XRMbJcfmLSXCbJbzCa5CxFmI1Kz0nmmZwJ46/UArOB672gdZXnD8Vs3zeEs9wE/cGGsCfHNAcgyjmYfBtWWYp+nVbLYzm80GakcKvHpi1f+D1xijiYETXUhgb0j/ygIslVa4E1dqQYU3HRZa0VQcMbPznG9OTtEh+Yx6jQFonZyyvkwVW7AzzKeRhb4p7XD3V6eRseSiPEs+wT+BY2jjCP5itADu7zMUYi2PkvQ4AKbSSGS9/tWtzN1yeS7i4TWoodAfDmnlpnWdtsdxd6tGwXz8UxpeupXjkob9deI0tV8FBU8uoojI9VUnvkxD8Q06deyNv3OsX2aQ6x02zQc7Q8QSEhnBn9VOIbICjiF7Ir2Zu5e1ODlocbkrHZh7DDoUFZn5FG6e2fmVhlFUJjjV/T1jZnxEynuvL4Fq2PMDGM+TqFb/oNm4ofzuk7yG3EOrZ2oAPZfxIQiweyOnfdUGMRnPllCUrZeZKDQ8XBdLHPs9u0nMU5crLulWJVll7hxquQ==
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
 .../selftests/liveupdate/luo_handover_stats.c | 246 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 tools/testing/selftests/liveupdate/vmtest.sh  |   2 +
 5 files changed, 255 insertions(+)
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
index 000000000000..4c23ad0c140d
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -0,0 +1,246 @@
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
+#define MFD_UNKNOWN_TOKEN 0x54
+
+#define MFD_RETRIEVED_DATA "retrieved before finish"
+#define MFD_DROPPED_DATA "never retrieved"
+#define MFD_UNCLAIMED_DATA "session never retrieved"
+
+#define STATE_SESSION_NAME "handover_stats_state"
+#define STATE_MEMFD_TOKEN 997
+
+/* The first open starts deserialization, so read these before it. */
+static struct {
+	int err;
+	char state[16];
+	unsigned long long sessions;
+	unsigned long long files;
+} before_open;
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
+static void expect_counts(unsigned long long retrieved,
+			  unsigned long long dropped)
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
+static void read_before_open(void)
+{
+	if (access(LUO_DIR "incoming/state", R_OK)) {
+		before_open.err = errno;
+		return;
+	}
+
+	read_luo("incoming/state", before_open.state, sizeof(before_open.state));
+	before_open.sessions = read_number("incoming/sessions/count");
+	before_open.files = read_number("incoming/files/count");
+}
+
+static void expect_before_open(const char *state, unsigned long long sessions,
+			       unsigned long long files)
+{
+	if (before_open.err) {
+		if (access("/sys/kernel", F_OK))
+			ksft_exit_skip("/sys/kernel is not available\n");
+		errno = before_open.err;
+		fail_exit("access %s", LUO_DIR "incoming/state");
+	}
+
+	expect_state(before_open.state, state);
+	if (before_open.sessions != sessions || before_open.files != files)
+		ksft_exit_fail_msg("%llu sessions, %llu files before open, expected %llu, %llu\n",
+				   before_open.sessions, before_open.files,
+				   sessions, files);
+}
+
+static void run_stage_1(int luo_fd)
+{
+	int claimed_fd, unclaimed_fd;
+
+	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
+	expect_before_open("none", 0, 0);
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
+	int claimed_fd, err, mfd, stage;
+
+	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
+	expect_before_open("pending", 3, 4);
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
+	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
+				       MFD_RETRIEVED_DATA);
+	if (mfd < 0)
+		fail_exit("second restore_and_verify_memfd for token %#x",
+			  MFD_RETRIEVED_TOKEN);
+	close(mfd);
+	expect_counts(2, 0);
+
+	err = luo_session_retrieve_fd(claimed_fd, MFD_UNKNOWN_TOKEN);
+	if (err != -ENOENT)
+		ksft_exit_fail_msg("retrieving unknown token %#x returned %d, expected %d\n",
+				   MFD_UNKNOWN_TOKEN, err, -ENOENT);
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
+	read_before_open();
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
2.98.0


