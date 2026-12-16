Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3BC5C606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=TLdAl42p
Received: by kanga.kvack.org (Postfix)
	id 094BE6B05B2; Wed, 16 Dec 2026 16:21:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 045F96B05BB; Wed, 16 Dec 2026 16:21:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9D796B05BC; Wed, 16 Dec 2026 16:21:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BE9456B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:21:42 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4F1E212014B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:21:42 +0000 (UTC)
X-FDA: 85551118044.08.0087165
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf07.hostedemail.com (Postfix) with ESMTP id B863A40007
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:21:40 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=TLdAl42p;
	spf=pass (imf07.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797456100;
	b=vbRmKTR9ZkhkSsyfqy6UA+aLa8cEf7ZF+QOY6H/0WN7ThE8HZkVBq9ego4WrMbjfC0lngC
	3eK4QlkKDnqAvo5HR8YWGu2G1Y4AheFYpTM1A1oD+lTFgSDGMhDaxFN+vFDx8SGCwLLMlh
	aSzYhflEwZv0D6q2YdRj6FP5Z8r3MoA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797456100;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9LkGG97sdbBGviWw0/Q3lzPe8MZNwZwkIQsdvnqy3io=;
	b=HHU0uNwnqqNtpMCNxyI9XQsQOOvofk+hEc6IZdwwvqD/5qt13yJecXfxtmbUKGhTf6K60U
	73dMZG02DgfN0sU+jS6CAzyvJFvBGXe0fiZk0whqVRywxW2XAEWRzqBHZkmHo06dDZlz6a
	fl0LXvgnrlEwpllkSDmZTu10yBCVaO0=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=TLdAl42p;
	spf=pass (imf07.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=9LkGG97sdbBGviWw0/Q3lzPe8MZNwZwkIQsdvnqy3io=; t=1797456100; x=2112816100; 
	b=TLdAl42pklz0tWUUcXvit/6l3cJbVvUXwKASgE5XcK9LR6CbZf4uWcjK9uHO0S93C+Jwa/ufehd
	siFTpuKTM1TSjdVala4RaOxUweY3ZnYr2C4cSlH42iopY80Y/U74teQ7S1ShxsdSyVRBNXmSYya9o
	/V882ytF3xfcURzfUqaCFghjnwwO66fUgqlfejgEC+znwLzBO7eIBN/wE4tnraVoYO0YHDv2VjbuL
	mHj/7Jx7GezG/QyzOg3l1pHfEG+JyEBeZUUw+sjkNMMZqZkzNC/clhGojDdERkp4VPm3cBE3OxC6s
	0lddo222l5gjOQRRtVJ3EA4SIel8J04xCslw==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xdwRO-000000071VG-0VCm;
	Wed, 16 Dec 2026 22:21:38 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Wed, 16 Dec 2026 18:21:13 -0300
Subject: [PATCH v10 4/9] lib/string_kunit: Add test for copy_task_comm()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-tonyk-long_name-v10-4-84c6c6e7172c@igalia.com>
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
X-Stat-Signature: t57p8ezpjqmba1rawmgz7ayd6m5tkah4
X-Rspam-User:
X-Rspamd-Queue-Id: B863A40007
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797456100-102316
X-HE-Meta: U2FsdGVkX18owPl5skVBfK9MgGsQ/qZrpz5sExCobyzLeHuEi4mODXCXjCqYqtZpA5qWVCNlypD5nVNZzKgeB6FbGlXjvedlLOw/Eg/2oQbnr/fx0IXsivbTZREmDNoEbYzokTRjvHg9GGCWLQZqHZtuDO7PnUN/ns6+NnmyhiWVVC51PGnDZsjTP39YhZYZqX7VnzI46evpMmBY+r6E5gLG7DJs38F+RLx1j+leHhspkcpd5fDtsepqlBADPJvE+6IMXqe3v0jAOjBxWUEX5IrOXGaGXzHxbPFDJoaZDAfr/hQDG+YZuRYQ6eJRO0TQ7rVozwX6nVoY7W/O+SorAUMXutCnlCrj4LqLqXNkdV3Jg4von6mrNfrE1TzP1sEFB22eO/kujK89pUbQyPASBYHXgA9OesCXw+6DwKD5v0k8A9CwfTQJ0pTuLpbBzRimwY9oU0+iqZPuGIsHruLRO+xOe5hnwPGUOH+8RKyqC/h5Q4BfWnGgMG3icu1O792xwI+wFb05wKx8GLbN570MrPYnQzb2dgviQcZeQvbaaPZ7FerB0pbZnuItd9oYpMMt9Q7EiDtvAEUEMbOjp9GMYihZW8GK8aBI42SSZq9FiwtKgcN0WRVPtS+1fwQ1GBZ5lYJHisMJjrZSzC99wZ0x2lBazQmis37e03gJSzgde3rnHgWxxtECXK40q4IIT5mJtzP+UbryP3ov8zN7aBRDSw5T361xgJV7oE64TQ+9sPlkbgJqQ1AemZtEw6Wf4r4V0WLlZ8mcnOunYoCvVfUoSaHJx0C6iNXfNjcP9cDdBbP1zA6Fu47Z2eMQpVeA92I6UyUs7L35uc22lXdazbwaTOI/HMA0PozyhvN18m2W2avxRVJbs+LASmUsDHNeKSZbHIT+UkGqJx8PUHkSvlykhRcksNI6+SZ5r7UzefNXgRH06nRbi6Fdb7kjKICoE1XwibsxHsTPN00s4ENL1ku
 eaaC/STB
 F/FiLg1l0QlxyKXNUYDUq90EnKSK6CgYx5yEtrDbGgaWKbF0T3eysz5jvk69kJEf/kxKyPLUYa9kVt19u6YhsW7I0rK4+J02kh0ofLVX+zqlm4yp85O4qwKl3EpAMvW7xCVqktmm+m/3MLg6I1jxk8Iw5FuGohoj9aENRc7jr+aH+INAPriqqMEM3X/3H7nT7DpABznZk9O1d0ypHXpLp37J/PLhn9uj00iaMmo9kJEtk8sEeFQ6Vv1vTNYnfAan1O1YaQPRN5R3+A4LWlisyV4AEaA979TOw2Nx/OKLOl1LvlKKNg/UZi3u4n8/tZhAaTfj3geUh1vGLAVNp1Bk1KepLxCv0wq94U9BKZp+fLSt5M1bJXsx3t+Imb++wM8hALAZHxhr6zwpleCs162YxIAwWi6sg/Vgjs+WTChKGb3ViHlOqi/8TrALmqziIGUsgyRqOn+X70Zfc3RvlxKJb8XTKm7YyWaJTEe8vqUxcPgqS3TSU7ITDLsJkuvrvtBhg5X3ILVpXeI9T/8zzQ34maasMWHapwhye1xpjXZQ4wKxBrSrFebaXNeb/SbDd8aO59VrPdomwG1FKgPbYKtxbuCQ094NV4DQrDdNe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a new test for copy_task_comm(). Check if a copy from a task_struct
works, and special cases when the size of source and destination buffer
mismatches.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 lib/tests/string_kunit.c | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/lib/tests/string_kunit.c b/lib/tests/string_kunit.c
index 0819ace5b027..caa407b36073 100644
--- a/lib/tests/string_kunit.c
+++ b/lib/tests/string_kunit.c
@@ -881,6 +881,51 @@ static void string_bench_strrchr(struct kunit *test)
 	STRING_BENCH_BUF(test, buf, len, strrchr, buf, '\0');
 }
 
+#define TASK_NAME "task_name"
+#define TASK_NAME_LEN 9
+#define TASK_MAX_LEN TASK_COMM_LEN
+#define SMALLER_LEN (TASK_NAME_LEN - 3)
+#define BIGGER_LEN (TASK_MAX_LEN + 3)
+
+static void string_test_copy_task_comm(struct kunit *test)
+{
+	char str[TASK_MAX_LEN] = TASK_NAME, copy[TASK_MAX_LEN],
+	     smaller_buf[SMALLER_LEN], bigger_buf[BIGGER_LEN];
+	static struct task_struct task, *tsk = &task;
+	int len1, len2, i;
+
+	/* set and get task name */
+	strscpy_pad(tsk->comm, str);
+
+	memset(copy, 0xFF, sizeof(copy));
+	copy_task_comm(copy, tsk, TASK_COMM_LEN);
+
+	len1 = strlen(str);
+	len2 = strlen(copy);
+
+	KUNIT_ASSERT_EQ(test, len1, len2);
+	KUNIT_ASSERT_EQ(test, len2, TASK_NAME_LEN);
+	KUNIT_ASSERT_EQ(test, copy[len2], '\0');
+	KUNIT_ASSERT_TRUE(test, !strcmp(str, copy));
+
+	/* copy to a smaller dst buffer */
+	memset(smaller_buf, 0xFF, sizeof(smaller_buf));
+	copy_task_comm(smaller_buf, tsk, sizeof(smaller_buf));
+	KUNIT_ASSERT_TRUE(test, !strncmp(str, smaller_buf, SMALLER_LEN - 1));
+	KUNIT_ASSERT_EQ(test, smaller_buf[SMALLER_LEN - 1], '\0');
+
+	/* copy to a bigger dst buffer */
+	memset(bigger_buf, 0xFF, sizeof(bigger_buf));
+	copy_task_comm(bigger_buf, tsk, sizeof(bigger_buf));
+	KUNIT_ASSERT_TRUE(test, !strncmp(str, bigger_buf, TASK_NAME_LEN));
+	/* name is NUL-terminated and zero-padded up to TASK_MAX_LEN */
+	for (i = TASK_NAME_LEN; i < TASK_MAX_LEN; i++)
+		KUNIT_ASSERT_EQ(test, bigger_buf[i], '\0');
+	/* bytes past TASK_MAX_LEN are left untouched */
+	for (i = TASK_MAX_LEN; i < BIGGER_LEN; i++)
+		KUNIT_ASSERT_EQ(test, bigger_buf[i], 0xFF);
+}
+
 static struct kunit_case string_test_cases[] = {
 	KUNIT_CASE(string_test_memset16),
 	KUNIT_CASE(string_test_memset32),
@@ -910,6 +955,7 @@ static struct kunit_case string_test_cases[] = {
 	KUNIT_CASE(string_bench_strnlen),
 	KUNIT_CASE(string_bench_strchr),
 	KUNIT_CASE(string_bench_strrchr),
+	KUNIT_CASE(string_test_copy_task_comm),
 	{}
 };
 

-- 
2.56.1


