Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83D0D606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P/5na4W7
Received: by kanga.kvack.org (Postfix)
	id 24F1D6B05BA; Thu,  3 Dec 2026 21:29:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2003E6B05BB; Thu,  3 Dec 2026 21:29:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1166A6B05BC; Thu,  3 Dec 2026 21:29:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D1B466B05BA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:29:24 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 218A4401DB
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:29:24 +0000 (UTC)
X-FDA: 85504719048.06.C484963
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	by imf28.hostedemail.com (Postfix) with ESMTP id EB3D2C0009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:29:20 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="P/5na4W7";
	spf=pass (imf28.hostedemail.com: domain of hppiscas@163.com designates 220.197.31.3 as permitted sender) smtp.mailfrom=hppiscas@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796351362;
	b=YXt5NoTO0+CxzLetwTrXa8L5Q3orvP/21MrD4R5hWpLpukfvdKksJTODjlYyAmjzNSlJnh
	66ImLUlEURTKRjffi8OPjqr5jM+vlVusxiiA1XUn2q7CQZqM/xnlzgjG6DU8BiTWJTNFtt
	CtCZALKZlzhq/VSrkNz/IErlBJ2lG2Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796351362;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=+cLktvH4NE7ji3KBo4+1im1UKXGlPcPRKdOxEL42OPg=;
	b=5SFxirakBiQ8bgV2uq2Dt5GLaHc6f9jDc/ayM3WXLdKs/niJXa8yemZKDsvUYIt/gsidAG
	QnxHYTc0xwu+UW5uz+CbMmLbmIUtz8gr49NSMD99icc8ySivLNVrT1Qbw5+3CICL6TNSRa
	vTO3zTWl7rYm4M31L+0PUx+XZ/9dCxs=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b="P/5na4W7";
	spf=pass (imf28.hostedemail.com: domain of hppiscas@163.com designates 220.197.31.3 as permitted sender) smtp.mailfrom=hppiscas@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=+c
	LktvH4NE7ji3KBo4+1im1UKXGlPcPRKdOxEL42OPg=; b=P/5na4W75mCOJrape6
	5cbeckHeGx6euz87W3z9amlb9JxLvoDVMZwnyCkdL8FAesDDxW6W9Dx+BR9XmoQS
	1bR5wDegDn2pcwwSzkcEy663kPZpMr+EHw5eUbDr+DIEVPAODY/ppBp/MlHdZ2IX
	EEcRFkpeiu8VN/eNLPKCioe5Y=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgBXMio1JRJrhzaVJw--.8693S2;
	Fri, 04 Dec 2026 10:28:06 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Kees Cook <kees@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Coly Li <colyli@fygo.io>,
	Kent Overstreet <kent.overstreet@linux.dev>,
	linux-bcache@vger.kernel.org
Subject: [PATCH] fork: use IS_ENABLED(CONFIG_BCACHE) when initializing sequential_io
Date: Fri,  4 Dec 2026 10:28:03 +0800
Message-ID: <179635128328.74470.8992894868872270442@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgBXMio1JRJrhzaVJw--.8693S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF4UWr4ktry8Kw1kGw18AFb_yoW8Gw4kpr
	Z3Ka43G3ykW3WDZ3ZrJanakry8C39xXa43KF4DKF4xurWYqr4xXw4akF1YyF1Sqr4ftF4Y
	qF42939IvFWUZaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEq2NNUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7ha1fmsSJTamwgAA39
X-Stat-Signature: xt53m86wj8rq8pb34b98meuqoknbm76t
X-Rspam-User:
X-Rspamd-Queue-Id: EB3D2C0009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796351360-281280
X-HE-Meta: U2FsdGVkX18SVyk/xJlxx6Ynui69KUyD+xqgMGXVTJv8QOQh84uW06cBxh4/OIoMIc86CGHRXpALZcyJk4sB5h8dOFh1wsd1j7AGRIIOsKlfm2TTYiDwI1LzkjT1X+WEqX6fhpKpLZbHe7Yk3tsAlu9McPbVmA0PylKojXtTpwtl3GG3e1VupMQ1qfSO2FxA9C+lI7cxuA9L2HY8KoLhgu0Fu+zzLrqPPvQXE31h8QMCMyD7wkcQfaBnPTBcjoggFvPxbJeq7jqMJUnvyhzwu7i8Qr+gytypGSw4oYSlEt/ndkG9dBBm7U7nR36vNF8RJS8I/dggrFZpat11bj7WJqOHZrXmgH4+/9SLCqriyc36SP2u1K/nXLISWDXFcQDTAZDsYtYEAiEmQ0F/72JY/waX3TtlIkzVxtRSfEklk7kxt1q2K+y7pXGBMxsU6e85JsjaEnJw+EsHMvRHNeX+Rb1AgItRjVQ0PZZ8Dm6oFuiJObN/tsSWmVKPjzrrhtmOxVEid02XQ20tQr/VkeFYayQQ+lcJ2Z6PZ74bhIl/ol4Iy2CDmgFJjKi69cKrDUUAnYoFw+Bxm5a/s/R+nOWBL8hsZFSfiA5rk3YFgyFthHs9/BjEEixPuhgQlAv5uJsPWkl1D3sjqg6wcaqMMO3maa+eqTx3V/jYvoebuTBGqO+JsoJiJCrenHIUzel88DjZSvY/C7L7emmNC8lG42YN52j7OdF7y7u8KfSvqMfbDvwBg6dxrq63VEiTHCz3e1ybupY4WNU97GB1y6sseJfCeaj2Dc/dC3apHTB8sR0IuAfU6ssJFMw6IaWR9hg+HPvX3Aw5gqOphtLobsR2oVj3au2Qv2pDsiGeB3QYC3pxi5+rbNnp9sklT2MZopYsoNhWT21c1SVsCal+46bp/ibx2YjHxrSaKHSLSAdiD/Row1oeV498b96Q7NKs17cn+/XQ4uUetatYLW7Pf/+fGPd
 xIIWfECE
 DyLeS2ceLps5JUf8aUG7aDPXYfQEGcL8qiGSfySS394sU8Q21TUxTfUmbM2mCHZ6xf6Fk6Hz8War/Jp4dfhRJV0vGwu6ZlSVFqLd2JNFaatwyezU76DcgNZpypJQgpxlyI5Q+LBr/S/SPNfAxTDtXSCHfDWErKZIAXFdTfzeQw5pJH71LxV20Z915taeHkEG5jrKjRoISC2cS54QVLT9Yi9wcO0zk9bPGoaOKOHuI+W0mwJFPsaNv6WTMdi5uRLrWnnkPe5GticAaQDns1MjsPH7i0ZfDm4gMoWcOcHIIX69P+SKQBwkda+aEq1i8X2EKT9irXDw91+1879evlNo6viMQU0P7Mo8Vmh33jOPMYsQsyI+2aoJVU1///ji0bE3yiJsbBmBaX/sysOl1XOUaUy1mWYlG6EAxtjNQAmOq5WA6HtfSyqGXBFmRama1cvedKlv3Qn4hXFyozyeCXJ4U9zw9xQtKm+n9rg4dpmqMZTyanVHVF1tGd1PSgvWKoY11cZFiIIW1nm5WRtTqglpYg89pWb3UcOQTObs7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When bcache is modular, fork copies the parent's sequential I/O counters
but skips the code that resets them for the child. On a miss in the
recent-I/O table, bcache folds the inherited count into the average
before updating the current count. The average is used to decide whether
to bypass the cache.

Reset both counters for modular bcache as well as for built-in bcache.
Leave the bypass algorithm unchanged.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: cafe56359144 ("bcache: A block layer cache")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built fork.o on x86-64 with GCC 11.4 and W=1 (CONFIG_BCACHE=m). No
runtime or hardware test was performed.

 kernel/fork.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/fork.c b/kernel/fork.c
index d55a7d21a8fb23b908466b0024aab3f917a6eb7b..cefb6e97b83a4bd9b2f5c94c46e31b5b57d5cebc 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2285,7 +2285,7 @@ __latent_entropy struct task_struct *copy_process(
 	p->blocked_on = NULL; /* not blocked yet */
 	p->blocked_donor = NULL; /* nobody is boosting p yet */
 
-#ifdef CONFIG_BCACHE
+#if IS_ENABLED(CONFIG_BCACHE)
 	p->sequential_io	= 0;
 	p->sequential_io_avg	= 0;
 #endif

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


