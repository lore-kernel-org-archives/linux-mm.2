Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71703606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 06:29:09 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 8F89E6B05B1; Sat,  5 Dec 2026 01:29:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8CFA96B05B2; Sat,  5 Dec 2026 01:29:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80D386B05B3; Sat,  5 Dec 2026 01:29:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 57EE76B05B1
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 01:29:08 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D9F161C3789
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 06:29:04 +0000 (UTC)
X-FDA: 85508951808.21.005D3E4
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by imf04.hostedemail.com (Postfix) with ESMTP id 7903340004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 06:29:00 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=hygon.cn;
	spf=pass (imf04.hostedemail.com: domain of qiuzhiteng@hygon.cn designates 101.204.27.37 as permitted sender) smtp.mailfrom=qiuzhiteng@hygon.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796452142;
	b=BUxcIb92KQWBxsqJjKqvUGFfgwUQ6wXqd7QxoT0bsIvku+uspNkp+1ZZWLIo3Y5Ly6qOP+
	BqmvfhI9Fg3mo8ykfeNbqjeO4twn+aChEQi6JNw7jWeGrgVz1cL8G+UjyzD7i+WgYwL5fp
	+h7V4gJotHqb/JukomUcb60Slvi9yH4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796452142;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9we/a52rLkmmN867bQ7338QquZqHsL51E6kJhzOqAfc=;
	b=u3JdNotcNNLx7hRV55H2E85kcE2P6cKShTk4VS9AWVvI5WaJfhZwcCeT++cqwVKy57AG/l
	TvQHcYbaoRKP+cJox2o6U8e6Jt1lpLxQqDQoKDE8e6b8m+0qZtMlKJIxQZ0rSb+j3pxKg6
	6uWvH9iqPY4Ch4QWy1CQ4boTm8Ifk38=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=hygon.cn;
	spf=pass (imf04.hostedemail.com: domain of qiuzhiteng@hygon.cn designates 101.204.27.37 as permitted sender) smtp.mailfrom=qiuzhiteng@hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jhJNK0Z75zVcB6;
	Sat,  5 Dec 2026 14:28:49 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jhJNG73LJzVcB6;
	Sat,  5 Dec 2026 14:28:46 +0800 (CST)
Received: from cncheex04.Hygon.cn (unknown [172.23.18.114])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id 465F2E515;
	Sat,  5 Dec 2026 14:28:46 +0800 (CST)
Received: from qiuzhiteng-2U-Workstation.hygon.cn (172.25.64.90) by
 cncheex04.Hygon.cn (172.23.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1544.36; Sat, 5 Dec 2026 14:28:46 +0800
From: Zhiteng Qiu <qiuzhiteng@hygon.cn>
To: "David Hildenbrand (Arm)" <david@kernel.org>
CC: Andrew Morton <akpm@linux-foundation.org>, Ying Huang
	<ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost
	<matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul
 Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, Alistair Popple
	<apopple@nvidia.com>, Xin Hao <xhao@linux.alibaba.com>, Dave Hansen
	<dave.hansen@linux.intel.com>, Yuan Zhong <zhongyuan@hygon.cn>, Shifei Ge
	<geshifei@hygon.cn>, Jianyong Wu <wujianyong@hygon.cn>, Shijie Huang
	<huangsj@hygon.cn>, Yibin Liu <liuyibin@hygon.cn>, Fengyu Wang
	<wangfengyu@hygon.cn>, <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v5] mm/migrate: don't batch the TLB flush when there is nothing to batch
Date: Sat, 5 Dec 2026 14:28:41 +0800
Message-ID: <20261205062841.2517340-1-qiuzhiteng@hygon.cn>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <786ba304-29b6-43ed-8bcf-aefcbaa001a9@kernel.org>
References: <20261203181741.2318590-1-qiuzhiteng@hygon.cn> <786ba304-29b6-43ed-8bcf-aefcbaa001a9@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: cncheex05.Hygon.cn (172.23.18.115) To cncheex04.Hygon.cn
 (172.23.18.114)
X-Stat-Signature: rpceghs96aux7uz6inbuc5z1wdj1e9zw
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7903340004
X-HE-Tag: 1796452140-191744
X-HE-Meta: U2FsdGVkX1/DfpfG8Iwnb/2cF47UNQqtHtUy4DfvrG5Lk4BBbiEbDz7zx5Skmkv2s3uan5CHgKkBXfvahgGvqX494lVHN6bnoVgR2GfGXAI0CGtcfT71xcl7dCbNTkzapfLmnUM8zKvShNqgkOkArzY6xB3cD30nSt8OjzOR9wEvXG7QmbgYd+rIEtPvpdLi8fuWteymAiFZmxFwich60Ik0SczLMO/fqMVbIuLLNYCdMOVkh/TWueFriZQJMtCSOM9WOz1R8E9S4kPqz1vj+3Dmi/RrvwfJRsx9s9QGLUgqG5mNEtSSz5wb/h1gFTbGj8+s8p8+XD8g/7nsLG4e/yeI0Lz+XhE7JMHqAmEzzliLEtAAZJ7D8DsvJtLx+ZQSqryXW1/g+tW2sC/608n7QtFdDK1nV4+FIr0WmWwFb1a1i8KJML2+msO2m5giVPR17WEb/YTXaynl9XZn6xZdc10/4qo2b6y4zX3Od+Bbz4HgPYcAO6R0kB8IHfLkseEaLxlhsjijp7jKwRMTLjgGUJi/npjeuKn8uZtd8ezK54DiCprxrzEpEKwzdzBXPtK1eh5sghH0NgOf8P5yYADjXKBZlhFuQ/gVG6+noL0Fj46MOVe27aVlMVhCePUL9yNVp7+6xU4qDz0oOp8kOFbMsNGKnb8cvEenVv5/zrrDwuQgEgcTUPGiJR62RAKuvF7Em4EhvTqnln1XgpXNUjYmJpjDX9KbG1bnCGYkmAKahqJBclggQkKVNuMwpqX8KvV2quP88mO6ttKXd+0yXbIrfkjg1HfeNrXBXD0SjTPBMzX8IG2TFrqm4Q1YmGQFJAPp8r9S0PhpV0VbFi97g1VPdUBnh0hxPilVdthd6eLQ0e3iuF62++rllhUOPDudwkZrcwzJy4Pzp0v6YmynQwzflrcYxRUwET45cHEISJGCxSmzMlwEviv041fip8q3Lb7tyuIv+9jSC3TRIHQBmXc
 tzd6iBD2
 GErYzF3KrLsScP8HERhgqVjBG0y8QVnOcY0t91/eK919U4JH+HRN2Ij02Jihzdpj7o6BZMZO+X1fvu3SpyEPEjNiWm/a0Szn+XelIqxRnDECzWE6VQb/1n2NEJZxW3aAGdgJLlMGGj3iL2o9+pfUHENYmCKZ6PW/Fm0PMqmmasTBhfvaxAtTYTkLLDiD6j02SCElgX7EZVuh/Naq/G6pYlSoO9+wCeSPfNwL2F9JSUzbxgc3WP1oVmnum6JlYQajPZs7VgGy1sk0rmAJImfbL7eAGgK30y46N+zUosaZX8oK9x7ohc+l+bMaq0uTKSBpUMTEP
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

> Two tabs please.

I've changed the continuation lines in folio_migrate_ttu_flags() to
use two tabs in v6.

> Curious ... why do we even have to unmap if ... already unmapped? :)

We already skip try_to_migrate() if the source is unmapped when we
check it under the folio lock.  An unmapped page-cache folio can still
need to migrate, e.g. during compaction.  migrate_folio_unmap() also
locks the source, checks writeback and locks the destination.  On
success it records the migration state in the destination and leaves
both folios locked for the move.  FOLIO_WAS_MAPPED stays clear in
this case, so the move also skips remove_migration_ptes().

The unlocked folio_mapped() check you quoted in v5 was only there to
predict whether the folio would queue a flush.  A fault can map a
page-cache folio between that check and the lock, and writeback can
stop the unmap of a folio that looked mapped.  In v6 I've dropped
that check and use current->tlb_ubc.flush_required to decide whether
the tail can share a pending flush.

Thanks,
Zhiteng


