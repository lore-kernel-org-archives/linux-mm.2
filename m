Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4962A606A681
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 02:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=oBtFjVJa
Received: by kanga.kvack.org (Postfix)
	id 330D06B05B1; Sun, 29 Nov 2026 21:35:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2E0C56B05B2; Sun, 29 Nov 2026 21:35:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F6BF6B05B3; Sun, 29 Nov 2026 21:35:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F07536B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:35:37 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CEC011A085B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:35:35 +0000 (UTC)
X-FDA: 85490219430.09.4177324
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	by imf01.hostedemail.com (Postfix) with ESMTP id E029640004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:35:32 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=oBtFjVJa;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf01.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.222 as permitted sender) smtp.mailfrom=longwei27@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796006134;
	b=T86nNRF7bz37sa1lfAxVdEb4uS/7yIV18wg9srt3sds4j2YzJEukxQvtIY/A+Ay+fwA9Dk
	RXysOCh+26tybZYzahp/bBcL5kLRJZ1eWEt/nnIunCy0VFdrVJ3P9+lsKL7Q2XhGZiy/PW
	msXRBnNqSWKa7Jvafz7jP7rOt3yDxO8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796006134;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=HfX87cOhGvsqvEnIstzaVWk5OiSkJrdgoa88vCCqKy4=;
	b=NaCSGQ3YW2oUIp89a4VnFs68RwNO1X6EsdSfWbwgPugs/6kXlFD0EHEE+utrNOJEsO+mwX
	w1eQjkEBSenLddkq4AQ0Z8L5gJ8OK8NgMucr9Cs2d/aIR71jlfY3tQTZJHCe0jOShgvPJw
	8jZRnY04GBZxlYoaZ9UL39Ka4gYn9Ko=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=oBtFjVJa;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf01.hostedemail.com: domain of longwei27@huawei.com designates 113.46.200.222 as permitted sender) smtp.mailfrom=longwei27@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=HfX87cOhGvsqvEnIstzaVWk5OiSkJrdgoa88vCCqKy4=;
	b=oBtFjVJaIXS8KGF3LKpGcGZLEtxBtn33GEllGZwbP2KY/XW7e/PgOJfHbP2Twbzuls5i+J5bq
	rPKeLuuuDYwHD57tE7asxy10aMi5b9MS+dN8mAIdiCqI2yolbNeI8KzUKpmIC6LVsv2TocRm0W5
	zBlNncSdg5JTOR0o1XDLV5o=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jd7Qr3KBFzLlVc;
	Mon, 30 Nov 2026 10:35:00 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 48BB540563;
	Mon, 30 Nov 2026 10:35:27 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Mon, 30 Nov 2026 10:35:26 +0800
From: Long Wei <longwei27@huawei.com>
To: <rppt@kernel.org>, <pasha.tatashin@soleen.com>, <pratyush@kernel.org>
CC: <shuah@kernel.org>, <akpm@linux-foundation.org>, <linux-mm@kvack.org>,
	<kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <hewenliang4@huawei.com>, Long Wei
	<longwei27@huawei.com>
Subject: [PATCH v2 0/2] mm: memfd_luo: pick up seals added after preserve at freeze
Date: Mon, 30 Nov 2026 10:32:45 +0800
Message-ID: <20261130023247.2728481-1-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: E029640004
X-Stat-Signature: 7dge7oybr4niz56xugtobsgomm4kejn6
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796006132-319304
X-HE-Meta: U2FsdGVkX1+zHIQeh6+vZUAkXgeC5TIXCMv2r6jlzwTp7zEr2xlnHIUe/QqVgEjCv2kWUQq2InKQnYRq9fwm4aRf+vSKNW+j9+9mgNsL4baeUs85nLek0iWXZgOGs41Xtl58vH/lUzOk87hpovrzFFPq/b8BW7Ad3LHBEtAjnsXp18Pq+AMLzyQlU7TWPedBK4/V6tY8Svn+QhYSgblNKaf/Ke/O9/vBcB/4b8m+LyeYXdeRAlCc7NoLN6pDArmmuszATVcUs4NLJUoMk9nMsq5bswj8z6YvLr65bblP5JdQ794VlELe2a63e3jKzGjA48m7Ho5wPn//mO55JogPfMXXRzWh6odNbty/zso6Ohehf9F5Q15sHeQCy4q9H4UEMLNCQr9HPDQ8xIyIuH6fgFvQGkgI/7lIo8Jc0AvLhyQAz0++guNE2dq6e1GEX2t09U9ZZ7Wb73l7DrypBQaOltWTwKVe2Vni+nxDefqjiVz0F+XYnSOq5gTRh9FUxcrIRlraE+7Kgt8jlSOXEpGcZSLAq5IxjpyNMkwDAuZNZLiDIeHF5aVbiAkZ4DTj5RyvG4jQiV7YV8ZOTmtGWQRw0aGAKnQV53h7U7g9b5kDysvZnDLm3MnTvbNkSDACfCo6V/m6Y6bDOW9NhaYs9aRoJXuOn2nmQQFTR7Amz9YiuXHzublfVHN3sH1UVOqob9/Z46abS92dZyAxwUtSpACIa1ZYovtyh3Vxu4ac6PgyhlF5MPtcnpeY3epFU+EQ2m1e+I5ah+MfhMN6UIlWWWSUxoYbRDF09xrmoE9EMOWBShB4rxlEraW5mthz3NlexOJCwetRsj0e3GjF2Gp7FB01ZArMFnLN7fpISCEbyEr9QdFnCqOMcA2RZBVeibcYSbKV2akHPxT5aRtvZfcPO4jsWv4s/QpSJdusxZdC93Uk6MmNn3l6z30758AfUu94sKsLLRaT6nGw+xOUkSst/m3
 UU8cqCWE
 6OCN3czkoPAnO7qXyUdHzISmjJvGUStOaqcAat31YvrzW/5rwYPMzDNv5wcRI62mBdGSvg3DmpwWzx9/vGQaZQbB5NLpeHUcbdNgtX083c0cdo+1AKHEnPPWR4HiFbdesO0ypq9PihR+lYumIF0NnuFid6Kdd899qXwWtS1vDQNsO3cfyNrCeZle5UD5JKAzcm6h15cBQ5JBg/erhyq9MEH5DUbfmHT6yIOirH6CNhKRh2GpM5DuD+InBDX3jsojUdoFlz+BA2Sey5RgH1TiUqddruE/HhTn6VpHi+OttMl58iV8MQlNl3yQSkDcmTb7hiekycRZAsXhBNxErPHoCb/BY1b86LnsSqyLSe1kWz7rM28+E6XO9PL+HgQe4sibkP4IPaDsX0JDlaTwgh4ucj3XxzTM4WlVwCeXAt3+YeuFsbB4HMbw93rT9eIflTDo8V+bAjxHTd914+XWg7cdhFTxtPQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A seal added to a memfd after the memfd was preserved with a liveupdate
session is accepted without any error, but the seal is silently gone once
the kexec handover is over: the retrieved memfd no longer has it.

memfd_luo_preserve() snapshots the file seals, but userspace may keep
operating on the memfd until the handover, so the preserve-time snapshot
is naturally incomplete.  memfd_luo_freeze() never re-read the seals and
memfd_luo_retrieve() replays the stale snapshot, so seals added in the
window between preserve() and kexec were dropped without any notice.

Patch 1 re-reads the seals at freeze time, mirroring the file position
handling: freeze is the last snapshot point before kexec and the only
place where the final value can still be sampled and, when it diverged
from the preserve-time snapshot, validated while the live update can
still be aborted.

Patch 2 adds a kexec round-trip selftest that adds F_SEAL_GROW after
preserve and asserts that the seal survives the handover.

Tested on arm64 and x86_64 with two consecutive kexec handovers each:
with the fix the seal survives and dmesg stays free of new warnings.

This series applies on the current next branch of liveupdate.git,
where the file is still named memfd_luo.c. I am aware of the
pending "mm: Rename memfd_luo to shmem_luo" series. If that series
lands first, a trivial s/memfd_luo/shmem_luo/ rebase will be needed,
which I am happy to provide.

Changes in v2:
- Add an __NR_fcntl64 fallback to LUO_FCNTL_NR in the selftest so it also
  builds on 32-bit architectures using the generic syscall table (riscv32,
  csky, nios2), where __NR_fcntl does not exist.


Long Wei (2):
  mm: memfd_luo: pick up seals added after preserve at freeze
  selftests/liveupdate: add seal-after-preserve kexec test

 mm/memfd_luo.c                                |  27 ++-
 tools/testing/selftests/liveupdate/Makefile   |   1 +
 .../liveupdate/luo_seal_after_preserve.c      | 170 ++++++++++++++++++
 .../selftests/liveupdate/run-vmtests.sh       |   1 +
 4 files changed, 197 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/liveupdate/luo_seal_after_preserve.c

-- 
2.43.0


