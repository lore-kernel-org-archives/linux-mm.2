Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF128606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=elHEtRLU
Received: by kanga.kvack.org (Postfix)
	id 0A6746B05BB; Wed,  9 Dec 2026 04:16:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 056F86B05BC; Wed,  9 Dec 2026 04:16:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ED6986B05BD; Wed,  9 Dec 2026 04:16:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D19366B05BB
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:16:04 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 593CAA7D34
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:16:03 +0000 (UTC)
X-FDA: 85523887806.28.4D089C1
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	by imf15.hostedemail.com (Postfix) with ESMTP id 70F93A001D
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:15:58 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=elHEtRLU;
	spf=pass (imf15.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796807761;
	b=y5IQtRxqO176x4St5dOEoc8gfy7iyj4Z1ede723e/xKj+rvwUT3E4lndoVnvbixe3ZlREU
	09DEiqnrxwXTkaNr4du7pRPazMTayZDAvYGto/1AL35EmgxnrHOSJQ3nNzH1g9Qgx573RS
	WB2qgMBS8pLNG644C5Hl1BuPObWr1YY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796807761;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=t+nw3fb73idSBY8z/+hMMdwcj/CWj6Rg5IwwMqkLWGs=;
	b=bJsGihp0I2Uth0XdJFDDFcOjU10dG8Wbwe3U8v6lTFsaAEPzoiJi6expzwpykOLgpUUmK3
	1B9/QAKlQQyeRWQh8BZEbwVewM9kfsUPwuzMPJHAzoBqNYsuapiSJtOKkcUprgRdb5pvit
	wPp4Zum5Flsy2k/gA/x9M/avVc1SSHI=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=elHEtRLU;
	spf=pass (imf15.hostedemail.com: domain of liujinlong176@163.com designates 117.135.210.5 as permitted sender) smtp.mailfrom=liujinlong176@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=t+
	nw3fb73idSBY8z/+hMMdwcj/CWj6Rg5IwwMqkLWGs=; b=elHEtRLUGvDPYgQX9E
	YKyfIzeDDCOanWEa2veYYzwipzGJy+dU7UjEmQiXZZeLrEQdh700/ORGjooTxAQx
	efAMf/MzekYBCkP7KSr1f1jZ69ESHVnFCio0ZgOYvqFbauvOlRYkfeCil4PiWJvb
	ZlSyhmLOCsMh0mtmbB1TBl+Zo=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3P5s_HBlrM3BTKw--.989S2;
	Wed, 09 Dec 2026 17:15:44 +0800 (CST)
From: liujinlong176@163.com
To: sj@kernel.org
Cc: akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	liujinlong <liujinlong@kylinos.cn>
Subject: [PATCH] damon/lru_sort: fix div-by-zero from invalid active_mem_bp
Date: Wed,  9 Dec 2026 17:15:43 +0800
Message-Id: <20261209091543.846766-1-liujinlong176@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgD3P5s_HBlrM3BTKw--.989S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruF1rtFW8Xw4kJw4rCr1kGrg_yoWDJFX_Ka
	yvqFyUZr98XF90gF1qqryfZrWvv3WDury5WFW5tw18J3sayr4aqrn7Grn3XF47trWjyFW7
	Z3W7ur1kuwnYkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8Ha0PUUUUU==
X-CM-SenderInfo: xolxyxxqor0wqrxwqiywtou0bp/xtbC6AA4S2sZHEB2OAAA37
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 70F93A001D
X-Stat-Signature: tug9b4uwtk59rqd49miiduwh5wpxzzwk
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796807758-924949
X-HE-Meta: U2FsdGVkX18rQcL5E36p7AD4C0z8itoiGqENCMvMhTWQLBFjm4RG7qZdYFE0IehMESF/rx7/5D9QinhJwziTNtFeHwUQaoRYox02FynTFJz+LUH8e+h632aSzb+hzXy3zdz3m9onDHBWECSi9y5ezAIVuXgeWOUhKn846i/8qfVGQUUMBgtcYcRcpowf8gSEgE6g05j2odgsSB3GrdQ/syUA1PJoO6+HzH1hADXEX0e6XOiHGLh/p1ipdVed2qhQ6xGeINZyBTua8ZxeMIjxZAJ+yFRSRH4xg1GXq4LMQx7+zHd3ZDjObYausfXc1IpmQLya2yf8sbh6zVnV+f5EzXugkjojdlYDOm7sAzTrzGSHS0LMrhe+jMCvE6rkMZ5FzH3Wm5PpjGy25rAgm3brX/UQbf+M4Yy9q5Xuy+JXoXXyDWeEQBq8WJhrx8tOe7jfYUoMAsVTKXfnZ00UrlOIFGdcgWj14y/Hqc4toZjFwVZOGz3XUmYoKw++AMfwN78IsloMMKvvEKwWFa2CS7nl9bW9HCtnYSEPxDQuXrvUumDYpAzl5rGHd9Tgk9lCR7kW0DOOIDK8RjUPEITqgRr5Rak8NYMpECDQuUeIo/apzqAO6OLR/nje0PFZl3YTQ565y0+f4xMGypXoduTlkAo96PYmthhoZ4T3i/ByH13YRsr2fqz/lJZi5awgdqovb/yfUiVEFK+e8FJ6mZP1JxCfptu2AMX7GNvkLKsC0aU3EWhpWfJtjdMblBMGPbTgYVjdZNRJm77rj2Zevu7Rcsf16IgOG4oKkqp92K9ALxWYehP7ovTI5bZ6+5+oDiyGf3eMCsi2oYAQE+jT8h1aU2dZBm8ZJSv1+cQrqKXNikSSzo5+yfLbnCvfkd+RaPHO8TzHcYe4yZYJ8MyEHwhfe4VKAsRVEMToQ0lmxn0cBsAb8nmfZG7nnvyFvhGb+8Dbm9MSR1lwfKFgGtWhyEUW9Mk
 VGyIVryM
 toU3jgNXeDfuxeNQ1+0jNmZkHGcSovVYnavFO4tZvcS8BUkOdajV7Ulwqbyr6xmsr+MteibSuB9Of2xSMIbBdeyVurjKsUq/O7B6g6dx3/ADEsfG/RPsYsEMcz5N18ooPXsM3ZAik7ZUbE6nBWO8cslNzvmpCoerR90t8fHKRpONE0e5vv690GSf09MORQ4bSdDsUqU1nh0juOk8rjZAWG2E7TsZhYbh+O68clPQHc43FU7xWqOa9m9e3JJ8RYZ7inoAUajKK5AP9ns1Nz6IlWEHEjNHgSf9lWI02XC7MuhcwCvH5Z/2Y5V7TWWqN2M/MTMtmpZ/dhiHsJt0yx2tUVmTKR7JCt3b7vMhyQ1ka0PkzubHGWS7Z5SCyW7FsNM2OADMxDwmTa08I9nQe+NQycN+CnR+knLz/FVxiXCiEKYfDsBwyshgKogBEhBdFHKw7yILY9MjVxX79fr4AJ0J+OHu132OMGXVGgbsz0ftWtmZ/8qBqkrzf4gNqBrL1RabKubt6
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: liujinlong <liujinlong@kylinos.cn>

active_mem_bp is a permyriad (1/10000) ratio but the module
parameter has no upper bound check.  Values above 10000 cause
unsigned underflow in 10000 - active_mem_bp + 2, producing
invalid target_value for quota goals.  When the wrapped value
is zero, damos_quota_score() divides by it via mult_frac(),
causing a kernel panic.

Reject values above 10000.

Signed-off-by: liujinlong <liujinlong@kylinos.cn>
---
 mm/damon/lru_sort.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/damon/lru_sort.c b/mm/damon/lru_sort.c
index 64e086985eb5..044c304422c7 100644
--- a/mm/damon/lru_sort.c
+++ b/mm/damon/lru_sort.c
@@ -233,6 +233,8 @@ static int damon_lru_sort_add_quota_goals(struct damos *hot_scheme,
 
 	if (!active_mem_bp)
 		return 0;
+	if (active_mem_bp > 10000)
+		return -EINVAL;
 	goal = damos_new_quota_goal(DAMOS_QUOTA_ACTIVE_MEM_BP, false,
 			active_mem_bp);
 	if (!goal)
-- 
2.25.1


