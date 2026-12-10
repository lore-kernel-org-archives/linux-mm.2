Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5967F606A33C
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 14:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Bd2cJ6QS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7vpwmfJH
Received: by kanga.kvack.org (Postfix)
	id 146AD6B0858; Thu, 10 Dec 2026 09:31:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 123CE6B0855; Thu, 10 Dec 2026 09:31:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB1E06B0855; Thu, 10 Dec 2026 09:31:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C440A6B0857
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:31:14 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 4824BA810F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:31:14 +0000 (UTC)
X-FDA: 85528310868.04.27EC502
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	by imf12.hostedemail.com (Postfix) with ESMTP id 9BFBD40016
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 14:31:12 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=Bd2cJ6QS;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=7vpwmfJH;
	spf=pass (imf12.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796913072;
	b=ZiMED/niZeRVqxDWQ3Rrmy/XVfXAfGHOrPfKh+ZcughwQ1ijcOnWiwese/NqMv7HbcSJVd
	hDgsbfy6kjvMvVQTWgKRmtLBz62MF5/K3g3j4iyN674pTaMVwH4AdMsfVjKKOiRNd/yGmR
	LnOW2/31EJDp5sarhW0MUGi9LQw8AtI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796913072;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qsUZbX0OZtrwD89BbJalFVzQ5svigkvOzrwqdgbV8tw=;
	b=sZ2BBAyM2aiGA9GjH9sdHpK198ByPN4kPsTUfMoa2119Ljr301kfnc89FKh4KDKsjIhtlr
	+GW3du4hcnKH8shzw5vXeIDVlEy7j9Tkqh2fqrvWXt5W1H7RErb65cZNubdexmAIPTApPx
	5LY4NLDJhT2JSo1fJhSniWohzeMVfv8=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b=Bd2cJ6QS;
	dkim=pass header.d=linutronix.de header.s=2020e header.b=7vpwmfJH;
	spf=pass (imf12.hostedemail.com: domain of namcao@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=namcao@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
From: Nam Cao <namcao@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796913071;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qsUZbX0OZtrwD89BbJalFVzQ5svigkvOzrwqdgbV8tw=;
	b=Bd2cJ6QSpHnqirzg/sMCprMT7smUspn9NkdyTFq1n7ofRk6y/Ay9QN0dNbJE4exNiL9ggY
	y5wSlOgxxjfWF/SupY2p36kElVraLcJExIXraWsDipQaeXu+dms+rz1twZPLZwUs3dcoEt
	ci+MIxd356IW0h2dlTMjiDbDRsz0xjxCS0JhXYq6Ak29fhC+Ry2ehIvWei4NRlePrVFm+7
	OLsKDSMcoxa5DrTbwbnK831S50gChq/GuagMYZ38yRv0tYF+kRtwW92jHx48q0LPtAdh4O
	XGBHvAtrt6fdMvDrSCctbdcgsbLCdhjIuX8kfcyhrdYy7j4VEtm+jx+QbTTN5Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796913071;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qsUZbX0OZtrwD89BbJalFVzQ5svigkvOzrwqdgbV8tw=;
	b=7vpwmfJHSYJ5p0r6CvTHAYCGmIBBTQKSpAMHjcyoRXruGVc8ijxTA7QNWzwW+Qkj1Af30H
	hLDsO3paLd2z8HAw==
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Justinien Bouron <jbouron@amazon.com>,
	Nam Cao <namcao@linutronix.de>,
	kernel test robot <lkp@intel.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 1/4] ARM: Add missing linux/string_choices.h include
Date: Thu, 10 Dec 2026 15:30:59 +0100
Message-ID: <4094a42557c36b607aa78d4f4de613619c14db03.1796911662.git.namcao@linutronix.de>
In-Reply-To: <cover.1796911662.git.namcao@linutronix.de>
References: <cover.1796911662.git.namcao@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 9BFBD40016
X-Stat-Signature: o65m7uohfpgoc4hw6si1xi58qbxw9bxs
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796913072-619320
X-HE-Meta: U2FsdGVkX18hukKHSbvY6x7A9By72/MyFlDnw4YXe9kLFNgRMp+st8sjWVr3L0fmezvgcU+xPtLj9pFE4iHp/rDdQtlvxQ/NdXyRFkrZOacpDyvT32u9b7UQkvOMI+RxzCpPr8GXvdF6XEGcr8NtDFuUDCbdf3mb5MLI8SS/JIbOuUeIjWg11yyDd4u55HNppwMlUGLiTc75lsWdcV6CVpKas6MpjyDgfs+vtF476X/CkinBila6SaxHlzQWBbwV/Y/34UhMsLYeDCAZmaUNJpRKjfpVnNmSQisQwV1/pUdd1L9VFpKbykUBKnxnPYx8p875hzQfB7HOUwrdsNzUGPYChuPlurofgFD9u6RGQV0/nof2PA+OpBnxlh79SAn3OP1h/NrviyTudfAfz4AF/b4AERzpsjKFYk05zBHEqo5+qoVjE8r1nZQAufGcsDbV9zF3+hAZME+QCFcYSljqhIPBq20pGvWNzBBTKdztYH5qAITWHZJg8/HTj5IwVh0WnBA9Ob/BxC0dj0at3EXzyoXv7IuV/XL58K8afU1wjVEupbUh1xavO8Ajl57u8Vpv/uoZLRAgGTwf4cWfKRkfGbUnQiGsa5aVepMjcBX+mo1jAelmpp/S8atPPAr9vULGSS+GWbXXjOsrMHJn4dv7nDU547hdQjFmkWrKZNVLmfveLSWdqZ+3cMq5jNFLs5RvBaStnTCCwPaysNgO6EgViNK3jzxhkGQyquWVHuHe1Ghkv5ucbMnSgKPUzJwB/SwdptDpe2JXTauq1xwzCa6iiVjX3iaEo22KZHNHzIFbay5pSBkUyJmTix+R7qFgZJgBuBU8DKZuf+AKDAFlgm2cAvm+HzI5I9zXA13BTw4WegUdduXnOpBST8bCDeIiNVdNhy7kaH/5Tagp1xqNXBlusvihKrcGi0rSLW9hnART/u3s9+3+kAZl0AdfMJA1LnvrL1i4qPYveCPlzzrDM4b
 EKAHDQPr
 G2wZanlQi+x4srDDTumyNBZ+R/M8lflhbKym9JLJGS1OmuxZoBdcubv0LNhq+ejQFZbaG5o/HZ6FKZjqL7n8DVBm7MmdPuc2Dti6ijPQIaQITfCJVPGKIzJfr/YoLnL20dKe64VhJ+mvUZzx5C/j1AipLGg6ynRt247qTwXsklggEK9Jtmgs0SRqk1ez9pIuc/ROwlrJkRsK1rhNG5ZQ7BTptNO8VKqSci1f+p11eX3fPO8e97aylDXjcfIyucNMc70WRAZ2o3WkyvJZFEvepcx7qJBZxpYugTl0TjtgafsfcW4nbXYJJgdAv6Eqf+BO8lCw7EAQhm2YsK7krlN+Q1/i0WMj5JS4T+Zh/I19i22N+szDQKoHNVog4S/yrvcBHEgU+fXaR4Bk1KgH7vkF6N+3ujnZLejeG7ftUkwL9lB3QVvPb13tA80EzL078RDss/VXyFEp1Ct6n/WU1E+zBVI03kCPEv0L6RRfIBGElloMOVhVPogiahJjeSKOFLG49BADcie7hCK+FJkOQQu4Cvsfmos9232sW1zmBEXCox67fueOi3hOcRslcRp9MsbphEPE5v9k47/pM8s+1EG3U02KJGAt/b7Q4sqwsYSi9hLWT3XL0r0RsRMH9Ww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

str_write_read() is used, but the header where that function's declaration
resides is not included.

The code still compiles because the header is implicitly included by
linux/perf_event.h.

Explicitly include linux/string_choices.h, so that linux/perf_event.h
inclusion can be removed by a follow-up commit.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261207232920.VE8AQ6qm-lkp@i=
ntel.com/
Signed-off-by: Nam Cao <namcao@linutronix.de>
---
Cc: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org
---
v2: new patch
---
 arch/arm/mm/fault.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index 0a09d4ff7718..19575a1afa31 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -15,6 +15,7 @@
 #include <linux/page-flags.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/debug.h>
+#include <linux/string_choices.h>
 #include <linux/highmem.h>
 #include <linux/perf_event.h>
 #include <linux/kfence.h>
--=20
2.47.3


