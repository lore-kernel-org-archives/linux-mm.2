Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 072FD606A68D
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 16:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FUhuPv9o
Received: by kanga.kvack.org (Postfix)
	id BB20E6B05BC; Tue, 29 Dec 2026 11:21:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B62336B05BD; Tue, 29 Dec 2026 11:21:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A2AB76B05BE; Tue, 29 Dec 2026 11:21:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7C0416B05BC
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 11:21:31 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E32DD1409A2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:21:30 +0000 (UTC)
X-FDA: 85597535940.29.D213A79
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf22.hostedemail.com (Postfix) with ESMTP id 0CEEAC0008
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 16:21:28 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=FUhuPv9o;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798561289;
	b=WbgExU/hWTCnQfhZnTXMVOi40DbpO2W0LaTjb/YUfAXH0GubxNTqtwf0lhwBVsKluo6Fit
	TTV63vBrCxs3WcSRjvjjQMZkXhEGTx32GMQl0ZXrRHFMM3BUAn5SRmqPS/7tvd7pnFrYlC
	9r072+Puvd5Zh97hQnRdCTm2jEt1v3Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798561289;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AX6aO4BahSbvEmuIgty7byDggffncQXejJO5neaOTxg=;
	b=4dZVBCe6VX4JkJh8Y2lR09ei1lAm4Tq8qsIJvHZRIO3b/EzrWHCoFM6Fi5uy2YZhZlKiZf
	kIJvid07sy1IRNIUTjJ554HbC0E3sloCLn2JJUZJD1liP8KQY/EQL1/wwfQs7tJbMwzXcD
	p5KP4Gv2Y+VTUbv5YiU5ICqUQJ2p/KQ=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=FUhuPv9o;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so50172935e9.1
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798561268; x=1799166068; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AX6aO4BahSbvEmuIgty7byDggffncQXejJO5neaOTxg=;
        b=FUhuPv9oN+AR0WvaGEs1HcMDLW0EfjCB+CB7I5Kp6jfTPHnXrUSSmrbhLXJlXxYmS7
         79u4zJ6GaCCTEEhSPCLNttUHxmeqmna24A3i4yhqWOQIJ7SWKuOjkCzY9ISXxhIK8i4T
         mGJoq/Mcody6u8Px6qQpBVbJGse0GbJ484OoU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561268; x=1799166068;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AX6aO4BahSbvEmuIgty7byDggffncQXejJO5neaOTxg=;
        b=rk+KjSy8uCn1Fnq2t1iSYKed6c9qgWqtoj6LbNop+LCCNB7lR93n50OIEsB7u7hoVl
         RHbDl1c20was353g5YMDvQB/cENHL7bWCEq89XU+TGqEkn18avmU9bP4imO6bSnrAZCz
         wqA2edC2FL4OGNoq/UVUpJXRyVlj3vxdOpNuhWLVTiBJ/8r9v+PQdz1GnFr2KeyNw7/M
         BjO1ZgpdksvttmO0iLH0jWwSJ7Bk7ImjyBC8gI0ja0joO/ZPyPUZr+f2asT9YaJDHiSH
         PZM0YJf7d4eD2bMg2PbotqlS9oMk77GC9r+foCJq2Kdkuo2BPRnk9+SxaGC/wOSHbvit
         BrJw==
X-Forwarded-Encrypted: i=1; AL+hErGFwv7KgKRND16wmc7msnQFPXDhy4i/RRwjetOBkKly9Rad8BjfL9Z8tsPIfvqvmxQdYIdNBAnctA==@kvack.org
X-Gm-Message-State: AB4q+uFfDHITLZcG3FiO59nefzl1rJxoV87VFf+OKwhf56hhzMGeYMif
	xlpGKWpHVWCRW+ilK5pd8eOwqjL/Kw3Do99d4fDkkwj9NhDlXw55r7du0uBkt0Xhmfk=
X-Gm-Gg: AZFdTZevOF0lINhKUX96x6U/JxKhb+5+FL3Yk+z77dR2yCMe/hk5LtiG3bUS6HcSSpz
	nCOKrdKD6HomY7wGF+48ZEuKA9kol4d6l9flFzbaz4vsImVN/quPYyy9jva4WMi7yU3H3V9n/9e
	MjTiYAUZ4NpSAM+8ieTOYMCM/BhD0ZMka5urSFUhJF7ONxvDaTcnxRjMQDHVaVxFMGH7Sws46FQ
	u/pu/ITREKqlDhxsCCX/Y2rzqy9vbxrXayT5z32XYTCw2BO3eU9cgBBeCXqOrr+J8QkonWy5r0/
	MB2q0WjybD15JJnZZ49QeRnfS663kiTtOueBVnbiH0a7eTsKz5Lyx0G3DJUAHGzs0BNj1/AUrHZ
	N6RQ6+qB9eMOJvGyOJziXAGA5PbClHlnTh5P2o6K1iPmfWaIInaYW4yGkZoiLGclsQLZiIpef2I
	MTkFGVZ9SoHvQKTMDSb/9REKXBZsxKBBGHY5E6nn6jLvj95oHg+Cp4hx6hQ2Kr2960lIBbRvZT3
	GSLZeRwjfj8eM2nxDHwlNlNiXitHPFj9ydNEJx9R5HoY1gap08wY0XAbqyiFLFrxe9IUMV43HDT
	GHy97eLU5tBDMLG5S2RwHWGqbucZ+KWgNi9I5e6/33kJp89Z2TlS1A3eBm04fpNmjugoHuLqKmS
	jNnCp2qe55PVyL5rmRKbJjNssjWp3K8BEWh5Z5MmwCYGXZdy1qLfUJscen3f0/BEODTgg2sVhC+
	e41kYDyCao7zkXwYKescjIo1N+ZFQ2fDT/PX5NxP7p+jy/0sWdQGjH/oJUz2WFOYDn9m9lzZK77
	BCw5u6WbAhY
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr417143155e9.19.1798561267773;
        Tue, 29 Dec 2026 08:21:07 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm580215715e9.13.2026.12.29.08.21.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:21:07 -0800 (PST)
Date: Tue, 29 Dec 2026 16:20:58 +0000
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
Subject: [PATCH v4 8/8] selftests/liveupdate: check handover revival,
 sequence and memory stats
Message-ID: <7cbfd56fd2dc29b37778acb3338fc5a4cb944e1e.1798561164.git.chris@chrisdown.name>
References: <cover.1798561164.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798561164.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0CEEAC0008
X-Stat-Signature: mm7dbd76wh7k5do78bbaiw6auj56e8r5
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1798561288-234058
X-HE-Meta: U2FsdGVkX1/M6pBx2Yg3ZSThdR53p5HN1Bs1st+C2Hc3I5pumOXx8z8nlbu3lBYjcOYXfTn1VXZDOLnagnjFVtA4aTDq45K/keguBniJ6QLrA9HHLQyyNWRXAbKiHl0AIaLO/SuKkwPGjfLCMabJbQTumMJDfM0C7cnMcVLYtyN8532H14txVQq/gRH1dmSdxbYp4L+fZcWijC1yBLTh9Yh5iPAV+4p0atuW65mzpCfAscF/gPkSBWIm35QanNgZh1lohh7XFWw/+dVLu+p8abAxxzqRr/ZbJw8sPt8R0iFqEqQ2DiDhOojoO4RqNe6FcCOmInJ8bGgr6sECzq+UTAWWybp6xm1pn6dOpJRk+bZuhFmdF0B2KSYlg8jjN3ybaD0bk9l0qgyh5RxZYXcj07g9vBEasV2O0DF8WreNKme+vVktfmQCzPnVKAThMg/HhP/H7zhXlIiSvvuUxLITwstZl2QvwBI1rNY7x5UAx2khFEpllMGzuMkGfMiYU9x/ETcznUqHT6HDUbIrcnsFfvMPyjIVZ3sTW4qMlspqG4GPlHtp25Hfx9fWcnfcuAMdRAxCUQvJB1ZJzIt0a8FS8XdeW46JyunG/FvICZFJhypClK7S27CF63DOMKEziytzxgvWoRajDBeRbC39Ql7rX5bV9smoT+w/WKTuh+1Hen2Irad1XQ7dEu0L1wyBpvdoF8o6S6JgSNKDCBK3Nq4EECrnL77eJ5RpXX31vrkHaHeYgThPdTdQArOqntR8w5JufjzBudwmq6KTNrpY4UfD8ZYAdmm+3RU9PjK4v5LXgFCXf7jGsZNKhOna8uvLhSTKYFmxV/7B/fA1569dstWNgpiWh0AJEACOOPi9LeyQfPaQzeZEHKBnd2FLGprviWV1pGCAtDz1mZONutf0GxLTwXiRjfALmyr8HNA0xQ1pcvn1zZhHR/xzxR4HicKsUpcsikYu8JuKzTClYJo8cJ2
 I7K0Pvpq
 xMZ8Dydu7eYI3vj+KuTskiXK69lUIwLzPZ1fneBpsoZdoK80KAUZCcy7Hjnm3heXCBPsF8XJrCU94eLr0E7xr3tJYrVSpCpskv9Z6kA/mpcjYDuTCta1GH5vDY4YbQjbTpPajeOffehmOi2+GvuL95LM80nijmRlBv+5L7UJDa3aP/LnDlL6pS+fq6Z+pnCj70Ae26AD0frfX+k6X8LGZRyJuA3XJ2vFUTBGSiY7x7ck6Mpu3RISAY2JbMM993z3ZSSpODpMIPvRlVOKzvDFodgfstt8Lhkimpk5jHiLOp5JymlKbKTHF2sGJ6Q9lAtekg9ZvXBpjvB0UaEivinUTqyA6EXoc93ps9KZ8g+47my2qy4asEAEKVHxUWOTKZbLwPDrRw9ro7C/8t7MAjyLBtjyKvHT9XtAb/ejFXBDOCBSMZBhXrmFJJ6ngVoPsgJjdmeM/CZ2P7CMA8pvuyfwk0i2sqMgIFpNkHHAZGr6aZJmodon+RiGncd1lAOm6BW+oPoni52DQ7KSQBL60pHSu9kG1IGGdmLKemSwrGK7enzZPED5BXWGdjwrDND+DEidhTk0XhZomwsTyeh5Hj9/cIPGwIat5PKkl2VydhrXveubCE176phBERFloJUwd3c9iapktDVqvr3y0/nX3vOyejn/UNsnJgOGK3OygYg7x6/CNmZ85kH/SysJed3fQGYqLkXyo6gvJXgDh1xY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend the handover stats test to cover the new files. On the first
boot, kho/incoming/state should be none, liveupdate_num 0, and both KHO
sizes 0. After the kexec, the handover should be revived and
liveupdate_num should be 1.

restored_size should grow by at least a page each time a memfd is
retrieved or dropped. The memfd in the unclaimed session is retrieved
last, once everything else is done.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/liveupdate/luo_handover_stats.c | 78 ++++++++++++++++---
 1 file changed, 69 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
index 4c23ad0c140d..8e6ca20448b8 100644
--- a/tools/testing/selftests/liveupdate/luo_handover_stats.c
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -10,6 +10,7 @@
 #include <libliveupdate.h>
 
 #define LUO_DIR "/sys/kernel/liveupdate/"
+#define KHO_INCOMING_DIR "/sys/kernel/kho/incoming/"
 
 #define SESSION_CLAIMED "stats-claimed"
 #define SESSION_UNCLAIMED "stats-unclaimed"
@@ -34,13 +35,13 @@ static struct {
 	unsigned long long files;
 } before_open;
 
-static void read_luo(const char *name, char *buf, size_t len)
+static void read_sysfs(const char *dir, const char *name, char *buf, size_t len)
 {
 	char path[128];
 	ssize_t n;
 	int fd;
 
-	snprintf(path, sizeof(path), LUO_DIR "%s", name);
+	snprintf(path, sizeof(path), "%s%s", dir, name);
 	fd = open(path, O_RDONLY);
 	if (fd < 0)
 		fail_exit("open %s", path);
@@ -60,6 +61,11 @@ static void read_luo(const char *name, char *buf, size_t len)
 		buf[n - 1] = '\0';
 }
 
+static void read_luo(const char *name, char *buf, size_t len)
+{
+	read_sysfs(LUO_DIR, name, buf, len);
+}
+
 static void expect_state(const char *state, const char *expected)
 {
 	if (strcmp(state, expected))
@@ -67,13 +73,13 @@ static void expect_state(const char *state, const char *expected)
 				   expected);
 }
 
-static unsigned long long read_number(const char *name)
+static unsigned long long read_number(const char *dir, const char *name)
 {
 	unsigned long long val = 0;
 	char buf[32];
 	char *p;
 
-	read_luo(name, buf, sizeof(buf));
+	read_sysfs(dir, name, buf, sizeof(buf));
 	for (p = buf; *p >= '0' && *p <= '9'; p++) {
 		if (val > (ULLONG_MAX - (*p - '0')) / 10)
 			break;
@@ -81,19 +87,45 @@ static unsigned long long read_number(const char *name)
 	}
 	if (p == buf || *p)
 		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
-				   LUO_DIR, name, buf);
+				   dir, name, buf);
 	return val;
 }
 
 static void expect_count(const char *name, unsigned long long expected)
 {
-	unsigned long long val = read_number(name);
+	unsigned long long val = read_number(LUO_DIR, name);
 
 	if (val != expected)
 		ksft_exit_fail_msg("%s is %llu, expected %llu\n", name, val,
 				   expected);
 }
 
+static void expect_kho_state(const char *expected)
+{
+	char state[16];
+
+	read_sysfs(KHO_INCOMING_DIR, "state", state, sizeof(state));
+	if (strcmp(state, expected))
+		ksft_exit_fail_msg("kho/incoming/state is '%s', expected '%s'\n",
+				   state, expected);
+}
+
+static unsigned long long kho_size(const char *name)
+{
+	return read_number(KHO_INCOMING_DIR, name);
+}
+
+static unsigned long long expect_more_restored(unsigned long long prev)
+{
+	unsigned long long restored = kho_size("restored_size");
+
+	if (restored < prev + getpagesize() ||
+	    restored > kho_size("preserved_size"))
+		ksft_exit_fail_msg("restored_size went from %llu to %llu\n",
+				   prev, restored);
+	return restored;
+}
+
 static void expect_counts(unsigned long long retrieved,
 			  unsigned long long dropped)
 {
@@ -118,8 +150,8 @@ static void read_before_open(void)
 	}
 
 	read_luo("incoming/state", before_open.state, sizeof(before_open.state));
-	before_open.sessions = read_number("incoming/sessions/count");
-	before_open.files = read_number("incoming/files/count");
+	before_open.sessions = read_number(LUO_DIR, "incoming/sessions/count");
+	before_open.files = read_number(LUO_DIR, "incoming/files/count");
 }
 
 static void expect_before_open(const char *state, unsigned long long sessions,
@@ -145,6 +177,10 @@ static void run_stage_1(int luo_fd)
 
 	ksft_print_msg("[STAGE 1] Checking state on a cold boot...\n");
 	expect_before_open("none", 0, 0);
+	expect_count("incoming/liveupdate_num", 0);
+	expect_kho_state("none");
+	if (kho_size("preserved_size") || kho_size("restored_size"))
+		ksft_exit_fail_msg("KHO sizes aren't 0 on a cold boot\n");
 
 	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
 
@@ -178,11 +214,16 @@ static void run_stage_1(int luo_fd)
 
 static void run_stage_2(int luo_fd, int state_session_fd)
 {
-	int claimed_fd, err, mfd, stage;
+	int claimed_fd, unclaimed_fd, err, mfd, stage;
+	unsigned long long restored;
 
 	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
 	expect_before_open("pending", 3, 4);
 	expect_counts(0, 0);
+	expect_count("incoming/liveupdate_num", 1);
+	expect_kho_state("revived");
+	if (!kho_size("preserved_size"))
+		ksft_exit_fail_msg("kho/incoming/preserved_size is 0\n");
 
 	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
 	if (stage != 2)
@@ -197,6 +238,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	if (claimed_fd < 0)
 		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
 
+	restored = kho_size("restored_size");
 	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
 				       MFD_RETRIEVED_DATA);
 	if (mfd < 0)
@@ -204,6 +246,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 			  MFD_RETRIEVED_TOKEN);
 	close(mfd);
 	expect_counts(2, 0);
+	restored = expect_more_restored(restored);
 
 	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
 				       MFD_RETRIEVED_DATA);
@@ -225,6 +268,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	close(claimed_fd);
 
 	expect_counts(2, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
 	if (luo_session_finish(state_session_fd) < 0)
@@ -233,6 +277,22 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 
 	/* Finishing the state session must not drop anything. */
 	expect_counts(2, 1);
+	restored = kho_size("restored_size");
+
+	ksft_print_msg("[STAGE 2] Retrieving the memfd in '%s'...\n",
+		       SESSION_UNCLAIMED);
+	unclaimed_fd = luo_retrieve_session(luo_fd, SESSION_UNCLAIMED);
+	if (unclaimed_fd < 0)
+		fail_exit("luo_retrieve_session for '%s'", SESSION_UNCLAIMED);
+	mfd = restore_and_verify_memfd(unclaimed_fd, MFD_UNCLAIMED_TOKEN,
+				       MFD_UNCLAIMED_DATA);
+	if (mfd < 0)
+		fail_exit("restore_and_verify_memfd for token %#x",
+			  MFD_UNCLAIMED_TOKEN);
+	close(mfd);
+	close(unclaimed_fd);
+	expect_counts(3, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("\n--- HANDOVER STATS TEST PASSED ---\n");
 }
-- 
2.98.0


