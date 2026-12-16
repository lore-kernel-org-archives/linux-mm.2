Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2350C606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 08:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jrwPHGqf
Received: by kanga.kvack.org (Postfix)
	id 414D06B05BD; Wed, 16 Dec 2026 03:56:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F34F6B05BF; Wed, 16 Dec 2026 03:56:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3027F6B05C0; Wed, 16 Dec 2026 03:56:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E78CE6B05BD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:56:26 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E38C01C49EE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:56:25 +0000 (UTC)
X-FDA: 85549239930.15.6C60524
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	by imf12.hostedemail.com (Postfix) with ESMTP id 20E6240014
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:56:23 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jrwPHGqf;
	spf=pass (imf12.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797411384;
	b=R5Atc9zj91WbX9skzVjB9tl3IKx6AzJnhzZomz1P4a0oEXhOPE9PhJ3o5AI5g1ynXvnGpB
	jrvkf7f9nm/xcUhhPFI3pobeNx/dCIL5O8iHoOJeM4cP2v1p5l1BEzy06dn+ki5YzNQOHT
	KIukv0uE/b4JhzMPtOjvt0ZMSc36Fnw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797411384;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=JeN6Qs49+paMh31Z034ao1pvB9k50v5N13LJwnlu+YM=;
	b=T3RKTpVG859wFqRpv4V8mzTqPVzFnlJjwLBVn+zEbNnwl5UfeLegGhqQzOUXz6gjwhS0tm
	YOrCa0G/FikBjM14HktDjLsgFzA1lDxUUYbPEzol3VxERmhPKPlsf/yb1JV4aVJL3lnxpd
	m+xCFJmOqdp9eTsw8/VfK4JeCYGVzMk=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jrwPHGqf;
	spf=pass (imf12.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.138 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b50fdbb269so544188a91.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411383; x=1798016183; darn=kvack.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JeN6Qs49+paMh31Z034ao1pvB9k50v5N13LJwnlu+YM=;
        b=jrwPHGqf+NNpjOZ7ytRPB5Lvx5zTebCrcjcWxJkdVUO/AjwjFXFnru9tkhI7AS12Ow
         GFiPPVhSuU/5ShSVfEmPVw8d34Y3bgYFsZTX6QRMkK34zYxp+AHFwFb/CCCBaWrzuBPu
         MtHgnwhjWnPLt6fFZoX8BJqlN90wZjtA9jlG120DGClV8ZUm5b5nyq8qOnIJCyf7XUQN
         1HD1h0WtX6I6zqKuS73slrS2Xth0Lj1aXQGzXHoq7IKi6mHLwEqis32WhFkYh4VKDu2Q
         0S8gofP1WyPs04Tj4A6WfZ9+7gAE05mkMquc+qBETpAYbV4hqA9mZIwxav6hu52mWlp+
         Xxaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411383; x=1798016183;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JeN6Qs49+paMh31Z034ao1pvB9k50v5N13LJwnlu+YM=;
        b=1lWDMe3vOkSw4/TNe/EFd6tp2XL9Vn3viFPwxLta+5ufPsVCUmRkhMqMu1jlyE0nWk
         awRDxKRfpkoSAqPNV9uflBZhzfPguHh++xBkGhNOUyWkz0kTQ2r9qqLP344bV8ioAqpI
         qZ1rnjaSgNEg4BvfSFd+jDDsDfoDelvz9gxFRDRwDc/RLVuk85zYd1lo/pgoHskhdXRr
         XwbnBMO/bvn9fLSJMGBmx1UPHgYYu4V+fUC4MVub82g2/I5lkEqHLUCv+u0ErRiv0igr
         kQgZhdc/KKPjCwDKr/DctS1CQ7jh3olycLThTo73sqLJUInV4H5K3Roj6FdxuYcg+mOA
         OcyA==
X-Forwarded-Encrypted: i=1; AL+hErF9fI9Ml0cXEZBrZoCu97IZvg0atlmHBaQUpVDyWefHsV0BJhGfedgyfTUCaPl7D6NJwMJ92At9gw==@kvack.org
X-Gm-Message-State: AB4q+uE+J+ZSlRzx0bbdGh15uG5lCSXQ7JRxQ894qpOegYLIPrRlRpYO
	p+ExKYFdfRI17WlP0tcqaDtlrOZqApdTiMz3PTGc3bUAPxf5L9hbxIKr
X-Gm-Gg: AZFdTZcV5rVPb1zCLOlulMd6gz7TaZJQUGiPQApcaj3jmCv86Ij6g8ElHJ6Jva35mHQ
	aAIW9OfJ82n7xqiHwoAPKozPeXBXriZA5q4fWRVTQlaIfxG43KE7HIGa0tWpbZMnt7Nx0/1igLZ
	mDhBXrEBalizCWEF9HWKpXtgAUW60j2u9Cj3sfuaJXtldQE8EJPRdwNQLbOmJYdLRDGjpDJtt1E
	ncmhJaHQ1VASzXCG8/wb9TYOyZv0wJkTp4KOM23L2wdCnuzPCkNF24sh2JNzz+PTKHn1ZwPP0w6
	xk8BQmKx8W+2D9jj5jRotDmGKva9t4jJ5+g9DMxwGD2Riban8U8MHk+lJp9BSCrbzydAHlnpGYh
	OsLgP7CL64/4ar+PWjfJzqkVaIJkoTS92mF1TDCKWU1vTOz4j7HEsuTBV9CZywSV9XbcSNsuYxC
	TmHO0Jz1054Q2A2ePTdqnGvWrSVRN1sCO5FFwcnl6JMGaS7FUzWPhEJ6KbAou2s+a5IHqx43iZc
	gubalf6qaeJMQBNjs4WOjgLz8GYSgz/HFsEZ2/NC9xLqPu94yd6a97fTE3+cOYI6YnUJ2D/dHqr
	OJFoNuR6oT7Dj/lbSJSS65FKegnV+DDzyTsevVpI3uiEr5xEsllB
X-Received: by 2002:a17:90b:55cf:b0:3b7:e55b:c4cc with SMTP id 98e67ed59e1d1-3b945ea116fmr2215037a91.3.1797411382889;
        Wed, 16 Dec 2026 00:56:22 -0800 (PST)
Received: from [127.0.1.1] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703654sm4645868b3a.19.2026.12.16.00.56.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:56:22 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
Date: Wed, 16 Dec 2026 16:56:15 +0800
Subject: [PATCH] mm/mlock: fix mlock tracking for large folios with mixed
 PTE attributes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-mlock-conpte-issue-v1-1-88ef438f6e0b@lixiang.com>
X-B4-Tracking: v=1; b=H4sIAC5SImsC/x2MQQqAIBAAvxJ7TlALg74SHdK2WioNtyII/550H
 IaZFxgjIUNbvBDxJqbgM6iyALcMfkZBY2bQUhullRH7FtwqXPDHmR3zhcIaKxtjq8rWCnJ4RJz
 o+addn9IHm37GNmQAAAA=
To: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
 linux-mm@kvack.org, Wandun Chen <chenwandun@lixiang.com>
X-Mailer: b4 0.13.0
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 20E6240014
X-Stat-Signature: 137dxkzcaydb6jnw7hjyydqfs4j9agxe
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797411383-285818
X-HE-Meta: U2FsdGVkX1+v8m3XNhvYzypav/HiehsPUJufTt3oysPy6auvFkBoqONWO5rxbXyjKbRtfeXEDT23Hte1KVRYOzC8XWxBszS48LdCpPHRvf5Cmw/dW2NC1flznDMBDdvffD0RKvAjn4Y965rBwMTeZkvu4HUHdqK1v5Zfr71Gy4buOInWptoTLICQHz95b6f5ZQI3KDFhkCb/xgt1xYBIjcGu36FZnkYRdKE5bJFYAjALbrA+Ngs4rtsqgKNMmZU+OxqEbneO8gEX//MXd6yexcKz2rAuDem1w4Ah9OJHW13QNzZ1skyhqhQBOTmTdj2LURvYTUQ0XT5wzwhBVAbjNCHG6UHIfpkvJfnhnjZntu9pOJDkGAlkh7cwCa8pUDfvXJUAzeTFKtTZWk4VgnbKbusxyQ1JfCAq6zOqETRzpoTS7Uqo93Hm/hWQ2OwIEa3HldoxPWC3E51gJCe0X5ME4luNsH0nh518ASu4v7FBkHaQFA14BgSuigkqEymmYG14tmc04eEju4Fd6CE6QGRp1o1BQYbemzKxldiWMfyz27+mSx9WTE7VOmcaAVcSaOaWLszSU7zq9T/GYT1SDlYEYnZkzgJoIC7mN1yB2EUQbSbJ4ns+oiZBdovp2lV2i9hvyVPZHQBlc8f3TiwcADuJ2w66sYvQGUxPKOAgwzRNMeKoLBZO9GfeLkWQECdU8Ly3jAKjWUGQx/VnhBIOXDFxJuLFppkc8u1jK3zu7NT0x0l6aFVoBjgV5WhLSt1HBt24h3zKk3SlFvuwc/UO2P+g/efEN/zk1HRsvWWsOA4GKxv3MWEVL40jYVFfYNK16/K5Yr+XT0tz3d5AprmCuJ04CXG8Zsr0gKhMpBdwotiBQdoKThxFhl7LwonTqdkKBqy/PewgltR0WmNm8N18Lctb4PfHof3+UbFjWX7tf0wLU+KRorNxptf6zhcc7XFzl4n9MZgpLaeuGQJPhjP40GP
 Wd8DK5wd
 cbe3TnwnDLzWIIdoDhBCxzPXAYrd4JECldpcyZdJZbMwwTKpLnQkvPC7Ygr0zemvInREcxPFZuQtkDZqBwh1vfRtDGVgd1VtoxWg4I7KF94kr/bafMF7RkUMaVnk9M0UpvDlFPIVFdQqDF56bj9nqR/wiaLBCphcketixdZu3L4WNk33lt4/FQ4aC7qQ54JiZN8cLN4XMeg7B62/3WDoKB6GyBG11t8s2iNebkHu14KVOu9abFCDhxnstvfnzd9dvaJ6c0mk1sbUntDfUldDOuwowyoJli3ocQcsl4oPrVtVwGTarOK6wZj0rDlNTBPta1/msO5y5C16zxvNWKIqsFDcwT9t04v+G6Gw2n7ybhm/MdQMy0YsrAEP6VUT4/INK3PW8b+JwGHObQWFdomC+skiZR/DKiIcw+2D8q5g4qikPuptJKk2AjB4EAH7bBl9KRA4t5mbprd25fD53N/bO6FRn13wCj2t3nbFx49LHw2jQtJ6YZ9lLKVlp448DP3t7RdsG1vDCjN3t2XzdEV2iS1YYEUA3vpC40O1GFHO5+ZNXdGqokfp11vF1kXVmGpM74nNPlSgt5/i1fEjBo4C+T6xTcbPSEeuYYlPIqqdG8fjNdlsyIX8mNYMnn6T7BgtuAkcwXagB6BpS+AJaa+4IwCPKaZO68qDJfb8sO0nZ9XEkMpM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

Commit f742829d32e2 ("mm/mlock: implement folio_mlock_step() using
folio_pte_batch()") reduced the number of ptep_get() calls in the mlock
walk by batching arm64 contiguous PTEs.

folio_pte_batch() stops at PTE attribute differences. A partial
mprotect() on arm64 can leave an PTE-mapped large folio with mixed
PTE_CONT bits. Since no batch spans the entire folio, the mlock walk
skips mlock_folio(). As a result, mlock() never sets PG_mlocked for
the folio or adds its pages to NR_MLOCK, so Mlocked in /proc/meminfo
can undercount.

Fix it by counting present PTEs that map consecutive PFNs regardless of
other PTE attributes

Fixes: f742829d32e2 ("mm/mlock: implement folio_mlock_step() using folio_pte_batch()")
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
---
 mm/mlock.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/mm/mlock.c b/mm/mlock.c
index 1c70a7829394..c80947e0da86 100644
--- a/mm/mlock.c
+++ b/mm/mlock.c
@@ -309,11 +309,23 @@ static inline unsigned int folio_mlock_step(struct folio *folio,
 {
 	unsigned int count = (end - addr) >> PAGE_SHIFT;
 	pte_t ptent = ptep_get(pte);
+	unsigned long pfn = pte_pfn(ptent);
+	unsigned int nr = 0;
 
 	if (!folio_test_large(folio))
 		return 1;
 
-	return folio_pte_batch(folio, pte, ptent, count);
+	count = min_t(unsigned long, count,
+		      folio_pfn(folio) + folio_nr_pages(folio) - pfn);
+
+	do {
+		nr += pte_batch_hint(pte + nr, ptent);
+		if (nr >= count)
+			break;
+		ptent = ptep_get(pte + nr);
+	} while (pte_present(ptent) && pte_pfn(ptent) == pfn + nr);
+
+	return min(nr, count);
 }
 
 static inline bool allow_mlock(struct folio *folio,

---
base-commit: c5432ea017cfbbed6509b8a666d6c91c0edd0477
change-id: 20261216-mlock-conpte-issue-b6b076b33b41

Best regards,
-- 
Wandun Chen <chenwandun@lixiang.com>


