Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 083FF606A680
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Uby74vPX
Received: by kanga.kvack.org (Postfix)
	id 9562F6B05B7; Tue,  8 Dec 2026 20:10:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B8046B05B8; Tue,  8 Dec 2026 20:10:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A74D6B05B9; Tue,  8 Dec 2026 20:10:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 400BE6B05B7
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:10:13 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C9125A0289
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:11 +0000 (UTC)
X-FDA: 85522663422.16.4738324
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	by imf30.hostedemail.com (Postfix) with ESMTP id E750E8000C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:10:09 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Uby74vPX;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796778610;
	b=jeyAWhXr0lwMVhDPmjvjkhHIS5Yh+8CRjOPP2mQxULmJw7FZjn0Bbgk8fUL86JY6Ff77tt
	Cw+TlZmzxPVwafcwD+qE+2LE69JngvlK4C7l6JKLx4QhCrz6cI7APQaiS9lbjB63V4o9Pg
	mBJuPNOQCDOytn+Z6SX7jP5kH26Pm2Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796778610;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sCowLaVOzp//Op+MECM4Xx/vS0UZC7YPud2DvlfIQQo=;
	b=P+JT8CpuWQgNhTAh9vSLkQSJgSxSLzwTfAvfnoNTa7OwyLL4Amq8PB/Zyiqb9QTyfgGkWl
	Zijb6xoiii+B9aCdoRYOGDrleBRO86R2zoKx7u84IAssIUboQebFBdwxfIlQJpIyFV+0a2
	cxVOc+ZEC5EF28lF5mKT8Lw17yqbKuw=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Uby74vPX;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf30.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67da62357acso543536d50.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 17:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778609; x=1797383409; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sCowLaVOzp//Op+MECM4Xx/vS0UZC7YPud2DvlfIQQo=;
        b=Uby74vPXVwaec6WB92VygM053JVl8aoJMy5Oyn7hRvyBCcfc6W9aPRcPxzrUsonOS1
         xu8ng5jwAVwe7FHiqef+6EecLEE5WZGTCoD3Ho8spuMJswKV/0bK4UqTo7mo9f539few
         7JUaXxcdon3TeEHcr6UvlDTsX4qWXfEUEnjNM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778609; x=1797383409;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sCowLaVOzp//Op+MECM4Xx/vS0UZC7YPud2DvlfIQQo=;
        b=eW8puJkZzzJBUvDzAjME5OJjWPaMJexYzO+3FBLZuQ+vZcsfftB6PzKOLfj7ZSLf8r
         bCj0hwsPBEYodkWiZak5QKOY5hyQkw4XdYNO5RUrHj0Aj9FBd3K9ReAFLnBjrowV9yw6
         9NTlZpa5zHG9uw0tzAy6RP9Eqfz0x6ubsW/FTUQvsmN4g6+pcNjxDBxPkDARqiZE7naW
         BtflT1PlkcubSFoeUWUqVXgZB3LAyjrQVN/QndiFM8sjiy/eTLPYsUbhkZs5DYgEaQth
         NALFumbuwbmr4B8FY67NgS1Vd7SUDsAy5nQwrNmWSbdK1+CYf/Alh9zxtGxb9nUAqYVK
         vKog==
X-Forwarded-Encrypted: i=1; AL+hErFh1LtrHy9NVdg8604isKnhQj8oJwQCOfhAd9lr4ApaFo+Etl/+3+46Ic+tozZ51V0bWkJSPd0XvQ==@kvack.org
X-Gm-Message-State: AB4q+uGZQJEhLFHTTrnIfrmOaVliGyMXl6KrhLQ3Yp8ocCpfrHgX/5yY
	7ciyZy2lDbVa2ZYej8Tt0xNax4nE3wNRfcdKY+1c6KZbKWNg4ihEXkBXDztSiZFeI6M=
X-Gm-Gg: AZFdTZdXgshYtwfIGwJoHsNtWRxNQVJ8c+eNVgAl3zXDeKIiEVlg+rRw+IQKJp/ilz7
	ZNwxioRHIZqMZBuvfXv+Vd0T+lA+gbTN6lSMbkIxh7DWJnhJGzAwHrtj5WVGL0RIF6sxf+30Mo3
	gtF8ao01s67ZRWFAcaJJwIeqxNBzjLufbKDvttcFRVyxqFhM9JyLLeS9C9KLVUfRN2JJPof8GAQ
	VkX2URibdHx/p91GSUffHURm38iknQZ9K7FNYcdz3GDFtcUUVPW2Y7gXaUPhANmGBe7uAKLvGtU
	dqqlDvJUWJSLE90KWUtfyR2UP5+ao367sUq4UJF6jPu49hUPyy6R2BWiwBl+M04QSuS/ZC6Aflz
	sXcbW9oOoLHKM4t18XsxPfi60IHf+2oMrtUQ0Rxz9/qzEEesrrxO2IcWQHB6qLTkIK4O6LIjpD6
	roO12eR6Yu17/qjz1mKVoj2/1WGfjLZ5NYDby0wS1TbeRfMYxIGjrPElqR00gPG+6M5ai/EtFrQ
	8ZXOpbspaOk7Zof2JSjnuow/y7TUAHKExmNNWweMh47jyODRhbmAToevKkrvV5Js6N0BntlEAmi
	1A9ZYy9Ec0B+raz+SunWR84PUWkmaV54hMstIMs4dtST8lAqHxyiHLJeKrfQcL6s3AuknCyvTY1
	ydrYma7pq2jNDr9wV7PWWtucey4u0FB5CH1ReJ3rC4ChpRhueDxucAlGREEYxirt2Lpd31CZFch
	m931zAgnTCTQtM/jMIKzJ4T7NVkpCjRnBzHRDe7QMLwxP10Xc5qYs6bOmNs9dmP85E2rN4fSco4
	hCziJQqHkEhRVFJfRkYqOq9JEycQRUQJNLi3AGE
X-Received: by 2002:a05:690e:4090:b0:67c:1b09:b8a3 with SMTP id 956f58d0204a3-6802da9b8admr512719d50.28.1796778608928;
        Tue, 08 Dec 2026 17:10:08 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c369eb4sm639855d50.1.2026.12.08.17.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:07 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:05 -0500
Message-ID: <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>
In-Reply-To: <cover.1796765403.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E750E8000C
X-Stat-Signature: 4dbkd81t8ee5zjtt4f751qddiw1d6w4c
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796778609-911393
X-HE-Meta: U2FsdGVkX18hmRpVmrFPEQ696qv4yHlioGS41NAMBhRgMzxTgtUEgk3xQjfdCbYKSAZ9uFQyvh91FtmZqhJSqYoNUo+jpE3IXiXVoW1TEe/QcxG3hZ6Io9UCfGHA5vPnUDyY+vXy8nKvAgisiA40bsr1DMJFhSx2gl1UKWmZhu8KteZN9ayB5NCL5n/MfjswD3wyd0yKGkzLc01w5ONuK1qSb/+lZnAMyNE0OBlQeiLqjyb8kf4dh7qYnwskl8LOo6DWe+3WoGF6XB+NhEqqICnhzM1xlalPE7u9YV4p4WYpyVNNUqwXIxlfsnxwDuBQP0C+ZkjyueKEOfdhsqR6cZDzpmYDcwSQ+J2trBsbNDZHc2qQ+U2PCoI8CHNQjT+I+5QcTv3JOrLiUQsLFhoR3NGkOZJVh592G4SGOhfsYfSr8HrrMg8j66mKozKCJhzNVB3zilcsE0aNKT1PIDaYKHW5S67zu+BnaqpaXbWkwcYdptDON9xauqrc7sPnuzyORByM1C46v/29vletSa/g/3lBTIgeORkzwpULIcjXXZXld6xJ/Vaa0eMOrYyZDxXyQTUXqzFV4b+9jZsY8kR5EriMAQ82vyXT+IizqfgFGnbAYeyt7aoaqRXRiH2EsqBK8zXtJqXjd8deDCuNeAPMej9VmfRw1l8pe14RnO2kVJLqQh1wrN1b3fD5a1MMVnGhR9KBAaPpcFJHNrjlxlKYEU9EK5f/la4xZM9Hegc1IASkliL2IVs/VBYav6r7T+JznT/cSb1iu2A/pI5VXsjGcCkEIMvw8oAHH9cV82rO02qeorNykgQdMOAA1g0d5CHUn59yG555kMD3DgbM91nGQJ3A+wexf/mH5BfeLFNMmf/4J+cTKbfxfEqdGkWGFU1egljaudAH+x7DFPbjZ4imGbDQ7mw7g8/hNx7cNPQVSM1Ld8MXcCrArewBphPl0rDOXGw6rvT7ppNTNdYesZS
 wL2oZE2E
 hwMxBU6xpGdf5vMWf2ezYuBC4RgsM4XXA4ZSFqO5k2sZGC5LJKesrZnW5cQXPVztsETNqAkdePIj5lvFxqUPbgl3+DRqlioRJHdoavMN3U5yoKtxkENgV+VHjfoMnnkGZW+Kxaqd6YmjoX8yKr4YsyYC8KmahKX4gslcfjII9K1DaNMMPjxX4pbU69yiUfcfWoS7To4kt1WkK2mIBESfhoQVVNPWilqtQ1HbFkZ6L9mw7idnmJWo66vFIkftojXxmGSI2PPo8B53HoShNVljFylsR/QXM80enxaixR4Yy2zZfYPfPepWUo55UDIcX/GSNbshNx9na+PlrPGzFB9upVR7gmkBtk0lKioKCn7JePpQov0Btgr0494rLta5fTtR+9B/07ldVIv54xqpxwF/04KulwZItBkrInmZzxH6nC5uPQrvFUDmAz4oT5SWXPUG8ukws/bRGRuxnk15Nb/Vzg6dTA3A1nqFycNqdaNM435vBsb7s49AU9mST2PRPs992DHqyyhnVxQGku2oQUJtyNAKd2Ei9/KIMeiqvMnHU+2hgTxWiHUwqUofwwp4QTLq0TR00hHIFcEyDrr/DrTdaMCiSRMig5WpAvU2hbdILzJVx2q9c0HFeQHwReehCavWxZpv2CSBZ/iG+EUyFp+Ay1O8AHbL4q40o/zgnyZEFk7biyW3VB4ntcQASvu+Y8r8V3qvN+aWYiQf1Llt9qOWGfP6BH1rN8/AYFQdf4Wd9aZ4x6lzE29rBllUG0rTRSJuIjZ8fheNZOfPePsM9lW6RXKrHJi8Q+am1nXpbOlLVIKVvEfYGeAT/pkyDspAgg7doe1nl7HarthTAcrY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A kmem page that is freed with put_page(), such as a pipe buffer, is
uncharged by mem_cgroup_uncharge() in __folio_put().

uncharge_folio() has a branch of its own for such pages, and
uncharge_batch() then uncharges the page counters directly from the
current point to the root of the hierarchy, whereas other kmem pages are
uncharged through the (much more efficient) per-CPU charge stock. By
comparison in our case put_page() uncharges one folio at a time (so
there's nothing to batch), and tasks in the same cgroup unhelpfully
contend counters on each page being freed.

Let's improve this by handing kmem folios to
__memcg_kmem_uncharge_page() instead, as free_pages_prepare() does.

A couple of things worth noting:

1. These pages no longer count as cgroup v1 page events or call
   memcg1_oom_recover() when they are uncharged. But that said, no other
   kmem or slab uncharge does that anyway, so...
2. The root's counters are also no longer uncharged for a page whose
   objcg was reparented to the root, which is how every other kmem
   uncharge behaved previously anyway.

Here are numbers with gcc 16.2.1 on an i9-14900HX. In my tests I fill a
pipe with write() and emptying it with read() in a four level deep
cgroup (numbers in MiB/s):

                              before  after  root cgroup
    64K pipe, 1 task            8800   9526        11011
    1M pipe, 1 task             7052   7758         8527
    64K pipe, 4 tasks           5999   9597
    1M pipe, 4 tasks            4822   7426

Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d040fea074a..b2bbc1c0fef8 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -5529,7 +5529,6 @@ struct uncharge_gather {
 	struct obj_cgroup *objcg;
 	unsigned long nr_memory;
 	unsigned long pgpgout;
-	unsigned long nr_kmem;
 };
 
 static inline void uncharge_gather_clear(struct uncharge_gather *ug)
@@ -5545,10 +5544,6 @@ static void uncharge_batch(const struct uncharge_gather *ug)
 	memcg = obj_cgroup_memcg(ug->objcg);
 	if (ug->nr_memory) {
 		memcg_uncharge(memcg, ug->nr_memory);
-		if (ug->nr_kmem) {
-			mod_memcg_state(memcg, MEMCG_KMEM, -ug->nr_kmem);
-			memcg1_account_kmem(memcg, -ug->nr_kmem);
-		}
 		memcg1_oom_recover(memcg);
 	}
 
@@ -5575,6 +5570,11 @@ static void uncharge_folio(struct folio *folio, struct uncharge_gather *ug)
 	if (!objcg)
 		return;
 
+	if (folio_memcg_kmem(folio)) {
+		__memcg_kmem_uncharge_page(&folio->page, folio_order(folio));
+		return;
+	}
+
 	if (ug->objcg != objcg) {
 		if (ug->objcg) {
 			uncharge_batch(ug);
@@ -5588,17 +5588,12 @@ static void uncharge_folio(struct folio *folio, struct uncharge_gather *ug)
 
 	nr_pages = folio_nr_pages(folio);
 
-	if (folio_memcg_kmem(folio)) {
+	/* LRU pages aren't accounted at the root level */
+	if (!obj_cgroup_is_root(objcg))
 		ug->nr_memory += nr_pages;
-		ug->nr_kmem += nr_pages;
-	} else {
-		/* LRU pages aren't accounted at the root level */
-		if (!obj_cgroup_is_root(objcg))
-			ug->nr_memory += nr_pages;
-		ug->pgpgout++;
+	ug->pgpgout++;
 
-		WARN_ON_ONCE(folio_unqueue_deferred_split(folio));
-	}
+	WARN_ON_ONCE(folio_unqueue_deferred_split(folio));
 
 	folio->memcg_data = 0;
 	obj_cgroup_put(objcg);
@@ -5614,7 +5609,8 @@ void __mem_cgroup_uncharge(struct folio *folio)
 
 	uncharge_gather_clear(&ug);
 	uncharge_folio(folio, &ug);
-	uncharge_batch(&ug);
+	if (ug.objcg)
+		uncharge_batch(&ug);
 }
 
 void __mem_cgroup_uncharge_folios(struct folio_batch *folios)
-- 
2.56.1


