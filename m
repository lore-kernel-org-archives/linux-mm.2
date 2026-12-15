Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 987DF606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 03:06:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=YlE+w1a+
Received: by kanga.kvack.org (Postfix)
	id 98ADE6B05D8; Mon, 14 Dec 2026 22:06:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 960626B05DA; Mon, 14 Dec 2026 22:06:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84FB56B05DB; Mon, 14 Dec 2026 22:06:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 591B76B05D8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 22:06:15 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0CA111A0461
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:06:14 +0000 (UTC)
X-FDA: 85544728668.18.89D64FE
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	by imf28.hostedemail.com (Postfix) with ESMTP id 376A3C000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 03:06:12 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=YlE+w1a+;
	spf=pass (imf28.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.181 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797303972;
	b=uHs7cVlRkamzM5CKh2UV2u1y/Y4O5WLHRBKwsY4bdsAexWaezs361iD/A4vD/uhtCiAfUO
	fdhOmBQQaFeYssLCjHB9xxTY4qdc8W3tK20iBserFTBQFhigTBuqK5QnLxwJPjIMWse+wk
	X12VW7zUgn9qZRb+fc9CvJANITALOTg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797303972;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=64fZCjfAs+Mz0n6Ntrxm7PCK/C/y/WUdFLp7pdrTqUs=;
	b=NbRg+w1YnituwVMDtZYQApFpZxfikUKMSuLPMEjCbB5vzjx5NJDxhw7UCO5KvViHZRDNYV
	pvwbSOSAsatb6sGT2Nxh7GutJCCloleGrW369uAPqcVdZ8wjt+sqKTtG5crJHOynXd7lTs
	8cJvGHZtzp/+XC9o3fwMk/M48rPsauY=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=YlE+w1a+;
	spf=pass (imf28.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.181 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a3a7cb097so446540eec.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797303971; x=1797908771; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=64fZCjfAs+Mz0n6Ntrxm7PCK/C/y/WUdFLp7pdrTqUs=;
        b=YlE+w1a+rKd/YcJAJmY+JRvwBdI8wkVha+O+Zh4nyPdZDyzBZ5lSV+AN6MvDxkSJBa
         AhP+EnTJu9eMvZC36IOmK6yL72EjP7IC/WLc4h+TOgoQD0Y1sawjLu9DsosU5aKrjX6y
         n1i8bQPh0dY599PMbBCHAvTDh54QISiMatyLI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303971; x=1797908771;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=64fZCjfAs+Mz0n6Ntrxm7PCK/C/y/WUdFLp7pdrTqUs=;
        b=P17DTgVHg2oj/amkMEI/VfhndhN7JWArUd00yGrDGMWH4jxCmEhacEt7JgVywfTT8S
         fB7C74HIl8pVxdrzSKZIq5tnBXqx9y9t3J6Tds7OXWB+/XJJWpigcZGvvg7GuGWSRWtm
         sZK/1BRhADJVecU7iLIm3kZsrfmzia0o5mEawCBGSlECG7nEpJuA31Ec9XJ64aXgCXiY
         DnfgrAx84u/dYYyx2k+yYApDxOPLyWR+ACXpa7rB62QN64zqJlqE+mlGdm8aPzp7S0m8
         Ktq/m4OZm9qeSmHqfZFbYREqwlPthbTdyXFJyhiIDpULZV16Ur4YP9w3bx59qA9Vokbj
         ozOw==
X-Forwarded-Encrypted: i=1; AL+hErGqcPSEuVs1U9aOMJC2joc7W6uxawbBt+FSDvtSAMIReljwwo/evQMMfFBvmVtih+m8qnX8xUB6DQ==@kvack.org
X-Gm-Message-State: AB4q+uHsPtx7f+gHT22R7AWL/dYYg0wc1WKt/iu5qVGWciSHX0J5o2yB
	V1qFOMQxtzySQzb4SQFgSqnkGsbTj9wuxKvgFI5WtNUhi7b/xXk1ASZa0mRmF7RrVg==
X-Gm-Gg: AZFdTZeAiOFBRCNquuyflLyBSP1pd46Fy15LlXj+5/WL/td9H7TkyPfQ58NezjgKhmb
	YDg0SBx7mrBX4jcDpvjp7tSXPM/5mHIfQSMzGamJvZ5UUX4rfdB/70aKAYqinlpfQNt5UhTKeQQ
	YGNJyH+P7Oia/GbzMvR0WJPuGzp9eldnBGeU01i3ntthTM94exkim4b0NcIAzS4GQDWXr1GHRw6
	UGrfjDeGItCEzzcpRQsg7rYZse88Kffug/La4weZVbpfMru5QGZw/+t9gDzzV3TA64+zqi09YjF
	v8zLHx6xBnWwvm2ezCUUVZvO+gk6+OTCmJfJmhD8F4ik7P4RcRNMDI9X8E08OyOAjmA3cDDVJqE
	Kh/EeFEphENT0+m50KpWVnmwpS66I1S5+1qVkIXGZqONwOQg4YiWz3/zfms8vATzYxE2Uan6sO3
	sQiEKwSUn14XPIgq/eecLn9WWklxRgp/1jgD/bmUgskFycPlDdPI/VhfspuDGpPIDrffh4mx58u
	FVxPVgz+c8uajCVQm/dVjyWWYkkxJpyYjaxzfCh6a/2ocPzCWSHEoef/ftLitV9BX0UrZhV+YH6
	7dddAd92sO+0yCMjp9wFiTVcdErz84wa3Gx0zMni43BlzPkFcX35KNglSyib1HPLTOeb
X-Received: by 2002:a05:7301:5f04:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38a4074c756mr960502eec.4.1797303970539;
        Mon, 14 Dec 2026 19:06:10 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:89e:a6cf:70c2:445f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a64d9dsm1340593eec.23.2026.12.14.19.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:06:10 -0800 (PST)
Date: Tue, 15 Dec 2026 12:06:06 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Minchan Kim <minchan@kernel.org>, linux-mm@kvack.org, 
	Huacai Chen <chenhuacai@kernel.org>
Subject: Re: [PATCH] mm/zsmalloc: pin the module once its movable_ops are
 registered
Message-ID: <ayCuR5HoHjQo0Gn_@google.com>
References: <43b2b2de2be74de98e7759cc2ab0ed8a.1@linux-foundation.org>
 <21078f44-99c1-49ef-ab2d-2c74f1d98e5e@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <21078f44-99c1-49ef-ab2d-2c74f1d98e5e@kernel.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 376A3C000B
X-Stat-Signature: 4hamexj5wdmh1drzyaao8h48kkktx6zq
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797303972-445793
X-HE-Meta: U2FsdGVkX1+JxLAsWf8jdk7tK39aZbVYQxiRZwEbg3+NeN7G411EOsidHUkOwcfFiT/WCX+TxjFgQqa2C6CtmEgG32knbMhZxjPd6lfKEOqCeyw8YOx0onJJhHJzg6JW3D7upjGL/xo1vwa9nCIR5hDHQLPpK9bNEnK0hIix69kgw1omE+fIeW7dHnzgAcg0MDEUiAyV2GdueeN2IJPzq3sN6AV69/xa6MhmowSlV2KgqW1HGANvUTpqbOhD0MyoqAU42a36x0kO2q+NcsUdJP/6gRjCnm1UXfT0sMewNaxiGAmKWDNP+ygfhrSdpkOk5U4odpgtRg39zLAwkC3OlcKx1GcK7lxPFtbk3E+Px/tj3IsO1Epb9U9yyRglJhWw9lIpmaTM46+bEVeuGpLyiZdcRegUn/Z2jrK0BtRcJaR9swzMBzY9hcMlV8qYrvt5VSyiR/O2ijC0xmMLq/GI1mu8DXaDxM4OymQAUIX++KyUjZrHsryxt1IWdeIDc3StKas7/RI4uKpLUYZpOFcI6RUcAq8A0lLdCA95jkd7IU+1+EK0zVqP9O4y8xC+W/DSJpupKBo2qwHyOB1zRIHTtSpPHai+gKCbgDYTDVOMzQmEQSm/GDiovIbbXyW3uSS+xbzv50q8h8me786SgCFh3J8ZJ1Y1y0le9hI/6C6ia5GmYf+1VxEU88YrkvlVpfFz2VGBTqogD3hdSAIrqHM1hzbva12kHgRak+XHduPy9gk3o7T7RL9CcJ0c6gr9ptyffmt65oQ6tRaEvFZhQK7cClqj3sq/NFpIvD/8+bIGt2Ya1mdw/2+155VcR654AlZeq8hjC0PPZ1MqaiavBC8LpryCI+xDv43iiuSiR4aPfd+Pg34W3gGwwUKnPYUCbeqLlNUOOHwzOlRhumUdbr3WuP7SbeDcZXPT+ba16cU5nb7NrjDKVpzgRzKrN2RLkuaYJckGPWl4VjR06dAdcR1
 HmZsuT1+
 SHl7tzyQDGYfYKvXFxasxdKAoflOzbpd+9otFjSlspC/Qy9yuTOa5hbQ6uMXJSRCzO46U73V/b+IhCQK8uEfcfXXBJ5LiCyB1pztk+gXOVltHfs5eIA7bcrB6XXuSxuh1JMiMi/SRv2il7s9vbSPUTGOGm7QyiC972y/Vw85CVZCJ4AwUJZqt3TYSqEgTrP7nvSgkUNd6zc0FVXzDXxWIKFcBLjvNpvhdEBu4Bm8pZmK1oc4kJpqy+vKdoGDUzhgpb3uT30Ji4KCqzzcx41bWqJGi4lnDTwlRUIfZRguzW5FmdjWtEM2EpJ4HulVnsBlx7D10RuwIWkdwnRhZXEHUxh1epHX2j6Cusd+lVUISA7J7fxdOYP+H9/fYoOFxAm6gLeYOziJb3exQyoFf+GQpJmVYqHcAocf/TKWJ8Z+L31uiNpXFGzt+SkhyNZG6VTWhTKKCEfiP4GasU+187Zum3a7oRGBEPiCz0CNf/RPeMDEOadiC3OZEouA5ayB7DTj/n5qIm5I0/pr6w9qvC4o3WiFrJ2zfP2Hs6InPF+5GteOJ1e7/7AqBRAoWCwvD8TH7/lfTuAgjxcFb+HXT5n8C0RNLeYKzzH4L/cXAAU38HzVB29CJ5DJIJ8nIrw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/14 11:50), David Hildenbrand (Arm) wrote:
> On 12/14/26 06:07, Andrew Morton wrote:
> > Unloading zsmalloc while compaction holds an isolated zsmalloc page can
> > crash the kernel.  zs_exit() unregisters zsmalloc's movable_ops, and then
> > putback_movable_ops_page() and migrate_movable_ops_page() call through a
> > NULL zsmalloc_movable_ops.  An isolated page can outlive its zspage and
> > its pool (zs_page_migrate() has a TODO about that), so unloading zram
> > first is no protection.
> 
> Dear lord. What is supposed to happen when we putback that page?
> 
> Really, this needs a proper fix, what you propose here is just a bandaid.

Something like this? (completely untested)

---

diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index c6cce7925b9b..1e835a140e46 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -11,9 +11,15 @@ typedef struct folio *new_folio_t(struct folio *folio, unsigned long private);
 typedef void free_folio_t(struct folio *folio, unsigned long private);
 
 struct migration_target_control;
+struct module;
 
 /**
  * struct movable_operations - Driver page migration
+ * @owner:
+ * Owning module for these operations (or NULL if built-in).  When non-NULL,
+ * migration core holds a module reference from isolation until the page is
+ * migrated or put back.
+ *
  * @isolate_page:
  * The VM calls this function to prepare the page to be moved.  The page
  * is locked and the driver should not unlock it.  The driver should
@@ -42,6 +48,7 @@ struct migration_target_control;
  * its own data structure.
  */
 struct movable_operations {
+	struct module *owner;
 	bool (*isolate_page)(struct page *, isolate_mode_t);
 	int (*migrate_page)(struct page *dst, struct page *src,
 			enum migrate_mode);
diff --git a/mm/migrate.c b/mm/migrate.c
index da41c092b19a..644d89beafd6 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -15,6 +15,8 @@
 
 #include <linux/migrate.h>
 #include <linux/export.h>
+#include <linux/module.h>
+#include <linux/rcupdate.h>
 #include <linux/swap.h>
 #include <linux/leafops.h>
 #include <linux/pagemap.h>
@@ -52,8 +54,8 @@
 #include "page_alloc.h"
 #include "swap.h"
 
-static const struct movable_operations *offline_movable_ops;
-static const struct movable_operations *zsmalloc_movable_ops;
+static const struct movable_operations __rcu *offline_movable_ops;
+static const struct movable_operations __rcu *zsmalloc_movable_ops;
 
 int set_movable_ops(const struct movable_operations *ops, enum pagetype type)
 {
@@ -63,18 +65,20 @@ int set_movable_ops(const struct movable_operations *ops, enum pagetype type)
 	 */
 	switch (type) {
 	case PGTY_offline:
-		if (offline_movable_ops && ops)
+		if (rcu_access_pointer(offline_movable_ops) && ops)
 			return -EBUSY;
-		offline_movable_ops = ops;
+		rcu_assign_pointer(offline_movable_ops, ops);
 		break;
 	case PGTY_zsmalloc:
-		if (zsmalloc_movable_ops && ops)
+		if (rcu_access_pointer(zsmalloc_movable_ops) && ops)
 			return -EBUSY;
-		zsmalloc_movable_ops = ops;
+		rcu_assign_pointer(zsmalloc_movable_ops, ops);
 		break;
 	default:
 		return -EINVAL;
 	}
+	if (!ops)
+		synchronize_rcu();
 	return 0;
 }
 EXPORT_SYMBOL_GPL(set_movable_ops);
@@ -87,12 +91,18 @@ static const struct movable_operations *page_movable_ops(struct page *page)
 	 * If we enable page migration for a page of a certain type by marking
 	 * it as movable, the page type must be sticky until the page gets freed
 	 * back to the buddy.
+	 *
+	 * Once isolated, isolate_movable_ops_page() holds a reference on
+	 * mops->owner until putback or successful migration completes, so the
+	 * registered ops cannot be unregistered while PageMovableOpsIsolated.
 	 */
 	if (PageOffline(page))
 		/* Only balloon page migration sets PageOffline pages movable. */
-		return offline_movable_ops;
+		return rcu_dereference_check(offline_movable_ops,
+					     PageMovableOpsIsolated(page));
 	if (PageZsmalloc(page))
-		return zsmalloc_movable_ops;
+		return rcu_dereference_check(zsmalloc_movable_ops,
+					     PageMovableOpsIsolated(page));
 
 	return NULL;
 }
@@ -161,12 +171,23 @@ bool isolate_movable_ops_page(struct page *page, isolate_mode_t mode)
 	if (PageMovableOpsIsolated(page))
 		goto out_no_isolated;
 
+	/*
+	 * The owning module may be unloading (or already unloaded while this
+	 * page stayed sticky under our folio refcount), so read mops under RCU
+	 * and pin mops->owner before calling into it.
+	 */
+	rcu_read_lock();
 	mops = page_movable_ops(page);
-	if (WARN_ON_ONCE(!mops))
+	if (!mops || !try_module_get(mops->owner)) {
+		rcu_read_unlock();
 		goto out_no_isolated;
+	}
+	rcu_read_unlock();
 
-	if (!mops->isolate_page(page, mode))
+	if (!mops->isolate_page(page, mode)) {
+		module_put(mops->owner);
 		goto out_no_isolated;
+	}
 
 	/* Driver shouldn't use the isolated flag */
 	VM_WARN_ON_ONCE_PAGE(PageMovableOpsIsolated(page), page);
@@ -198,14 +219,17 @@ static void putback_movable_ops_page(struct page *page)
 	 * folio dependencies will have to be removed.
 	 */
 	struct folio *folio = page_folio(page);
+	const struct movable_operations *mops;
 
 	VM_WARN_ON_ONCE_PAGE(!page_has_movable_ops(page), page);
 	VM_WARN_ON_ONCE_PAGE(!PageMovableOpsIsolated(page), page);
+	mops = page_movable_ops(page);
 	folio_lock(folio);
-	page_movable_ops(page)->putback_page(page);
+	mops->putback_page(page);
 	ClearPageMovableOpsIsolated(page);
 	folio_unlock(folio);
 	folio_put(folio);
+	module_put(mops->owner);
 }
 
 /**
@@ -237,13 +261,17 @@ static void putback_movable_ops_page(struct page *page)
 static int migrate_movable_ops_page(struct page *dst, struct page *src,
 		enum migrate_mode mode)
 {
+	const struct movable_operations *mops;
 	int rc;
 
 	VM_WARN_ON_ONCE_PAGE(!page_has_movable_ops(src), src);
 	VM_WARN_ON_ONCE_PAGE(!PageMovableOpsIsolated(src), src);
-	rc = page_movable_ops(src)->migrate_page(dst, src, mode);
-	if (!rc)
+	mops = page_movable_ops(src);
+	rc = mops->migrate_page(dst, src, mode);
+	if (!rc) {
 		ClearPageMovableOpsIsolated(src);
+		module_put(mops->owner);
+	}
 	return rc;
 }
 
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index a1b6161fd237..586d6c7e1051 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -1920,6 +1920,7 @@ static void zs_page_putback(struct page *page)
 }
 
 const struct movable_operations zsmalloc_mops = {
+	.owner = THIS_MODULE,
 	.isolate_page = zs_page_isolate,
 	.migrate_page = zs_page_migrate,
 	.putback_page = zs_page_putback,

