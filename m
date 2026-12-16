Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89AB1606A32C
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=M+2NxuTz
Received: by kanga.kvack.org (Postfix)
	id 0E3686B05BF; Wed, 16 Dec 2026 16:21:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 091936B05C0; Wed, 16 Dec 2026 16:21:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E9E5B6B05C1; Wed, 16 Dec 2026 16:21:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C87AF6B05BF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:21:56 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 557231A05B9
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:21:56 +0000 (UTC)
X-FDA: 85551118632.06.39DA6AD
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf03.hostedemail.com (Postfix) with ESMTP id C17462001A
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:21:54 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=M+2NxuTz;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf03.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797456114;
	b=cMcd6Dn4RlTttddSc5mF8ED8D3z9Rqmz5h8JnkZnEFFouGtuhqBYam7JAh2P7loVzkkIet
	A8ZPSkKrI5VjhdHtybTkO/y3ut6AkxNZveYsZdZ9Mw+L6FwgTSqGb+ud8PV42Btkr89bfy
	5BNIJ2KhOs5PCFm/NBWfysTot7IabLc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797456114;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oBjZ9GPAoKImZvMUsYGkH99qk0lie46BPuyrB1fUIYs=;
	b=7yTgoMuf8n1QlF1lzEHLUCHcq9LGLanA+47eZYJg2QgLK00RlottuihcnbpVOeZbz1gXKO
	Gmorsg+UJRYAZgkBeHolyGOfbkON25AqgOu8pad6ljFDDxmMm4zgeLnAr3MXe9K6+YfmXh
	e5NXf49mmNKQjaonE7NXJEGKZsjPlPQ=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=M+2NxuTz;
	dmarc=pass (policy=none) header.from=igalia.com;
	spf=pass (imf03.hostedemail.com: domain of andrealmeid@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=andrealmeid@igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=oBjZ9GPAoKImZvMUsYGkH99qk0lie46BPuyrB1fUIYs=; t=1797456114; x=2112816114; 
	b=M+2NxuTzIYaViPzz/mWLT6Vpn5SHcOkNjMXXUUUYPm/oyv1RjQBfqH2zeX2INEgszWJvLyBPtxM
	hG22QPk7g9KdPof2FKkRSoLSaEpfpAgDGQe/x8NiCaM5sWg5ju+4Ksy64VAqMMiI36bMeyFJBXGYP
	jfwfdRv8BpqHS1HVG60sOLHzwUJ5CQyoeY+TzGqdCDbkR+jTX8IvBeCOCaohrYXFXVpT/qQZhnAaa
	0PPNELk7uaV9fLm391ZTAEFUBGEymubXgGHsWUb+IU91AGKbOKnlT9Dl7TAdM4VU3AfWXt+WC1Nfn
	QpiWA96Z95K6B03ECr61UvLQqXleA7LYI9kg==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xdwRc-000000071VG-0jOF;
	Wed, 16 Dec 2026 22:21:52 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Wed, 16 Dec 2026 18:21:16 -0300
Subject: [PATCH v10 7/9] selftests: prctl: Fix check_is_name_correct()
 logic
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-tonyk-long_name-v10-7-84c6c6e7172c@igalia.com>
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
X-Rspamd-Queue-Id: C17462001A
X-Stat-Signature: p9dmnwmaftbeafzoeh866kas8z16gux7
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797456114-214013
X-HE-Meta: U2FsdGVkX1/AOkivScurfMNa2uA9pTWZivBDTCcaNeoV8uMz0iMoDRzfGcWM5JrG1wY59LwVec/kYFlw1SCyMnbM6yyL5pq8oJ/4Su7NNwiuv4idurUtSNpi7P/ednEOwgX33uGaULr7yH7X8TjQCxit/kG/CkIZ5H80YgwT390zWPk1RICkDCMLEesn/N74zt0Z8NDLot2EEVXuzgCRi76Et0TKSIgxDALyWpT1n78tmtBftdBR8+Ok6X31ytKoCAkZVLFgDYmu4kWT92XZOV4QO93gwPbhrlP+txJN6AfeKNsS+7xHvhp4ANXJieahoSsXv7hvEj+XMMf4B40wqnWbwggs4qWiOT4R+hotqB297lbiXCjnNifDVy556tt++X5Npn804G486Japjfq364IGSMeAjBkBxKxLMOOtghLz5SqbMK/JzR03yFT9PYEq6fXbYb0rwvgYi5fHl9WEbpWiZNMvGWlR3kGTCMiuVuCjH/GN/MqCdcvZCTWnU47esCz2TqfZvZ6CSOfcVIgF0/7P8GiXcjfDmEjNz3C9+jST5xHgjzPMssfekHZy1nz+9sEqJGrk8WQgIeG1myxvNHPuDypMH2YlY/IHFma+aNckL31j2YigS09t3UKUPnrrrrj+jBtsKuYZkXBHSgiO7DuoYT9i/Y08Av1zXo+IBoE83AbuZANtlf8l7xfLO7fikcQ247IgoP7jplWO5Y5817K2ajDooxcuGMuiMJLRUpgbJu33mGd2hEABUceCIAC7Q8oaUxkqJAjcCriSv1lc5KzoWBLuLqypCrUHu3E+m2/qIGL0TYct4/JXl1mavQGUz1yQ/QvhQSxfUeIz8lWy6E736Yvh9KXBC4ERT6QOoks09SGdnf7pnptj31Sc2QEXT7S5AFZLyMt3WoFlE0UdAGtgOMLAFbfg3vLUvM9WaY6mOYztfPik9gXRHniZyvLQa+UafBrEk6Bx6zkRqq2
 JTWw3FnT
 icZjF7c2dinZaAC5JVAbOFKvYtz06avAyQTK90aQ/geUT3FkgomgmbIRgow78phNLawW/mKGQdJCVYpw6QhkpwaTdodhBdz/15qp4ZK6UwWtc6/97b+1lBQozQNyT0CLw2i8fLGMBZ0ID1BG8U5Bw6FFxrk8wNpzLm7QKplwawgVRFV0oLMPaSZtDq3YpWBnceEwj3RVfG/OIKG9cI5dh/iOjtG5jYV7KtQeHTMeYhl7yEH/Z4ipjbHXD6xwZ4VfJQcOZMq7RnhveHbOSb0JoitkZhMTJaE7i1ED50igf3k2TxlTXFYZo2i6k9iWivs0hF1KSHILs5Iqlc5WSvgNkI6otkvsL+shAPREiZ1R9SkDypJLF7CnuRHawVRmVCqJ1W+6uplPrqAf9YRazT7iG3m7TMpLCjpFm7IUYpdMvs6hzLUtyDBZeMy/dws86SNAyzcXCw3CdSdjRs5OzHMPMlIxtSTc/l1tN3kV1Wg3zEpbQRXZJb64YEX3wv8kcxuEmhG8GAaDCNgZebLB7g61FBzF5yS+0xWv6X/gFJj6T9ypoKpfAWh/Gpcgpi4O4WNFjAgWFE5l22qKpdJ0XKiIeFGxfBYPJhGZxi/k/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

check_is_name_correct() returns 1 for success and a negative number for
error. However, it uses as assertion EXPECT_TRUE(), that evaluates any
non-zero value as true. As a result, this test would never fail. Fix this
by returning 0 on success and EXPECT_FALSE() accordingly.

Do the same for check_name(): return 0 for success, and non-zero on
failure.

Fixes: e0606daeaab4 ("selftests: prctl: Add new prctl test for PR_SET_NAME")
Fixes: d837813ff42e ("selftests: prctl: Add prctl test for PR_GET_NAME")
Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 tools/testing/selftests/prctl/set-process-name.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/prctl/set-process-name.c b/tools/testing/selftests/prctl/set-process-name.c
index 3f7b146d36df..843500051b13 100644
--- a/tools/testing/selftests/prctl/set-process-name.c
+++ b/tools/testing/selftests/prctl/set-process-name.c
@@ -74,21 +74,21 @@ int check_name(void)
 	if (res < 0)
 		return -errno;
 
-	return !strcmp(output, name);
+	return strcmp(output, name);
 }
 
 TEST(rename_process) {
 
 	EXPECT_GE(set_name(CHANGE_NAME), 0);
-	EXPECT_TRUE(check_is_name_correct(CHANGE_NAME));
+	EXPECT_FALSE(check_is_name_correct(CHANGE_NAME));
 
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


