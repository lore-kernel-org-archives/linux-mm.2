Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEB40606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 02:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tnzWVipX
Received: by kanga.kvack.org (Postfix)
	id 831466B05B0; Sat, 28 Nov 2026 21:00:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E1CE6B05B1; Sat, 28 Nov 2026 21:00:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71FC16B05B2; Sat, 28 Nov 2026 21:00:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 1094E6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:00:32 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 866BC1607C9
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:00:31 +0000 (UTC)
X-FDA: 85486502262.15.95006A5
Received: from mta0.migadu.com (out-53.mta0.migadu.com [91.218.175.53])
	by imf26.hostedemail.com (Postfix) with ESMTP id 8B52814000C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 02:00:29 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=tnzWVipX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.53 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795917630;
	b=1rKnvstrT4tZXMhpDcB/1fSxInXsQnvqFOTWoIMq1Ds9OfjbFoapEMIls7L4ezXeh+8CH+
	Wc/DwxWgc0V+UIW+hTjw4/0I5A6hMrr5QJi7M4zNtN84YloRnU4BicgZCzK07tY4Pr477I
	k6fw/eMnZ+hb0xIEbGq+PrYisFUcl0Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795917630;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=DRvYc0T1zZts3cfq2IhCZmKtTnGF7ARiV/bz06CzB9s=;
	b=qVDnPRqNQ1s/LP6H5RicwZsP3J/RJXph4yyNhUe8ZfFbquWSASqbze2yxUdvikr+XbrakE
	BXQmFOd6J/Z+oT4jWnaFMlUXfJxtzlim58PFMWjRn73Pb2nzCFgA8Vdpi6QgOa1G08bKpE
	rYMziSgJ9D8Zy+fZxGFSVIqtsIJk9iI=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=tnzWVipX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.53 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Z6+UGli538mfhIPhIp4SXrn7ab639Kiq6kQwhS5tx8E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795917628; v=1; x=1796522428;
 b=tnzWVipXq7X1xLAif322rr4WDC78XilUmKZbC4zwehFIqCpNxq193S+X6fyb+0AyaViIJ1Kr
 fY+kDtsdIL1pfXelKl0RxnsOodUheBabU/HHwinGs3HtB6d8I36XllGQBjixGHoJp2rQI+n4djK
 qbYTMbwYGcjVd1Nw48JsU4Xs=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 2bc8921b53da02d8;
	Sun, 29 Nov 2026 02:00:27 +0000
X-Mizu-Trace-ID: 2bc8921b53da02d8
X-Migadu-Flow: FLOW_OUT
From: Enze Li <enze.li@linux.dev>
To: sj@kernel.org,
	shuah@kernel.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Enze Li <lienze@kylinos.cn>
Subject: [PATCH] selftests/damon/sysfs_memcg_path_leak: use common check_dependencies()
Date: Sun, 29 Nov 2026 10:00:03 +0800
Message-ID: <20261129020003.45921-1-enze.li@linux.dev>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 8B52814000C
X-Rspam-User:
X-Stat-Signature: 3so3gfkfhqzjfnwfwsympct5jo1iq8s9
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795917629-422483
X-HE-Meta: U2FsdGVkX18yptOCPjJrJdEV5boKS6oKjYJJvNYQG/m8IxLuc3u2P3uegTRfTUTGFq4eXTj8hrwOSnO2xIBES/B6UO3u/+wmoshfOMavnRX7VY4F+xNNTbmRDf1ldGFr6mJAfvARYTeWvluKFSELDQKRA9CLnmfo47YLBkcDnwqcggjpBoEqw1OrOE59nn8RzYh2dCKE68ClBszPHzMdbrOy9nLmUMjbZg5UH0WF6NjviZT3RyN5IQKF6umK5xjmR6wK3r5Ml8PmlQdWScUJ3h5SWz8vFva5sPP0u44WE8BRYbVhiLohvGjUELLe2cRZNW/YWcxj5UWOssIZXvCtp2qynxznPRXnMJP3EV42XRl1l+Yo8E/7rcvzJSJuIYTM0MBHUI0uqMF6/erxVEqEaFC/bOpgmXaCkgMmYiPUh7wVHEgCvES8rHXZ2LW5pIfvUlkC/aF0Y7LqXZwa/PMlZPejUHHAx/E/gfeweI7CA7OHdyyoIwShaykL2ov4NFEomQypIE7ztC/kRCdUc+0QkH4LwPY+CkNCE01uszo3MprCHgF65CJMvvR1lCcW33bvWIN8L8EQ7BI+ZHQAJW9pLKry/dWsiZEb75MdnYDWOqv0+rjVmXYPf1hyPYYwSTK8m+9WjjPqCxqFQ0y64t7pJrwl9NI3hhWpOu8KK5nHAvaz6MpSMkx2bsb5Yy+bHYLyT6fNZZJd1gREOSJZHsUNjYoDSL/E6ShLVWsN660p16hpR+ie9Yp1G38uxsYBdZLtLTbmJkZvkxq8HQf1wyP3fFrCs8EgT4uNJgKgOOj82u0bp+2FHCUS8F/bCIOwxaFwcSCH2tORevCyIjDCOPjtD223NPmcVdGCqwYxP/hHB/Qoxov5dlDuOoHCbE4o/tMdDwWG8UBqmXtgi/Au4nf98byJD76g1AKi6909rPg0gMxm+HxPHRGiq/zmKhHAcJlVkPPhDjyk+3qSQy7Qnum
 /tPlaVit
 E6J70Tx6dd1BM98rdCNAD1348W959DozgOBcjynfHJUN6NHQiAgpi17vV93CcRrJrErSIcH8OKlYjOonde1lSq9Syz2gVOuCa0kF1PtdNZPbHbwJv0ZFF6XvGvNq2EKUS7t9Hpwxgfg3PNjHtM5VAveW6g7h1p7qlM/cFmjgExkvZfdRpCxw+B4ZAA8N2ojgXadYdVAc8fk8ithhI5VnbRyY7jh74ZHOy4KkEzi57Spg7Qu6nycAEoFb046u0rbAPqXjudo4xOwljBU6HOkCyW754YDOxhFvVsP8x96gOJrmMx/66FYcRwpTGc3wGPo+hREOSpFKYDIMp9D0SvGdOj3RKJD+IU/4VPYFJLjkoX5ZeYKdj0ydrujOuF4mNS8oPYsZRk1xpIGZtvP4vAgHEhsGQrUubif0fj8B5WRYYsEWZUdJFQbe1BolZE6tRcGASy8MOr/iE9ZXhp1G4mwb7IM2ms7mSlKtLhGTbzdMAUJpvdo8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Enze Li <lienze@kylinos.cn>

The sysfs_memcg_path_leak test is the only DAMON selftest shell script
that does not source _common.sh.  Instead it open-codes the root
permission check that check_dependencies() already provides.

Source _common.sh and call check_dependencies() to drop the duplicate.

Signed-off-by: Enze Li <lienze@kylinos.cn>
---
 tools/testing/selftests/damon/sysfs_memcg_path_leak.sh | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh b/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
index d407dddb879e..23e4940d7843 100755
--- a/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
+++ b/tools/testing/selftests/damon/sysfs_memcg_path_leak.sh
@@ -1,14 +1,12 @@
 #!/bin/bash
 # SPDX-License-Identifier: GPL-2.0
 
+source _common.sh
+
 # Kselftest framework requirement - SKIP code is 4.
 ksft_skip=4
 
-if [ $EUID -ne 0 ]
-then
-	echo "Run as root"
-	exit $ksft_skip
-fi
+check_dependencies
 
 damon_sysfs="/sys/kernel/mm/damon/admin"
 if [ ! -d "$damon_sysfs" ]

base-commit: 23cd682622886800b912219e307cf46a99f69c10
-- 
2.53.0


