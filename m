Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6282606A683
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 02:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=sfms1Pgz
Received: by kanga.kvack.org (Postfix)
	id E92EC6B05B3; Wed, 30 Dec 2026 21:40:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF2DF6B05B4; Wed, 30 Dec 2026 21:40:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D09E96B05B5; Wed, 30 Dec 2026 21:40:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AF89F6B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 21:40:18 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 349F9A8B70
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:40:18 +0000 (UTC)
X-FDA: 85602724116.15.A277F11
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	by imf27.hostedemail.com (Postfix) with ESMTP id 3FE1740005
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 02:40:16 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=sfms1Pgz;
	spf=pass (imf27.hostedemail.com: domain of caixinchen1@huawei.com designates 113.46.200.219 as permitted sender) smtp.mailfrom=caixinchen1@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798684816;
	b=mlIdDViWiaZrWhd+dIOnqAsDsEr46BK0+b7k5CfD7IOd9ML1mEgnIHIhEG2Ojf4k38N1ky
	++0QylP1KUSNJLVZmjTBBoKdLTluNWJ7rZaxyzO7YsBz8NhO0FFfHqON2Y/v6QQH6DEAGu
	z1/wEqxmwoFun/XLoKosiwmRUrzvaio=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798684816;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CupbE09KIo7QrCayApTpQTuy074f8I+Z/Q+Rqygwk+g=;
	b=GOnH/bgVxhSbyEOUXWSYuuREf4Ga3+N8OuQNdhlsHPTgcC0CscY+0EYZCxuucGAMFmkmxt
	AGwGW7oUFU/CH3jluYaBe+aqCAVaK5Wiar4Dn0mX8nqBN7H2LeFpMRy/TyJUWcCH8pqL0w
	g12+abyqFm+Ax0vawTXpwvXvrnrv904=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=sfms1Pgz;
	spf=pass (imf27.hostedemail.com: domain of caixinchen1@huawei.com designates 113.46.200.219 as permitted sender) smtp.mailfrom=caixinchen1@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=CupbE09KIo7QrCayApTpQTuy074f8I+Z/Q+Rqygwk+g=;
	b=sfms1Pgz+5qMIlFyLAV4m3uKIaOSbgQVYk4+GnaItbYOLt3ag+UVQtsEzCCpICM7ZYarXuomR
	gpz/Z8RduuSTPhMvo4cnsjrVw1fyQML02+D9/rBxLssalhq9LMsnJkq9Ora0Y5ARRSok61gtRiM
	tgJ3rQAcgGYsP/LJscY8yh0=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4k0B2X6HXWz1prPR;
	Thu, 31 Dec 2026 10:38:28 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id D960140580;
	Thu, 31 Dec 2026 10:40:09 +0800 (CST)
Received: from octopus.huawei.com (10.67.174.191) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 10:40:09 +0800
From: Cai Xinchen <caixinchen1@huawei.com>
To: <hannes@cmpxchg.org>, <yosry@kernel.org>, <nphamcs@gmail.com>,
	<akpm@linux-foundation.org>
CC: <linux-mm@kvack.org>, <lujialin4@huawei.com>
Subject: [PATCH v2 -next 2/2] mm: zswap: stop shrinking other nodes on LRU_STOP
Date: Thu, 31 Dec 2026 11:06:43 +0800
Message-ID: <20261231030643.1408630-3-caixinchen1@huawei.com>
X-Mailer: git-send-email 2.18.0.huawei.25
In-Reply-To: <20261231030643.1408630-1-caixinchen1@huawei.com>
References: <20261231030643.1408630-1-caixinchen1@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 whupemk100010.china.huawei.com (7.152.184.41)
X-Stat-Signature: mmf3agndstgsmjb7ye9pmr8ohtsi3hf5
X-Rspam-User:
X-Rspamd-Queue-Id: 3FE1740005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798684816-108623
X-HE-Meta: U2FsdGVkX1/bAdBdhZOvW/k38gcCi/MFC96xwhUU45cSXKC14xUr84v2+PJtqayar+eqq0jn+lGrYAv9FMO9BynJIxQ0wZJwBJf678zaYmJ7Rt+ntkiilaVbB269T171YsyQxu806JhEKNerSFxL/ThPmZgat/ic/V3SFj0DZe2jWweAWfKvaY3IPwo0A8/YLahqLXotrrlcqPp25YnL+DGTrrE/gglKhymEoQCdUMZfNz1zX5FnSXI1Q59RYT2qT481qiw4KcY3Sp1RGq6Yi1HoCFQlAVTtNb3wJZc+pjvKRBTtNOUVBXTaspkv68JtQwaehfGG++yL21E3KAKZLHytH76agJtnapG6ajlrs9MJFJi/ZmF6L+T/WFjWk7B/pj4mkTfH4B5YaYArng6c74mP47ematSvyNDIRaJJtujIksYvSgJdNDn+5K/BC5bOuui/Hn6MFiug+rogIqCWGNzFAiFxszQuF92fN08kzovOBnZ1lscvG6IBPXcMf5LboEgjSShZuB4800Q7FWY8ejph6q6Dv1Jp1smwZpBlGeTI1BTrzsH4/mjALWZEMRqF1032yoY9E0ZBB8E1AW7KgkZMkuDAv4gDer2skWVoCsjkaG6/AipUYA3nofGMhZ+vtzVmVTENJiCgMgVpMs2lJxI6hBbOb/LRtLOeSNsWpo6uGJywjBh7uYq8CiGgetCpHoqsGqS8py4/9EarCfQAYwXZNRCSoVwd4krTre12QhtrShGIWu1ufEAomgSf1LXYbGWnMHQQGVJfK0FBwBLShRAyGm/XDQjMEeS8GtUjn4ff6QvewpFkxQ+yytgL5Ijv09wA4ukx5S931WUL6scqaa0Iw2n07nOmgW753NAopsveg+yT88fr7jUiWp3SAjfVfN7xkbSL9t5R0575CRSw/Wt9FHBDGRV/rYq8SYnzFRRoLucGZwUMUsieh9oJ1l/5rFFLMi/zQRycnT9o2Qw
 I+6X3zg6
 tUHApGPY2hZw6yEny1WPor0zxR3DOyNOvVwehd2ffozM6hl5lejbQJ5J8+Us/aVU1i5aUpbFS/KxjF5U6dH6GCtAAWCt1tqHvH7SufPQkbpSSn8ZU0i0TM90TX25OY8gC+k6cIG0AbIf9vRbRB0X048JUIk/Ut4TbuRS7+mHL5WR+SUACQ0f/8NAaSZVn84aMxQ5TV56uEZFopRGVa8YpSvU02hQRbvchQ9Aro2ZbG7ucGV5+JQN4jxJFW0Wvl0ncwtvZZBDZiY89LDGN19Iyy9n0uGuYVOvkQFx8Q1UhqeSxyhFC1vTz/Fg5GG8cE1e9cL11TM1apfFNrZD3UWxsBtkCJH8RiPl/mY6uKF+TsJJdB6b2eaJUs7gW3By5sZwLC1bV4lf3QIZZiRxYL77lwe/sAxXbi1iwuU9P03El5D4uiPiMFBMeV/H89VXDpzXoP4Skp5ptP+5TMefETXU5oktat1f06PhFbhWbQ4CXYagXaLY=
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

Check zswap_shrink_ctl::stop_writeback_err for -ENOMEM and break out of
the node loop once the current walk stops.

Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
---
 mm/zswap.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/zswap.c b/mm/zswap.c
index 7306906f6eef..04386377c55a 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1430,6 +1430,9 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 		shrunk += list_lru_walk_one(&zswap_list_lru, nid, memcg,
 					    &shrink_memcg_cb, &ctl, &nr_to_walk);
 		scanned += SWAP_CLUSTER_MAX - nr_to_walk;
+
+		if (ctl.stop_writeback_err == -ENOMEM)
+			break;
 	}
 
 	swap_write_submit(&ctl.io_ctx);
-- 
2.18.0.huawei.25


