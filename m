Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AFB4606A32C
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:07:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=oWZzBkKf
Received: by kanga.kvack.org (Postfix)
	id 166D26B05C0; Tue,  1 Dec 2026 04:07:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1186C6B05C1; Tue,  1 Dec 2026 04:07:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 02DDF6B05C2; Tue,  1 Dec 2026 04:07:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 82E5C6B05C0
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:07:29 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D6AB01C450A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:28 +0000 (UTC)
X-FDA: 85494835776.23.F2920DE
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	by imf10.hostedemail.com (Postfix) with ESMTP id 03CCCC000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:07:26 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=oWZzBkKf;
	spf=pass (imf10.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.169 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796116047;
	b=w66lIVhsNS89dZXHUQtUbstDpjdXedbSx22fo9CFzVpn2SJtQPvejjZEX3hWqJ/K8/cmUm
	Fk8JpphU2srYIKPIvkByklk9P130bQzfsTYwaDkk2KCJyFGg6UqLBLJ7IiIhQtOJAIcu4M
	TXtI30xhBhYkhM0NTOwBaRG6T7yyfKM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796116047;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hic+gsOuXxQ8YlJa17q03wMHmem1bmvye0Gr3mQX/mU=;
	b=yfvSYyBH9316cw3y04Vp6Jr3dBYjv1VmfN4u06Qf6/ZvdAsmB2chon3Y9xMrr8v0UxYF/C
	33VYy3HewUY7f872DyX9jesmHiD6pp+KvPD3BLKsBIGzzSy7lzBZUmnR3eo5EzI9m9XMcr
	IgW/XTddvOfgr/D6Uz/6B5QkQrNyetQ=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=oWZzBkKf;
	spf=pass (imf10.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.169 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cde827b7b95so4064060a12.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116046; x=1796720846; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hic+gsOuXxQ8YlJa17q03wMHmem1bmvye0Gr3mQX/mU=;
        b=oWZzBkKf6oTOfleTmfKfszw7Gh6OEHuZ9ENoRux9rngHdEPS/zis0o0P18AuhNVmLJ
         nxW5qB9hNnbfaaQF9ue2csdQuxbB4xNDdd9Nv+sbjw+ONRV6EiLoqkUoyObPr6avDH63
         Xv3+6EgSf/zzEth2RnoUfXZOdqzgkoM6YU6yk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116046; x=1796720846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hic+gsOuXxQ8YlJa17q03wMHmem1bmvye0Gr3mQX/mU=;
        b=Mlt482z0LYgKHeTy99cfeteFp52LpoPavoOb6DLqFsTS3IaRwdnUtBtqBDQ2qPb5S3
         rdTWd9PChuRr9y4ieLYzk8KwFo9jc9GOl2EN2346dinu8mc5MKs0tnNXxnw7HzokaABD
         eHyFr1rMcsGzooW9DkkPneYsS5qhlqefVgchp8/W+uawqwGwro3E1TEEAtLTxa4hDN6i
         RJoJouOcuUVk3C6D5O+hadd8t3pJ88L9R0hWIeLVlA4hpLagEeD+2LiUAcETy39vIZjm
         BeLkzl0NQ0ruWmV5+oMVU6W4Zslfp7V8S7L0OMi+vEjR/CxpWqS5zUABbMD6wsbErV+I
         XAMw==
X-Forwarded-Encrypted: i=1; AL+hErFdHySbhMs57x3OypagF9G3ZHD28K0GdwT6Gs5OLRAGgU1603D2t9VasxZhZF0qs+PieNvix9cx1A==@kvack.org
X-Gm-Message-State: APuU4Z/7F1HHE3uFiRkhiNi2ecRIFX9rcWKS/10Are9C8gbwMaGCowbs
	DOkVnKEq1dFDKE1udZP4I8zPg/4r1HK6X/ZZc9+c6TDTlkpGONXJyRalbGgVpgLu9g==
X-Gm-Gg: AZFdTZdzcxvIDR69xQBvbv6/dkQ3psNHY17pOHf5K4b3PjzdNZQeJZGtFnDUDaBwiIf
	zRmAq+MMHVHMOybRPbFDRvfhFikPI77UCtgH9os9lITxK2KY3XpD7JnEpjEy51vHDll+8xJP9qT
	8gaNUN8jWdkHn3GeBMVvVs9x66tLhZmbfGJKNWZ3mqAJ59OQIQhiQeYY7sJnmYretGrvWxNR68G
	u536SabLME8LczfZDNU65Jse27bEY9bI45OLjrui/unBO72JZ2cEFGG19POAUju6IGVT0IiB1KX
	ND6xPJpeZM5fLvDCBNasPqsiOBfC2rygKVSV+ckvew5qZjY4hWII/ze+8UgXOVnG0T2JZxOvSWm
	BCRoWyg89kdPvmW4qS4zOohB6TxYIOxh6VkgDQ1HuoDIIW69pWdFyhrWm+NwCwUaO7KLkfIPpCb
	UWV04EYa7LKFnyK6O2U12edeXO3rcrbdcsTgh95wI4liqNm3NZ4hdfu0Cz85uJaYRrVwaxywj2/
	0sjgCjGZq8GFGsHj3HfRwzNDkGP6pPGuOt8yD4eMh8I8IVP5GGpmEpU7YnoMOUEbm94/3hg1Jrg
	WtKeS79UrFlDX8mbjlf4W1Lxy7M5Z/K2H+cA0OdgyrAiCzQurI/vAHHlNQE/2kedMVguIg8j5Xn
	aXRXiBSxj9ZgBuTaoKDSTDHY/JBCSPj+FxNW4UkM=
X-Received: by 2002:a17:90b:534b:b0:3b5:32db:12b with SMTP id 98e67ed59e1d1-3b532db04c4mr15214870a91.22.1796116045483;
        Tue, 01 Dec 2026 01:07:25 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:25 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 6/7] zram: respect 80-cols limit in zram_meta_alloc()
Date: Tue,  1 Dec 2026 18:06:39 +0900
Message-ID: <20261201090703.1040645-7-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201090703.1040645-1-senozhatsky@chromium.org>
References: <20261201090703.1040645-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 03CCCC000E
X-Stat-Signature: rey54rqarm5cg844yseez4e8gtrywkxh
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796116046-625128
X-HE-Meta: U2FsdGVkX1/6Mj6r/FTDS6vCihy09fxFV9ETgxQc3hWRCDdwNAjnT4KUS2NU9sh5wU/dERpgQWmkdCwAbrfyNH+7ZdS/9gptp3amwT0p3ETrbyiXvNPnhFpHPtWXbe43Fvyke4Mz7jYxkvzQRFN5/7T7oqG62fMEbzhyynsgdcnH3QfxfWqf7UY9Q5rccxISgtwFqZ9lh0fu+ynAimb2NIKFZha+VgjurWCnE/3cceK/81gPFNEblxtVaXRtTZ1QaZPHpjx9YynvIB0gd4pZLykmkKgb2ykuNxbslkhpXkH7QwfXAMYvlvT7L9w7eBGt8mbsUZkqYav6JbWrJ9J0L15jhyFE11TT79+ctDoLqL4l1gikGCTILPxkwutjpUjzP+HRS8syk2MziYPgUSZLK1WiOlwpUBff7STrJIZsLwYZ2cQR9y+dIrV8KurvlF70Dr4ixZVjRTcZu+lbVIlTaLz8lWkJJJ89E9oPNK2wIq7s1K8g2hsA6VKw+7RHMSZXMsFZ7oJOQMHVUZzQKNY8vSz7JpcevSgn9NHx4NGZJbrGZbt6uGPdzV9xA0ngXuib9Xkq1NjXZTVmr/Gukd8G6jZOyizOfCb93CBeE4BnCueMvPNEl+lO3EjN1q84ccCWGuZ3XCmr9n74bgfOKTTsIrQqI1DAMrer2Ryr2g440P0neXRRGr8x48gwA/ZpPyjLUiSKpOoOK4QKFmAMuCUzRJgerfz4yDjeNUBnnUxgKbRWU2hHI5lXYW/2F1rVQWJuJ8MEJ+itSqWoT0X/teluVqYnGaPDks3bvhyXM4lk2TiOCsN7D2DCYWju6JOXMEDH+PoNrmz+3MyZP73vN+UWnb5030Wnv9w7nLjL2X5PebmMOct98hoIVJjaU6DUmJFPBMS0u4xH4jkFAWAZYFNTtPl6cWxUkYyNH2jFySYjsTwYQiXHk4J37Idbqdc6kLf7ibzu95dtSn1rMqX3XGe
 gRrKMDqG
 A+fT+xLfMAkjsTmuUY5N6Zm8urO0nD5oW3KXEhW82tndC9gyD+CSsQdBWCMiUzomm8givgxfWr/XBKrxY+g2jaKlEve7WR7JAhAGIpybDVJ7Zg3RMu8wqc/7KTdyuOUuly9DYZMe+fLVl3rNLrfRolbGf4MTL9XRYxF25amjpdnfwR6eHy08ETCHlY1CIFBZdLEnQOZVjZ1lrYpSzMyZuMgml2mJ5TKRlPNE0ez78vXXx1B7LKtz/r4zmeqAk8ajpFftkcC4VgIqLSFi32A1Cax9hXZvT5FJJmQ9h+PyYRHXvszXPVe36nXTnm33zTDz0OrLpgIfRoLlVDdtlY5CYxad0pUEOjr36spGnZti8CiflOIQKKcN6gDRNl8cnz3YlQVv1I9Q1n0dR/XNhKgk9L/dYw09r9urQuRdyOKTJz+6H3KpHwQiBRnlt27VZSXFcYT9Xcy64u/zAJleGj0rLqIum3S8RfZDW1T5X3wqXxY2TTvLKEPOE8CdhqpJoEXuKhS0L/CfxW8nBZFgr78Sb9rm++Nc7Ncfb6SR5GsSL9PcszsTRpNmwhtFam0ctN6Fq+ntm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make lockdep_init_map() call follow the 80-cols limit.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zram_drv.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 3a6360e1a5a0..6a48f11b26c0 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2069,7 +2069,8 @@ static bool zram_meta_alloc(struct zram *zram, u64 disksize)
 		huge_class_size = zs_huge_class_size(zram->mem_pool);
 
 	lockdep_register_key(&zram->table_lock_key);
-	lockdep_init_map(&zram->table_lock_map, "zram->table[index].lock", &zram->table_lock_key, 0);
+	lockdep_init_map(&zram->table_lock_map, "zram->table[index].lock",
+			 &zram->table_lock_key, 0);
 
 	return true;
 }
-- 
2.56.1.839.g22a8290db9-goog


