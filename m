Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE65B606A332
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 01:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Yge88dPW
Received: by kanga.kvack.org (Postfix)
	id A63E76B05BA; Sat,  5 Dec 2026 20:39:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A3A806B05BE; Sat,  5 Dec 2026 20:39:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 94FF66B05BF; Sat,  5 Dec 2026 20:39:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 708766B05BA
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 20:39:53 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EAE0C1A06FB
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:39:52 +0000 (UTC)
X-FDA: 85511851824.27.BB1D6B0
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf16.hostedemail.com (Postfix) with ESMTP id 54473180003
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 01:39:51 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=Yge88dPW;
	spf=pass (imf16.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796521191;
	b=RgYZQANrn553VWUvfuXldMhnSn8gxuUn8HDLEVF+c3tXgO4jhVSzuHnXpuzEPOh1jFNnhq
	03mFQwHBju4GTeGrsErorXiFvOKrTlWuLfOLTxIR36DST8iKB6+f/wkayiX+JfALzzks4s
	PQcvIVCJEn/ZMBR6tTOcSuzr4rt0ROA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796521191;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tBadogLogVOZX6RYC8E1UYzzPiG5fiYn61iQfYgUymI=;
	b=UWXA2zNcdDCn5vrJmmFx3tU98FQDFKubo8FlLq8MM6RPPpCAZn+uBa0bbP4Rs1b4OXVOKz
	2RLX7oYhmCSA71cufsySg0MkA/UsbziaaI+pMHJHMwSo7zLDDUKoLCv8PdYOOHF7vUvRc7
	/zLyP3ac9T1svqNPWzDolYGFMCIBRBY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=Yge88dPW;
	spf=pass (imf16.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=tBadogLogVOZX6RYC8E1UYzzPiG5fiYn61iQfYgUymI=; t=1796521191; x=2111881191; 
	b=Yge88dPWKSOGIom+RFeh/d18yBjWVvrtRA9sjxT1fISa6JwASs6ZJ9Ak0wuOUey5yyRpDxFloH1
	gcygXsjBQ2pyC9kwQNKkxy6nttyGxaBGSU/SvlRm5k8ac75vys2AJCaADpY542O+6XH+tjDDy+iDz
	8qfGHGKOx+ZMjYXzQMK4Lc/p/cTTUHH7Ky4oXBkSwOyyTOY4wp/+5B2GIPzHbJJKygndm0eIlD6sP
	Iq620iIG2KiGxRWl1udgI6w8+y171hrubgU2x08cwDrjlLnLpSqkZ3wBMDscDcBwXLFkGEY0NpEFK
	UHiXgfKJiJTNP8R9gtQyB6Ip3P87W5pOuH8A==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xa1EB-00000002awx-2L0f;
	Sun, 06 Dec 2026 02:39:47 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Sat, 05 Dec 2026 22:39:18 -0300
Subject: [PATCH v9 4/7] lib/string_kunit: Add test for copy_task_comm()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261205-tonyk-long_name-v9-4-98244983d8b3@igalia.com>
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
X-Rspam-User:
X-Rspamd-Queue-Id: 54473180003
X-Rspamd-Server: rspam03
X-Stat-Signature: 4848uf9zhrpfqjg3j769aw8psongqdjp
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796521191-949092
X-HE-Meta: U2FsdGVkX19Tuo7SeaTz6BR/+Tn4pc+7/Bj+UJyqeOe+2y7l/2r3ygxJAbSvPm/bAQ1XCPyCzHW74LN70nbppfRTmnAWgOYFB2qCI6Oza7t1PVoCRycyTakRR4Fnz89ZMPGuHxKF+8Oj4QHa17+KRV76HErZabLD+WszfSYrKEYRONo/fdnlhfCjUczuIkhjLjw++s4JwKhcFyZiACX5fqx+4P3zoYdH/1v2a5QhYKotasgnDKQpQVKgBBM/bMC24xwxSAKA6RVKXIloQRQ9edkAGzRB89R85OLxstQI8SyBzxXPUt980r77FMv0oJ9aGULXWUW94ji2mHJhr/G7IPFJiPCIzwtdMlT/iVC+GSlSoekiO3WOeZJfaAtGAE6KDl5OjqDYR0AtkfBzJ8SlCnrruA//zT4zBuHITWhHuEmKUTKq7/hwZak2LS6Rc2+4Z9zknt/U48cCLDf49BsMZn0CDDoghB2WLmHdQsj7lrOT2uYAOmjZu41qGT6cQlXkG+6a0lDX3tHl++060tk4yOOvZWI4VyIbE1isTD8fRQxtkmiyxf4fU5pyZmUnvT6ktKISc9EO09BvS20EIFVJOUk87vzbP9sK4/KdteFBFb5Orvm8909OVGjGbZsT0TKjXynxCILQxOCXEpJv9o2vGsk6wYtQRej6nnGEaFhI7urTPXMqh0Vs0b0WvvLr/0LiOvzxWimciHgHgqlTr44cxSQWO8TLm540S413JloCvI30OqnT8ZycuBC3lpE0emDDG0yXrakIggMFttM7UNkg8a4AoU6mkZ123DFvDzI+6bhatRbG8BblUBBevQlJNqiN4b+Cw9Hz08IjJi+n2OWGi//h70PH8hTlUFnwOzyBMm89MCg5JjGKNHeNs/LxeUloqIuGZZ/K55mYjqRdZpp6vQj2co4XdGR6z33ihN8HTCQH1PdP43Kfoqm1Y6Nd1cY8Sx+pr9sIJercu5MrZ2m
 WgGCwF0W
 Tspseh4+xoVxHUEoL4sdVUGxagcb/WrF/gskCsp4UcYlij1e89wqvtLSBBOM/oCInJzEjp+CVaS0Qc4bQ+KAnmO9oiUHCubYG8rL0sIGvkE6XRBbS7A+5Q46LMqZO/gH+T3N5sOxmVjwysrgemthu/ywXH58Sgciw6bG5fUCm8ZelvuyF3AZsZ5JnLscANwjWp0Vwdgib/1JbMsbWoa7rgBF5Kng6HxKdtfdzQlBNev7T8H2NjE0Wbm0z9jwXq3W8x8IEGJXCkSClYzQ/HZvcJdA+M1BKOXLAWMSS0W15WPhCOqFFwIqdxSpFPh0iRuPqQDZPBj8OfKA/eS9dfTxtXSn44+z8BUzKs7dzh/z6FVQp8lgypr5xTSnzS/lO5WaEaKRx2w/M4ZjKl82zjb/ng6zgvCamQgtPfFz9rj4iDFvUkmgOGXYtLDTFVP43Ru2NxKFT49wfrDizQrYmHX0hgjW8mFTBAI7k2/Qk3k7R6F5cXlokA8yesB384v74eQxamFDKbIu4fwUMbg5J9CbpdJJ/9snitjaztpHDlnJFwmu6kdFC/gyKKP4/LGUru9eGBvrebfCXyabsi32jZ6NFlkxfD8d1edxKJc8/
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
 lib/tests/string_kunit.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/lib/tests/string_kunit.c b/lib/tests/string_kunit.c
index 0819ace5b027..30867eef1dc2 100644
--- a/lib/tests/string_kunit.c
+++ b/lib/tests/string_kunit.c
@@ -881,6 +881,43 @@ static void string_bench_strrchr(struct kunit *test)
 	STRING_BENCH_BUF(test, buf, len, strrchr, buf, '\0');
 }
 
+#define TASK_NAME "task_name"
+#define TASK_NAME_LEN 9
+#define TASK_MAX_LEN TASK_COMM_LEN
+#define SMALLER_LEN (TASK_NAME_LEN - 3)
+#define BIGGER_LEN (TASK_MAX_LEN + 3)
+
+static void string_copy_task_comm(struct kunit *test)
+{
+	char str[TASK_MAX_LEN] = TASK_NAME, copy[TASK_MAX_LEN],
+	     smaller_buf[SMALLER_LEN], bigger_buf[BIGGER_LEN] = {0};
+	static struct task_struct task, *tsk = &task;
+	int len1, len2, i;
+
+	/* set and get task name */
+	strscpy_pad(tsk->comm, str);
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
+	copy_task_comm(smaller_buf, tsk, sizeof(smaller_buf));
+	KUNIT_ASSERT_TRUE(test, !strncmp(str, smaller_buf, SMALLER_LEN - 1));
+	KUNIT_ASSERT_EQ(test, smaller_buf[SMALLER_LEN - 1], '\0');
+
+	/* copy to a bigger dst buffer */
+	copy_task_comm(bigger_buf, tsk, sizeof(bigger_buf));
+	KUNIT_ASSERT_TRUE(test, !strncmp(str, bigger_buf, TASK_NAME_LEN));
+	for (i = TASK_NAME_LEN; i < BIGGER_LEN; i++)
+		KUNIT_ASSERT_EQ(test, bigger_buf[i], '\0');
+}
+
 static struct kunit_case string_test_cases[] = {
 	KUNIT_CASE(string_test_memset16),
 	KUNIT_CASE(string_test_memset32),
@@ -910,6 +947,7 @@ static struct kunit_case string_test_cases[] = {
 	KUNIT_CASE(string_bench_strnlen),
 	KUNIT_CASE(string_bench_strchr),
 	KUNIT_CASE(string_bench_strrchr),
+	KUNIT_CASE(string_copy_task_comm),
 	{}
 };
 

-- 
2.56.1


