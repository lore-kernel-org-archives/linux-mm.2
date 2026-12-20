Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D73C606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 21:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ov8bCjNJ
Received: by kanga.kvack.org (Postfix)
	id DB46E6B05BA; Sun, 20 Dec 2026 16:41:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D64776B05BB; Sun, 20 Dec 2026 16:41:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C2E436B05BC; Sun, 20 Dec 2026 16:41:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 854E16B05BA
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 16:41:45 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 008EC411CA
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:44 +0000 (UTC)
X-FDA: 85565683770.20.3BF00C8
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	by imf15.hostedemail.com (Postfix) with ESMTP id 2898EA0007
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:41:43 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ov8bCjNJ;
	spf=pass (imf15.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797802903;
	b=ggG7d7oHAwKmzKueVyNJkgNp+/aJ0N6Tnsyv/u1NSIJkaZRKIKkJKrq/645NJ/GbdGViUU
	JuLWBKOxxbLZY/LjcMiObKuWbtQ7pCWtFH3N7dIWKuBr/w1PtoBzql25NUBTTBqxhn6Al0
	Rirz2cBRtr9XOc3p+iaUg8PyM5zjgFw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797802903;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VLwxum4jkvtN6+Us1AXdNPUchuQst0QPRdB615ACo94=;
	b=tmmLUsYIvB6KT1JelJ3npydQ5Vd2RDP4QfSOv7NstobmD1HWoAcRXV+JHFqwcmYivP6H8K
	vA8y18Jj0X3U+D3FPir/o5KWJQaxpeBy9BLrRNvAmizPWCMtmJjtxQa5OnBhSKNpzGRL6h
	ahhgrhOQU+5Fa5eUBBkcLoNPVulHdgI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ov8bCjNJ;
	spf=pass (imf15.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so3838825e9.2
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802902; x=1798407702; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VLwxum4jkvtN6+Us1AXdNPUchuQst0QPRdB615ACo94=;
        b=ov8bCjNJkuadTmWHGjIXpCBnivrFulaPXueSyYvV5Ie3L6xug2l3myFMXxfxFRwZJX
         pCJM5983G/7ytsPutBX/k0DkPjCAmDkewnzQKJHyJvLn6ovHKqZ43wSdJI0G2g7vChxj
         26yfuxlz2A+5t5bQo2eX4/8E/S+NTszLQ6YjU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802902; x=1798407702;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VLwxum4jkvtN6+Us1AXdNPUchuQst0QPRdB615ACo94=;
        b=wFQAsu5cFONLQJJqK3bg5QYUD8yD0kJ5h7jj1HWlefUhDNm4QA9RLOTuod+hlUryoi
         9oHQW2fHmmrWlailoQEB3YOB3EeL7OiJBGLwAM5pOrwjtlWBc2e88oxnSEHvQfbDkjzA
         jAJX4ImUqv6xFNXtqnhZ3/g604rRGBqQF+XOAdw9KNVHh6vJ9NJyWidFqznpAr0pUGtD
         0PxtVh8fl1hRIyrSjKiIjduMeY/WSXsT7aJXbvLgICk1yIXNH1thNJYQ25Q65la6fd3w
         E+HrcqBV32VuTPObnMHAy2pUvwJjZ8EN4OcwWJ5Alzu1zzLaY5feFwJdXqEmvsX6w0N4
         v0YQ==
X-Forwarded-Encrypted: i=1; AL+hErHzDhyOQcRHeqsr3k2HXXeowf5YRL7LTppqrh5xkSUXO7gYiifdMitVEgS6DYl8hJLBt+m64cRCpg==@kvack.org
X-Gm-Message-State: AB4q+uGmHo/XrpQTvgWfOxaZsSGDZEjcAdGh4Qs2dDT2+/CfnL3ZzA05
	ynJZCP2qot0gjRuo7N5hpC6QBZ4U0jF5SVldZbfQUyXrHBOM81gRez/qQ3Zt/qG/LxY=
X-Gm-Gg: AZFdTZfH31UX2m49+ux2GgYl1VT+JIGhRjYO1At2bcfyZCjxzr5IsXmRWgBiCbEIbAY
	3FoJPzKBtkFZut0Fdv8QcITuFs0hX6DqArR/mG+LhhTUpSNnzC/huK24/ukALFRlpoTwDN84dON
	8zcM5zs4SaJ9KqHUBBVUkzjiOS78OB1vSfe6mUp19OAwkeIfj9elqsLB5GHLzz/W1OdHVpV8FCY
	Q91GW8+Ae9emxW5WhKpCfCEek/aKU95TD7PcX3FSRA6cNDeJK8pe7mUbtbN3DoN1cgsPZH6KIEz
	wpysAnHa1xJV8NhX/MjLSJud2w6Z4z04Q9/CXUDMqL4pWY0eg0+xQD/391WmfYagPDdxxA3mUht
	6U6JbhWxX7nqYJqxNyMN092ZPehxXguwm4fotz97Obdw3HM9RHdpXen8ad6BjMB+kPtKpAVsssq
	VL4oB461h4RXKV2FDZSEh5/Vv2YStvJGMT9HtN1nIAwZpPquYPCgs4TDx+DyJ6WNsHuw5CvlbzG
	9MRTgMZzHG+JRXyQK/kmJdkk+bHUSOsEiafQufncHxCfycaMlydjve/k8W8gFJWIaIKG7xOPGa9
	ND35Aq+1ItRfc4cv3zWGtd+faDQSZrTQmljsO5A0VOm7WgYahlNfDk4BaoCYD1ZqoX5VtG3Ve2Y
	4cqL0X7Ruzo7yp/t22kEumM8aCiVaLHSGuCY6hcHj2SVrAqQqif9TVG6qlA668uvgQ+Y1u9wkqI
	6PDetiQUFSZbKYNolabthBrZ6WpVeEEBse1fPBJioV7zdNiuy7aF77HhXtu2zzVHcaZjh/HHq9V
	GD6zUTs1GBx0SzkwAiG2XqeZQiqIBExCFsPTAcd0mU=
X-Received: by 2002:a05:600c:6748:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bdb28b5f72mr79903435e9.28.1797802901930;
        Sun, 20 Dec 2026 13:41:41 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm9182259f8f.24.2026.12.20.13.41.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:40 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:38 -0800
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
Subject: [PATCH v3 8/8] selftests/liveupdate: check handover revival,
 sequence and memory stats
Message-ID: <59433fe8861b6e4d6b07ee557b893258855c3a95.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2898EA0007
X-Rspam-User:
X-Stat-Signature: yjtaitojww31fa3xife14emhu5gd6swf
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797802903-954714
X-HE-Meta: U2FsdGVkX19khEFwFRntLghTl95tydfhi2tZ3VFSKxAzZRwtY2y20JXkWheRkZt6NM/jLzr5bKqL8LdUi5F5sW+crEOOgFSZB+jxOlP1zwOUmuQ1Wk9vV51NMN17X3gybZM7DSDQkPK7YIxB6eQf7dmvx0mMASkqB59PhcRxRKAwewnI/kqBa4bSFtT7BJFV2ZBbsGUe0cLyWGlctFnqwliyIwBnHX/4ruhQ7RnuqyjA1Lo3jlvw/Q7rNPZBu2VNg9XscVyMpySpqakvC1XbHY1dsybxosRrtkOuzpjNQJYxxR/4DlUzuafZwKHm0Pw2mhFZp6hx2yZQKsZxKE7NtsYjGNnUEFf9dGp7FVzTk1t0w/yMCZmt0F8O7FOs8kz/SzHplGI+vvai3zE5kkonTIzfCZAGz+7LPl5zpwhGYJ3hwSlHVkrQHVqLLznwt/Dploo1HuJlCWkgNLNx525UnbG1Osvk7Tj4SmNhxdMj5H1gTSunTGAVYUgINqBd/MADLaztZBXFy7nf3wMm6w5npxmYN+u7yNjGpRpc8oNwV0dF4Bw7OW2Of3A06MPwoo8tplHMDOCJBiR3JX1roliJnn80dLfXAddj94RQDTwP6AGF38hku3PSr/5aftSxNCbWefkylfL2ND7MV1Rk91mwCevaevbLEl7OLdnLcQkkA0qIlSKni93SbB0iNitJ4TWgbTPv4PrIV+oUsrd9Sv5EELmMv2aCkJR8wqSlTJt1i/TR4Uqif/IHniUrkiOqllDthhXMGt1KXOtLnfDF9ejWTNgz3JtKQ2g1a8aV3OjzNInHO27qF9sqNO1B/HzCcmO9Bk1YGa4U+G1zc4Kgp/57//3jq3wPYFb/IJ1iH+D9dYIQZZn0N85jW6BQzIJlrB7LT9ULj3FvcZvRybhiNZPmJqUxh2f3R26RO4bv7oSJpQvY8YJbxv7JBZeAjXILruSEIjg4PYWm1Cnb7uZypf2
 V7bBUXUS
 PDXbnQiakh9I/r4WigL13+WcPG2RbXat+kWQ9KiUozekXeCzv/LdEj3sL3ZH/W0hBkG/2oJPROThAEiZb6mIMgw45UosfE5xXniFuuhA+PBzv5qf6xElDYfacNC17kT00338PC+ywIugpe1HgfOrUCNNbMVE92l6nMeXTT/0hf7WcfrTmZuqpd60K2U82TLzTnXHo2IHP8d3wlouy9M2Bso87vTMBnzVWjG5iPDMeXORF0XmzAGYebftBicMB5QzvGqiSNmnzT18AprUMm9Lvro5e18FLJXSmEucYP3H2e2B4MgiZLRfUsJUF1sEvcvea+UeXKBbWgWLang5TYBis5fxtvPwpAFoK/s8VC8Mj0d96/VvioBamGsmEv84PwsqfTz4jsEa2D1aBh2nk8pQYC7O2YM8cDoM/0SRWZRxZA58AlXT8ZJZOnTMoVltR6I2dRm2yiR7b+ZI4TeAcWk8UyddzCHpznAlZi5g2VGHcFCHQmH07GeRtUx+bdbC1CorSbPmeoD7MNaFdQqpFTw5GkSPiqgdVI/76OTnHHSL8fkMbSnRXoVHaGoRGwJtCwnPZDvJRLGpnbk4yR75MMLuKwttfjWjgv3cKlMuuFHkoV3HBiUVJ5MDQPOomJjbQHJtv8ykzlJPhPX3Z0lk=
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

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 .../selftests/liveupdate/luo_handover_stats.c | 74 +++++++++++++++++--
 1 file changed, 67 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/liveupdate/luo_handover_stats.c b/tools/testing/selftests/liveupdate/luo_handover_stats.c
index c465a938ec99..003ae2221c53 100644
--- a/tools/testing/selftests/liveupdate/luo_handover_stats.c
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -10,6 +10,7 @@
 #include <libliveupdate.h>
 
 #define LUO_DIR "/sys/kernel/liveupdate/"
+#define KHO_INCOMING_DIR "/sys/kernel/kho/incoming/"
 
 #define SESSION_CLAIMED "stats-claimed"
 #define SESSION_UNCLAIMED "stats-unclaimed"
@@ -28,13 +29,13 @@
 /* The first open starts deserialization. */
 static char state_before_open[16];
 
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
@@ -54,6 +55,11 @@ static void read_luo(const char *name, char *buf, size_t len)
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
@@ -61,13 +67,13 @@ static void expect_state(const char *state, const char *expected)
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
@@ -75,19 +81,45 @@ static unsigned long long read_number(const char *name)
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
 static void expect_counts(long retrieved, long dropped)
 {
 	char state[16];
@@ -111,6 +143,10 @@ static void run_stage_1(int luo_fd)
 	expect_state(state_before_open, "none");
 	expect_count("incoming/sessions/count", 0);
 	expect_count("incoming/files/count", 0);
+	expect_count("incoming/liveupdate_num", 0);
+	expect_kho_state("none");
+	if (kho_size("preserved_size") || kho_size("restored_size"))
+		ksft_exit_fail_msg("KHO sizes aren't 0 on a cold boot\n");
 
 	create_state_file(luo_fd, STATE_SESSION_NAME, STATE_MEMFD_TOKEN, 2);
 
@@ -144,11 +180,16 @@ static void run_stage_1(int luo_fd)
 
 static void run_stage_2(int luo_fd, int state_session_fd)
 {
-	int claimed_fd, mfd, stage;
+	int claimed_fd, unclaimed_fd, mfd, stage;
+	unsigned long long restored;
 
 	ksft_print_msg("[STAGE 2] Checking state before and after the first open...\n");
 	expect_state(state_before_open, "pending");
 	expect_counts(0, 0);
+	expect_count("incoming/liveupdate_num", 1);
+	expect_kho_state("revived");
+	if (!kho_size("preserved_size"))
+		ksft_exit_fail_msg("kho/incoming/preserved_size is 0\n");
 
 	restore_and_read_stage(state_session_fd, STATE_MEMFD_TOKEN, &stage);
 	if (stage != 2)
@@ -163,6 +204,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	if (claimed_fd < 0)
 		fail_exit("luo_retrieve_session for '%s'", SESSION_CLAIMED);
 
+	restored = kho_size("restored_size");
 	mfd = restore_and_verify_memfd(claimed_fd, MFD_RETRIEVED_TOKEN,
 				       MFD_RETRIEVED_DATA);
 	if (mfd < 0)
@@ -170,6 +212,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 			  MFD_RETRIEVED_TOKEN);
 	close(mfd);
 	expect_counts(2, 0);
+	restored = expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing '%s'...\n", SESSION_CLAIMED);
 	if (luo_session_finish(claimed_fd) < 0)
@@ -177,6 +220,7 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 	close(claimed_fd);
 
 	expect_counts(2, 1);
+	expect_more_restored(restored);
 
 	ksft_print_msg("[STAGE 2] Finishing the state session...\n");
 	if (luo_session_finish(state_session_fd) < 0)
@@ -185,6 +229,22 @@ static void run_stage_2(int luo_fd, int state_session_fd)
 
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
2.56.1


