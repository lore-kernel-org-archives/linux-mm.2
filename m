Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8527E606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 07:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=V14Oi6PV
Received: by kanga.kvack.org (Postfix)
	id 6534B6B00EF; Wed, 23 Dec 2026 02:16:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 604196B05B0; Wed, 23 Dec 2026 02:16:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4F2946B05B2; Wed, 23 Dec 2026 02:16:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DDEC76B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:16:15 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id E162F1A0661
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:16:14 +0000 (UTC)
X-FDA: 85574389068.04.1E421A9
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	by imf15.hostedemail.com (Postfix) with ESMTP id D8759A0013
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:16:10 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=V14Oi6PV;
	spf=pass (imf15.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.222 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798010173;
	b=TMmCvyyb1jfSSTbLYwHAy90jbrTmId/PMoypgUF1/7tcz+z7BdRBsFTjgNR4z4/1XpphTS
	Ef+0rmZa8RPYyeDAo+vdlkkGUbuP1g2OEN0NMUk3Lqe76PG5zwDHV7CaU37s7FtT6hp5ft
	Cm12us5jzWTEJ4skOGeL+fxK8Jp9fE4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798010173;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=GIR7fJOwE/KkIfYo3eOSeBUoFfxYkUD/GrJt456O2Hk=;
	b=fNDldiXPnVbyg0iCwLSBVGtIuM0/lN3TekRdJVo3GbPqj7Yi1/O2wLvdydhzgtTDISqXnR
	5RAtZXmz+YBML/5zEZ8kZMWFFPqZ161bfx/iteZmJZB1dB9oYHs1c6htsQ2GYUwPJUmaEt
	/vJ0ALm7IEYeQl/cNM1fDKFRv3f3GU8=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=huawei.com header.s=dkim header.b=V14Oi6PV;
	spf=pass (imf15.hostedemail.com: domain of ruanjinjie@huawei.com designates 113.46.200.222 as permitted sender) smtp.mailfrom=ruanjinjie@huawei.com;
	dmarc=pass (policy=quarantine) header.from=huawei.com
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=GIR7fJOwE/KkIfYo3eOSeBUoFfxYkUD/GrJt456O2Hk=;
	b=V14Oi6PV1SKb9oxMq1m/jiaHSqwG4J/Us3p8K9nDnJndasVOqQNTYM0NYidE58ZNGMTuJkzOq
	nV1IHw3o0f/bPSAgYrXhgpPSterE5W95G4cEct83zQFKTEhd/AJR+DY0FBKO4s4C0rPOjTYwAx5
	zK2f4XwsTab4cTOg+7WB4qM=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jvNXZ26KhzLlVY;
	Wed, 23 Dec 2026 15:14:22 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 673AA40586;
	Wed, 23 Dec 2026 15:16:05 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 23 Dec
 2026 15:16:04 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <david@kernel.org>, <xu.xin@linux.dev>, <chengming.zhou@linux.dev>,
	<akpm@linux-foundation.org>, <shr@devkernel.io>, <linux-mm@kvack.org>,
	<linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH] mm/ksm: reject a zero or truncated advisor pages_to_scan bound
Date: Wed, 23 Dec 2026 15:16:23 +0800
Message-ID: <20261223071623.1954855-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D8759A0013
X-Stat-Signature: 5ybxcsnrriffwf7xhsnmatux3wakpd4u
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798010170-466886
X-HE-Meta: U2FsdGVkX1/pVBABFE6AcVm76FRU+3hfXWxns4bKa49VVJHuMMWL8XBZQli/jLJrGGmGUsJZTWG18kqJeSUy7uSZ784xvh4HZGA6GfSi2Gno6DzFHUWmMAlT9W2wSLLlvaIiodRsrhEBcfyNaj4zHfCsaWx+TSTI1AB6vMQzG7F0/kahz+WvFkKEl99+Rpi5ZaR4KJGcPNpS6quirjcxyNH7RyVQilUhPTArLsn3V3BGhS41/pTis75WJAZQm+XI2/frdZ2LVmi2K+2wwn4JnKk4c/RMIs0cr+AjeZR0VY0l+gab/6BeyJV1BD5UAAkdZrIv/lT+XPDlsHiUuR2wPd+2h9yYHrvzAKFnLSc2+5roS8eJXycgjl5msv5R0aVjhaAHsbV2KPp26zls4a1fr3LqTderjp7ZPkfl3R7++jh4tK5y457KOF0m5A6UD3ENLl+/FcALZB1nxqeIybq4G6kiWvtj6FUrHeSk4AlYba0O0cdBqK3KfgglCMCdpo/Gqs47EI25Q2mCovDxFK46BWFx/7J58gKGi7q91coPh1b0yCQ6eiYr3Cgu+yLis6ErXm3CFEVe0Iw9QgZ3ELnXRpCnnZ9Ig+JEq5s9M1XODvLWJsB5FKKFTGSnl9AelGKHsz+SfRVgN1h1+30eE2+c4zQ/0d1rEDg2Lfc+3BCcgiY9STrEH6JK5L0b6q/vv6LGnbR3xlZqJEFUFm6CtgBRn4GoaaJCLfJFZv1a+ofXDwhPARxdMfYjhSzNP4tMKFkJ/No8dioi0GJJcnTsXq/5G4+kfWL1f4Ed031MdVN87247lsCz73hxFP7HEJU4wi3XAmRrnVO2dCtRRCAFSvPgivwxYUQJfgESasggyHDOQ54NRDw23ZDqkIQaPf3Gv3LhDZzX4Sa+vdP/lpzvQPb0eepsT40QPJTwXKfZ4/9uX8m+Batp9en+EHrZMjWg6Oa1xU9twn8hI7QJGb8eRQ3
 AkJf4Y4d
 kb3eK4TRN/p6BxZcRmlq9zpP5NvA8gpQZeslaZxR2Q5jQjx8dGB0fdaWl879U5ttfkDPPsoe7Wv7EmnLgA+MxCwOZ0axcDO13oG/hzMqzcoOGvAgxlX9OghYZkAUIl5eYVuc5+8UUxwi7gv+OEodUTDayZ49qmDWepJFYr1r7cyoYH3O7ZZ8EGz7pDejL+kA/3EL22du+96inHyJ4Plnc7d/DQRORWAESKdYmlo87Tv/B80DX3NENCMyfcIZZRttOy4DdiqiLj1AhZvTHfy9ubFgNoKTElOVZYKOOKGEsNWkm+fLx9M9J4V7iAY9AWY8yZdLbCMU3qMts//PoUglKldPwz6cYZUSRAgRf6zJhQoaEpxlLMAEtnuP4zEzDX42jnIiBrjxPh5flxk82+pdyIVgDSzhoy5JRwrKORUCgvWTLU3ZPJjYGvtYb2e/mp1BODdqjdQAqOYCSoMvtJJmU0fePAZVx+XmR7UFhgZpddWiKWZMZ8qZtcAvkFkrCBskrTwlR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The scan time advisor only recalculates pages_to_scan at the end of a
full scan. Once pages_to_scan is zero, ksmd scans no page and no full
scan ends, so the advisor never runs again; with pages_to_scan_store()
rejecting writes while an advisor is enabled, only switching advisor_mode
to none recovers ksmd.

set_advisor_defaults() copies advisor_min_pages_to_scan into the unsigned
int pages_to_scan when the advisor is enabled, and scan_time_advisor()
caps the unsigned long pages by advisor_max_pages_to_scan before
assigning pages to pages_to_scan. Both stores accept zero, or a bound
that truncates to zero in that assignment. Reject them in both stores.

Fixes: 66790e9a735b ("mm/ksm: add sysfs knobs for advisor")
Cc: stable@vger.kernel.org
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 mm/ksm.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/mm/ksm.c b/mm/ksm.c
index d24b129932bf..11c274aa79e4 100644
--- a/mm/ksm.c
+++ b/mm/ksm.c
@@ -3965,6 +3965,13 @@ static ssize_t advisor_min_pages_to_scan_store(struct kobject *kobj,
 	err = kstrtoul(buf, 10, &value);
 	if (err)
 		return -EINVAL;
+	/*
+	 * set_advisor_defaults() copies this bound into the unsigned int
+	 * pages_to_scan, so a value that does not fit truncates; zero
+	 * leaves ksmd unable to finish a scan and run the advisor again.
+	 */
+	if (!value || value != (unsigned int)value)
+		return -EINVAL;
 
 	ksm_advisor_min_pages_to_scan = value;
 	return count;
@@ -3987,6 +3994,12 @@ static ssize_t advisor_max_pages_to_scan_store(struct kobject *kobj,
 	err = kstrtoul(buf, 10, &value);
 	if (err)
 		return -EINVAL;
+	/*
+	 * Zero stops ksmd at the end of the next full scan; a larger
+	 * bound than pages_to_scan can hold truncates when it caps pages.
+	 */
+	if (!value || value != (unsigned int)value)
+		return -EINVAL;
 
 	ksm_advisor_max_pages_to_scan = value;
 	return count;
-- 
2.34.1


