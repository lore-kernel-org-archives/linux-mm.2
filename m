Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 686CC606A336
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=h80A62/Y
Received: by kanga.kvack.org (Postfix)
	id 72AAB6B05B3; Wed,  9 Dec 2026 02:11:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6DB0D6B05B4; Wed,  9 Dec 2026 02:11:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 617A46B05B5; Wed,  9 Dec 2026 02:11:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 368026B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:11:17 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6B72E14030F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:11:16 +0000 (UTC)
X-FDA: 85523573352.28.62D77AB
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	by imf27.hostedemail.com (Postfix) with ESMTP id D62BB40006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:11:11 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="h80A62/Y";
	spf=pass (imf27.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796800275;
	b=QrA39kYYW3Vfmd+gBvXa479RrhMwdgxKnjfwSH8igun8rFAbcqSqwzq5gIO8KSkIoWcmUZ
	7853y1aUm+cE+rUOQexXdTmVapyZU5ZzyYvv5LYT7nWHHj4pgwK3fyAz6+D+wlb1ADhWpm
	F575mcVe8sTmhYFFQr5PyeJCTEUi+WQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796800275;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=2P5TxlRufHFaDb92XH9puCHLdYml6WRHZwIR1j6rowM=;
	b=E/TdXJAeu1853ykTZBehMZfoPF/9NYAT63gAr0sdOxDO2xxEIt/uoatDqzaDaqG5j/kZXZ
	oDEYvB5Cbx+ycB2tAWeYRzOLVvpco6+bAOoLjJlO5UTloZbdacr/4fnPCSaAr1Oph1CmpP
	x3UVSpeaHS6efZwLMk0++bdyu32cg54=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b="h80A62/Y";
	spf=pass (imf27.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com;
	dmarc=pass (policy=none) header.from=linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796800266; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=2P5TxlRufHFaDb92XH9puCHLdYml6WRHZwIR1j6rowM=;
	b=h80A62/YueOZJZwvkONngB405PJRZxRkLoqQo1cpR3NTTSo9eq21XG7XjFfqJYACZw4Dmqq4nDTlGEbcY8T0SMNdJhgnlRg0RWFgSSTSrsAGiJEBvMopIOirFWjOEvnaSWeOuxaVcm4x6QHyd4T3ih4MzGzOoW6HppjnyoAmMvk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGsNgJw_1796800262;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGsNgJw_1796800262 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:11:04 +0800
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
	azpijr@gmail.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/4] various fixes for shmem
Date: Wed,  9 Dec 2026 15:10:46 +0800
Message-ID: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D62BB40006
X-Rspam-User:
X-Stat-Signature: 3ztttuag4ns5dud3ch1faqcayu34yscx
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796800271-633868
X-HE-Meta: U2FsdGVkX18zCLD7KCm1kqcNl0b5dmez+yWgo+GGgc3WvgJQIsktrjw6BhP6oW9+gLHbLlR000dqdVhiyuHyaBvloBTPeHlNC0ayxslom9sri4fzJjak4u5Z3XW1e4kQdwftuYD+JFQUXWnjytPvzq/VB9TSkf55kv+j9hUWgJip9ckPBvkbp6UbHpE1CPYZu4BokX4W/CKUGGPZpTWymf+i/zoMO/QUP0WRYhgfpUrXvXfYqLbESApWYQ0lq1/mpT7mue3Dd8LVamsIa3yq2iNNE7f3EJU0Sm2nZLBpITmv9DHpPih+iLeAkLAly2EeW+q6riK+nFx57lTD5GWGmnJ52tS5cw26I81cI5oUDEr14hEODLuiHgFUsWo0m5mZ98svCzrZRUV+v+9lrMD24XhGmimHOHwvBZ2UrT9l7jK4ixodHttqf16mDCqCGEmLa6ALrErs2jguImo+1pQEqiBoTmGJNtQqGM0q22vyWtSM1BkZVp0raku3PyAyR4WXEi9QpJP3w9ILXC6MV3TF1Sz6SawfIwg+DNVH+e2D6YTBxnrBeJRyh970Z2HUesyPCjB1xPcgFP5zq9jBegj9YWqpPsLPdpIaql8S7sNDdZiK2DqadNgtaTFYiMzNMSI/Ku54kgpsnr/QRHed+z3dCJrOCVykJ6HBVUHfhn+maulkSwwLfa9B+HgpHCMd3DVI4wk8LqzSx/GBytYjsLPTkSTqfErInBVEGZJcnD12LsAQgJYTPMNgq7KhrC6ImHP4w8uys307y3MtEVwBWy/QpkBsyNY1Wns91/uDmDWsnV5kwPyfx5MyueUQFvpnXI5a7p82sy41MOVizY1REVugPmXIyd/z4seD9LUo7WZ+vUihYr5oo9/1QYiR/khNS89F5qI2XlwgDC3A3Wa7qWhSBLg/HX10V8VUJGatpal/JnE8tKdV8yJ0Nt6B7Ii4ZTXXj2/75w6Ehcq1Pp7CtqF
 X8ct6W4V
 1s5rKn+WCnzE7aJ9BNAYoahamj/4bIit24Y7rC1KEPxsySf2I4WiGz3BtUJvok1ojF2wSk+D4nGE1fzh1HZou4xDlOsNszJwARhIw5lHg/DeFRF9/z5pT0Klsxg7jHB8xeZkwfGguE0Yv1pGMN/RhBTlOk3khl/j2wJOdJCwtt6mHR1D0xcFZCYMgCQga7uZVXEwpSMuvrHXLZTI8+VL3Xw1SS0Q4YhYt2uqvO2zWx174ceNjz+W2GCbwqjRdQUmRtiTUfy+zG8KNk9lOmLqY9poGj+P6FqWXm49noj3V4QyWDqhGpTtI5R3wwMt+Yp67frMdIC5VvKcsJcWykvrQsQICExWr3Ik33g5RDyiKMlBj9Kl0savZb5Zhu4isyfUs2o6DmHZXpRXNSFE7QXn/aaJaII4bWmShF+vvH75Nc6VllomLB6d+ZCPyAg==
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

Hi Jose, I didn't take your Reviewed-by tag for patch 2 due to some changes.
Please re-review this patch. Thanks.

Changes from v1:
 - Collect reviewed tags from Nhat and Jose. Thanks.
 - Propagate errors from shmem_set_folio_swapin_error(), reported by
   sashiko.
 - Use xas_nomem() to avoid xas_store() failure, reported by sashiko.

Baolin Wang (4):
  mm: shmem: exclude swapin-error markers from swap usage
  mm: shmem: poison the full folio range on swapin error
  mm: shmem: retry swapin when the swap slot disappears
  mm: shmem: avoid NULL pointer arithmetic for casefold flag

 mm/shmem.c | 75 +++++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 57 insertions(+), 18 deletions(-)

-- 
2.47.3


