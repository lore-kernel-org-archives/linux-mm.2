Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67F85606A696
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b8ZVf5k2
Received: by kanga.kvack.org (Postfix)
	id 359FC6B05B7; Wed,  9 Dec 2026 11:24:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2BC5D6B05B8; Wed,  9 Dec 2026 11:24:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F9436B05B9; Wed,  9 Dec 2026 11:24:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E8ECD6B05B7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:24:31 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 603EE1C3AA9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:24:31 +0000 (UTC)
X-FDA: 85524967542.07.A081AAF
Received: from mta0.migadu.com (out-250.mta0.migadu.com [91.218.175.250])
	by imf27.hostedemail.com (Postfix) with ESMTP id 5B44940015
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:24:29 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=b8ZVf5k2;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of bradley.morgan@linux.dev designates 91.218.175.250 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796833469;
	b=D/2aoNNOiu5aahH3vMr8TU+jP6CJEy6FT8n6NBP2nyffZfM04im1VYRM8lMBaAT4EKwuGi
	rJBFugtCWHHWuu2f7rvs5+R/g43m+apXdfZMgxLotkwCzQpsC9Cb02FN4vP/E7+ml/9b7Y
	vGKXAucZq3kiylOUuSkBxzxrjXWXXc4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796833469;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E+C3w3mmRRkNZPFezQ7IQ7wKgi1ka7i9ueo7tOGeIr0=;
	b=X5DUyjaSs+hFeVvB52oIIy/UHOZrqmTpwIrCYdeki+yZB7j4vrXV0gfngEM8EdxSFWHTlo
	eHmbTQEAS7s+w09Iuiiez7cg7+p6aI5Ef1z5sf6vOHd2AKUhA1jEn9CoTgK/DtXxv2oI2V
	qyTzQvbZ8e9HY8IVogLj+sGv19bj8OA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=b8ZVf5k2;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf27.hostedemail.com: domain of bradley.morgan@linux.dev designates 91.218.175.250 as permitted sender) smtp.mailfrom=bradley.morgan@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Pe82beoAvmxDX584fPxQ4YGUpMxh6TMzInQ4KJ/fP0M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796833468; v=1; x=1797438268;
 b=b8ZVf5k2HRNMeyLyfxYagFd7WGfhk4H1Da2RHKHuxjfPaz38k6yZUnfgFR5+TgfkSXJp9W8X
 FMfeX7EmQycJKY2xPcD6ZxkBQZvt4Cv/ii+aCrAz2yecXNTZGC8OHu0loPGGZcrBD8TE5pUsXpa
 W/nynkxS+y7wRDxM1qMI9eM8=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id acda08111a6d874b;
	Wed, 09 Dec 2026 16:24:28 +0000
X-Mizu-Trace-ID: acda08111a6d874b
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: akpm@linux-foundation.org
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	balbirs@nvidia.com,
	bsingharora@gmail.com,
	oleg@redhat.com,
	cyyzero16@gmail.com,
	thomas.orgis@uni-hamburg.de,
	shuah@kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [RFC PATCH 1/3] taskstats: add TGID lifetime task counter, version 18
Date: Wed,  9 Dec 2026 16:24:21 +0000
Message-ID: <20261209162423.843454-2-bradley.morgan@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209162423.843454-1-bradley.morgan@linux.dev>
References: <20261209162423.843454-1-bradley.morgan@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qbbdncidkxmgjuasp6emjmxr8fi5xmdx
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 5B44940015
X-HE-Tag: 1796833469-282795
X-HE-Meta: U2FsdGVkX1/4zMkmHEGub8w3Y6F1VgndVl8p3baTrAoLpsAjB7OhVanA+0dC5bPethRsCwNC+O9dLkQjyS0Z7KgzzDYPlEBl0jb+czVfZxWc/rePJpG6P55CtR/Fz6gYRT1jEnlb7V70K0L7Pbo8Hne5+M9dR2ii1ZlA0eiaH4tl4bha7Sv40lyj9/Mm9uXzhb/vqm4Fg//hfp9e6S2zkhkq/ivJ/cVHpO9X6Bp2K2d9IifF0fU8ckMSHUhrtlvVODIjdfj8/E0s8DmeM+PSlbh6s97Wagf8Df7lAJQT+wDfCUKQ/FvXWlBZCxDq2QG6M0Wt3JwIWOvlqB+QpsBDeb8ofD9L/WvEw+F93ikurlQupClNfy65qs2JWqtGqKLl4PSTbT1P7QyMAtIJ3zJpikCogoKXz1MUSUHRgTiwuHDn3HlwyA8PGTc1D9lriEF5ddhH0fPHsV2mH5cWO3x2jBgIokU/r4qXEoZnRd4eGR8hOZ7A34b1xk6MbdMg7ira6GxCK2zjW/j0ZQVa+bf6Je9t0PFuWapYetC5HbgST7vKTtwdLLQI+mMCIXrSwscFUJuAFxWpnouLzjRrnjpsMTNy6UbW1tEv2Ao8zVLLuDp2tr5w7nIqogiwOYEXZ6WT1IAHf1xSOVnT1ftbeH5JIF5JdGjonxQgar1m+AgoRbp+xyPUPUIfuOFyNxbaCqICXU6t8nqgrKUCLWkGYolg2Bovk+d9PNgVUUIScAsFWfUloyxUKwWfRCrUGk0abQdMuzi3tdI0yd9aYCJf5CVjIa5YfgrlMWIPh4exRkqKJAKfD0IR3SGDcjtXznK3xYZrgglSf+wGf2yatlEEgrTucq+9qDBzH5HlsCugyczi2HgRgmkaTLf8n8YLAgV5IwQAltdTwrOAx5jeeLAm3l8nUn2fcV4OzqhBxHTD8tPoEtALQvoWwIYgEDnIysDtu2+3jyADoe+o8bMAcUlQmlj
 oaMOTVIC
 minjkD8sEEuCMihsHTx4Zrc/sNVkHY2ZZlVPu0o0ZAKwlUzuT2WyIjiB9tQdHS0CfsGU9PNtp4CzoCu2dXJmh/SeqgxQp1o1YzyyBiiUKeTtEd7HNFbHZ65eG7s6R8lMeY0BxjCP841CLRazSTLPXiJErcr5qtefElsu/i4CZt6r22BJo9Rq83CBMAeW07hLTg++ZkKAXukl/7A0+cEfjLdi1BCtfs/dfz/nHHMTjGUGszMytiICEIH/WLhKBkvrC0OGgoNiPUgEGoGBaOhQ7Cd3w47Et8GSIvN32dZmTjAmg8dKpWlzSWmOE+h24JSXFnc6SVyKrIE3mrj1XFlTNPdunmeHZwQB9V3h8KQZGnC2SNb1hxbzp81x7DKsiQVc7gqe+AguJTmGWmMd+nUgt33O7kKzZqMV9kmBINYXnN56DTytgYs31ALp+jCHhKTA8x9vq61zIfQ6j+xcY7FAZB2MKFXNOoKaCERLvcb7+dQZGzZE=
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
index 000000000000..000000000000 100644
--- a/include/uapi/linux/taskstats.h
+++ b/include/uapi/linux/taskstats.h
@@ -35,7 +35,7 @@
  */
 
 
-#define TASKSTATS_VERSION	17
+#define TASKSTATS_VERSION	18
 #define TS_COMM_LEN		32	/* should be >= TASK_COMM_LEN
 					 * in linux/sched.h */
 
@@ -244,6 +244,9 @@ struct taskstats {
 	struct __kernel_timespec compact_delay_max_ts;
 	struct __kernel_timespec wpcopy_delay_max_ts;
 	struct __kernel_timespec irq_delay_max_ts;
+
+	/* v18: total tasks over the group lifetime */
+	__u64	ac_tgid_tasks;	/* total tasks ever in the thread group */
 };
 
 
diff --git a/tools/include/uapi/linux/taskstats.h b/tools/include/uapi/linux/taskstats.h
index 000000000000..000000000000 100644
--- a/tools/include/uapi/linux/taskstats.h
+++ b/tools/include/uapi/linux/taskstats.h
@@ -35,7 +35,7 @@
  */
 
 
-#define TASKSTATS_VERSION	17
+#define TASKSTATS_VERSION	18
 #define TS_COMM_LEN		32	/* should be >= TASK_COMM_LEN
 					 * in linux/sched.h */
 
@@ -244,6 +244,9 @@ struct taskstats {
 	struct __kernel_timespec compact_delay_max_ts;
 	struct __kernel_timespec wpcopy_delay_max_ts;
 	struct __kernel_timespec irq_delay_max_ts;
+
+	/* v18: total tasks over the group lifetime */
+	__u64	ac_tgid_tasks;	/* total tasks ever in the thread group */
 };
 
 
-- 
2.43.0

