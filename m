Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 258A0606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 01:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5eR82AWX
Received: by kanga.kvack.org (Postfix)
	id 04A846B05B2; Fri, 25 Dec 2026 20:40:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F3DBC6B05B3; Fri, 25 Dec 2026 20:40:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E535D6B05B4; Fri, 25 Dec 2026 20:40:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BF65C6B05B2
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 20:40:41 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2F0DBC01F5
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 01:40:41 +0000 (UTC)
X-FDA: 85584429882.03.BB3F58E
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	by imf23.hostedemail.com (Postfix) with ESMTP id EEBB6140005
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 01:40:37 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=5eR82AWX;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf23.hostedemail.com: domain of caixinchen1@huawei.com designates 113.46.200.220 as permitted sender) smtp.mailfrom=caixinchen1@huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798249239;
	b=AcLGdE+wMzjoFADuGFYdtjTeRRSblPMj5QNoalBDJs7NGF5Lf4RO7q0Eevr7PwOS3TO3Ps
	J+3eiPIhgrg138BF+yhJJJkA6f9hgWde/PCZbg/+a/jemnPPARRr8rKyqSGXU6GM54IixA
	Um1BlfercS2uq7T2AatmCKauUu1uegY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798249239;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=amFOxpRt4//RgkCNbBEtSuo4FNPhDp84OXKnGu6j6t8=;
	b=TZa0tzBa8zljMrQy1y0cndlxU8747hqnuHZWgq0chtVAWa6NoknD6jL0LJjsxrEZ5BYYJr
	We19cdtWggiYEr8AR89CrJp0hbGqKD+1OI84Dk1UMz/Lhl8XBS2Zofj/hv6LdbwGaaHmkR
	Tag2zVrrajk4rOWbSkIh9JgBx5TqSdQ=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=5eR82AWX;
	dmarc=pass (policy=quarantine) header.from=huawei.com;
	spf=pass (imf23.hostedemail.com: domain of caixinchen1@huawei.com designates 113.46.200.220 as permitted sender) smtp.mailfrom=caixinchen1@huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=amFOxpRt4//RgkCNbBEtSuo4FNPhDp84OXKnGu6j6t8=;
	b=5eR82AWXflN+bvnljQwIX2H9XTq6muEI29T9tWthPO1LveTgR0yWZffBknJ3u2Ud7lYyKNiVY
	Bv5MwOb08qQ8y4c6ZG9wNhzsPb8mK4uau6gwhNEuQg+ZaRAO9CkqysR89hZkJVSxI43QZujdm++
	BdQeNBQ5KV/OjrIxup4tYts=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jx4yF0vZVz12Ldx;
	Sat, 26 Dec 2026 09:39:01 +0800 (CST)
Received: from whupemk100010.china.huawei.com (unknown [7.152.184.41])
	by mail.maildlp.com (Postfix) with ESMTPS id 0C4974058C;
	Sat, 26 Dec 2026 09:40:33 +0800 (CST)
Received: from octopus.huawei.com (10.67.174.191) by
 whupemk100010.china.huawei.com (7.152.184.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 26 Dec 2026 09:40:32 +0800
From: Cai Xinchen <caixinchen1@huawei.com>
To: <hannes@cmpxchg.org>, <yosry@kernel.org>, <nphamcs@gmail.com>,
	<akpm@linux-foundation.org>
CC: <linux-mm@kvack.org>, <lujialin4@huawei.com>
Subject: [PATCH v1 -next] mm: zswap: stop shrinking other nodes on LRU_STOP
Date: Sat, 26 Dec 2026 10:10:01 +0800
Message-ID: <20261226021001.3034727-1-caixinchen1@huawei.com>
X-Mailer: git-send-email 2.18.0.huawei.25
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemk100010.china.huawei.com (7.152.184.41)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 1oej1m3iyt75bpc87szpkscaam6wiwor
X-Rspamd-Queue-Id: EEBB6140005
X-HE-Tag: 1798249237-64388
X-HE-Meta: U2FsdGVkX19ySXGeFHFuVRr11JT3rWLETPC/xlEiVRw5npYAhuwj1gorx7Adk/jRIruAGLcTKJ7GzZjZReQmZYSBzfv5/hABsz1jebtp9JN6av5OiZeWk/M7ORcNlQ58llSSZlyZljtFB99KX5bRmcsucfcVatxw3WH7y8etir7s0HF9pcXJiYlmW/2ueR+bwTnQu0owQLBFUkjzdNm+LNH5V+hJfTtKBBNIlHXz0STjWGt3FNrauU0XRD63jIRvMND1rbnrulU1uMFRgHJWLJNQZrNvLWeSZect3TVB0QRD0xnK0o/KrmB/ycYJKoO21cm+BAcCvICLkWxv2rVqO52gGdetZ5Jg06kIHHb4Pkg7trllrS7T457P7zjhs/dvQYDcn/pXNb6o1u3jsC0Xdew/7RKyhzSP6VPp4lLGDoRJfRNIB8gyLMr9NkDh4xAOIFq3ySxeDvIu5WPcRHaU1Ki0ukMurT4+dHR6qMTTmC1gPqIlB1b7t3r9HNrpOzTZZT5cBZ9AWjuF0luRd3SQXqEexi3ymSgx6thLKVlX85YmiuNn5A34Vjjh7chGn/S6FzlWvVVWWvAxZYXgcR27tNnbSmEvNyc06sRUffH7T05dz59FblBtolY4A2EPtPuamnCnithO4mgox/Syc4G8rnQsqNzx/FKjDCpFtbBf6b6Jf/mSBF13Eq0Xvizk43pJR018VvGdwYTCTXhuS6H6dFU5ddWtp26TkfgM35m2cHZF/ZoWdNjauTM4PANe2S3OUwm9aO79ynfpmXt6i6c+YBQe0WP6SzjOi5UmGit4NrHmCbbWvOoIx3RoJbzWvZfBRyJGnqbVwv0kt2LOFaHfOZsmgAU4rSTsXaqOB0P12yn9a6ePeUHbs0I4p6RHojZDYbx1On4cJNrYclFxvXEZGfkbJhn7rNtLSjz1XHZYCdSn0ITmm0Vq8yWt+tsGyiLKCVeXzXJ44hlpmLXxR5z
 PE5ccGwZ
 o6FnTi1iXOPvgquCOJl3T7Wdpq74x/HOkGO8yPHDknsfqlx05uIhKc+MDtiefq0HBZk82ieqaF2MidzkJVid6d1U4KbrDQwX9VM3d5jt/DNVpn5AdGX4CP/8IA5X7fltg2V3TR121+Btn7pA68tvaCwpaPLZg+Ie/aK9151lnHd58xMs/bLkOs2KMFkORp8EwfsLmxikp6Zcqn1K4HjfuNsUVxQOGogEnuW/rFF/dZFXXqn0xka141otyuNpiHGqYEP5f4/HrKB8awDaphOB4pi3qiACA4xOggJw7y2gbzXSyEbCFETsLwOSVDNDMmO8YQRaqgRNKLfyqkf5c+jEjPlJqgJqHiXsVin0xDnR0j4Ofu8FFfNT05bSg1XINgNgC+0rEi0WxHD3nKldEBokjmKjKFPhdq4iDL2+zS1d+4Hg7foIwHMD0xgTOSARdQrkjUUgBTi7BGefUGTbwrRkqnPSuJkK9WixO2su1EeBw/fjAdC4=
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

Record the stop in zswap_shrink_ctl and break out of the node loop once
the current walk stops.

Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
---
 mm/zswap.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/mm/zswap.c b/mm/zswap.c
index cbaf928f869a..76476601a3d6 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1057,6 +1057,11 @@ struct zswap_shrink_ctl {
 	 * the swap cache, and set it to true.
 	 */
 	bool *encountered_page_in_swapcache;
+	/*
+	 * Set when shrink_memcg_cb() returns LRU_STOP due to -ENOMEM so
+	 * callers walking multiple nodes can stop as well.
+	 */
+	bool stopped;
 };
 
 /*
@@ -1274,6 +1279,7 @@ static enum lru_status shrink_memcg_cb(struct list_head *item, struct list_lru_o
 			*ctl->encountered_page_in_swapcache = true;
 		} else if (writeback_result == -ENOMEM) {
 			ret = LRU_STOP;
+			ctl->stopped = true;
 		}
 	} else {
 		zswap_written_back_pages++;
@@ -1430,6 +1436,8 @@ static int shrink_memcg(struct mem_cgroup *memcg)
 		shrunk += list_lru_walk_one(&zswap_list_lru, nid, memcg,
 					    &shrink_memcg_cb, &ctl, &nr_to_walk);
 		scanned += SWAP_CLUSTER_MAX - nr_to_walk;
+		if (ctl.stopped)
+			break;
 	}
 
 	swap_write_submit(&ctl.io_ctx);
-- 
2.18.0.huawei.25


