Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B24EF606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 01:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=A3yNp70u
Received: by kanga.kvack.org (Postfix)
	id 8DCFC6B05C1; Sat,  5 Dec 2026 20:40:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 840126B05C2; Sat,  5 Dec 2026 20:40:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 77CCE6B05C3; Sat,  5 Dec 2026 20:40:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 515096B05C1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:40:09 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C41061A06FB
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:40:08 +0000 (UTC)
X-FDA: 85511852496.05.191B7ED
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf31.hostedemail.com (Postfix) with ESMTP id 15CC220007
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:40:06 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=A3yNp70u;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf31.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796521207;
	b=t02p4gUP8XRdCKSqsbu+YEUdU0RbT8d3gAvyG8RaGEZf7D4AK/PNBd6TQieAEQDKHnsKC3
	eykK50IXWd5UCPn5oLsQVulTTO95rE8AJH+JDNFBk7FnidIzibcbpIdx9FS8/gdv4TgZyl
	XpRB+6elQkBGGXD8k1nY1gWC3bjLvFg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796521207;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mNPV/RiPin2Y8llWK6aL3DInBuHgfKh2O4iO5kyJ8ng=;
	b=NDIzG18CyMWkmLsRaOGIh1Ut/VStuPAFLGA4PGeVYANU3z5+OcaHJEhDKak/2eNF+Qv4+j
	nkzIpw1WYoq3un+YDy3fZ2xZHSIBZUPbnazsYMJzgnx5Ce6xzVZuKlumHOrnmuYL8NBzhZ
	3RYEV5QnngOZ0CCvjDeA48CldEN5J7A=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=A3yNp70u;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf31.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=mNPV/RiPin2Y8llWK6aL3DInBuHgfKh2O4iO5kyJ8ng=; t=1796521206; x=2111881206; 
	b=A3yNp70u/EA6v4ehuIbbyF2+wHFc9niQS1nSej0qAqMfeAMSsI7awTjKNEx2oYSShVzDIm7hwT9
	WwSLGVgGVe/MIgZzZou4hg+FmvgbNmD1GXhhK8uwY7mim1ZR9TE30rVf2V2qwutUcNS6Aj8FAhKre
	5BgFngK2s1DCYDwmlDKw7n3H4xa4RQhDToFPHytMm1CUv6AyuU3HkUY2218I4RjTL6OvU51YzTrUD
	9RAXFVbqKzddIg5KovoHz/Fmi5IlAqlPa5GPmPyloKVeKabqU/W8bOL/eZG4WXqEIkW/TTj2uznYw
	ZiXX0qx8E9cph4QE8hcVIyd6+mKZr2oVQpYQ==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xa1ER-00000002awx-0QpE;
	Sun, 06 Dec 2026 02:40:03 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Sat, 05 Dec 2026 22:39:21 -0300
Subject: [PATCH v9 7/7] selftests: prctl: Add test for long thread names
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-tonyk-long_name-v9-7-98244983d8b3@igalia.com>
References: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
In-Reply-To: <20261205-tonyk-long_name-v9-0-98244983d8b3@igalia.com>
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
X-Rspamd-Queue-Id: 15CC220007
X-Stat-Signature: 1oeb9qm6rds993c51hpugiuesuqqr18k
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796521206-504986
X-HE-Meta: U2FsdGVkX1/36lp7/O9pkfcGMTPMxd/8mZqC3tYBsMN3WBAYxq9SgKBGIbIPcjoRqQfbR5IQ8rg1oEdPiCH+MU9qww9WgVVOHH8JryUd/PcPeUybcjKzDEhtEXP2lo4DpWXlJRpMqFSU7JumZtikHKIQFSyBamlgkXiegIo7SQm6necMfYJj4gEL4jEyoFrK5IE+RVpCccXI94bPe10xXoiizfkdqgxcSRV+wZwHJNog7jUIh2WsVsxCyP1ggNq2cfVedeUDgXlBkM31Z9djpmrHCcIAVDUAaFpa51eDQOAPiXne2aGjxhgrFRV0ZK3B48ZCiLOK82FCyjkr0smdVDZzYwurAQuMuPVLnPfXtjFXEQt4ZhFBZ4rVRub+6TjU5SWS9OCt8IYxbJnu30nMcUgpoIjXqAxnwLG1uxgnTgG5F+A+R0VmK/1mi67ngrm+P/yd84LOwlEAtGBeVImCplNCE/P8XVwp3slfQ5xWZTUEBubA4RQiS//BBPthm52KIWhzVArNPNMt4MYT+ZpCtoucoE4jEjwqCJ44JqImpHFMC0xg2/L3Y8KNeNJqmdjJhKdD/OsIXCqgsDWdbg408/7yxY9+t5ALgv6SFu5utGthxuiUw3+zgM0P3E+BxHy+ULdHNlpKBEehIfCgiluv5Vwg3SsXar43P4jVeInZdE8qU+e5iQNo33iRv9sIxGWzKPbz35ONGPGFUKhO71F5LFALTP8cJDWiYCIBUA1yndSeYAs4IiGK0kc1qKW20Ix24HNdpA02ORkqnR5//k3tYDoUqeiEU6TH4rxU2qZ5dq1PLoAUB6xo+VckmrDbTOO9MBDznttPgsUFSaiUlaO7Vp9ed0VE2p+l8Ail8FSDTLy/tYd8qSQi29sN1CM37OCC6srPnpLtLsxjtkBosj8q3fnH9qAhzm4T9P12E2rXpAsHC4OVWeT9eGXJ7kkUZoOssCbVGufzvTWyKafSgU+
 gsj6rJya
 yDT/vrOHgpMb49E1AauiFPlg76dqcL+g+EWmquPZo/1JB16Awry6Kg5Vv3szIoVJS3ULKv5gydrXb1czNbuCUjZWHH0ZV4dyTalmbylg0zSjrvZTmNTi4BgJ6Qzxy+VVMzVNa/d6IsTHu7HXUbBhQhiMGD69ikN1wpEj9VhAgjjxvqkQFimCejZ1oCi2Oe6QL0L+qTzwFWFzFI1u2h3j7UVmwsSCvZU7NqrnclTn6HiviF817YEavWqr3AKliYXqjCXgIQNPEVCRQ/a2Kk/po+3Uk7L4hYVe2qDdV7+5W7MjhD/15GlxO9Gh92TI+lHXubnoQdx+aH7UevfT2gqxf4uogRRAOJk2szAPZrmdG+nAZTRJkFgi9gU/OCaW5JSuCG9RNHYEyu5ngRuw/kFvq1I4gF7++pfJasITgCDf3XZxl0F1CNYAgy4dRXVIiibOjlpGgsmughhSVZq6feE3OyJ1ncaBHmk+bPwEPc77o9Q8D96rWV4fe7Hus0YH1fCZuhHEDI2oL/WHkUO2puNaFdstBtXH/cqTCILXJXMg0yewOOURNhaknm3PSrw==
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

While here, fix the check_is_name_correct() logic. It currently returns 1
for success, or a negative number for error. EXPECT_TRUE() evaluates any
non-zero value as true, so the error will be evaluated as a success. Make
the logic more robust and straightforward by returning the results of
strcmp() and expecting zero as success.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
Changes in v5:
 - fix check_is_name_correct() return logic
---
 tools/testing/selftests/prctl/set-process-name.c | 57 +++++++++++++++++++++---
 1 file changed, 50 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/prctl/set-process-name.c b/tools/testing/selftests/prctl/set-process-name.c
index 3f7b146d36df..f05053aaba85 100644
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
@@ -74,21 +112,26 @@ int check_name(void)
 	if (res < 0)
 		return -errno;
 
-	return !strcmp(output, name);
+	return strcmp(output, name);
 }
 
 TEST(rename_process) {
 
 	EXPECT_GE(set_name(CHANGE_NAME), 0);
-	EXPECT_TRUE(check_is_name_correct(CHANGE_NAME));
+	EXPECT_FALSE(check_is_name_correct(CHANGE_NAME));
+
+	EXPECT_GE(set_ext_name(LONG_NAME), 0);
+	EXPECT_FALSE(check_is_ext_name_correct(LONG_NAME));
+	EXPECT_FALSE(check_is_name_correct(LONG_NAME_CAP));
+	EXPECT_FALSE(check_name());
 
 	EXPECT_GE(set_name(EMPTY_NAME), 0);
-	EXPECT_TRUE(check_is_name_correct(EMPTY_NAME));
+	EXPECT_FALSE(check_is_name_correct(EMPTY_NAME));
 
 	EXPECT_GE(set_name(CHANGE_NAME), 0);
 	EXPECT_LT(check_null_pointer(CHANGE_NAME), 0);
 
-	EXPECT_TRUE(check_name());
+	EXPECT_FALSE(check_name());
 }
 
 TEST_HARNESS_MAIN

-- 
2.56.1


