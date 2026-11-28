Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96591606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 23:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ektxQW6w
Received: by kanga.kvack.org (Postfix)
	id 371366B05B8; Sat, 28 Nov 2026 18:02:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FAFA6B05BA; Sat, 28 Nov 2026 18:02:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 19BF06B05BB; Sat, 28 Nov 2026 18:02:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E7A9C6B05B8
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:02:04 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 805EAA07CD
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:02:03 +0000 (UTC)
X-FDA: 85486052526.13.73B02CE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id F26F8C0014
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 23:02:01 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ektxQW6w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795906922;
	b=pBO0oJZTAOFdUppWO6VmQLVbNJTNNiUpArKQ34jkAVZb/KfXQM/9GnVmXhH5qzl1VUY/dE
	sasAoL+jz6ODEShRvVid6H6ivUWVVdf2ks8Hm6q48XWbBLvbG1RRJbcK0w7gi59O/9fouK
	iJDRt6+FEFmbh4ioSqnyHFObholtEIM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795906922;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=QmvkBrtrH2O+jjCSf/h2HIykHfHHHBru7ffhr1zPAkI=;
	b=u2tJHJWAOzC/h8Od4kYOiQgqLcmGfLjRKU6x2qHxkhe/c6TZ+Vx2T44ZusyN47QbDP2TKR
	Wji/aILuxcQmFEuTCTYSbAY+D0cvwjnNIv9P5pGlmcRjlrqFniuKX+0M5735MQ5kyChrdR
	JSD5GOhGTdkI7UNoURjLpSkb4lbHR5g=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ektxQW6w;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D396C6118D;
	Sat, 28 Nov 2026 23:02:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A7F61F000C1;
	Sat, 28 Nov 2026 23:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795906920;
	bh=QmvkBrtrH2O+jjCSf/h2HIykHfHHHBru7ffhr1zPAkI=;
	h=From:To:Cc:Subject:Date;
	b=ektxQW6wqh1kMw1f2pfhTwXFz29lixwLnCsw1YBY6dDAl9yyYIHHaNnCIZAoeZE+Q
	 r+F1qQ9vR6IpO7T0AMmGDRyqE8/w0D3YZ8X+3FjEEo8QBTu8SrK1W/5NMDtpDsLmLU
	 QiqaZDKU7/GqWgsr+y34cTsywJpPkeCaSVsFidyCto3Tn7gZOA0Eti6Qtye+4A+tbX
	 TdoHJ8Gd4KfZcs8mPn/bdZhvT4XK6ByjTLopY4e+4TCIp0YWqg5BTZ7A6JnYtCN9+Z
	 ZH4lfzY0zxnQL4GtKjWbFKTA+QUCL4znBuJOjGpgXpsl65YUqQNYCUhObp4GlMuhEl
	 WqThUxk75iTmw==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	damon@lists.linux.dev,
	kunit-dev@googlegroups.com,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [RFC PATCH 0/2] mm/damon/Kconfig: update documentation for features and kunit scopes
Date: Sat, 28 Nov 2026 15:01:50 -0800
Message-ID: <20261128230153.590355-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: o58m1sci7x14hdqokncuy9bbbmf55sjc
X-Rspamd-Queue-Id: F26F8C0014
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795906921-398322
X-HE-Meta: U2FsdGVkX18obJ0y0ySHb2p1nZL8Tt8FcxsMPccCKDiWQmdU6Pg6wbnbik6z5vQDOOyuAwUzuSHuWYYFwh1qW7NKIlieyKwytdIACmjsSXpXLLsr4XvWuy46Vo9YhcRmpcQ2//gLSP2HlRqe5CPk7Dq88/ajSeIaiqep5F4nIsyMWbQ5m1FKCjpVHZeABXrraMMShntzTj0LFXhF0pl7XXcG+QQExHU47m1Vkdfob27NtDLmS/pqmjAnhDW7VVFl+6kAbJIV4ycfgHQnekAwPIozQr+iUEQYxNH1+wNb76GX4Uxc3ZxnTO+WpHaxFvy2l95mYqo/3KNQicgwDyCenBTQmlSN8GuSuuqgYK/JOw+RroL1wtEJcEJLy7gmPCkxihrPOk48H+1k8/3IKoqHOloQpkZpwfKEeSUJsOQR1CyyqcBNk6dEW7D3p9tBt0y3mLtKfgjUbppuD9lucyACcszxFgp9miu5cbC21cHuyTQZlBQftfIoNO1j8CYrzWziTMSTbH/cPHyuQbpeVGy8KX3vjsJ+VLRXCMgFfjoMs/BzUMYb0LjcQ8QOHDjq+WNN9AjrYFUciiF1/PKggtodp6wzjJeF7a03ngAruSMe3KIZ02ftcLfs3VxBOX6m/jh5nMJginJvEsnhpNn0wvJAg8PDAY82KEu/E52MywS0E11300OLRG3iH25/ckaB/s6aQ3H0K8MxZx66ya37CkWqSgbnj70W8k0CC/j2IuWWCJ2aneLLd3uUymnfdaeu1prWqPdHpgubbhAlFAAepFbCPQ3MduaoRgyvkgmsvIqV1AwogET9IkABQ5vQOYbC8zf6bTw+M4O6zMBMfaivB4MCEiFoyTd+m3/NqWhgJCeAwz5oBpLE3Iy15w6BvB+8sYKndNCwJMP5dtrlYJXch8D9/hgUCv1FmGq38NVKGXCJyb4T0CE6MTHfQPb/kWDlAq3Qc23EzcQILxb25+leMQY
 CAvcI/zs
 WmjRSVwA0aRIxrjHGScjZhur3EpyfpuvUX7Ai9wAIvkxk9yQTdp/811sCZaOybSICZBADS6l8YOLfmUbT3cylmlpqIIRFF6BjJXKjfeCEuMyofRqA6/5XR9AyBkRadt5sjYjk/MI6zUAx0GbePIpFhBanFb68lRhYp3FqlMeUXohdROeKs9gFoQq+FP7CtwDNSXm+ZPgO7tkrk0yQXaMbdCZFuVEVQziu0dh4/s8P4KU+g/e99AaXv3doBhDDXSykhMbxETtedtBd/ttlkPT6Nr50P4ymCWHsKcAZ2P1mLs+kpF2uLFmhS9M2KuVeEBTTl5pFfJogFxBl9JxMY/GpfO/6FHoTsaU6IQqKfiTXrkAA6t25yZLfm7vbV/17xSv89cI3ImzO+2x4jpuInRc2M5rNkT+dCEUu3ifxKpZZADuWmcigIjmQFE2Rda4DNJ5kgxzcr5MCyMhE6dE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

At the beginning, DAMON was doing only data access monitoring.  DAMON
evolved a lot to do many more works in addition to the access
monitoring.  Kconfig documentation is not updated for the fact.  It also
does not clearly explain the kunit test scopes.

Update the documentation for all features via patch 1.  Clarify the
kunit test scope via patch 2.

SJ Park (2):
  mm/damon/Kconfig: update for features other than access monitoring
  mm/damon/Kconfig: clarify kunit scope of kunit configs

 mm/damon/Kconfig | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)


base-commit: 23cd682622886800b912219e307cf46a99f69c10
-- 
2.47.3

