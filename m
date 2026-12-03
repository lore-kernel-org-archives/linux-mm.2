Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D007606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfrsRxC0
Received: by kanga.kvack.org (Postfix)
	id 679556B05BE; Thu,  3 Dec 2026 10:14:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62AAC6B05C0; Thu,  3 Dec 2026 10:14:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 518D16B05CB; Thu,  3 Dec 2026 10:14:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2A2AA6B05BE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:14:03 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8D742160733
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:14:02 +0000 (UTC)
X-FDA: 85503017124.23.3E2094B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0682180015
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:14:00 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gfrsRxC0;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796310841;
	b=s0JSwUFEJtTvjS3n0mab938PjyKWD4WORqKtAE/mvKJQMYIHPbaMfDDJrKq7ocIA8cKJNF
	9O8G0WlnoiOYp+njbUf7ULpjFVtNv+E1anaRulNexl2VT2wcQ/Idf6PcUf5ZvpN6LqbKNS
	XbMiqkOjHDiO2Wbz00Pc3g4cLnr6IYo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796310841;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=kibMimPTMMIsO8bK/NpWDwNh5pkOaJB61GRybm0YPaU=;
	b=2YCKLRCuegscZpAYcC31PTiCc3tUh6Lz2MkpzOd+Mxdxb2tzxZKwnMFLjQGwKRtQ/Wmhsy
	979emQKsBUpF6p6cWWJF4feGg2IZb1tXq2fMB0SEptgqJOpavVNLQ7bqCRIuPIyGQYTZH1
	d+SJxwTBUBgT9O5oFgGimagJVkBoGHk=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gfrsRxC0;
	spf=pass (imf30.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2CFFE40C4C;
	Thu,  3 Dec 2026 15:14:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CE4C1F0089C;
	Thu,  3 Dec 2026 15:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310839;
	bh=kibMimPTMMIsO8bK/NpWDwNh5pkOaJB61GRybm0YPaU=;
	h=From:To:Cc:Subject:Date;
	b=gfrsRxC079154Aco/Y/7iZ8qHXQi5/DJoWLEiy5wK8Zu7GKDYUvICoCGKCXfQrduA
	 U3ubidysUxiWVn9/WCdiKaPe6FC86N3OP2DKfpE0bVy0zKMxoUzaQCLF2BvVdyS3Id
	 o7fDXKmw4U8/961QpZZGQR9JboJ9Dd/pa/ZAcG4E6MdjHOEFP+8rM2g1o+3XpmVg4Q
	 Eyvqe6HpD3HJnHtlJT54x/UeR4JOdcgUhZ5BuMms5Zam9XJ5XlgOKneRgvmG2l/nPf
	 II27PcTqIyfBOD+HsO1CnBUMr9MS7yOwVfKGNkVs4wXWStbXgk/XORGxKgeN7FAg7X
	 adQ/7NXaDUY3Q==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH 0/2] mm/damon: aware attr-only mode in DAMOS quota region selection
Date: Thu,  3 Dec 2026 07:13:49 -0800
Message-ID: <20261203151352.731319-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ndnf8duitbbmnr5ofr6tef7aj8w3oknk
X-Rspamd-Queue-Id: 0682180015
X-HE-Tag: 1796310840-724739
X-HE-Meta: U2FsdGVkX19WK9naEp8Zi2HxUkowMAmgrvr6DXvKKSSjKvCoDsXGD7xtlSrH19pmyGeXt4FtoQ2M+cTF3TYtndBvdy5MdVnL5/dQNEgqIxlwZ1C6flQbwPC1jW/w45zXJIQfsgRq9ZLOWBHIlAIGTnTDJpCFT3BXe1+L6KXJPu0sC7gvNILAa9pM4rH5Gop2nCYvUvmpZJvkb37fjbFiKCbWAkj5BE45LM8dIsNrLUTEUeWF/JHy4YCa40XqfJFrLPQJo2W9UeOFemJMYrpRpRPDQ6smoJD3LlbCLE+utAa/6RdcedFVAm8omrDgSkuaX66BgGMG89H2Ay4LWsGgWUODXRzQtr669NyKwK3b0KkZaC+KDrbNxlmbPbvLHfrLeKIgJtUQaQin1lcFwkkOzQwtORq2b2eVcMyrOpUWGVPoI8e39xd3mEiZH/yHSAcPYREs63yHr0TEF4f2LoZQP5yFRruYpEF+LPUGC6b8e9R0NXXLMsHCiFOdfpdq+HSlY4O7KOdu3fvdGBWHm8gJ6PAfFjXI9tiizyD/esOokuXX1a3Io3xxMnfWOPSRjRuY6YPy0dLVCtqhOgbVIs6B6uDjwWPiAOhSk9aziR2O6x5lE4WhIxpZNgciA/4AkDtUUtLnoZP8NcfevdbSlL2uzMBRwMuspfsc8HZPv018fomy6aYiKvDJnsZ70EJ3kTFq+0p/RQWoCl3VK/HJaJf9sJuGPQom5ztLZZ6N2eldKjbiNZsjGADdLfh6u48rODNUlFGrLEUjhYC/tCSgwkrpITOAFVNk6M4Ubu72cjSmiBa5B5AjLWX/BJ5eB8uXq92ZmpOTTuOZFTdSTo4Ybc6FBe8nU+6Q106T0aOjHwNX+jcpfPXDpGDmsDRgXtq+dDopMLQWoy4LPUMJKN8DuWvVwTyp7x/Jew11w49HMVg6kNMXezZ8xtBsPRQ4HnfQeBprH9E1RQlp/vKqXQZOrcy
 TVf7/zKJ
 dYaYHhkR/Tq+XTVqEwU3UTgiqWP6RoftodvcULQJBy+j0dxz4Z3eQEsyy0LJ10LCNAm9aCnH9TDGRaC7UgjzVSGG5SoDVumKiL5HzjE+0cZ7Wr71ESq58ClMmGLdHYXfiANq5Ia3bZk6NCg/8W6vWJr6bVy1dd8FtUwVpzqnCX71qV2nfK8dWoJoVOkc/dTa4Qcrj8KFsppIPj/gMZIJOMGETB7yRe9H6zKAlL+7k9AGpO4RIQGLTDt2q7TY9w+KwWAPXWXHU1LZf8mZi8jGrstl2fp64bRZQ0G21ZEG429F+qYyI/SkO6grzLR+J/KZXQpezv3ABFSEQbRQGY9ghzI1kyK/2uQ1Ho5jv30xM38XHKxEDOB3byRVVKb+XD6dzPfuytZRnkKVLILYYsG95ilEoNTTGCIGwCtmK70+IgAuqwlnDjvJywFpZZ/ELbmaSlqQ+ADcYS753FxE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DAMOS quota's region prioritization/selection is not aware of the data
attributes only monitoring mode.  It uses wrong information for the
decision and therefore becomes useless in this mode.  Make it be aware
of and properly work in the mode.

Introduce a core API function for determining if it is in the mode, via
patch 1.  Update the prioritization score calculation to use the
attributes monitoring results in the mode, via patch 2.

Changes from RFC v3
- RFC v3: https://lore.kernel.org/20261202022833.93546-1-sj@kernel.org
- Collect R-b: from Aveline Noir.
- Rebase to the latet mm-new.
- Drop RFC tag.
Changes from RFC v2
- RFC v2: https://lore.kernel.org/20261201032655.123822-1-sj@kernel.org
- Fix the wrong mode check in hotness calculation.
- Wordsmith commit messages.
- Rebase to the latest mm-new.
Changes from RFC
- RFC: https://lore.kernel.org/20261130001530.173703-1-sj@kernel.org
- Scale freq_subscore denominator for the probe weights.
- Rebase to the latest mm-new.

SJ Park (2):
  mm/damon/core: expose damon_has_probe_weights()
  mm/damon/ops-common: use probe hits weighted sum in damon_hot_score()

 include/linux/damon.h |  1 +
 mm/damon/core.c       |  2 +-
 mm/damon/ops-common.c | 23 ++++++++++++++++++++---
 3 files changed, 22 insertions(+), 4 deletions(-)


base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
-- 
2.47.3

