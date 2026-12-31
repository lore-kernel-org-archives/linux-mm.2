Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35677606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 02:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1Ej7Vj57
Received: by kanga.kvack.org (Postfix)
	id 394206B05B2; Wed, 30 Dec 2026 21:40:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 36BB46B05B3; Wed, 30 Dec 2026 21:40:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 25A8B6B05B4; Wed, 30 Dec 2026 21:40:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 08E216B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:40:18 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7A3EFA8B70
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:40:17 +0000 (UTC)
X-FDA: 85602724074.27.075FB15
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	by imf29.hostedemail.com (Postfix) with ESMTP id 563B212000D
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:40:14 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=1Ej7Vj57;
	spf=pass (imf29.hostedemail.com: domain of caixinchen1@huawei.com designates 113.46.200.217 as permitted sender) smtp.mailfrom=caixinchen1@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798684816;
	b=PJj6/+p/tX6hGrER3f9GrAZrnOf0m/sik6C+dP5j4RqLOIzXYbacCb39MsLuoe39S+7m1+
	SaDdZ8ikoDtIhBNehbpr6GMJDBkflbFXipyRFuQ2VhQkCYQjcu4z55enhzG2eOqMiPvHdb
	vkO6Q5t3nF7jjCbBsqxXIwlLZUCWPwI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798684816;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=+P8UuGea7S/eRyq2/Z7wNojjdWtfz7T7ozVu45XvmiA=;
	b=ZIn7aXzC2fXvzKzh2Cbwdc7PpjI0SDA06Ra0w3QXn8T4pQx4t1QfwI5yBL1dnERmybWkd8
	siLQpKeybeBM2cv+LoadBa+xEN3VWQQSWDqRT254qfnymV4naGGqUNFKfPdwUmHT96szhr
	JMB3OVwLWYVWknLZm6D98WCZu2GgRaM=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=1Ej7Vj57;
	spf=pass (imf29.hostedemail.com: domain of caixinchen1@huawei.com designates 113.46.200.217 as permitted sender) smtp.mailfrom=caixinchen1@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=+P8UuGea7S/eRyq2/Z7wNojjdWtfz7T7ozVu45XvmiA=;
	b=1Ej7Vj57GETDOhm/l6qCq+BaA4fsTnkx2EyEN1tcwT7wtmjIW1e51yz83PDgjQe6/SbDQjrXF
	lXSY8xtcKwFKrw2rJvNBs4/HAVgt8qafom8Wu04EUftg/6FS4HEM1GcmvsyugyXLhrzBcoiB/Bk
	bzgHprR8ntCg08dvz0vNRzI=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4k0B1x1bVGzcZyZ;
	Thu, 31 Dec 2026 10:37:57 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id A1BB92011D;
	Thu, 31 Dec 2026 10:40:08 +0800 (CST)
Received: from octopus.huawei.com (10.67.174.191) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 10:40:07 +0800
From: Cai Xinchen <caixinchen1@huawei.com>
To: <hannes@cmpxchg.org>, <yosry@kernel.org>, <nphamcs@gmail.com>,
	<akpm@linux-foundation.org>
CC: <linux-mm@kvack.org>, <lujialin4@huawei.com>
Subject: [PATCH v2 -next 0/2] mm: zswap: stop shrinking other nodes on LRU_STOP
Date: Thu, 31 Dec 2026 11:06:41 +0800
Message-ID: <20261231030643.1408630-1-caixinchen1@huawei.com>
X-Mailer: git-send-email 2.18.0.huawei.25
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk100010.china.huawei.com (7.152.184.41)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 563B212000D
X-Stat-Signature: xhsazurhij7q5eowore6cg1wwoq7rk6t
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798684814-395555
X-HE-Meta: U2FsdGVkX19EuTr0iOANRH3a9qglxeFbwglKp1+PHfOFjoZtMw0VVvLFb6Jlql0ph6cv1K/Cbd6gligXzy9GUV47uVQh7Dl2si2W/RUW/f7wQCTSIvRjugR+xhQjbMpWSlTBGqUZR4V4k+68TF8Sxxa6GqJiM58npQN79eeRDzkBsjpdgrqmUlU9Qib8sjtXU3zHnUxDfUs4UkiVorn7v+UxwBiHgmpXojRM0rKekEm4tOcnZjNu//khH7scKgd7NoAYUHKqVfqlvzPTC/dKTRSWcUu+ax18ETYUHe3UZbylhDdtL3UyUETgz5Od3aI5FMr00W2O8CWEAA2hMmyUG4fbv9geWFgW+Uc/1WjGwsIOkz+vSuZD47PV80VQkOmmcv9oHNt0axCqzbYLU3hOhXIesi+HBGbj3KmW9TYL4IxjcdLFayeblaUYyo5ua2n8gLJ0WnDCHET6ev3gwxI+K2p+byiyDWWvnhgXYfN3Kn5EqSK16MlhjurPYruh9dj61yr8pudDIc4ndduToMj1iMtX/lLLBPo30UlY0fylXHVmj35tNYyeSbNcxPJ1FbD7QxynYwObqj4qxOrHEPQBQskUN0pfXh85aJMRyKybJmH4OkMP16MDtSyh7RNEIuXG2f1mnTOrO/T8riQg5PX3YcOpeBo9jQPwkg8oyh1OgnTEhTqoznFFgXYPGGoj/t6Y+hr/BCmSRQAEZFItJmLBGxwIP1mcxmwaJH6lrTwGj/JGVCgu6GVLWtW6fxuUwmDXTf6O/2IypfZExWGnUSzejn3A9N0Q0BAoDccaeDT4VomfWrb+QKUkplxhoCrtsOj4bhtjndTga4/pZFTFc/MGEHW/w4RMx0R+qHUfR2//a4hR/x+DmoLpv91ZGuTDTuKpl7Eq6m/pVSO1Jx5gBCOAXgb+GN25c+8Jueo7kVqUp2XqU4xTdG0svsUu8UQ5Jr+Cbk5rQvxL+9U9eEeFsen
 q6XquYr1
 yK78E6z7hk8/AG82KbxqSQQw7WIwE4vheLzy7qXPUp6H695XRTxeQG2HuFtVUX1smVEstb5JqUnLcy64hpQCJO2+BXem/ZNOS24tRv3BgbIpJmxWtrEAAmn45mRUTYn/sg96z+6WngyabOwXceyR21+7NkfNK0yD+rEjkGlfCS/dhDSOnSU4Ai5+nG+0eiGbNmfrYruzcNjwb3nHrAeLqbicy8CftDc4uL8vamVjL7HBLm+VGLuLKZTQzGSOHz8FuCis5U1yOAbU3rkdEkZnuye7vefY23y2bbTnLmx9RcOC2KZ7w6KETmtZojRZaS1Gt8qiCsnHOGaI0qcvvpAGnJpBzAQLiw3aEiDVw5BBC7RVyh2DDLXMpNc8YeQ7TGr12sfMSYClnJZLu7fk7LTULEAIf25PirYNNnZV6XK1kl+e6nFHVllsdlGkyTFP/t/4z4O09ARfxiLsSWnoTWvE3z7pPZw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

shrink_memcg() walks every N_NORMAL_MEMORY node with
list_lru_walk_one().  When zswap_writeback_entry() fails with -ENOMEM,
for example because the memcg is at its memory.max limit,
shrink_memcg_cb() returns LRU_STOP, but this only ends the walk of the
current node.  The outer loop still proceeds to the remaining nodes and
starts a fresh walk for the same memcg.

This series stops the node loop once the current walk stops due to
-ENOMEM.  Following Yosry's review suggestion, the first patch refactors
the stop tracking in struct zswap_shrink_ctl into an input flag
stop_on_swapcache and an output error code stop_writeback_err, so that
zswap_shrinker_scan() checks any recorded writeback error while
shrink_memcg() can check specifically for -ENOMEM.

The second patch breaks out of the node loop in shrink_memcg() on
-ENOMEM.

Changes since v1:
  - Split into a refactoring patch and the shrink_memcg() fix.
  - Replace encountered_page_in_swapcache with stop_on_swapcache and
    stop_writeback_err, as suggested by Yosry.

Cai Xinchen (2):
  mm: zswap: refactor LRU stop tracking in zswap_shrink_ctl
  mm: zswap: stop shrinking other nodes on LRU_STOP

 mm/zswap.c | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

-- 
2.18.0.huawei.25


