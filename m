Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AC4A8606A6A9
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 11:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gCdyJs7G
Received: by kanga.kvack.org (Postfix)
	id D64E76B05B5; Tue, 15 Dec 2026 06:21:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D3D016B05B6; Tue, 15 Dec 2026 06:21:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C539A6B05B7; Tue, 15 Dec 2026 06:21:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A8E2C6B05B5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:21:21 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4BB05405CB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:21:21 +0000 (UTC)
X-FDA: 85545976362.07.47A2004
Received: from mta0.migadu.com (out-83.mta0.migadu.com [91.218.175.83])
	by imf14.hostedemail.com (Postfix) with ESMTP id 4DBA1100010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:21:19 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gCdyJs7G;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of bradley.morgan@linux.dev designates 91.218.175.83 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797333679;
	b=ifuOfEQlX6ph6ifHbMXRtAoHuTdLrgw/COvCwx4hqXknHM89N2ttKRbuMW2eWsFWz8VmOY
	+2H92lRDAalrZG9rBW0lmWz1IcxY3L/igZSb42obppSDP5ucouI5xfCT5JFqZO4oOZhel1
	nEuJGMu6pXB6t1eFxjz5t3S+RHSUW8o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797333679;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0TuLkkrfYjGTLLLQbDfb71O03zVChxJH/2POB+nX7+s=;
	b=mf74o7R9G4jHMtlZ4KuXwkQQ9HssIxJGgRhxQHJGyvqQrMS0JR2wiFjKw41r8np7asviUV
	+V+B0QMlgIj8Ei5JqHrYCUEqpV7FLUVDCqiP8Qj9AY/vFXNVfu/FufMHA0uYbbW5PS0b6a
	MPzDHEt+2fitQLNq/fKfrupaLb6TOho=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=gCdyJs7G;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf14.hostedemail.com: domain of bradley.morgan@linux.dev designates 91.218.175.83 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=NcJQvsSXN6wY91wH5J3IG9h1GHBX2dwOWRPvWIL/gYM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797333677; v=1; x=1797938477;
 b=gCdyJs7GSGCxCXDoXGqhlC0VSC16tf3fPgW+Mtfwv/Dfuqp8sQcSy5raFwmx81RD6lszku1C
 IazBiI9/eeq+AY3pB2zpr1RnzPQqiZWT26am7lb9bCZhCRk4pesOjc0lgZ1PxK5opnG1NguuuLJ
 eo9ZNsC03/4aggRZfP1AxzC4=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 942a3cfbec305c5f;
	Tue, 15 Dec 2026 11:21:17 +0000
X-Mizu-Trace-ID: 942a3cfbec305c5f
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Balbir Singh <balbirs@nvidia.com>,
	Balbir Singh <bsingharora@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	Yiyang Chen <cyyzero16@gmail.com>,
	"Dr . Thomas Orgis" <thomas.orgis@uni-hamburg.de>,
	Shuah Khan <shuah@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH v2 1/3] taskstats: add TGID lifetime task counter, version 18
Date: Tue, 15 Dec 2026 11:21:07 +0000
Message-ID: <20261215112109.2101048-2-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215112109.2101048-1-bradley.morgan@linux.dev>
References: <20261215112109.2101048-1-bradley.morgan@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4DBA1100010
X-Stat-Signature: yibhg7q9q4zy15u61599cpfphwdmxdcp
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797333679-16351
X-HE-Meta: U2FsdGVkX1/X/SOXPcdbEkzfGoiJS3L4QeaWfzFKVJHs37BHeQ/msj8UY887yz0YPxzUTEIy9arnM0Z8bHUxJrHkuJXfZI0rMrtWhzIM8cyLqpP8KZX6Kz3+iAc7AIKB6YnFMa3jq3DqTtEXj3ROLg2DKs1pfVoPBg32XMyxIgNDXRRJngMAjxVfp9WBlZ726JTbjoR2LtJjC9V84c769ZxWmI88Cn+Lx5HLbVOulRUGE+/Y0yGr/y8R9FsfUNPgF9+GJ+yE9B10nDYryg/q4ULYg1hX0h/xyQyhW0/Tej3iuN90OwasvYht6jHpzklWlEqoUfzodwjBk6b8WkFkwpC1BqdO7wO/NnM7xoHMYd+D5Iyn56n1pRBaN8fhCs582rBhsfzjtSTPrGQMtpZNsLYQKN2EuWu5m7bA89sBdnfCm+M1Krz8I38SpPW52X1jkDCt5sJ+6S1yrBcSajkwZmDUPFFN4GPGgR9u0TVei0ZuM5/rexUq7SHy7DFbjAtxvgxdOoUgt43m9820vt3f5uJB03JZ4wTtvBJD32D5hPk91K78/vfAtKSXkwruYwrWKmDza0JpzMFTOjPhQ8A/3LU88R34ovuvrfGzyO32xoGGSqJlYXnW/VqrqYKMv7W/rqY2J5rUf/96JPROncJEtSsqNX/jqzAii0+3RgDNXoiGSsI3SWlNzzAfIF7Qt6JaQDr2eqv6c5qP/43Dr8w0aBw7of9lAfeUVxX9j1YG8grcmzZ9Z/WFcc3p18Yk5EKVAY2JBnmcIhZFLRNQWp76r92bdUtolmn9ZW8reIhnA2iwc4St+naz8pGWTig0G4L3zD1l2ZPZTrOmbAOoGl9e8a1zvqyEyahHcpz9qM5cbwTI7wfn/Uiw0AcrRx9tIHUZSyN2TQVZsEcL0PMy9kMhDwaV2lRBPtKB84Sf9IgamIbPoUPRL7xnJROIi9YazmhBTktEK+jh8zyX7SAnFJi
 tuaTK2Hw
 0uHXLTk0ek3S/1+iolfo6FSJDcSfqPZ870vyWU6yrtkHvB/12U19TTQSZmP2n/yhJtkH/S7JWwjtHqDFy5KtLyO9aD1xbuoXO6ODHiSPRi43UHuHDNLESZ77R7OraC+oEUKadl+al6S3TqxffRi9c+97oTnSvqwzs+sUA4KNAu47yxmF9dUjYISiYX6TCGU2/oWUzVB2u3QcAbt1yOcqJ6g6azzBvW2rfzKkmDvBYLKSvkSwndLtbUnWWAzZDC9a60QQTew9X69RW28HUl2AWmcDs1ENrXPfWEnia/+/gC8owUc0F+qxYmeGHwdX81hnhcRcXfNNSMca7z/Md0YaRFdH1REcOPXfWkiyY6jWPdem8a3FOLhggKGvT3meSAw2MHaZvn6BvVuguuoGDJIPQ9eBkNAHd/GLtbcgoA5fXMaqM/ddKD8h8zaCk30ALsoSpoNWPSC0JqoiAqCa9ZbonGfc1wevPGippNMaq4mSy49UYvU8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thomas asked for a counter for total tasks over the group
lifetime, so he can get tasks per process from a TGID exit dataset
alone instead of counting every thread himself. There is no such
field right now. TASKSTATS_VERSION is 17 and the TGID record has
nothing that says how many threads a group ever had, e.g, some
counter you could read on exit and be done with it.

Add __u64 ac_tgid_tasks at the end of struct taskstats and bump
TASKSTATS_VERSION to 18. It goes at the end, per the rules in the
header comment, so old user space keeps working. The tools copy
of the header is identical to the kernel one, so it gets the same
change.

This patch adds the field only. Nothing fills it in yet, that is
the next patch.

Link: https://lkml.indiana.edu/2603.3/10973.html
Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 include/uapi/linux/taskstats.h       | 5 ++++-
 tools/include/uapi/linux/taskstats.h | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/taskstats.h b/include/uapi/linux/taskstats.h
index 3ae25f3ce..97c343598 100644
--- a/include/uapi/linux/taskstats.h
+++ b/include/uapi/linux/taskstats.h
@@ -35,7 +35,7 @@
  */
 
 
-#define TASKSTATS_VERSION	17
+#define TASKSTATS_VERSION	18
 #define TS_COMM_LEN		32	/* should be >= TASK_COMM_LEN
 					 * in linux/sched.h */
 
@@ -241,6 +241,9 @@ struct taskstats {
 	struct __kernel_timespec compact_delay_max_ts;
 	struct __kernel_timespec wpcopy_delay_max_ts;
 	struct __kernel_timespec irq_delay_max_ts;
+
+	/* v18: total tasks over the group lifetime */
+	__u64	ac_tgid_tasks;	/* total tasks ever in the thread group */
 };
 
 
diff --git a/tools/include/uapi/linux/taskstats.h b/tools/include/uapi/linux/taskstats.h
index 3ae25f3ce..97c343598 100644
--- a/tools/include/uapi/linux/taskstats.h
+++ b/tools/include/uapi/linux/taskstats.h
@@ -35,7 +35,7 @@
  */
 
 
-#define TASKSTATS_VERSION	17
+#define TASKSTATS_VERSION	18
 #define TS_COMM_LEN		32	/* should be >= TASK_COMM_LEN
 					 * in linux/sched.h */
 
@@ -241,6 +241,9 @@ struct taskstats {
 	struct __kernel_timespec compact_delay_max_ts;
 	struct __kernel_timespec wpcopy_delay_max_ts;
 	struct __kernel_timespec irq_delay_max_ts;
+
+	/* v18: total tasks over the group lifetime */
+	__u64	ac_tgid_tasks;	/* total tasks ever in the thread group */
 };
 
 
-- 
2.43.0


