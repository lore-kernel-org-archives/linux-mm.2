Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50D42606A332
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MYoD8O15
Received: by kanga.kvack.org (Postfix)
	id 4231B6B05F9; Tue,  1 Dec 2026 21:28:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D3AB6B05FA; Tue,  1 Dec 2026 21:28:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 310E36B05FC; Tue,  1 Dec 2026 21:28:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0ED5F6B05F9
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:28:44 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 67323140195
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:28:43 +0000 (UTC)
X-FDA: 85497459726.21.4AB9234
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id DB6C51C000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:28:41 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MYoD8O15;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796178522;
	b=OAXHCmJyhDuWutJXrkIZP0SyDTxgXV0+UiM3RkDPoFfEdSnrLNaOV4Ibdotw5qx7pqddD5
	sYJW5vU3AlQIpTW96fbZvtnzPWiijQbHow6tdIjIgW0Oqwwm4Cg3YEQEL9BLmhSaG7bdcB
	JYnyZGaMcIN5StNiZHLd1lMOo2TJ9gQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796178522;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=ReBDsQudzFeIkcozK1ndAjHVH3wV1QqBTidFk6HVl/8=;
	b=TGPDPmI0gjHjKDOBK9waJkAMlD0FnFkiyqTPlV/Yr48YqpzkOtcsiVBABHcUB2MDK301Ad
	TQlfYXa4CaRR0zRhrLNJOtLYdxSXf9XdfoDh9TontoA/ypmAu5aEvVgyMKLWE4f+nktlQe
	2D+Vepz2spwG6B2jT+BXMxvSpco7/tk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MYoD8O15;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BFE7A422AB;
	Wed,  2 Dec 2026 02:28:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82A181F000C1;
	Wed,  2 Dec 2026 02:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178520;
	bh=ReBDsQudzFeIkcozK1ndAjHVH3wV1QqBTidFk6HVl/8=;
	h=From:To:Cc:Subject:Date;
	b=MYoD8O15frsIeJ9ja5Y4EiRw31w0N5ctoMmnhMVJC9/THpBaapF8G5e0eU2HYAc6P
	 RagRFe+MmwFs9PjoG0f3Kzm8Mm0LcPVVfze5Bvi/Z9bQeLnjUJrjB7QUqlB6hPzugZ
	 bPn+unVLqNmpX8xwXo3OkQPS5S3S02a3DY2Yue3oRPo0V4I4bChdFLPlT3iBM9y6ag
	 s8Oi27PcRsOhe3BC3pseR2rZvCgtOypP8ikBuMIRz65eDvxc4QzgZMasgiwOVnK5xw
	 p1N0xplqmLaMj7LLP/BUtCo0oxTBlOYgqo54smJ3z3v6tQ01ganUgvLVIFyHDwSsZE
	 2jJ4TRbaHJhFQ==
From: SJ Park <sj@kernel.org>
To: 
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [RFC PATCH v3 0/2] mm/damon: aware attr-only mode in DAMOS quota region selection
Date: Tue,  1 Dec 2026 18:28:29 -0800
Message-ID: <20261202022833.93546-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: zytgjkztxqhhpdg6qjkk917s53cy3chj
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: DB6C51C000B
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796178521-336659
X-HE-Meta: U2FsdGVkX1+KDuYFW/ZlGHgKrK0Y3syrvIO1E4TSjdqLfpjpj7bUEfUJcgl2HRdqCurOpDqF2itSgArFaKXFMHSymMDg95gVFDFr3eZmiy5BxrfLYPQAtHHO4krGevHHzSBgs/e3PmLNTtq37JnygTwb3ySu48EQ/PzIjhZJ3y8lXiVVI1IKu46MYD9/2DdtHYB9FniB0rhvqi3X96FnsLF8/oK+1ITFFTJvbW75FZD/Tyows+t23muh0qkwWGaJ6DdbIA5d/ndPuIi6t9ng7O93PU9g5xfGV4xPoCDvbPZ/LR05BXNjROrIB4/C6Mb9AvavqYwtFeVUtLfPhoLS03U2Ndf6AeNMB90e7qwGZcTs1oOaWbHR6vQ3P9HGNQBtKx1srlqkPhB7mVtZ7kb0+du5lo+UrWIooSJaebpoeQ9rb1BklynMdy7Cyh+3Xf61KS172wUwMjy3GMslBf8U4gC+EFgDt7cX2x+uAiRpZqCLjrsrZZCKmxCx5H1zRzWA2LV4fFiMD7k+ojzyWCs3vHAqSb7jJGPK6XK7Ppwr0L4c80zFwuTPmI1WgHBnQanu6uTKRsCC9HEbBmdy9U7B4ecPNrF7ROi2X+snzpRGC05dKQ+3K1Xsn97r8pczniA+1MC3ecQXsKem0T/9UQqSzjtmQVbh92vj+RT7XT9wgOoKjgi80pwh/uEkU7cwy+9wTAMFLl+qXx35wcr2vnYXQKdclH/FrB8JK8d0O0hn3WolAgAPUFgp2VT0xT+u0L6yjQd0mDDfHdFFTqYP2CeyRr07GnT2c+VE7wa7lg9IFP30STaig1wj/XnFQ4lVyx5Cl8ZawGKYHQr/c9Z89x2AH5nJdAfvt7pqQ/TL8hXKBNXxqLrS6Yx8GjD5KTsbQSW5161618VipKaK8M8WCKLZa3P0SUmon+srqIDkHnOuu4QeFfN8ysnPJyo5ZFuTngSaemVJKj5SHddg1IzlqcP
 3Ls/85Ep
 d1jTIl0O8DBYyvdIciznnAjliUk2ell0Ei5+OsFDRUU9myIzhkIaV7BJmdfdhq6/UbwMXRKs0O3EIojz/urULYo4W43eiIjhZkyJgZW4VgIVGpK04BvK4pOpvDTYqH1JsoF78lCdvkQJuqPV32mvAVfBrKneEz1kJ52yJRW/raP5Nr/M7gqqJZmbzFSMWUc+KNC4ZEuY/v2XnMD2+5z9jpW5Swb0RPlyWhfmITuuvHXRYdyoOglgojU6gp9exTUI+sHZqmbtGcQ+vuBUJub1bzWJMgC8KwrWYDq6gWktr/upw6VQXoShMZci60pohBcZzfhmEWKMpok1sFN1g1cZwfqGQ5pkdnRMQ6+12o7+Yi8SeuSYaD7R5dcWxu9OwgWiaP511WvrJ1aNJR7FijLW9boTyahuBMwVGlrueXmrIHPGmZLYZvbLZzaGD3AwYaU+5d2xdvZJ62vdVBTA=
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


base-commit: 4c508ea2c29a919e3c813147dddd620428bb7d77
-- 
2.47.3

