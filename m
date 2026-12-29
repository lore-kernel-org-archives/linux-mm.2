Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E6E7606A689
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 09:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=lGcd+vR9
Received: by kanga.kvack.org (Postfix)
	id 0D0FD6B05B0; Tue, 29 Dec 2026 04:33:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0827E6B05B2; Tue, 29 Dec 2026 04:33:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EDF976B05B4; Tue, 29 Dec 2026 04:33:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id CA2186B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 04:33:02 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 33EAF120450
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:33:02 +0000 (UTC)
X-FDA: 85596506604.17.9F1DA14
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	by imf26.hostedemail.com (Postfix) with ESMTP id 3B5CB140008
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:32:57 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=lGcd+vR9;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf26.hostedemail.com: domain of fangyu.yu@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=fangyu.yu@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798536779;
	b=n9/JoLWvhQgpH2zLyxBgELyeG8TCEiumhy9rL2SaGp+RmjvkoayufMYvpvxlOKaljxS8aw
	A6QIIsobtMtEPkWEMJG8wn6JV7P7gsulIt1YW0yPNytQZI3nlP7fxMH4+idLhP5h4Oqwto
	zMWnfwuKqaaJcHMjusX8dzltu0o4Ic0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798536779;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VYa3SJuahDIniDTerSMxte9rbr52xmZY5G4iABZ3uTc=;
	b=j+LqE2EO4aW9wA2tEGJUpuczlp5sJpkY2vZtleTqS7q3oDXgojgJ9lP7EIK689Fy54mYVd
	ltQKv2Nkl4LXn4pZamP2U6OCodsoFKdDJRFvVmtBHrcQmnDlplw070c66VwykCyLhqT4Gj
	m5U3T0/iyBPgItSy4vapVsa2NFxbD9w=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=lGcd+vR9;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf26.hostedemail.com: domain of fangyu.yu@linux.alibaba.com designates 115.124.30.101 as permitted sender) smtp.mailfrom=fangyu.yu@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798536775; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=VYa3SJuahDIniDTerSMxte9rbr52xmZY5G4iABZ3uTc=;
	b=lGcd+vR9HDCdfGaLF8SEp1w1a4rS8RLb00p6pjZt6nYf0oLDLQbSkiNNfx15q6RnVQUEQWB5W2MTc9FHlsf9+matRAEnsd0mv5P+YN7brPRHeeVNTIB1s8/DWnGZwuU1vKzrZggDppqZN+cLsp3k9Kn10hTCnmKEEw7W9eJXbiI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038125;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XJ28Fio_1798536773;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XJ28Fio_1798536773 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 17:32:54 +0800
From: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	anup@brainfault.org
Cc: david@kernel.org,
	muchun.song@linux.dev,
	jszhang@kernel.org,
	akpm@linux-foundation.org,
	rppt@kernel.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Subject: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf kernel PTEs
Date: Tue, 29 Dec 2026 17:32:47 +0800
Message-Id: <20261229093249.78801-2-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
References: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 3or9wqff51qm9ozp6gnsq1bu7kjgg9ya
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3B5CB140008
X-HE-Tag: 1798536777-534331
X-HE-Meta: U2FsdGVkX19yGMkXiWZsGwt2NAPMmqpl+HQYQb7AYkVbBT4m+j3cEaMkCY+zix8tuCemz1bFGHAnkB1d7eKMnrB8dLQD08ZmF1DQk1DwvxCCY15+kyPTqhf+Ld4SoJ/IlFN91+hOqlwr9Uo4tN2+EH4OfceGPIxNvbegvlrArmbgKuLWZIB6g0V8VBXXe2h+Httg+nkyuDk6rtI0YS+GuzBJmjOx1B/nz0mjp2hDqppsmna1QGUuy4mBdqFbjIXq5bVA7rGR0cXgYtT7DiqGqs/N30AqpsEtU53GpN037ZZ5aX2uVQTYFI7eGrlTjSCJEvcx0JmkU0ExfyhNqlbwzOyP3URF0Ygdl2m3WvFc5lPyGK11MeC3g7M59VtPzagC6GM2Ahfp3yAgZRyUZOu80aLkkjjq1xW8PHl5x7Li7a6t1RKSsTkewN/kkRUXakznAS16AiXXNspKSDSza1eVIZm0AQtRQcV8O0iIWT7SGGSdqILD4FybQZGW/GLn/qY+xB0bT1pTdZ+ypfHC3shFk/MvzTX/KpW+xHKf6DeEJlJPd3K5pM9blPBsBZyYvGgrM3jHyJ84dnMWzSporM7nOj7NcEjnS5Fw9GxfrUtK3wVb2oOkh6PngCyvGDIsBkn1deuzUUEHsPLSsJ66KaGuQHQZVJR/Z8F6kSmJDN1lCEKfvd5z9CVNKCC3q+rcOrpPr46YNTPAJpLH1BNNbD8oZoMvzVb8suABdD4AqrQdWZGFduA+chv5GOMum+G/mRDH4DRw1o/FipfBaJOVZV4WZZFFUZ8nj97uTPKdEUXNYUX2ScSeFlVU+X9KHWiZSVLVWKjJBNSz41/egUB3OW4WN77N4cWjIZ2aCSgZos+7RkOR1FjRip/pfXit+Kco6I0PQW15/t6CEcjTkVvAuB+mjvBeDn/s0ZG1bsI3oHZFF7PzDgg7LtV2+9wEZuZ7HwVP3OzLAlqpKLDjnYHPG/c
 /25eaZpZ
 xfmQdSdzRlel9qaJXB3ufPTC8arTU0wa6QRYG5tNOiK+se1V2scQ7ubjddc4iF8xyXn1olIxoJuSV7lrd1Bj7Qz6wjrlpIGr89DXEG/Ht+dKqHGFqi6yeXkIoMabFT2kUkBYmfraXqYC4YpCJoKPcw53liufMQ1ik3PrESfmEBell4Ipc8RJyFpsddZaO0/qvXT1cei7BWGXRPc5M+j8GU717FIJQfJMZ0/IGx+BNKAtckPoIisi1+LOxj8/jWZE2rkM9XMDQKAoqHwNT0FKAzFq+zp2sIzumnXnhkqFhmuVbgtl2M7OWB6V8gaewZZ6xAkWprNbIp6xdhNhdHOZ9lvf/1og/7D7vVe+C9SzfpsaiE2LSkURAVVHitzJxZ1b/+pc8SAV8bE4JEq6jN0HL97gWbA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Setting the G bit in a non-leaf PTE makes all mappings below it
global. A page table walker that caches intermediate entries can
then reuse the pointer across address space identifiers (ASIDs)
without first walking down to a global leaf.

Add CONFIG_RISCV_NONLEAF_G for RV64 kernels with an MMU. Leave it
disabled by default since the benefit depends on how the hardware
caches intermediate entries.

This patch only introduces the option. The following patches use it
for the linear map and the kernel image, where the mappings below
the selected pointers are shared by all address spaces.

Signed-off-by: Fangyu Yu (XuanTie) <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/Kconfig | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff331..c5fad28076ae 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -1145,6 +1145,17 @@ config PARAVIRT_TIME_ACCOUNTING
 
 	  If in doubt, say N here.
 
+config RISCV_NONLEAF_G
+	bool "Set the global bit in shared kernel page table pointers"
+	depends on 64BIT && MMU
+	help
+	  Set the G bit in selected non-leaf entries for the linear map
+	  and the kernel image. This allows page table walkers to reuse
+	  cached pointers across address space identifiers (ASIDs).
+	  The benefit depends on the page table walker's implementation.
+
+	  If unsure, say N.
+
 config RELOCATABLE
 	bool "Build a relocatable kernel"
 	select MODULE_SECTIONS if MODULES
-- 
2.50.1


