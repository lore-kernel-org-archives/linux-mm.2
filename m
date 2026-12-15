Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB401606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 12:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZIPa/jY7
Received: by kanga.kvack.org (Postfix)
	id E18BE6B00EF; Tue, 15 Dec 2026 07:22:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DCAE96B05B1; Tue, 15 Dec 2026 07:22:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CBEF26B05B4; Tue, 15 Dec 2026 07:22:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 656736B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:22:03 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 022191A08E0
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:22:02 +0000 (UTC)
X-FDA: 85546129326.16.AA24CDE
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	by imf28.hostedemail.com (Postfix) with ESMTP id 3AA86C0016
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:22:01 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="ZIPa/jY7";
	spf=pass (imf28.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.215.176 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797337321;
	b=QevWJI6l/Wgiu/VM+Bi2Lr/ajtqoDS8ZuluOxBpO6wWeyb8pUPFoTnaFfmr8yn05/dBqP3
	z+gqq1fwPvJ9FDK3VTfJnwp0QJ1zDvVCWNrTaWwtJYz1UNiieY0SOBnKemLJ6NRuiaWobW
	/jGgij1QuiLfWGnuUTNbfJk+Qu4wkNk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797337321;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=bWPgVkQkA8NCxP3Yg8j5Fg/K5sthcJMvGkqSTYjXaBY=;
	b=KCiufAEVJZSqpS4XzyEVCt4Gyr7yqLgzZlkjCYHYs4QLQMNbF/OOd6XV+2xBevt82By0kF
	fkswg4BDlGhZcXTuvDyp391btMvmBnlbHndjP5VJfjC0TdgS4ozK5eVyBn1PW93NcZ0oou
	mskpceG6gG5mSh77t201oN4yaxb5178=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="ZIPa/jY7";
	spf=pass (imf28.hostedemail.com: domain of xavier.qyxia@gmail.com designates 209.85.215.176 as permitted sender) smtp.mailfrom=xavier.qyxia@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso332310a12.2
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797337320; x=1797942120; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bWPgVkQkA8NCxP3Yg8j5Fg/K5sthcJMvGkqSTYjXaBY=;
        b=ZIPa/jY7x+4zJn/pI/5mi7tdbR2V1ECBK+5YoHaxSEPEWv+gZti2TTn6un/W9owV7Y
         59M75okGGEpVWKN9IWoUucXu9HwxQZvXoMy6tcwoJXtP6rVYzv9s9iQIxms1zrfnGiFK
         KtFApgGS3wrprTRU43Tyf0whiSpcLYyz75mUaRZPNb5OnXrmw4PSu8P/99yu0XaTclE+
         2tghyiP2ImNaEW64N4iHgRurdgn9HwRIncqMShEOEBPbW6iYTumDHuQnVVLCosbGli2Z
         WMK76ZjFbV2H4pXr2HiF9iuQypYAiOBi6EZewqFxo33TyIjZ9uqV8uhxG8w9nxn5llh3
         KMTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337320; x=1797942120;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bWPgVkQkA8NCxP3Yg8j5Fg/K5sthcJMvGkqSTYjXaBY=;
        b=LOqjGJ5lTSKOc7xytcsF0XsH22ByFEDwZTNWZdWWNOkLCjx1jy6HTsKGWLPvsYPosx
         AAHT5GRIGQ/a5AI9snZ+bcCvmG2NoRACM8/AoPhVa1uJODonraWc6eiiccduxzesUTsn
         NNeZ0yXZ0F9mPbylesBydHTLGIsN3NugdeKNlHhnOYDKeMevGRtAxqL6c7usWLkRvzRd
         8+HgtBnv+a5pJoxG9cgsHH5P1djr8a8E1EJwHc5rtPUyjKducxBbd50lafAZvbWSG4cD
         OunEtgxLHk9Ov2jQsS0aMP9ylC/kGcjLopdk2TGBtupIhoso3+RI8JVugIIpea1oYB+8
         7g6A==
X-Gm-Message-State: AB4q+uEsZgoHo+dfqjp8q3rovJB8NVYuks+xyzz7F6/uxvvuiOgwIlsj
	TZ/JYcccHEsHMrCdoff++2w6sRP1FRlLX++4A5+VoLpDIC38YPDGvYoH
X-Gm-Gg: AZFdTZd2B9V/uM+OgAUcDPnkAM4JvgR9LDLfXOPJVmtMEGG8nBnQlizXwN4W+m/0SVZ
	62C77jUwYMvvpcwiJ2D2ixCB894iKQ7LLwi4vcllP2L8AYA0ionrxQxyWEKl7dQcYAPIxeRFniB
	xhJNNilv3hGkB4UtR2Xi1HgL19OnFV6nQ4Giz230XjnqXTnl81kcAQWGdqE8eV1jW1I/QIzROd2
	iPqjikLAphvF4sGKefoFa7/ERR6JG6ig/e3TTIZTJ2qTiUpLyExY1Bgb2JWxikaMDss1TpoOdla
	mAIFT/4gLjG1Gz3W48dpXohreouTbAQl9YBHU26uGzZ2vZrwdpzA4cjUbcwjJnSs8rF9olxdYpN
	YDGfMbfwD8hkw/D06g/KJ+sVoX5hcsFhVcvQENvL1BE+nFHCYgf5vSma73B1jeVmpjLPjsdR+jk
	L4qBn6UIbvOi2BpX9rA7UHLby600k9f6TwyHtnVPUL1t2xq8V4jy+1prCntEXeobr52EcMEJaAm
	xoXaGlVl3aUTDnR8meo+TS+1y7lNhFZioBxgshPXXhsgW+dc+4AANh9iAZ2oYk7b9ZL01sTJVDZ
	ELerOooOZW5zYu37BhygOroHz9ImM7DkBoB+xt1c3affzPycX/OagFDbftfopVeRyk9Azmv9bSX
	FYY9XTLfpL9vX
X-Received: by 2002:a17:902:cf43:b0:2ef:e9df:2432 with SMTP id d9443c01a7336-2f5047ea60dmr20663975ad.68.1797337319803;
        Tue, 15 Dec 2026 04:21:59 -0800 (PST)
Received: from szth-acg-baixin10897724.szth.baidu.com ([120.72.52.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm17791085ad.49.2026.12.15.04.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:21:59 -0800 (PST)
From: Xavier Xia <xavier.qyxia@gmail.com>
To: vbabka@kernel.org,
	hannes@cmpxchg.org
Cc: linux-mm@kvack.org,
	surenb@google.com,
	mhocko@suse.com,
	brendan.jackman@linux.dev,
	ziy@nvidia.com,
	akpm@linux-foundation.org,
	huang.ying.caritas@gmail.com,
	xavier.qyxia@gmail.com
Subject: [PATCH] mm/page_alloc: make decay_pcp_high() always make progress
Date: Tue, 15 Dec 2026 20:19:04 +0800
Message-ID: <20261215121904.3777003-1-xavier.qyxia@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 7swq4y81f77cm856dn6eck5t3fqzesn1
X-Rspam-User:
X-Rspamd-Queue-Id: 3AA86C0016
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797337321-747485
X-HE-Meta: U2FsdGVkX1/g5RFnH/EtdF5biK8QO0oHBrXqrrooE0rH93FHus+QIqhacHO5DDInsmy3AfpWlQ5NYRaYoJoh9CQq8Bsoi9lmJQhiJlqCd9jFuGjn0ZvBh5TB+VBIZ/TnKasNSDwNK0cQZlZ1AS5B/+DDQIY7v2jSG2gAioz9tB7XPqq7ZxwQwfNPiBuYNCw6nf6Q2jnYauuFRQQ81eMrAJw+jCN8chkvTLDjRj5WlI88Jrq5CPfnBCxFTMa/D9EUTmgNSmfXod+1/Oo2CBhDMYx76INIWZCvkESQeoSZnZYvQOiYxg2RTrTs23xxjdRAbjfVQKD7tQ6Tx0DZC6VRHZD2Z1CpyxqUIfcc2IpmFBZ4urSi9HP+PH4wP2O7nYO7t68QglAi8o3pPRrGl2w/rU11aUauiUzOBbzOAMgTlsuhgWpsQ10jhpwRjS7p/Clwmj2NnZN3u6ejgXUkXtUJcLlX0G2Uhvnda/uJeltZrGYu1XIyXH6UKB7QxBrlh0fgXdUMIlvfWbxR8J1I2hIwRHGIFp8xwQMtesZhzUtq/BbHpgpByzRALbx+gkgLbEnuiqos1CyMIqAwQlcwS2+lPuvLqejkXsWRx1dkO5p9TtvT0krq+0HKH1cpiQl3eCn0GVZHYJLEy5BO9d8aid+y863iBUEYO1dF12A1nivXgtjaVIH/14DW2us+3yqzqBR5ORZ1uFaAjzLpLkr0Hko7u/CUljah6xOPkZm/C9qHjhXCCgsW1kThyLQJHkx4ws6LrO7ydbB4tS3WPyKJF9JMldtUwIDKP682Q3/yrCuI5FyvBBn3zyrAStbwgQKye74npsgYZ9Or8LQ83ya32cqBvX9r9zLyIaCLMGJYoNDwjI+gT5WEcivniVOEL6RlI51sH1gs8lc9/hErnl0ihT/nLGqbY9L6MkSThvHBq0ubaGCshpAUEfnYNeC52N8EkY576KyHOn1ruFwWIrj2m6Y
 q6dTLgs0
 TlGL0r9iuy8jy8o8p5+tELG0NTOX/J8Nnw4dg3nE79dmKl1Q8k5iC5qAPS6RXK/qcTLBEyskWILIq9iDRx28ygOOBRjde5A8Cu0lyEeIRz+yb2jUuQmZn8hXfl0mUNHix78fQQmxXsHHWypAlq60G7LM252dq8GymIG7cRNatomPcPXcQ//EXI8hclZKXj2H/db+I1zPM9gVy21H9d2AfJUC69fLE1tc4gz2A/HKc5WEpjvA7pDeEIwXR4zcjNisMm2nAzjmJiSYMVX7My0j/R3HoeezKubyTViWHvfhCga0gerJOlAT5gRGj1mKMCKofXql33W9xMgDZhz+NSep5UfcwU09zWWhfvz60GTSWok8tCVyMxNm2FborPl73QJmzvPbp8AjSt2Hfl0wH2U+2cYI1wQNcoKGe6FfoIZblx7C6UuBXTEaieIPXO+TarmBYzfYSQFNFzQfdviAdDZxlNAekRAZNC4DlRk6P8HuvraTka22dSyBn8MvV+tZbhCPkjsU8iFGxJo5zbvGRNbueD/qFFurA3UsMF7LnbCpvEFEUY4qJqxXUiEQ0s0E2Gj+VzLjtMgAfHz/1Us6fgh5y+1zialG2kO51GPfZz2b3sqLlufaNzqUIts0vn0xyQRtEUaDtcTl4kRC4XeGw4szcFQA6L4vwboqoFSj+H35MNFgR0XF6/ARwm7Utq6XpilV8gLjwszNlu61UaEtQ4kxXW3l2DMkdFe7JD6+G567Eft6ros3L2bWyuOsdM3hbdnQtxK4k
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

decay_pcp_high() lowers pcp->high towards high_min.  One of the terms
it takes the maximum of is pcp->high minus an eighth of pcp->high, and
with integer division that step is zero once pcp->high is below 8.  The
limit then stays above high_min, for example at 7 with high_min 4, and
decay_pcp_high() reports work left to do on every call.  The vmstat
worker keeps re-arming itself once per stat interval instead of
stopping while the CPU is idle.

Make the step at least one page.

This needs high_min below 7, which requires batch 1, so it is limited
to zones with less than 48 MiB of managed pages.  In a guest with a
40 MiB ZONE_NORMAL and high_min 6, pcp->high settled at 7 and the
vmstat worker kept running once a second for the rest of a 40 s idle
window on an unmodified kernel.  With this change pcp->high reaches 6
and the worker stops (6 boots each).  On a zone with batch 63 the
sequence of pcp->high values is the same with and without the change.

Fixes: 51a755c56dc0 ("mm: tune PCP high automatically")
Assisted-by: Codex:GPT-6.3 Astra
Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>

---
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 2fef4092c913..06c79da5536c 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -2596,7 +2596,7 @@ bool decay_pcp_high(struct zone *zone, struct per_cpu_pages *pcp)
 	 */
 	if (pcp->high > high_min) {
 		pcp->high = max3(pcp->count - (batch << CONFIG_PCP_BATCH_SCALE_MAX),
-				 pcp->high - (pcp->high >> 3), high_min);
+				 pcp->high - max(pcp->high >> 3, 1), high_min);
 		if (pcp->high > high_min)
 			todo = true;
 	}

