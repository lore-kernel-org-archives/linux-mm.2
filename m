Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A95EC606A334
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 08:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=DXLBgDGp
Received: by kanga.kvack.org (Postfix)
	id E0D696B05B0; Wed, 23 Dec 2026 03:54:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D976E6B05B2; Wed, 23 Dec 2026 03:54:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CD43A6B05B3; Wed, 23 Dec 2026 03:54:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 146506B05B0
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:54:36 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8DFB91A18E1
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:54:35 +0000 (UTC)
X-FDA: 85574636910.29.AF7799B
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2598D40007
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:54:31 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=DXLBgDGp;
	spf=pass (imf04.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.225 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798016072;
	b=ZkqEx0aAej+N+8y9TUc3GemwZYfGATifWsbop1BZTi81y42D2ndt+gJojId/Yh7jOd5XAd
	uS4sE3QUu5ux+5NMNMODo2Mc6vMmGFW4yWZMVDqYsWY/JlCRBR7EsEhMVE4vtQ7g7M4Twf
	n6hKQF4pCiL0VgROZm2tkbpr1I4Wsb8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798016072;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Ra1M8JqvVc93yK4iygZWUjJDbk2Pq8omkPF0Y6OtjWU=;
	b=qI4nFsU/dkC27bHZbMK1gheEWAw8vKGH4HDBn8B7crGd2yYTT3/L8xKFGvr9CBCQBxZ63S
	ZXo/JxcEHyJ1s1Qu3mfQCh0bFK02KlF6oNy5M6Eu5+GM9ZaMejblWmgr6lDLhrhMCYqqiH
	zXIKcxoG99k+IwZdm4JBixh2ro3J0no=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=DXLBgDGp;
	spf=pass (imf04.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.225 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Ra1M8JqvVc93yK4iygZWUjJDbk2Pq8omkPF0Y6OtjWU=;
	b=DXLBgDGpDHH6esTKtREjZj0ZTI6t+ifwsEZGEMkIgnkpmWfpUJm+bZJdyyon7AOiAEHmQdr5X
	0cNKeD9d8fRUU8L86lCPLB6+W09UcPDkiwDvDvWKyJgiuAoiKCMKp8UUPI/ZZFdhka0WKqoB+MF
	whAga+VbAY9jos8t5EYuNkI=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jvQk80ggVz1K97L;
	Wed, 23 Dec 2026 16:52:48 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id B831740572;
	Wed, 23 Dec 2026 16:54:24 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 23 Dec
 2026 16:54:24 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <akpm@linux-foundation.org>, <hannes@cmpxchg.org>, <mhocko@kernel.org>,
	<qi.zheng@linux.dev>, <shakeel.butt@linux.dev>, <kasong@tencent.com>,
	<baohua@kernel.org>, <axelrasmussen@google.com>, <baoquan.he@linux.dev>,
	<baolin.wang@linux.alibaba.com>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH -next 0/2] mm: move multi-gen LRU implementation to mm/lru_gen.c
Date: Wed, 23 Dec 2026 16:54:40 +0800
Message-ID: <20261223085442.2106710-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2598D40007
X-Rspam-User:
X-Stat-Signature: km1q7k56ncdbacmc8acupe458y9wj94x
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798016071-814112
X-HE-Meta: U2FsdGVkX18A+TC+TggNIGi9hz4CvnTUa+9KhnfYsh5v1A/SC1GwaZ8l9daCqziqAjk/LUdZGAiGwxaNmqR5GOizcXHFAA3sYpV/fY1oBNv+2NAzKxLgQleTOt6hDqm/gG3IVVOo3uYfRoV1RIdvNK+XHkaLjIJUYupcR+m2NxPyoUnBErgs7eO5r7OQHaE/kyRQkaPlC32qG8vRLchfGrxh8MNWPP9gWCc/FbxqHxgEApBvPrqu7fbS58X9jAm136IZNcvhifbS6uNLZji82TwPK18+ai/bFJTzK8Lf94DqlsRi/puaWC6mscabp5euoy4RgX3fVsfunqQlYUJoyD3cpkbOQf1/dp9wMAKsqdNQE754I9rSi3kMn/XbIiySB92Rar79SmEoyUVCS5n28jP/qDmDY/6AY6cGkJpW8gZDQrH9ZQoTo9aHMn3tmeg0bLXwbfF+XLpRKl+mooN2oWNYOTAqw+/4jUGLGXS5z0aR8nMk/zQT5jju8Uwx4rT+SfDJ+AoQSv8fIB2dXaUx7v5R0dpXfIld32RVgNhX09APHqlpzJbQuzaBScTRLN3ODoXVdJ2Um6tvjOZ78/aTID+O6vPhO0QDN9RfC5tTOVvEmLzIbD2l3m8DxObh0x0FkKYYuSlaRGIahFNkP3xlUI/Ynf5T+myOC2ScqHpXKXZzOdhD/zB1AKUSFZmH9DnFm58eNFgqQZIpHJIf1VoTYta4jiAYKB0BCU0572TjBLPH6EXponkQHXaJGJTTX+muvwBsi+LJsFxUrehgyTIGOaVxonLG5FiYVikU9uJynxe5MR1mpsCXH1r9cAL6a+fobmG+vknSAlirlBQMuYM9GnW8yPXWFUPnxxvsiNA8eUyU4lPI9XHA237OtsCfG/K61gH2GNBgfgSNCixIWeDflqmEm94GqXe9ShD6JdRzoL0ovYJ0RrLjzaV9GLKNdDJOy3SaJ0dOlX6fLujVsEH
 o1DF1nTr
 pAnTDJiU7QYCrPYOtRzcRbdjjsaDGBlw3ThM1lXNND7WV4IZU/zhbOH29ZWBHm8gnBpLRXGTsyzfyxANQmhPev8pol8B9ThuwhhL76zlB2wE11ogWPCE9RwVtpCRV4bX7vzv5edhGiBMRG78KJQwym0DpEpjJYHcUszmgWIaoWG7QomBA+BPMrZkKRPUWNTIu66a7/ZSYDjZoQL0Co2dB0VAQ46Qv5HyHw3g5VhsKely3VuqOw7K7lSbhcp5oJYltdY8ea99Skpfi5cLL9ABK/G/Iz8KmB1yJJ7iKh8o6GRHBhanLVQ+gBjLl8i2YmtAVu2yexycSKDPN78yp01/12BMZQzBYg7MRvizcQhw3s9usRoNFEgD6l27W2hF+OlANCp/6Ci+uaNLkd0Yx6QlTT7r+2Vm3bklx17HZMx16RBLzYQvjgT2xPyGnnrUH6HaRUE02WXM/qMK3cY+onOHkFhwUtA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mm/vmscan.c has grown past 8500 lines, with roughly 3500 of those
lines being the entire multi-gen LRU (MGLRU) implementation wrapped
in a single #ifdef CONFIG_LRU_GEN block. This makes the classic
active/inactive LRU reclaim path harder to read and forces anyone
changing MGLRU to navigate a very large file.

Move the MGLRU implementation, along with the referenced-count
feedback helpers, into its own mm/lru_gen.c, built when
CONFIG_LRU_GEN is enabled.

Jinjie Ruan (2):
  mm: expose vmscan reclaim helpers for multi-gen LRU
  mm: move multi-gen LRU implementation to mm/lru_gen.c

 mm/Makefile  |    1 +
 mm/lru_gen.c | 3818 +++++++++++++++++++++++++++++++++++++++++++++++++
 mm/vmscan.c  | 3864 +-------------------------------------------------
 mm/vmscan.h  |  100 ++
 4 files changed, 3941 insertions(+), 3842 deletions(-)
 create mode 100644 mm/lru_gen.c

-- 
2.34.1


