Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E441606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=fRZrwtXv
Received: by kanga.kvack.org (Postfix)
	id 7FCE86B05BF; Mon,  7 Dec 2026 14:05:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7AC876B05C1; Mon,  7 Dec 2026 14:05:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6756B6B05C2; Mon,  7 Dec 2026 14:05:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id EC1866B05BF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:05:13 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 65CE41A074B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:05:13 +0000 (UTC)
X-FDA: 85518114906.17.DA74F58
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	by imf29.hostedemail.com (Postfix) with ESMTP id 7BD8612000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:05:11 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=fRZrwtXv;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf29.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.169 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796670311;
	b=YPgnyRFACdQ/LSp2BhCSy6NyGwxcXGAYP4Kr0Z/CI16NeL8rXWmLmP99aTwaOj9Lo2/BvI
	6zRCGsEibTz6KcGDVxZuT8sdBVNp73n9fdgLlkGd95TvzgLn4/ySWiqd29MnqnsWDXkr4s
	4tnoZzfdmQGMoQ8rTw2wjE/s348xpeI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796670311;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fHGobBwkpsmxJNM5hidRZT0nloV2TlwezucNFqXPno4=;
	b=yqMmdtcKZUBT2YwUdUpkkl4ctZoLXnjRrq3vUFFdFURRhqIfuqKKKWvLQ7ECVhfE1gzz9R
	1G5geQ0D/ng3uqAaVMvtjo+UcJoTKQlT/Pp4WfFrKrHIm9HKdsa4VqZuwFDnWHFBL7sxRP
	zcZFCIq53Hyb4juww1HyOBMuEo31Yps=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=fRZrwtXv;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf29.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.169 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b10d24345dso30241317b3.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 11:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670310; x=1797275110; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fHGobBwkpsmxJNM5hidRZT0nloV2TlwezucNFqXPno4=;
        b=fRZrwtXvUZW3GbcvjUdY6BPMGN6bb/fTPrp8YC0s3yYl68dhNltMpoDYVeYb7lc7Xo
         bXnW18WXiFCXA+jDR7S7dfcm5IQmNuI/qNJe+/CJ+2L4P5wIttvMp22J+kGKurCiGqiG
         sNsg429rGSvSzJy+mgnB7aDTh6F+ex9B0r0Fc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670310; x=1797275110;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fHGobBwkpsmxJNM5hidRZT0nloV2TlwezucNFqXPno4=;
        b=S3FHKryxlQmal2d0+BKSDAjhTFG5qlGoo492kX5q3ZbUbJdXioPJifCmJAoH8g6zyx
         iRwroLQighc4YSE8HSWTte6rpevoOflV05SBhJaM9cESvBY0oonM9Yh59c2FcBlXCbCY
         6cCr+wj5giawcSwpOV8jwH1QdcDaWJxaCcBKY44mNqU52P46pSZKGIgnMzgyUYkhxeX0
         sr4qn46yWZK2XUQ7Bp7X+tjqzIlj3V24ixgiJ5VSTNFPydJFEpik+MTa2qKsnNGfqo7t
         vnCFWjXyVAyVL5AqcJ1B3KN8ODUpOrxFtkqWfY0C8gIa14/yhCsnLYSjxkIIgj1RnmAK
         6sgQ==
X-Forwarded-Encrypted: i=1; AL+hErHpj5jDCWmLz+g+6+hFfkcZicyOe3cBV49AKXY6CkpMDRPIMIk7GFrCzloJOCnssn0J1U5Zm12sFw==@kvack.org
X-Gm-Message-State: AB4q+uEek4G9OcLFcdUT8VL0zJViqNbP+v6C2j+Uprj2bTsLpffeINcy
	HD3p+yZGf3l/LPbRAcKQJLHj/QvZt7VpJG9iOzIPjo8bqmePcc6vi6n1WA6xDjrueXc=
X-Gm-Gg: AZFdTZdvnuexjbwTIRrAUfyqhbWy7Q4KsClvak4FLj2mbxmZZ0aMvIwTV+VYsit//Eh
	36DjdyvQIbitwNLnNi8mFJC28kCm7KH4tk3SEmr0BKhWUTWpA9J8Tl74bwBCoJBH8jyNpN75b4d
	Px13Ql2g4lNCwiyuTRWBc0v9ElR1eTx8+0PxoUvCu5/qbKJ3FPyJdyw4OvNfholSLEe3xooh94q
	E8844ptoML1NaVYjAiZ15sAkkOWVWw+/ryru2OyUnYLOPkPisckDxkwIFuIq1Lkp81N0x2IL0Hx
	HFqeEpYKuWLh8n2gWfD30+uCMR1fA5rOowQilLq/SFGEqgg0vzJjUqKIqFGnyyaHWrAtVfX/kMM
	3uxHonuxEkVIE16uWYWsJ2nlvPF9hvEUkMya5yXOBxsbPbx/TCZPWFPmjxNyRzBcP62niiXYAdw
	7KLG4YpOzOzACw6jeH85pRyLR2B32KI+Zl5ztnB1FlDP3+IGzOiXXFEdnCJsfmGIRklg2phUh9V
	ZqmagkU1slOT3mO4XuwGcEXN3ZJa3yPVsWOY7MWH9qYlZsXGzl/BK66UEx8SowCPGTo9k3P03d8
	Heno9/vsq0okMs3fO1oSA0nGjigf8Mb0mX8s6czF4PK7ycHXGATWhtY8OpelHyYtW0y1MUo+k/C
	DQ64cAFfz2mH04VEOYPnAM3aEHdA7SWMEdBre1wcttHIzatniumTRBrqPuct7DmIkDtkLUX5PpV
	9084EK6iCwh9cs8LwhtyVAKJIfaBKgmexThMrmhdOWvugCyzn1oWX2VxR7DXFGNaQtLTSs4zD5e
	dOD2JQtu1eTKY0dqAak5mhBjY5eozty5TIDGW6iDYeD
X-Received: by 2002:a05:690c:686:b0:8b5:ce8a:286b with SMTP id 00721157ae682-8b66063458cmr55060927b3.11.1796670310423;
        Mon, 07 Dec 2026 11:05:10 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66042fb79sm49269497b3.4.2026.12.07.11.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:09 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:08 -0800
Message-ID: <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
In-Reply-To: <cover.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/4] memcg: uncharge kmem folios with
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
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 7BD8612000C
X-Stat-Signature: c4sx5b6r5ppb6c1d34zhoq5ob3j5egcs
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796670311-680286
X-HE-Meta: U2FsdGVkX19YtS3gM8rXqLdRnWNaaa6YwZnCFJr4ImVODfyvTod/gVPyjptSyYwbyY6pCSGzV+Vs+iN5VUuN6Mv3GeFD/Bze49JcTTKmMqn/HqVFFsZqUYJnp3/1SkAv/mNSE0WXs/AjIqq10sqQG4a9ksIDUZPRNsBf88ke686FKQ4WJrxcnYcxMAvtHt1tVXLnhHmfcU7d4/isjuyDbDKTQQ4KkBzyQllR9BFka8SV8Iam8vUx4bJYwSUWjq+ItlksSOs5oRmiJJPNQm+cdppRPqoF9B/bUIp8PWMxvEUJ6lv0/tP8FOo/dm7KAedT+D5wrmiOkvQWbInty4pLTNDJxaiVQ932fBtpXTrgwIlDTmrlJ8SbzJpmjqgNmW8AiCrurHeBovLJDhkTxzHK/IPGFeXcFAjxH1poE/NrUA86tqhX9lLis5Iab4Da+sJFmfu9xQfIHYmbD2+qMq+YzYv2HeIgQgWAbpMmgYwrw1qEyEZevH25mof6XccBTL7v9FkpgnL8/Dkhg+raqeNNDS5/xpdI/HGxIKkzb6pzUlyfYH54cNBa/2lY3FgsuRq/q02nJbvb/P9iH/svXQkSNljZPkMWVfmuY+YIjZxostO0AK/pe/GQdruaL5VKnOE7dW0/hSWNYr+rqAw9qiC3zGDvDH5AXdADj/yB3V5XSb3CEbiSXrmgQbmDQKGUcAEwrPf0Zi4MjWid/Q8jOj6tJZc/PbAJ0bIHlA/TOd0VWe2n8GD+PNlnb+1Ctur1ginUMsXzem6PcBjaOh4AaX1j7+DaGv/jK+r/G9acD2nN8qeuuRBJnEwdGxXYm7FF/4LFgFdgE1u8RExGzad4ImjsRKEUFvtW3MQ5GHLwEde23LnG/Z9B2l5NkavK5z7XwGYaFmC1rRWO+Irji0Y8VamEyMvXosuX//hn8Ld/oC+g14sojei4PBRW5Cdy5xbZhJzNWcNtvfSNr4Vi5GwilNp
 yqnzNMtf
 ou+JzgOg6NyWT1s913yb+0Iy33gaxHT2zacX9wnI3HurWiNqMZczV4rDV1WIQe46tjlxUTqvpdWkFaxvxPKhC2ioJZiZIEh3FwPX6BbjK6Cx17NGVyKp/1ByIhJja7/0q7mQbRYNii0KlVx+uRMyGfy8zbT2qXL6erc6VqhDXa3I0DzvU7DLOMQY2Y7qXbwW+u+6mBcyU8EPKToX21XMMhySPp2mnrIsPoCafOKQI+pSZhyEu2ykO325D5TZ5uuIoS2/skPe5V9JtI8+EaExL9DHZaQx2eEbs4khEG0W8O0HvZZAqRiLmAqPaQb8FJpGmgFmJSIHHu1OlNWzT04p4LiZWoCXbpZIY39qL9bfzlofxfzYZA8ofwJma93/r06PaRzy/uz7bRBqOSG6Lw1L3Efx0rGU4NEyFOU7V/WY54YLJrxl7mlBO4sBh6E36oqxazNd3/ueRZcoqWnvepQo5at/+YqxV1c9v+VcoK6Cy5Eqskpp4nvL8josPiY2LWOLjD2zPZP2gJrTu94x/KZctbbI/yBJZ6frmGLTJAZ8xeukJyEJp20tXeHoa0FT/Y2wK6X3pMNFPc7mBKxIpFUBizqbWH+Cf4vYx0u1w3k0Z7QBkrkBY30Bd2B0MOtdsJh6OCJjWhlzw+rfRMkpm+LqZxQcDfocmKy8Y614+uZNQ706YnsS+Ov3ITU0+slyIHon1u39sqwPD2Dd6eD0ttXFcwFgoxVylsVk8Gt4GiPBo53krdEfdj6d6/hTSCtZn6sbP7YINhAraG5NMf2Q=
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


