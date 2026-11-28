Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F957606A321
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=j/YhkfEJ
Received: by kanga.kvack.org (Postfix)
	id F35026B05BC; Sat, 28 Nov 2026 13:27:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F0B516B05BD; Sat, 28 Nov 2026 13:27:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DAC0A6B05BE; Sat, 28 Nov 2026 13:27:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A7B2C6B05BC
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:27:50 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 415E11406C9
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:50 +0000 (UTC)
X-FDA: 85485361500.03.9FD35E6
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	by imf25.hostedemail.com (Postfix) with ESMTP id 5B83CA0009
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:48 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="j/YhkfEJ";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf25.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795890468;
	b=13uk+0OmqZ/T/phh7rsVB+IEVegVQ7Ixp7UPz9xJuNhv7Yy1pAC0SNiqYgTMFUwbBjZItN
	ELOllKVfJLHTciT4u3WwlUTI0Dq68PSM/c2ORwjsKVUU9R7y0SwtPAJQG5VGZ1VSYh+hQy
	UyN1EWOs1HVBTHhEKjUAX99ZSl/6BCg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795890468;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=blzEuNqgIadr6KeAt3Je7rqRIX5fb1fdefZEWhfO2PU=;
	b=a4hZP5vQo/zC2wVD1H95gXUhbWb0iqGekO6hzZvRzPPLCsFu1nHhPf1FhomyEc43KL664F
	yVRTd9IWzSard/GmCP3I1JhaY+EEid43g8FXTj+zq4TXg0JjCBx+hNGJEEIym0PVuZGqgR
	e85MVt+XYJZIOyDMJSddc42uGXP+eTQ=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="j/YhkfEJ";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf25.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db89857abso9423602d50.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890467; x=1796495267; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=blzEuNqgIadr6KeAt3Je7rqRIX5fb1fdefZEWhfO2PU=;
        b=j/YhkfEJvHNDKt3/+jemBed5v4hbOluZx3M+qbwarR9AHw5ty7GA8Dv+GM+ODvhq3O
         3bzD/avi1yk/06HgQi4sgu3PN3WrrPZVRiSSwR3ptBUN3JXHZVgALMJvAxe7X+P3tjO+
         zfvNR2GCb0yEB/Sve2rgfxvwA2MuBY8akBApI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890467; x=1796495267;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=blzEuNqgIadr6KeAt3Je7rqRIX5fb1fdefZEWhfO2PU=;
        b=PD+/FyJLNEw187MeDN/zotm0rN2PaQYLjbNsMkv66CDReIPPdpNFRHSINN/c5RaxQ6
         UrDY5Qw6hVi0ynhC0YCmsnnw6CN6DCU11AfenpobE57Dj3e90NlymNb5bQh6tZo6csq4
         tAnjw1PsgdjZe3MHVjBkjhdvpSUI5Xzt5vdcMzqn05AWEbWIIx7ej+7dQgZn5gt+HNWk
         NEkc1xrzmiqYrZBiX0/tYKyycARU2fSZJ1Ucyx1CnZ99uCkItsAovdGo8pX36FzSPAsk
         f8XgrztVQFkxA1NVn0X/AghNf6fYDS3lbls+pEfHIfdmxKEgKtpWSBSFGQE+mbwm7Lue
         RvWA==
X-Forwarded-Encrypted: i=1; AL+hErHdjN7RY/7aPVC03fyovnoZNLvXNzdM7aoEG685Cp+f7EfxWUVwIO8uVTEbmq8FynTzuMMq26fnSg==@kvack.org
X-Gm-Message-State: APuU4Z+bBfWUtg3oXHYNq52yFIzgPGd6reogWWg6ucU1CwhE6/8CgT8P
	+B4jJvn6prKdPvxffU9qPhZ0UqP9yCr7it8EIn6NSRbmNOGprX+gotGX7rZnxdInuS3/LchreKZ
	+dQVm+9hjOTftWEFSEw==
X-Gm-Gg: AZFdTZcV/mTb/fFKXqKIVPPrIi2DTOepEz6l5nt5kd4Toe4x0nN+o7NjyEj6qtE1r5f
	NIVOJpqru5m0frm3F3urPQJbv5e5OrfNhqZRvJiQkuRKOJ8+qPxWtOt/fKSCiskNyNkAUv8ytjS
	4h2jQn5xoxAW/DDUx21YQidHS9LXFG5BEJNms0QYNd7vOIY7VrktYPuE1ILK+LW7xEt7dcupU+y
	gYMbQUWReMSO4116m2n06DlxcIG0ZLebwU+ONCxgToCThcSI9PUFChg8ja2CF1V+ztx/6jnUJwr
	DEagEJNqzqM0A/FvyswknfqbuYbvTMUUNY+6CGBY/3V+V43mLlmj6WXQUwiAXo4c13OV4m4B0cM
	GJBqhbyU05p2CNp5RktCpvEzyLW0octCux1I9dSeRiSvwUj13TmdSV65UM6Djha7N9OTK+mxLQS
	uFBbCV608iKlQT2tQJEnCNt8TOtTJxrdiPDohKxW8as9WudAknCYvjmwe+yNzZe3obCfUMXZkL6
	S30VyYV2ucXYuP8o33ULgcC3hqiLEEcDUD93krxDX3+3w7o20H5UeQwFFogqWunagwtXxdfZEp+
	6n2fJpUeTuyDtZ8F5jEdabVfiswM8adurmyTVrV/I4LNd7sqHqj+mTx8QHiJcYXsuNL292ZaG/S
	nVGgnak/aU5q1g0wbhuPipeY6NJyax46GEDqJAEoKOclZoS/SeGY8/AJ4UjxFZ6QuCFcMekvcd9
	ZadJdqv4kEfi9i9cdUdbBkM2JpCpKWN+ppxnM+/l4RznyeJDjFFZhMMas9kEGGoVeIN0J4mDdoi
	YD9bCQpsklEyigbt86zWEE=
X-Received: by 2002:a05:690e:151c:b0:67d:b34c:9f06 with SMTP id 956f58d0204a3-67df449f814mr8018760d50.96.1795890467464;
        Sat, 28 Nov 2026 10:27:47 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67e6aeb61d7sm2519526d50.3.2026.11.28.10.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:46 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:44 -0800
Message-ID: <768ef2de1ebf9cea6f1e43027dddaf09d901c2cf.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 7/7] selftests/liveupdate: Check handover revival, sequence
 and memory stats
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
X-Rspamd-Queue-Id: 5B83CA0009
X-Stat-Signature: moa1i5bpen6cekt5dg5a9k4ardu5zrft
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795890468-158198
X-HE-Meta: U2FsdGVkX18LWPSNYO/V8FRDi+GEo+kvAKRbwuE5WpVxfxtTlVbxwq6D3JouWxV1Vy/pI8x5OIocS7/QSCa7W/9q5v5Kfj3DwmL3r2i5OnYzTE4gNtm/Q8Nw1mwh6fZbxl4zIjaRd1FZNjuUR7t2xwRn35c8CkiWAkjt7+6nracfLVFWApCaTJR/qG1C5MIbFo+gtJfmCAkUAmqXl1d8aHp9Ny3Y33klkNX7bCnEGcwBSlj3k4JH/lm8Ouws7oeAte5TkwLE+zmocgTVGePcR5xGN4AsSCPBOJYWsvmyC7KiE7SvZ3AKdhaOPy/0hOtuTxViqjSmLKT9bvcvTrJFJ9xJ6vXIyXBJScS2SIb8Pw2kgxANixKl9nX7+oMAbaHnjSz7u5gmSsU1Vq6zxs7+B1OAxMx7KnVTpdaRyjLQLL+b+jNeCsS2qOgsBRZDPOx6XttdjtK+YjIfqDlD9Ry/W4rlYEseRWSwRyk9/1M/axaR8VSOl7ml4l5n+W3nruAktAQaZwzWtqB9YcmT8ZA2mZGesmPQjW32nDUQnzyALdM/IC8AVTlqjFFtII0QrHOewL4ZJKQjTDAoapZCLTakGG4mizXB4kN+Q0/LwjtW/ngGdGVPjCts7sj8mpC1MgMUSbzqTn3spZtI9UVxql33Fbym4gBio4erxGW9cbOgUL2yuYb1zSTY6S/iVCIOKc1ziphAjtpwWlTfG38IRWLw51C4U2QFl8GI4FOPjfs3dAuIt6yANFPiCEbTrDi8qZQOeoft2P+TB6DtSoqYXKkOm8wYndFWDDArNuL+GuiW+bF+j11W6t88aG43tW+jfLQMyWSbPvxv2BR22s8TAJ9NyvQiV0JE20khZaeYfVLSJadS82JQXkdSrBurAbPONTsGoAwePHZT9VhDaYOnxgpuCyYscwJMwK+JIJ2f2r1vtR6da2SZ9F/3ZqHBflCZlFQ9huq6JW4LAV46vZAAV92
 FQdukKh/
 FlBR5erB8SQEo4rPNn7K2yllcvVge8maBthCBNkkxzxUIsf+ySiY7DqWqbHZLWe5hu4RRWJl3l6v3z/xTYtbR90h0AcehsCSTqgTE3y48Bu8dQmXW5SgUJa0sPu9lRskeAXeVU3Qsq7Rq5I7/75oIIiDIk4Ow20dZOIDMqqCDHS2wCIeq92o9E/bgau8r0ACRo/aOtWXoCZP6vPYeGB7Go2HBhvhHCAuqRxN71YNwC80a9POCnAIXN1HAwRrDpZu+gpgU0ul/71998ky4WwHSAI/yDORG30L+EgNeyN9cYDjPO8r3qYfktxRJkpkwJzkK/4sdA3tK2vz4MJ5B1z88cQ/sHSNxJiltY+RYM7RWDLcBHULEo/xtD2Rae84ZuwF/OOmODNlsnRhpyBUXwQkdnZnSbwWgMv0XfNZd2SlG0iY9RdZC4JSzwPS2zS+bw6qHXn4JtIhxt6jbPOf1vWA5gjl31FhijQescYnHdYLtFupArwtpv1ziIE8EOCz8FPVK7puRt8Dw5izHmouRHILJAEINo7iIaL1EufHIc3VS3icLNeh251AybVwsWlluqbyFktn0b0E9Og/Ohdm2YQBkaJaEJVfR6nyHe5iIfAVEkMy+pGLKoKXlk0tPK4HbGHWv3zkGYZG6pFW+rKU=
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
index f18df79dda55..850d2fbb1dcd 100644
--- a/tools/testing/selftests/liveupdate/luo_handover_stats.c
+++ b/tools/testing/selftests/liveupdate/luo_handover_stats.c
@@ -10,6 +10,7 @@
 #include <libliveupdate.h>
 
 #define INCOMING_DIR "/sys/class/misc/liveupdate/incoming/"
+#define KHO_INCOMING_DIR "/sys/kernel/kho/incoming/"
 
 #define SESSION_CLAIMED "stats-claimed"
 #define SESSION_UNCLAIMED "stats-unclaimed"
@@ -28,13 +29,13 @@
 /* The first open starts deserialization. */
 static char state_before_open[16];
 
-static void read_incoming(const char *name, char *buf, size_t len)
+static void read_sysfs(const char *dir, const char *name, char *buf, size_t len)
 {
 	char path[128];
 	ssize_t n;
 	int fd;
 
-	snprintf(path, sizeof(path), INCOMING_DIR "%s", name);
+	snprintf(path, sizeof(path), "%s%s", dir, name);
 	fd = open(path, O_RDONLY);
 	if (fd < 0)
 		fail_exit("open %s", path);
@@ -54,6 +55,11 @@ static void read_incoming(const char *name, char *buf, size_t len)
 		buf[n - 1] = '\0';
 }
 
+static void read_incoming(const char *name, char *buf, size_t len)
+{
+	read_sysfs(INCOMING_DIR, name, buf, len);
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
 
-	read_incoming(name, buf, sizeof(buf));
+	read_sysfs(dir, name, buf, sizeof(buf));
 	for (p = buf; *p >= '0' && *p <= '9'; p++) {
 		if (val > (ULLONG_MAX - (*p - '0')) / 10)
 			break;
@@ -75,19 +81,45 @@ static unsigned long long read_number(const char *name)
 	}
 	if (p == buf || *p)
 		ksft_exit_fail_msg("%s%s reads '%s', not a 64-bit unsigned number\n",
-				   INCOMING_DIR, name, buf);
+				   dir, name, buf);
 	return val;
 }
 
 static void expect_count(const char *name, unsigned long long expected)
 {
-	unsigned long long val = read_number(name);
+	unsigned long long val = read_number(INCOMING_DIR, name);
 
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
 	expect_count("sessions", 0);
 	expect_count("files", 0);
+	expect_count("liveupdate_num", 0);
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
+	expect_count("liveupdate_num", 1);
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


