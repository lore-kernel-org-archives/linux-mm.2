Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4965E606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 01:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FeaDzDOQ
Received: by kanga.kvack.org (Postfix)
	id 126F66B05B3; Mon, 28 Dec 2026 20:49:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A9866B05B5; Mon, 28 Dec 2026 20:49:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EB2DC6B05B7; Mon, 28 Dec 2026 20:49:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6B9306B05B3
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 20:49:32 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C5F451407A5
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:49:31 +0000 (UTC)
X-FDA: 85595338542.22.0B91023
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	by imf19.hostedemail.com (Postfix) with ESMTP id 1E53C1A0004
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:49:29 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FeaDzDOQ;
	spf=pass (imf19.hostedemail.com: domain of liu.airalert@gmail.com designates 209.85.210.173 as permitted sender) smtp.mailfrom=liu.airalert@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798508970;
	b=5YgqUUskJs7O7NRe8V6B+5iZjDh7dB/jM5x71x/8hYWcLc1qPUrbj9dAj+PjYVPHqF82C5
	HkCOTdCz9oMTfyEdBWtGOlxL4g6Li+zMi2ikgc33dBYblBoOgOOEf1BTVFlL9Y3lCEc2YH
	WeV/iRcx1oaaobp9zURxnZuKAj9nl2k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798508970;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=GgSoshMpykiW4Ew97fSXNTDUXazsXmDVL6yiZ/MNYzM=;
	b=UiZT8X0WrK9u/cFkq8SxcrwLfmlTY9JPiZek++ugALxGobV4Ghz2rKOwvO7mdM3ih6alkM
	YnX0gTxJpDWr7jMcoYQMusgc5M2uDoLvBIvAm7N9TrwNUh2W2OefLi0hqPEHK87Zs6MhNM
	DJc17Va3eErPx2yFwnm+Z2Tu9jFpGOo=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FeaDzDOQ;
	spf=pass (imf19.hostedemail.com: domain of liu.airalert@gmail.com designates 209.85.210.173 as permitted sender) smtp.mailfrom=liu.airalert@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so2755042b3a.2
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 17:49:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798508969; x=1799113769; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GgSoshMpykiW4Ew97fSXNTDUXazsXmDVL6yiZ/MNYzM=;
        b=FeaDzDOQeHnkAEyJjuwOm71p7dbZqTrdJpbCJxeM1xn5cdPkI/1Wq8GX7LM+HQQTCO
         7cHL/qycdxiXwL/TURO9TbNTwMD4LZNJ4CggL9EVW1LgyjNcKa8LaHCZtbiQNZm/oFyV
         bl9AaMv566Usqj8aPGet0EHK6nEP7+AuBSioo4lskPkzU+y4iwfBfjcu5c8WqJDnR1HA
         GN6toRqSqA4ZmXwML2hk9hgPfNgZqlZx2O85UzQMdXr4eRbtRO8QesrbC+IzrtaznzQj
         EkI+P+RGRIok9JtwjSI1OOJiqvpNpwk7xhMuQCR9NjjZeHpDevayxggO8efA4EhyKir5
         qU9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508969; x=1799113769;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GgSoshMpykiW4Ew97fSXNTDUXazsXmDVL6yiZ/MNYzM=;
        b=dflSr0yBDv2Z0wgeaivh+o19YB1UpqE9R7U30JZ9hFjLGMGKB9m0b/c+I6V2Pa0bU6
         Wvwnc99pu9uQzAwk04ETOEPTbi2pc39Hs92B6Bh4W0K5rt8Nxs+pu6Ys0TpIYS+O1/Cu
         QLPyp9UcFJue8z8I0NFAjGym9+EfRwFMLfN65jZTd3bdEu4xdBcqPiJGVb4EdOLBP8qf
         smnEZxCPKlGW/OPGpbTCFkfxYcr9Y+hj+LD2oFicgKdFMF1LD0gbHFOVWS+JGEO+g+ZY
         B/p8M1zqCSa+x6U55W4ZAYHmJHd+0pODe5dKM+suGJmBvU6CDGM1dgGCGTIT2k/EhacX
         PIXA==
X-Forwarded-Encrypted: i=1; AL+hErEi27KVToa8mOHaJGBPbunyV0hI+BsbqrLbbKLGPSUETKHAaYdzTGhqR4DW4Zjg44p57O2XHGLwcQ==@kvack.org
X-Gm-Message-State: AB4q+uE+u0ZcdT9wQwPNLWKazWY/bKeQQqIfX5ip93iE3BaCFluD7Rz4
	733W3CBvBTxnXezuBz6hS0fgkC4h17Wl43+/bQA+97rvCQ/nA6tWNO3a
X-Gm-Gg: AZFdTZcu57NLjKojoKZT8N87JKUAVKxBQOTqVGqiriBiCaWgdWjzYwKdHcea6t2HzBl
	587k2Yw054vRziXC2OwjIh6MKrJnDnxDylDiLe9iBHYZOc8BQBHKQeF3HquY4jqoBeOHc/u+EzT
	QIczDNfP37nExT68AevFO1hvwPxQ8HZQkz1F3gMp2xV3WzVFymdqn/WA7RoC+4cJLB9IkO73Kye
	DtDba1e+dR5pIX1L8Y4Q+9oXIavdkswPZFUqZ7GM3DB6UmXwdbaBcM+DwsjZ7G9CKTFV/jdy8SZ
	ipxjWR3aqF3XFdrDewNLJZOfUNz1RrLyCzqKIC2L0ZRomO+DUJKqhVYsz20Vr4xyA903MnMsRy+
	HsKVgRDjsn1ipWGZn4jlWqYIcsRspsV7PhoD1TKlEV0I/mpuTSJcJVPaEyQLXLD6uFZe1A2SNNo
	c9F+yKZ034/19nx/5d60vt3lbT4U9jgi9SBMhjWe0jAWPuzuqlX9GzB7A56vnj74z5L7BnBqj+a
	NLu8gDZszCKGAAvzp0XD3sMCqqUYxq3/o2EsjHfqfVI46F6pWaiRy0gcUzLl5hHbYzbkHLXVnru
	PBjmilp6S9aTYeFAMPGaS2uSUhAYtwFtkRyHMxYtV1Lx0otmpA==
X-Received: by 2002:a17:902:f650:b0:2f0:3123:8990 with SMTP id d9443c01a7336-2f7723a532bmr159406765ad.50.1798508968730;
        Mon, 28 Dec 2026 17:49:28 -0800 (PST)
Received: from xa-004773.. ([187.54.48.131])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f83ecbd24fsm15276715ad.26.2026.12.28.17.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:49:28 -0800 (PST)
From: Xingbang Liu <liu.airalert@gmail.com>
To: david@fromorbit.com,
	akpm@linux-foundation.org
Cc: qi.zheng@linux.dev,
	roman.gushchin@linux.dev,
	muchun.song@linux.dev,
	linux-mm@kvack.org,
	Xingbang Liu <liu.airalert@gmail.com>
Subject: [PATCH] mm: shrinker: fix typo in shrink_slab() comment
Date: Tue, 29 Dec 2026 09:49:18 +0800
Message-Id: <20261229014918.2637623-1-liu.airalert@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 1E53C1A0004
X-Rspamd-Server: rspam03
X-Stat-Signature: z9jphwxpmwwcfcrbux1t1i3sjoymqjn1
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798508969-835867
X-HE-Meta: U2FsdGVkX18BFOHejGgEMXjV4Tf/aA/jBlaHpx4AbWBLBPECLRNsYIbQzrEjwSKEAFa2MUiAiXMcUsu2/62ckDbrgHCqIKOmA3SEjjYYT7z//RQ75AinrbvIJLDV77XJ8TPZy7npb9RkTaYeGq3lwdhRhMioFtqv7lLy5YN0cdoYHqc907oElfatEn9u3fdXiRvMG1AdHsXV/xYnwXnmSZeTjqWx2ROyITg6qFXe+hpaSMt41oI0BticuZeifV1/Ue9HQMl19oa/W7K7cWlZdZb1eX2uwMYC2K1wOXLs67zoHeSh6qAC9NDi+DoImJlcrw4rgHh7oRUT0qk0+pZMKXhanVxgm8g5WaTw1RlXX5tWCp20TuYwBSXNDbtsiatfLktgUUnMv3kilonO19htPuU+SvtHeoiRBM4jHryFdSZJIOgowrq2Dn3/w+W5YukuDxc0Yix5UYJgG9RokeSlq0ShsqEluvXebIYtJb9mxhJM6kGKe8e7H3sE2z+0MCgjhRJi/eo1F2BMUrwRyE7fn538zs4MG43MEnS3hIJN+QTQlbT+2i4sMhEpF30I4skx8igMBJQslZhsxS8RrxbOHGz+P/49KZOwpoVR6Ia6oHc/Qzhk1kOOSt2VHzV3cT7HP040JZbzo5Zpdo4K+F/N6fcCT0OdtZYCdWpttAN+TQSREX0be1XlHfT68C9t7V0cMzs5+XQDu+w7XawAmpGevsDxaEB9k9vq1l3x7TZVDO1sd0T6DP2zVWypdcogCUDvYptw4/Kqro8vC4OloY9/3n/JPEnWsyX/De+cBHx531zDMDuibaKP4vck7LZXn0Pq+NB0hy3c9NNRGOTNadWF3w/clDrmiDcDozY5X19vjC00c1oglC8wMhzDzjzbcAl2ZQV5/cNXhD/gy4pBD6iwQ8GAQZgSu0n1JFRUFFoPeh4jWI40cV6cEUOViR2Mj4oHoYWl7ehMcoMALwCiclR
 IRAMnu5U
 QB1ayNvQa+32WRwVfcrZDYAXXGL9QU5qEnOf5mOLiy+oSyb6FiIiiF6HLbue8FbIrOCaoVtlZzAfy600KQZm2KeoirbpdqwI7BctEIrLAmY7gLQsSp2xNMSbnkefdJfJ7QTC/0fsFiZuEv+34NNa5HGSRGt2zBw7mXcLNAceuDk43S2ZiXwdxIKBcDsUKm0LlikmEL9JVv/Umt3Z/KMmKkY01CTP5Ap3X0+NqsYm8qVqdgQtNkmNHRAUEDHK7tovarPJTYe7Jd+cidZCePmwBd4fxMJa3o/GTqUfX9gChYKM+c1DyMXHArSSGhD8OCyUMC3hbDmojFGX4VB5z3Xl/iUUi/BX/P5ZhVWJ3WnYmf/8AbqQSvnHeh1B8R8NyqVYBkwudsr+uBkL9yiaN1GJVbcFXVIw9S/5RMSSffml3rpFJOPaPZy/ZJ5oQSj6uoEO+8FHqImsob9A6JrH1nu9qhpjuisq6BXCRCILHBKF9SLfSXujFYujpSf0esbf+23wD7undv4rvTKvy10gDMUhb4f7PEWcUggRNdaIQUtiSiaBHWfVFP+OjJ8eAyqLxRb/aQo9Xi68ZL4NehZbz8DwMaS2SBZd0wBJlgDgS6z4MEdZpli8mvHnDAeRaVi0YHnhNQXIHsFfHG/KsNL+0qXSAXhvN5xuv0e9yU7cSXzxwRXmS8cGLHAMHoVogzgWYL6ffrI2ASHt34hBE9GF/NOl76UyLSIYtsj0lizy+GCcBXQ5CAI+CZVAQY+FcvVdBI8O12mNm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Correct "setp" to "step" in the comment describing shrinker
unregistration in shrink_slab().

No functional change.

Signed-off-by: Xingbang Liu <liu.airalert@gmail.com>
---
 mm/shrinker.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/shrinker.c b/mm/shrinker.c
index 4fbdade6d2f6..ab10aacad010 100644
--- a/mm/shrinker.c
+++ b/mm/shrinker.c
@@ -649,7 +649,7 @@ unsigned long shrink_slab(gfp_t gfp_mask, int nid, struct mem_cgroup *memcg,
 	/*
 	 * lockless algorithm of global shrink.
 	 *
-	 * In the unregistration setp, the shrinker will be freed asynchronously
+	 * In the unregistration step, the shrinker will be freed asynchronously
 	 * via RCU after its refcount reaches 0. So both rcu_read_lock() and
 	 * shrinker_try_get() can be used to ensure the existence of the shrinker.
 	 *

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.34.1


