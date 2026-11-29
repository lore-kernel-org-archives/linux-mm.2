Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14063606A323
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg1cdSPu
Received: by kanga.kvack.org (Postfix)
	id 53EB66B05BB; Sun, 29 Nov 2026 14:14:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F00D6B05BC; Sun, 29 Nov 2026 14:14:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 42C636B05BD; Sun, 29 Nov 2026 14:14:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1968C6B05BB
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:14:30 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A4E001408C8
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:29 +0000 (UTC)
X-FDA: 85489107858.19.60EDB3F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf12.hostedemail.com (Postfix) with ESMTP id 157314000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:14:27 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zg1cdSPu;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795979668;
	b=7466PvKCHBSylohp5+b/pK1OgHbkb1H/OgJHTUmyzt98++ACcJo/oQyJtbu8qSLhI3Y8pl
	VnFtqgkQw8hinTHEInhuQpdhPNIKMofAe15ow/2ftjk3TcsOJbb3zNGqroqumvs7yfgXWI
	HzH5Q2jof2Ls6FZiw+HY0dFaf5pk56E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795979668;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o7wpSeL6G0QpGcEme2lV9PTUvLXdPq2HjfhafRLkksA=;
	b=Y0K/26F6Li47/sLQcIGxYRJFuhctAZg1BtCEqqimlCzRMlVQ/NsZHSO7QgDjV0mZtKY/7B
	ySGnTPt/9203BsAoiUvCFcf+c37x+hd1mGHtMDh2yyucVnpEAUC5/Yo6+QkppmsVfFQZH1
	Y9Iu+CrmA5lBGkOBnRHKWUYIr2QHEOM=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Zg1cdSPu;
	spf=pass (imf12.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 71C1641420;
	Sun, 29 Nov 2026 19:14:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB48D1F00897;
	Sun, 29 Nov 2026 19:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795979667;
	bh=o7wpSeL6G0QpGcEme2lV9PTUvLXdPq2HjfhafRLkksA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zg1cdSPuUyyofw8ldla8JFMbgIcNT+j345cXpSvB8plCk8uA911euwiEMaAI7hDmM
	 5mRby81wVkyuAm+t6RbQDNAJrz3OQsc33+GZPVKBCyqBSM4OfQ0i3ajLhYy0wz8rO/
	 xYW1oopjk/jsu9i56xG6DBnl57REb9wmMcTwHYT3pxdx95++Gy6VWIIxffQEBxTUfQ
	 46qPtuAG6voeSkpsN0IvY+12OA1q7CpkEpeJCGx8OCvS1pP4QMz8t7L2x/OkqwPbvz
	 TQT1RmedPQ0Bv2TwRJWPGsJ/a0cBF0hdCUYCSSdM0WsHXKYTqh9SrpJe9K/hRLLXwY
	 E2dhZM8B33pcw==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 6/7] selftests/damon: remove unused imports of sys and time modules
Date: Sun, 29 Nov 2026 11:14:14 -0800
Message-ID: <20261129191416.92575-7-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129191416.92575-1-sj@kernel.org>
References: <20261129191416.92575-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 157314000C
X-Rspam-User:
X-Stat-Signature: kdcftfddkhj3t9ouqwjd7qf1kmmsrdin
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795979667-688364
X-HE-Meta: U2FsdGVkX18Ky9BweNKDGk9DRTWY0hC1Gf0KbrukZ5708u9hXLCiDFLLpbSawDWD6bzVrG2MWUCiOjYEzMGAnlpooReyZBeEjFIG3AEsChlc0JG94pX3pyIODl1AdiqiPE3ysfb95T/XkA7BFhsJiC+mxa27AntOyMhwaGJVazhN//z0EVWMLIxseOCzOS3x3RVXnO60SRVnfN6lMZWioX3jSa5PUbMZuFVUEFMQaqQMnL4J89+C0librRyswwWLqGYsiZ5iWgXyAFTSUUqaprbP+/3ruZS6XvRKgzGWy7PZ+DM5oRLE2SqzMpLCDJuatTV6B3Y7CoU89AvFxOvflLTn4/ertmf0lMOOLCzYiHEMXKGCfMgxXwRzngRMJ1hji/DC7QDw/1749p3fNZhrJ4FNeSQld3eScAgXc3erLydlbML3oBwGbqsrtQedf44v992BSktUNRlt2bmJsKD5tLLMw/+a3XsmNuxptl7y73Y6QG0Cfjku+64xn1X66nnGZHC94e7JW33Q1awxZXd5t+bC3VrqvtntpxQzhb+wR4KtV9t2duVWAvCnm1ebWYxPiCLKue7jrwNXRuIRwwd4wfRm1kV6nfdARkOatfW9MLYuPx3QuKTe5XGXBkXweyEMOezKAtbKS8y4z8mg3F5JtU6gVw0tD7Y5g7oI3r789DnyQDTqpvLNofbBZukb/CGgy6qwanXsfMz585M5yb1RyTPjjx9NbunA8VRavIxr+WoKeMoxPnzgiW/z81yiHIweOBZmjfW1yR4jBVPNjw+rCtzaX41EMsmEh3AVbj1dQ10ghUU6+UBLdC1eYtkchJ/0Eol9KppgT/CCVQ+n9og7wOO0oaJlqO0nO+ZFxbZNjZSsth4i0rgroyTi6OvsXYL1/lrqkhyF7whsAYaqthc95AZSydpXYyA1Uk47lLEsGWb7neGMXxyqUJ1HApes56PfNFmeuQwPpEpbRb8BPDp
 q0ZQkyW6
 6SEpW6Oh+C8V5LpSgQABARFRQlvHh/QjVJAKBoMvt5OZjjN/2Ppop9exSxYeCmJNSPGK1Cf+9tM2yUxlG6cfjCJXupJTC3UmzWUoBohcdUIOI4h+adxrsJIpGne7LQdsV2XJoHMAcjDLvlQJKY1lQlwVchaNo9sUmwAfzAT9R4FPLVl1rmas/hO2+8bVD+wrA81nCU1iTLMqg0MetH7hH0QRZaG1t4uiuJD+kjnfbg7NioqZRKzCVoP+Gn1ohQUB2gJBo79dfq4l+zdgDdTH05pS1Y4HvHpOzBFZHxXoBiBa0f5E648YJXVT9DvrwoDTbDpOL9g7PzDmzACPxl+6eyId+RL5FQ8M86RZ6gVWqWonncnN0c75Amz47Ayit3qoQ+CpojYDIGsK++my+LlL6ACMJGT/N5SQPfeELJVRLWESt9rJNeT2Y+iVTnkhh9jNV9q6yqS6TjHNNKAOIIA2F9vc36A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sysfs_no_op_commit_break.py imports 'sys' module but never uses it.
sysfs_update_schemes_tried_regions_hang imports 'time' module but never
uses it.  Remove the unnecessary imports.

The issue is found using flake8.

Signed-off-by: SJ Park <sj@kernel.org>
---
 tools/testing/selftests/damon/sysfs_no_op_commit_break.py        | 1 -
 .../selftests/damon/sysfs_update_schemes_tried_regions_hang.py   | 1 -
 2 files changed, 2 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
index 81774ddc55ac..5664f75186ba 100755
--- a/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
+++ b/tools/testing/selftests/damon/sysfs_no_op_commit_break.py
@@ -4,7 +4,6 @@
 import json
 import os
 import subprocess
-import sys
 
 import _damon_sysfs
 
diff --git a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py
index 625761c243b5..326a14f04053 100755
--- a/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py
+++ b/tools/testing/selftests/damon/sysfs_update_schemes_tried_regions_hang.py
@@ -4,7 +4,6 @@
 import os
 import subprocess
 import sys
-import time
 
 sys.path.append(os.path.dirname(os.path.abspath(__file__)))
 import _damon_sysfs
-- 
2.47.3

