Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F02D9606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=qnzoh+wR
Received: by kanga.kvack.org (Postfix)
	id F14F76B05C2; Wed, 16 Dec 2026 16:22:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC6D06B05C3; Wed, 16 Dec 2026 16:22:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E01AD6B05C4; Wed, 16 Dec 2026 16:22:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B069B6B05C2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:22:02 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 31B681C45B6
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:22:01 +0000 (UTC)
X-FDA: 85551118842.07.29183E3
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf21.hostedemail.com (Postfix) with ESMTP id 828701C0012
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:21:59 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=qnzoh+wR;
	spf=pass (imf21.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797456119;
	b=Xlw2Tz5Z+LiRhzK+h5gLNFEt/PDIWR8VhrJ2BgvWcWD/oXp0cdGR5wOIf+EVXHPDjflsWu
	AxL+KcKdLLrRp7evYMgW3DCfcNNO7n0fIfpDyGa57KyZeedhmsVIUiTuA2TYjjJp2izn4v
	panGbvrjR9DDhRWpU4PIA8P/8uYtTPY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797456119;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9LEesZi50IDEzIQLbR0/cELOsDDLZ3F8HJlEjpWHfIg=;
	b=IBSELdWt7wupzQye7rKOSqLQjKOWbEzWRSvz4lJoQeB5yim2tnkwWNLuGmEffrzmiNERax
	ZvBPS7Jgac+8yGKEFO0yFz0EEt4vTSkIDQy6qS/vMWB7oKH4w7ZytPuloWL60XAm+K+i6L
	N4RKgIkParMXVfo6phE7OqPKIjzPNSY=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=qnzoh+wR;
	spf=pass (imf21.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=9LEesZi50IDEzIQLbR0/cELOsDDLZ3F8HJlEjpWHfIg=; t=1797456119; x=2112816119; 
	b=qnzoh+wR0SeYZ/5EZ7sqWw1N9RgJqzp0A61rNYkKCfSnQCIH77VJSHOXjJs+axhn91qdg7bv/Hu
	Wrd1XbDWTm4N8YIaw+OVdKgqNR1h5Y4qG1apBmbdarb9rJCJytePZWJvVeEcIr2f1WfFV+CvwjNBx
	Op91LT4eBaDJexG9MRu1sNMpK/IuvwqQKvZSXauw8VN95RbjvLsqMfnW/e72HGvV5eoL69u+ST9Sa
	R2mqJEKan3K+letx1ljbWKMtV12bxPdDNtz3OkOc7Q7cIjzzwPQcOxcY1djHDYTiS5WK0qi5wg1FA
	s2UlI46JxMIcje4UG//r3SfQbTE2luswe1Aw==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xdwRg-000000071VG-3bHR;
	Wed, 16 Dec 2026 22:21:57 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Wed, 16 Dec 2026 18:21:17 -0300
Subject: [PATCH v10 8/9] selftests: prctl: Add test for long thread names
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-tonyk-long_name-v10-8-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
In-Reply-To: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, 
 Shuah Khan <shuah@kernel.org>, willy@infradead.org, 
 mathieu.desnoyers@efficios.com, David Laight <david.laight.linux@gmail.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, akpm@linux-foundation.org, 
 Yafang Shao <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, 
 arnaldo.melo@gmail.com, Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org, kernel-dev@igalia.com, linux-mm@kvack.org, 
 linux-api@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2
X-Rspam-User:
X-Rspamd-Queue-Id: 828701C0012
X-Rspamd-Server: rspam03
X-Stat-Signature: dq7taybjb8hbfgc5ahiqzf9zneay5rz7
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797456119-761047
X-HE-Meta: U2FsdGVkX19l2yfvIWntH/G5AG0ejeAw/KH1X5EPk8SJjWsvCofoM4pYCouBz0ay5TF+nlEGC5jtjRXhbN51vp+jSBrZ+/lU7qCupN6SIsbJSTFKk9EyD2Dq5QClBESRzpruMcoeRW97QDSensjjAaVXRb23NTAkuRJi1n5qkpLMrzXzGsU9jc0oLTvTVM8PZCHcjMeSG0fwNWw2qCgCQnEkyyV4aTm10YTUefu+1L9pKIR5vub2NhaywIVwMGhAiabf3v1EoGsuQcKDHswCh2h7IHdHfGT7ojcR9vn+Sl4A6Un0cOmGPLXQBMHGRWtZp6z0Exk9QIhPsxCGL8vFswOeZUH2i72s3/+4NYyflZs+OLCygAo+8iaiih/k5o5q/Jg19rGy5Y1LdIbOoVyn2QVVRH749LLtBqXIGgtBFAfnQqHampYMOeCPjakNLAQstN0cL/m2gKlPQyi+O++CDjQgDsEONjFtgeUJ2mwZKKKukmtjDBv2y7TA1ro9tExoPjPNFkoN3bNSkhUewreiDjDp4XKilBA1AnXb76Is7bP0/q3Eag0D+wvfbqqb7paHEDC5tb1OLgrNoU6fOJL0KTwRACV3DT/zmN8EzJK7MssqXa9YXxlhVzpEzFvcwkYiSZjO8Lp8mt6BlLkIj8bs6RxB6MFZrCSzQdI66SpmlP2mYSJaW6QWYJvPXkAcXDGBWbyMgEZojMUBn7de9QJZJ/9fun0wHlYr9K7mvVcTx6E0Ri4m14NdlBzEEF8bHU2oah8tJIcr81rQXhAZ2gm2oVzE2AfzvQ91KoRt6DhxC7x5MW/JrwpPWfOQrk1V0OhIIzcs7J8fji18ub53RTDgryjTZKfTL13xkgKHsNPxXruP+D3mhXgI3fuK9z26Fa7LUo01HIcXwJ9P87HbKSj4zxEK+tyUnlPq9qiu3nDkdbAbzDBmsLereGjt8icBzruviugYCi482a5hbutM1kN
 EGEYFGvf
 rBGZARnpQG029VA5sTsqMYwZLSmIWkkR1krtxn7ufaJpJ5KDcYzqb3H8tQI46VViysoWtodgXsQb3aO4lhOQaLjEIJdSCON0KWnZujVwY1t2tXeqh4nG/S7OYsRIcLMKLlnLRIutlIuxqKRg8ZogkYpgH2IgOod8EPH2l3BaQUFZKgPppEbXZZnAcYyQLiyY1tPOXaBlR8HOn6uEb+NThxilzWbPW0PBTSmeboGvGY/u1L2AQL65myMcJWIhJtW8oVq8lzSwDEpAh3CB4wT0NaWzIESy/dWz4Jm9P5k9k+xBjITwo7Tdw0rHydThS8gI4NTDL9flg8MYI3kHPrxTF8a7p70/oMoefpggVzPbg05Ejx2Z6FPrprpUr7deHvdNlpvJRdk7iDLZUIv12jczY/5HTAsHjjYCWqnPpzCr97XQUnR6FLHteu2YOaLAM2NFpNmTTJGgIzFar0xBqiDxje7hLDc/CE2+GErr0QkImPK2YbE8urYYh961GbV5XMclp68cfuJVL2GHqg25tX5OjapRSfosiQgvtplhcc4ey6VkVVs85vewdPu24Gw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add tests for the new interface to set and get long thread names. The
kernel should accept the LONG_NAME and returning it accordingly. For the
old PR_GET_NAME interface, the kernel should truncate the name up to 16
chars. /proc/<task>/comm should return the same string ad PR_GET_NAME.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
Changes in v5:
 - fix check_is_name_correct() return logic
---
 tools/testing/selftests/prctl/set-process-name.c | 94 +++++++++++++++++++++++-
 1 file changed, 91 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/prctl/set-process-name.c b/tools/testing/selftests/prctl/set-process-name.c
index 843500051b13..e97cbaddde1a 100644
--- a/tools/testing/selftests/prctl/set-process-name.c
+++ b/tools/testing/selftests/prctl/set-process-name.c
@@ -9,9 +9,17 @@
 
 #include "kselftest_harness.h"
 
+#ifndef PR_SET_EXT_NAME
+# define PR_SET_EXT_NAME 17
+# define PR_GET_EXT_NAME 18
+#endif
+
 #define CHANGE_NAME "changename"
+#define LONG_NAME	"change_to_very_long_extended_name"
+#define LONG_NAME_CAP	"change_to_very_"
 #define EMPTY_NAME ""
 #define TASK_COMM_LEN 16
+#define TASK_COMM_EXT_LEN 64
 #define MAX_PATH_LEN 50
 
 int set_name(char *name)
@@ -25,6 +33,20 @@ int set_name(char *name)
 	return res;
 }
 
+int set_ext_name(char *name)
+{
+	int res;
+
+	res = prctl(PR_SET_EXT_NAME, name, NULL, NULL, NULL);
+
+	if (res < 0)
+		return -errno;
+	return res;
+}
+
+/*
+ * Return 0 if strings match
+ */
 int check_is_name_correct(char *check_name)
 {
 	char name[TASK_COMM_LEN];
@@ -35,7 +57,23 @@ int check_is_name_correct(char *check_name)
 	if (res < 0)
 		return -errno;
 
-	return !strcmp(name, check_name);
+	return strcmp(name, check_name);
+}
+
+/*
+ * Return 0 if strings match
+ */
+int check_is_ext_name_correct(char *check_name)
+{
+	char name[TASK_COMM_EXT_LEN];
+	int res;
+
+	res = prctl(PR_GET_EXT_NAME, name, NULL, NULL, NULL);
+
+	if (res < 0)
+		return -errno;
+
+	return strcmp(name, check_name);
 }
 
 int check_null_pointer(char *check_name)
@@ -56,8 +94,8 @@ int check_name(void)
 	pid = getpid();
 	FILE *fptr = NULL;
 	char path[MAX_PATH_LEN] = {};
-	char name[TASK_COMM_LEN] = {};
-	char output[TASK_COMM_LEN] = {};
+	char name[TASK_COMM_EXT_LEN] = {};
+	char output[TASK_COMM_EXT_LEN] = {};
 	int j;
 
 	j = snprintf(path, MAX_PATH_LEN, "/proc/self/task/%d/comm", pid);
@@ -91,4 +129,54 @@ TEST(rename_process) {
 	EXPECT_FALSE(check_name());
 }
 
+TEST(ext_process_name) {
+	char longer_name[TASK_COMM_EXT_LEN + 8];
+	char longer_name_cap[TASK_COMM_EXT_LEN];
+	int res;
+
+	/* Probe for support; skip if the kernel lacks PR_SET_EXT_NAME */
+	res = set_ext_name(LONG_NAME);
+	if (res == -EINVAL)
+		SKIP(return, "PR_SET_EXT_NAME not supported by this kernel");
+	EXPECT_GE(res, 0);
+
+	EXPECT_FALSE(check_is_ext_name_correct(LONG_NAME));
+	EXPECT_FALSE(check_is_name_correct(LONG_NAME_CAP));
+	EXPECT_FALSE(check_name());
+
+	/* PR_SET_NAME truncates to TASK_COMM_LEN and clears the tail */
+	EXPECT_GE(set_name(CHANGE_NAME), 0);
+	EXPECT_FALSE(check_is_ext_name_correct(CHANGE_NAME));
+
+	/* Names longer than TASK_COMM_EXT_LEN - 1 are truncated */
+	memset(longer_name, 'a', sizeof(longer_name) - 1);
+	longer_name[sizeof(longer_name) - 1] = '\0';
+	memcpy(longer_name_cap, longer_name, TASK_COMM_EXT_LEN - 1);
+	longer_name_cap[TASK_COMM_EXT_LEN - 1] = '\0';
+
+	EXPECT_GE(set_ext_name(longer_name), 0);
+	EXPECT_FALSE(check_is_ext_name_correct(longer_name_cap));
+
+	/* Reserved arguments must be zero */
+	res = prctl(PR_SET_EXT_NAME, LONG_NAME, 1, NULL, NULL);
+	EXPECT_EQ(res, -1);
+	EXPECT_EQ(errno, EINVAL);
+
+	res = prctl(PR_GET_EXT_NAME, longer_name_cap, 1, NULL, NULL);
+	EXPECT_EQ(res, -1);
+	EXPECT_EQ(errno, EINVAL);
+
+	/* NULL pointers fault */
+	res = prctl(PR_SET_EXT_NAME, NULL, NULL, NULL, NULL);
+	EXPECT_EQ(res, -1);
+	EXPECT_EQ(errno, EFAULT);
+
+	res = prctl(PR_GET_EXT_NAME, NULL, NULL, NULL, NULL);
+	EXPECT_EQ(res, -1);
+	EXPECT_EQ(errno, EFAULT);
+
+	/* leave a short name behind for subsequent tests */
+	EXPECT_GE(set_name(CHANGE_NAME), 0);
+}
+
 TEST_HARNESS_MAIN

-- 
2.56.1


