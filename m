Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08C88606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 08:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=GB/0noTm
Received: by kanga.kvack.org (Postfix)
	id 8E3A06B05B3; Thu, 24 Dec 2026 03:03:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8945F6B05B4; Thu, 24 Dec 2026 03:03:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 783046B05B5; Thu, 24 Dec 2026 03:03:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 361956B05B3
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 03:03:03 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 632471C4414
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:03:01 +0000 (UTC)
X-FDA: 85578135762.25.6DBA9AC
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	by imf08.hostedemail.com (Postfix) with ESMTP id 2A071160017
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:02:55 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="GB/0noTm";
	spf=pass (imf08.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.217 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798099379;
	b=IQFaZs0d6t4ZAPhT4MIKNukDNUJXMHIJQbBE0LBrneYYT3O3gTPcEnxPXFaaV5KAqbDgzj
	2JEqd6iQ9IXWeMfns0TlOh8tVYu1xF2r8imnQyapOvf38fIHZ6QQphxI9w97zteAP262A2
	z98eQ1izkliEy2RINQTdupEmaCh4n9Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798099379;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=3y7jDbJTsHBlt6hcT+qPyGJhJPOV9s8STElHg9X80yE=;
	b=oR7N0mGMxdAYDpUUr3/jMut3alDu512USn8w/JyalyFBManeWi34PABLNZ479uGqSNKpXO
	PAgc8g3BgaNi9B8bUGX/4NiRdC0P2tpzSiAPW8N2XJmt27/tuSDVW3aplzX0cz8IBkC8IC
	UXonVIoPpEqcDPIsH6i4dCV3Lfp28uA=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b="GB/0noTm";
	spf=pass (imf08.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.217 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=3y7jDbJTsHBlt6hcT+qPyGJhJPOV9s8STElHg9X80yE=;
	b=GB/0noTm95Lun79oms8Y42ixLVKKJUeQFUTiCwbJ+BsIr9vpueaHh91i/UAGQoNhYrhqBZbDs
	DJvWZSpvxc1MWkcg8iuBxw6Bv+CI8mZbN1SdvlXM/GsFZfQYsaU9pFmxt5M+mpI0/YY47dVjgS4
	2KXAP/1SVL87d443l/9KMss=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jw1Wl4rldzcZy1;
	Thu, 24 Dec 2026 16:00:51 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 8DA2A40561;
	Thu, 24 Dec 2026 16:02:50 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 16:02:49 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <akpm@linux-foundation.org>, <kasong@tencent.com>, <baohua@kernel.org>,
	<qi.zheng@linux.dev>, <shakeel.butt@linux.dev>, <axelrasmussen@google.com>,
	<baoquan.he@linux.dev>, <baolin.wang@linux.alibaba.com>,
	<hannes@cmpxchg.org>, <mhocko@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH -next v2 0/3] mm: move multi-gen LRU implementation to mm/lru_gen.c
Date: Thu, 24 Dec 2026 16:03:05 +0800
Message-ID: <20261224080308.2694585-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2A071160017
X-Rspam-User:
X-Stat-Signature: zgt1whwb11w7p6xeynh3cmdzt9by8qwy
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798099375-710342
X-HE-Meta: U2FsdGVkX1/97sG3FldU8QV+GjHJfPuvXV4+/gstW/cuzp9e52kbTG6dYyedl6AHgh6lKISHyBXCSYHoLx5YZnQXONFarmYDUBYVdtT7/CGRgB2FATADuRFkgCaezxbs8no8ud2cYlbQis73s5SKyoJhY4qA6ZzsGPbDDmAhn0wTQF+YFYrRvtHEGDRFGqgJWnVL3Ar96yHOrFtMc9MREiA4jkZFNNOXFEozHwRPJmdncBnwKNkfVwYf6/2rFvWko8sN5OIUePU9bOcWdOEptJBW4S1PzfyMeNxFzXgTEEytQj4wqusLivxcBNRROUPUZ/vLyzsQapXm+Bzx4EQfWoRNOxZeKbSkYygiNMC5gxpMrZCLSl3dMhJPcPsCcaeT2DJoeynEn7xw7BD89iD7HrNkQP/JxsLmJv6ZMtRWUEY0bXR9Lt9FtXUHZjgVKzRH/yrJlGiflq7lLvxoCGaoM+tyIfSRlmVkNP1mExevJu0RWts9HPRr+fcASXCAjR8Omt5pYwFAcbHFe7qTxZMIg1rBXxK9DalM/wJZR7IRcI6Ybk0v65+SnnUh37k5IOW/XMJdIWJvrs/Tmhw+BQIdoVB0bIuIO4+ql8+4cX2uqkizO/lDxrGiy1+w12FuukQVL+CJ5ZDAOPPUKGwGH/bMh597pyUZATpL0AWbEkVI6WTEhcDgNx98Wylip+4vXWt2QHENeKTpbVVHqk6TVTrjOOpZyuA09Ykbytfj3KJljOmoZHS5QSrR9BSyiCqFe5keTmC317mE7lbN/WjlgnZH4RgyPFuXnXanRWkZSvZn88mpeSCVyrVRGrPYdu/lun02+Ria6p+lC8Xcu507ZmD/WtCdZWZ9yH0V6XNqcls0MW8ieNCR/3qNYVGoRwVxLAWG2g3rJ1KLeVJTOxbehxd5T+cV4OZEmiH7jNBdcsyAJo5bRd+rRl6jTgqLhUoBDEf1Pl84CPum0KeFD2CX9UI
 teqbeclT
 o4UJm3cB8AWkPv5+0ZFIODIJAnhQAcbRcwikD47xv11myXXVhJs/4/8TfR9ipBc2+RVeC2OObKO59lhK0hH1SrlKyyn5V9Quv9FkZi9wlmm15NFURBylW+lI+XkeMT7oai3YMTAMF1IRi3xIthY3goNsOubEgeUFDGv4E8HPN8CEebOZGsg0hg6aNfQHxb2ydUqwDp4jY4z5wbYEVfXhQnWEZE9ONfb5DYuci2qXWiqeJUYqKEmoCJq5Zej+2H/1WDTJXWaFSpk4CfzPhB1rEK6udP7WVvEgVp2Bnt9KCO/L15Llq4gYnAHIhXD0iURAKPK2Arb2/2sIf86GzYyvYvFsuzQEUeBJNl3HfPWUSph3avg8OauFKvJYl8AoZzdgiXDX3x75eMq14JVnSTj+hMIil87jsRrJ8gfqRRqg2c4WFKrbW4TTRON19nzNU0Vsh7V670UWu7Pl6RlL4gdSOmPSFAg==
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

Changes in v2:
- Add mm/lru_gen.c to MEMORY MANAGEMENT - MGLRU (Qi Zheng)
- Cleanup the unused headers (Barry Song)

Jinjie Ruan (3):
  mm: expose vmscan reclaim helpers for multi-gen LRU
  mm: move multi-gen LRU implementation to mm/lru_gen.c
  MAINTAINERS: add mm/lru_gen.c to MEMORY MANAGEMENT - MGLRU

 MAINTAINERS  |    1 +
 mm/Makefile  |    1 +
 mm/lru_gen.c | 3767 ++++++++++++++++++++++++++++++++++++++++++++++++
 mm/vmscan.c  | 3914 +-------------------------------------------------
 mm/vmscan.h  |  100 ++
 5 files changed, 3895 insertions(+), 3888 deletions(-)
 create mode 100644 mm/lru_gen.c

-- 
2.34.1


