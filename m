Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C92C606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZDHSk++
Received: by kanga.kvack.org (Postfix)
	id 304BD6B05B4; Sun, 13 Dec 2026 21:13:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B4736B05B5; Sun, 13 Dec 2026 21:13:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A4DE6B05B6; Sun, 13 Dec 2026 21:13:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EAF496B05B4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:13:50 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 7306D1C283B
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:13:50 +0000 (UTC)
X-FDA: 85540967820.23.6CC5E5D
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	by imf08.hostedemail.com (Postfix) with ESMTP id BEF51160009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:13:48 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bZDHSk++;
	spf=pass (imf08.hostedemail.com: domain of adrianhuang0701@gmail.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=adrianhuang0701@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797214428;
	b=yow5hLcqW3+AQg+e/GM9TyDPK+Oiw9dNJceu/N5a52Ev+6ZQtRmnyoQ53grHxLyav3t0bK
	fensq2geAPPMRmivrgjC1Lo48ZZH/KsZbMQpB0H9Ei8wz12Kb3s+ONzLFdeywfKqeBOcdw
	gfA8y3FxxjrL0eV7yIxgCECB57iylMA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797214428;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=NSVqUzDrbdvRJ+YgEoPO0xKXvJvTJR0mwrs7hiwUj4Y=;
	b=4YjQJ9nS+1N9166M0VK2u8/oiQmLKWarUlXNfgT6mnO56bfeCsbbrUBtFN/Y9wXcTTNHMA
	131tovUSFU7JTk+hOnn+kEBA0nzeKarNXXYRxbO2OwyilUxwgoZzRi+uxE7GUdiVxC7Kwt
	I5MPUSkT3aCqgS+tXmHR1KYEeXh7MKE=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=bZDHSk++;
	spf=pass (imf08.hostedemail.com: domain of adrianhuang0701@gmail.com designates 209.85.216.52 as permitted sender) smtp.mailfrom=adrianhuang0701@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so1942550a91.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214427; x=1797819227; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NSVqUzDrbdvRJ+YgEoPO0xKXvJvTJR0mwrs7hiwUj4Y=;
        b=bZDHSk++vXH3vDf4YdcI5Y7VcyCKoPCpMTcgdGZoM796ORScPOeiJ9eCc34MRjiDRi
         10KOB24vRXWjPVa2WD0tOg5P3pdOQLdQYAaJ84XJdCncYMCzp7H5t0Rv2erquBuV7iQs
         kb7BCzSzYHolh8LoBPORHlAv/gj5atPqiYg/OWszAvUe9CBdMwg1G/vQgi5PE/Uy1DMl
         I7+FkC+5NcSk53YWM8YZR0aLnUZOlUaR4bCBflyZc83tbny5uPSw7UPacOR0HUN3JRgl
         tJvIyy6BM+SSI6sXftfy0VXkUXv1PrRDQxcanyIqx7IUtbwHUmMqgJYNLpk54XCGoPtH
         7Khg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214427; x=1797819227;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NSVqUzDrbdvRJ+YgEoPO0xKXvJvTJR0mwrs7hiwUj4Y=;
        b=pAJUnC+E4IimdoICz+t2bjGn78+g0i7tP+cloNl52SHeUtImWnzHUMtB+OyiR3DyDh
         8D3wqlZWAhyV1kZuKzvKhxiq4sdKfoJt3h5D0uhkjkZ2An5V7VlMk1Tgdjk8igxCgVRE
         EX9ucs1CFRg3yOLQzAO39fflwWytfn9OvG/gPVArOCtQ1YEqpkJKh8UwydC1/EuhWUI0
         kCJsasiqbS+W3BPdT93FjDaTV+baz0lKEXOT8Yf9yMPuYlIqXLMu0hNja2lYyF1ZaH8E
         bPFnPAxqxd8NkSaUqO8BYCCrdsK2abv/uDVLhCoCriKb6Z3uqRxJjew7X/Vj0DdicXwR
         yeQA==
X-Forwarded-Encrypted: i=1; AL+hErHHk4yJp17TOMivELCBSrzfxm3HjiDa1Dm1VFh6ZE8X9dQxBrVvv5HaEF7LKhJVYdFIVLfwcz5bwA==@kvack.org
X-Gm-Message-State: AB4q+uHYNpPvlC16/MIiYEkFcQPTPdoaWPydCT6sXTpMzp0/v7zgMThy
	IGDLJol5oT5lEQYaUnBqvmSD7YL/EbMBTJdgkcJX/5xifPiO27uJ4AhE
X-Gm-Gg: AZFdTZcB7v7WmovtT7nxWgqdmMCWAOpTWFVJACafMuAC6DBRfLOCz9zc/kEWgUF9Txr
	kUKSrVRez7TuMH+i2vfQVC8/nVczE8dyVnzWDNdM9ZT89b0wLyjZIpOjnVBFA2hxsna0W4MxC3L
	8GtPDpwWShBqz2ssESVE208e+eP8x351qgavR4cO5cScaMzSgDP4W9RJSo9pWbWA3rPQGg69Ak1
	lwItR6JVospBK63EcoOEchUhnSNsn9hQ2UDpoEUFEn7ttDtz1AetuNc4o7E9XL5OGat+DXIunLT
	TIwp7CD+Zku6YCuoTXYqZH1P7kiYpedDSfwTLiGo/UR6xr9Z2t0F+tikzwvuOSgrZAXuvHALRUu
	UwoKtrHgsR6OL8PGd9YOHKvTtd82Gd/8DQB4ahk2fvI+Ea0wzqGGNlvj4vsf07ucRHfFMSsdkLp
	sAq2k2Vvz0ALJMHy+WeDhcyMdjpLxumXPqap8jDEF7RTSNLpWLnJeyQmPzyM7hHmwNW6HIXRDb+
	Vvrr+jyCYhgp1DIuUPGRwohNmhU6qwIZh+iSa2lkqIBmVnCuYXm51Tx4TtgpwF5whohYubyX7ik
	JLRiJx5gN7c+J4s3V1vSsbvHxDF0XX8dTeJKkQrA7ol3B1bsoH0OgW6C5LnDGw4oXYHhpK14fKB
	e+/IUGXzmW/Uo/DOkC0yHouEKTYAol6bTPGsNkRCh6DVg+w==
X-Received: by 2002:a17:90b:3f43:b0:3b1:96fe:f5d2 with SMTP id 98e67ed59e1d1-3b8ea0301a5mr3762323a91.65.1797214427554;
        Sun, 13 Dec 2026 18:13:47 -0800 (PST)
Received: from AHUANG12-3ZHH9X.lenovo.com (static-ip-4-78-56-61.rev.dyxnet.com. [61.56.78.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f04asm13915090a91.12.2026.12.13.18.13.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:13:47 -0800 (PST)
From: "Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	ahuang12@lenovo.com,
	"Adrian Huang (Lenovo)" <adrianhuang0701@gmail.com>
Subject: [PATCH 1/1] mm/early_ioremap: remove unnecessary KERN_WARNING
Date: Mon, 14 Dec 2026 10:13:20 +0800
Message-Id: <20261214021320.315-1-adrianhuang0701@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BEF51160009
X-Rspam-User:
X-Stat-Signature: 6wj98cora7t3oxihqiamisa86iqniykc
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797214428-380485
X-HE-Meta: U2FsdGVkX1+kRsCsU6nAz5uhejGM3YBvD44QVZjkFD9lkF/22kaQxKZTfdkxiwOmvCTz4xdHrAcfeEWvUvv9HHXGZHh+eKYgRfIPOS27bOh9apna950NyaY8pZkz5kQ4nSvHgPTwHEHQSFvJc7Ylp/4kXf1hdMDbf+bi7o72k5YoYzD8h9m2QKqntVwPhBS1NOZUzclEVbzVTu9UQDnsZEbJY/q6Zwc3b7uqnftldP7phenXqsvVvPfIzFCrzOYdMTfx+uW0okUb8VCQQvp7sIY4yqF2QFuxQ7V7H842klRPqbPHizI5ctVG9ovah4IDd9Sbn+0U+gFThAUbShMOBLvNDiHueU+thcqpjg0owT61WJUtnW+Rgc7+vPvImyHIbbk24RR10PPycVJVStUAB6t7RoJ+udVmHS4VMlYdUSLWE3HjAw9Keke6+KfKyi5x2uzwsHXV2JcaUSamPCZBwiwPjgzHQ+dQtaKNe3b/ZlNE+087ic4l4/KSD4BFRD2L/6iGVVwbZ67ipytJBkURkTyS+TSE1LXF2002Hq1E2JCcH9foCyj4fdT/f71HyWF0icI/7TdSJY27pzIHyDxCVmnQWJMddzc48uIDFa90hTrwOeeleYJcb8EsjXOfoH5fSRHuF2InYPNecgmGi1y0rfsl8rjPzKSnvpAHmPIqfSmO8WD97FG8FkHzgGQ6JImfeZ7J1bDmz0pzgGhf8iyWo2BWATPplGoA/DHbDwtnnjTszd532s7fB+/Vj/3jJMuw7oEGZZB5wuR7AZMWyrOXRi6nnudCWmk2UYEeGhLx5u3NYtcSQqU2/gIKGnIcymrfonlriwaITM5yWLsLOehRcaeGlW3HgKwi1zKGSYr239Qb1DwsGscOPYUR0/8qq8+r6ESXBKa/cqMmayWf5c9P6CvOGqDlDL6ZRaWTvAIF8w57III9ZOX+8b4WrJvtozVcXDnDellBfebjXmP73AT
 ylutO+JE
 VOaR1VWKnCYNZoO2JkLMiSfybpEU3EWCafoU7r9w8QWuT6KcBz8y3frw7iI6JaI18xYwoZso8XqeN3+DKBlNO3KRqZJ0d2VuNgIo1ghi9V/u5Rqodxc6zMFw+FmLD3WqUZH1IrZdf7y8zHNa7nymAi8Svq4StV/G/l8G/NmDSV8x6jbrl/fPUmSj0QCQgRAGxSe5hEVWowknT1kqSjmtdASUjw8eex14K8fz44nq9TAzGjAmngINlpXvL552phnb1sPwxdgdYDjFOIhyyiSrAUOIbZinlQH8ZsQf6Vuo8uxr3hjMplOWolrj7nsmhbCIbKRaH+1EYk9PLTlWt4b5KZ8hszCbyYLd0p9DPxCRs2A/ZJ5rKwYWzV67BjHqtutaH+G4oOEDXoF4BKZVB4U1W9CpPLWPpL8opqAertWxp1SQpQrSFicWcJluc/NRuuqq1vSywbQZXxyED+Wd71phRD0NNlLuE9t7tjR7OFeHjfKumU2WbuUMPNZa0xhEiVARO2HbloTRMXfVfzjql8Ld6gn6fsC4Fo5otVjDNQ9KRlkXV5ggQZ6QdfjEabaA0BY4DlY7IQHMWSm50PDMY5hfRRpKi50SHt90TkcyM8PitkrN0GCgcp4T7hrrjGebSCRcvgRKk5XKuRWxrJ1tpyNoPADiThaQc6zETL/cBL2gX3osIduo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WARN() already handles the warning log level, so explicitly
specifying KERN_WARNING is unnecessary.

Remove the redundant KERN_WARNING argument.

Signed-off-by: Adrian Huang (Lenovo) <adrianhuang0701@gmail.com>
---
 mm/early_ioremap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/early_ioremap.c b/mm/early_ioremap.c
index 6215b90dfef3..70d63b7a0c18 100644
--- a/mm/early_ioremap.c
+++ b/mm/early_ioremap.c
@@ -99,7 +99,7 @@ static int __init check_early_ioremap_leak(void)
 		if (prev_map[i])
 			count++;
 
-	if (WARN(count, KERN_WARNING
+	if (WARN(count,
 		 "Debug warning: early ioremap leak of %d areas detected.\n"
 		 "please boot with early_ioremap_debug and report the dmesg.\n",
 		 count))
-- 
2.43.0


