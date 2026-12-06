Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32D24606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 18:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aau4i003
Received: by kanga.kvack.org (Postfix)
	id C658D6B05B5; Sun,  6 Dec 2026 13:12:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C169D6B05B6; Sun,  6 Dec 2026 13:12:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B2C486B05B7; Sun,  6 Dec 2026 13:12:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8642A6B05B5
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 13:12:27 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AD6521401A7
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:12:26 +0000 (UTC)
X-FDA: 85514353092.02.F3A223B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 31484140009
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:12:25 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Aau4i003;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796580745;
	b=Aou/pdnFnMlrDKwC113thudMLlGEFg2XELkgt2G21q7Qmdn7eFfrnyEWAhRlkHgD9wH3tP
	WRA6bJf+n+ZEkeUAdePYoTt6vdkTEpZwDibkDrvTIXYa157disdm5EPVKioPz46uAZYwZK
	bcZSc76lV+ROhz/YNcOFWtXXXhd2lqw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796580745;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=B3QOHfy999znOhUbWQrezG5j2J9oMze+YkHYQp5dhbk=;
	b=Wp9mFxsZo48AIZ68NYuol4vFME21kCx5nOzPzZnIzRdLAG42l8tTSNfHV0CPDiBWN74dfP
	IO/3dbFtwYprwfWP8TGgFPoLEzrvk65j/s9uK/BVFHgbG/qSiB++P9DeI1qtGgeHmGrT06
	nhHv04QRshCHnXuuNY9fA7TYwiK/Luk=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Aau4i003;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EE3B660E18;
	Sun,  6 Dec 2026 18:12:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 604201F0092B;
	Sun,  6 Dec 2026 18:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580743;
	bh=B3QOHfy999znOhUbWQrezG5j2J9oMze+YkHYQp5dhbk=;
	h=From:To:Cc:Subject:Date;
	b=Aau4i003ptEEGHuIgq/0OWdNH8ovyWlneUyijMLTpnOVFX3kOzsxFklwttQDDf6qw
	 HLu3ZFPK5zjgVNKSDze1NyjWUe36bnfsBu8gycZkahk9l3ohVaJZ4rCc8P/JSjfs0r
	 usiYr20O9Hlm8+eJK2CHvVuV/U3nEZPL+6QOCed914I9yY1CHOj3BHEPJZFNuMpVA7
	 u2A9FKe721RkmRPSr1BYER/PecR906qptgSFyoyn5cURIxKJQmd+7INE7NXisffh34
	 T11dKUkXAEOhJUCmBzgu1rkFvj/IvEQEBC7RXQQzaVIcgDanh7SsdsedCqe19feMVO
	 6iuUbk/i2ZolA==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Enze Li <lienze@kylinos.cn>,
	Lian Wang <lianux.mm@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	damon@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 0/3] mm/damon: fixup intervals auto-tune and selftests
Date: Sun,  6 Dec 2026 10:12:11 -0800
Message-ID: <20261206181216.85373-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 31484140009
X-Stat-Signature: doz3rii7yupic91nezzjyx6ioacjzx77
X-Rspam-User:
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796580745-311074
X-HE-Meta: U2FsdGVkX190g29HYEQYx5W430G+8FStcNGqLQYpvFPln0ySgP4cWMtj5z/G4cdE1t+ftbWooWuVg9TbgCRUHwLEyXBMAhU98Yy/HBYvKNsUTZwdkTPRO4OJS8McoPoTtd2RGvrSJMo8XgBlfxit7/8TjryLAr8CjDjlwcvhk063w3NNLJwul8ohkp1q+GMCtamudsnNBPBlcrVeb0PHvNTaIzUIXMQqinzLUlszDvWgEtdS697GgInsyTM8SGHIhELCdCJal2mvjrfEXiZGSNWi8H2dqyYZ4yyQk3DJvkBs4ZPpG6wlVLasMA+kbC52FcA1tjiWEmHVHlmbO16dL2Jk9LH39YgI157+obCn0YOX2AEWow1+pCF6gWq8mWf9JyNh/EKYTFbTVH153K3MQpPMaxJxDRaVtEBlr0SdfIerkcq7Y30nNn392b2EedhhiGa20cAJQ3EXpTMe+RMSJs1iVF8Fuh6tTdWjUsgwi3GZASFQ7ps5PtPRRfIIkbA74JHmrab0DFDJCEHd0Hr7DWKiiC2iRd/a6ah72n60jg6s8q0DFOgXUMn3OkEGX6xL4qxy77+qPyUs97rLzQcIf+vEhjxFsJiG74vKxUg4MkOHFE178BHUWexkpi2gwWHxjh34RATNqCJ7fgffHEKmlJIO+tpPCrkA+FFALT/lFc+gTzxl2wSCQRGp+ApQWXYdXqFP2QEeMrp77Ll1Nx80ip/d8GGQ2Kr32ubIp3MdLArphAj/+bb9pzLB+h5yOcNcJYRoJyT2To5T7U973vwbawGA2fbcUvwSSmGcz8sjDsAl5hqRrDPPZScXCvefv88q42eDJyPg2WwubvvK1HvX1FOgCbKbz5OOMs8cBpE7+Fe9OS03EQYPLeet2DItQv6wJvi8Ha7Aynbo8Okc86+f0twG1/OvGDO3yg25fb5j0xiBoXt5NjECIS+8PsuuFj1ok9+lo0qNfzOTOftReQa
 2cT8n2GH
 lZEShtpxHfgkIToJ0gVN0cCQwyExJqFUZNBIiqzyoVAGLXnq6aMpbmjnN7tNp1eKDmQ6mek/yNGLJj+3vSN+m1AOOMnpaplBLWrVLqUr6kdq2my2KW1U5JaJwae8QhoxRAU/6NMBNcndd+V3FjKpg1e+VC0J0kihx8n/3f6tDxFxnWu6YmVYkn8fLtDpvhv3CEWvfoCgTWjptIOkNe6ajdednGG2j8EOzSXsqh8xMkSocSsBI33SNhnshsmNhBMot6rJewzZGC84OCe08bnSyNlCFGOvqBc8UUo1WwBov5im06po/MyFeskU+TIivHAE+QwEAPkcj/ciBR+IWRbG03s103rmw9tPoKqax60yfE7Xsf/WWQ49i1fqs63aqPE8R3xZr7NE6BYe2pYXOBudvvawQQ+bXS8NzzQm4qYfpP1VxmKAkcmrKJNqYDu37YOTvNrYQTVRiZ7GyL4IoL8VAkyrjRjXo+VXNPJrjHP5PY//MpaFIwiJqnx0GjfimoyV+LoHR1TZQ8uuvKwcnQX0rjCpcWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Avoid unnecessary operation delays from intervals auto-tuning, via
patch 1 from Aveline Noir.  Fixup selftest typos and make the tests more
reliable by disabling THP on access pattern generator, via patches 2
and 3 from Enze Li.

This is a batched reposting of separately posted and reviewed patches
for being merged into the mm.git.  Refer to changelog on each patch for
changes that were made before this reposting.

Aveline Noir (1):
  mm/damon/core: preserve deadlines when tuned intervals are unchanged

Enze Li (1):
  selftests/damon/access_memory: disable THP for deterministic access
    pattern

zhaozhengzhuo (1):
  selftests/damon/sysfs.sh: fix typos in test messages

 mm/damon/core.c                               |  3 +++
 tools/testing/selftests/damon/access_memory.c |  6 ++++++
 tools/testing/selftests/damon/sysfs.sh        | 10 +++++-----
 3 files changed, 14 insertions(+), 5 deletions(-)


base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
-- 
2.47.3

