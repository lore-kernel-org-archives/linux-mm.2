Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C490606A330
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 05:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=bDjSJMOD
Received: by kanga.kvack.org (Postfix)
	id AB9BB6B05B1; Tue,  8 Dec 2026 00:30:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A917F6B05B3; Tue,  8 Dec 2026 00:30:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9CE566B05B4; Tue,  8 Dec 2026 00:30:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5D4816B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 00:30:10 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2A4451408B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:30:07 +0000 (UTC)
X-FDA: 85519689654.07.68F3123
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	by imf26.hostedemail.com (Postfix) with ESMTP id CDAAC140003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 05:30:02 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=bDjSJMOD;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf26.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796707804;
	b=FN8tDjVaHIdTLTDHGD6eqj3HrUC1Hp+bh25rve8tnTiy+U/MZtxlFArcbpwohCMyG7Kmjs
	UNQH8+b6WsohJ1PBjELIK2wctRjIsQ4F1Rwe3jXsnK9uMH9wfMoMiMl0WC8aCXoGl5gFm1
	ljKutohSLeXOzaD6/zjKnDu3DePL27M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796707804;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=xNpDOj66TFQtO3ioUJPLdr8I//rHoVb/1REXiuRRla8=;
	b=PNvNoC2rtjRBhylcSFu1riuSFU7wYpXKLc5aSWXrUHo24M+2tfLm/rFp24PgnuBKd3ZB9n
	je8+4T7RHB4enHMiojFMMwA9qGpPp+V8d5waGPPOF5wOW/UYlihbVbrGvGDtUyRQVFWGHP
	+CZ3+CfRx8TSxrc3q9pVvw6iNmo3PQ4=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=bDjSJMOD;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf26.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.132 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796707798; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=xNpDOj66TFQtO3ioUJPLdr8I//rHoVb/1REXiuRRla8=;
	b=bDjSJMOD9NuDa55j1x/h59Xu5Zh1TkJKOpCk1LJP8ZJ6XYUxL8YvtrPKCfP9GvPOiqAVd7EE6L+0VezmkVl/HPeDpDE0TmbuphxDEWW+R3KQFherU0bHiBx/oeT/PlxNMRzd3TY7W6tiWDxWNWWKwfG2qAfgPu77YbPZdbKNuao=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R391e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XGfixNR_1796707795;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGfixNR_1796707795 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 13:29:57 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] various fixes for shmem
Date: Tue,  8 Dec 2026 13:29:40 +0800
Message-ID: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: CDAAC140003
X-Stat-Signature: cdb11qmq7kbzpccsycobcph4gmyeks63
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796707802-308949
X-HE-Meta: U2FsdGVkX19bND6PJcWKqby4M0eg01F4xZUszzP+NZtBaYRZnFehZSAV26VVk0A5EiPem13tTmXCrZn0i+MC2h1GKCgj5jSLovIQVhQ6V4r8/pUEy3jz5yuqHyRIh7zS5uHtY1z/K1LDSpH18LSThRHISbg1uNJAzIX0tHBxNmXj2vp7NT/MjNnRXDdh9O1OKXnblm7QuG4uHWRLh6vJIQIbpAGNV/HaSLFhiCSK5aPs0W9colbL/HUyXs/AsFDr2Mwvf39PvR+5KVoXKmoy3PLOyUFvwFa+ZpMafcCoXWf27qE7WQfLJxiwSb1P9WyyvOhdOubxm09Osn9T3AZYJIi9h9C8YZBIlO9iS3ZmdBl15WP8j0FeqI2ctrghcEf9evLphgprkKUd/DCzkcEb0gpPSV9Fv5kcHUZXk/9wvB+A3iVcSnEyrDl+fkUOxoffBEmNo9L8DA6Pk7RffxtnDt3odi03KoB20rm3FjKGwqPrfTUsAAOD/v1G4rr75IbDtJytrurZSjE1LShKCsqu7oCgiNA9PFYdwHrwlD2Sr+Q56jhWNcwGoIymqToZbbVjnTddbllA5Oi72OLgO1C/+V9m85bMZOV41LFFBdtE34wNXmpiZ2d39g/NrFhZut9/BUNbZNR1LquYSJMCWVArMjLxhlfws0ZN5GIkZK2wNHSoEyV+uicpa/nzRk1Ob1ORmhDk7OfCXau0hI9mhlF69FBiYJ09LbOOUziq/riAargEslo4TN6sCmVp8q/tJREUgf3zAM9UPud4KJcTEidYFVZoY78m1t7YsBMCoZKd+/a7oPQSmjPPX4Xx9OcGZlpiuXP3LZeU1afRz8bD/+cueOBPyYO8vUBpTIexgjHf8QPDATxdKZxjhYlnPNS1X62p7V6bPd8ANp69SS9E8Y/RCcl2ZC+wK0iaYIJf8nfuvw5Z0nO1nlpzB9pZbfq0kSGHuh3qqRDd7fQyLZ2vbaO
 3oTR1Fhn
 7heOxHZaZkC1U6N3GYy81ms08AlhqYosF/kBm8G6czrv1cguRbbjtgAjPvE89YOBG+6ARRcscF6K/HbEjgN8hnZ1fLG70tfUXqbO/Nbr8/99B1P6pqdvw/+6fR0QiwAGdMBO8OZTL359QvNoAnqlC8o2jPdSTtMMy2UgXxVx+384VHZ312aNuuQ5Jzxsj2r6BC5ejhrvQiECWr0YoSyR2cBXj443Jz1JexxeFYXK1uXkmp6xOR5vW0z7yMjgVWGEA3ZIxYWWeSkLRD7tgpJ1NRwAcQwEiKc9hkC3eerlmfefBueXfCdaNC9hZtiETl7E/gYiONX92fAjsLDri0+fsDSm6FX8ak7WbsVZf/deiYC5sQE9lkkGFfatvAYCwKp7tGtM4r4S2lItI+7qRsDr2lsLrLWiKefZmL7yD68KkgNvpUE6hzE+y9APrBAzRWrwqWpBKPV/Ma3AJgJmClbyRg2TRN6hWoD6zNTrVct40IK8mXeaV97X77lZCaWRvtHyZUSwq
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These are various fixes for shmem reported by sashiko, and most are hard
to hit in practice, so there is no urgency. Please see the details in
each patch. Thanks.

Did various shmem testing: swapin, swapout, swapin-error injection, and
the mm selftests. No issues found.

Baolin Wang (4):
  mm: shmem: exclude swapin-error markers from swap usage
  mm: shmem: poison the full folio range on swapin error
  mm: shmem: retry swapin when the swap slot disappears
  mm: shmem: avoid NULL pointer arithmetic for casefold flag

 mm/shmem.c | 47 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 13 deletions(-)

-- 
2.47.3


