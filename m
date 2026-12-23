Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DCA34606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 10:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwxO9XqX
Received: by kanga.kvack.org (Postfix)
	id 079776B05B4; Wed, 23 Dec 2026 05:36:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 029566B05B5; Wed, 23 Dec 2026 05:36:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E5B816B05B6; Wed, 23 Dec 2026 05:36:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C75986B05B4
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:36:58 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4DEF9806C6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:36:58 +0000 (UTC)
X-FDA: 85574894916.08.F9ACB2E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id AA01740002
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:36:56 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FwxO9XqX;
	spf=pass (imf11.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798022216;
	b=oBUFTCDSJg2T1gcU5Db/HLxvmjSi0Wrcc1fC9WJHVlj3V0yagbhecTSSnt3pH8ZmpTNcx+
	cXtHMNRAyHS7ftzcDIv/+Zs3ZOBxAGkiyHOONQQhj+dj2mq2qebPPgt3QJHgndMTA4Vpcy
	KwL9ymfOM36r4h8N8FeaGlrYpInsLrM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798022216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kcGwJz8g0kMUrOHSs5YupJiKKkdy/QZ1H0U3B1h93nY=;
	b=Nm77nhqL7TXQ8L1hCuEI7/L5vVCwMrRWBJlbCiTK3N4phbXE6zqZqczGOuGBAsrGM0HQLI
	ugaxwq4kGF6WN9R7UkRh77cDWiJy8jU2ZvlSG39F6hDGI/elGzBxV46ZUad77ZDb2V3c/H
	m/fdCLGC9+OPOnFy6Og00PmKEwAUs2g=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FwxO9XqX;
	spf=pass (imf11.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 13328443BD;
	Wed, 23 Dec 2026 10:36:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DA951F000D9;
	Wed, 23 Dec 2026 10:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022215;
	bh=kcGwJz8g0kMUrOHSs5YupJiKKkdy/QZ1H0U3B1h93nY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=FwxO9XqXjQeuZiFMaakYrzqfD0pID7qqZ3sBnau5gnJiE87CJUprW3oGQ7vnKtQ6c
	 /b3XmZGtvxxKYMECIslFy2od01YwF+Dg48+GeocwWI+RC+O2yQ1kjTjI1spncn63ec
	 SKbtyzQwTR+5EAdNzCSvsGl3SjsxTExFlb0/i7GK2IEAS0FX2/gIPxQW/2neMVNycq
	 7NCn6sSlNlF+8CkQhDoEXb9FGBFdTUHWKvka6frS/gW5wwOe/PCmcti4Zg3dHL8qwk
	 Qq3zu1tA2k+SC0a5UlT6UkU4EDu7agAwEo0qzXLLQ0gCn7QDb0YddypyR36oSPzUMF
	 2YSCoFmVM8HPA==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>,
	media-ci@linuxtv.org
Subject: Re: [PATCH v12 36/37] dma-buf: system_heap: Allocate shared buffers
 using CoCo shared memory allocator
In-Reply-To: <sashiko-outbox-274562@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-37-aneesh.kumar@kernel.org>
 <sashiko-outbox-274562@kernel.org>
Date: Wed, 23 Dec 2026 16:06:41 +0530
Message-ID: <yq5atsk4jnba.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: AA01740002
X-Rspam-User:
X-Stat-Signature: 43ipisa4qqq9gfzsjoroc1dt83491n9h
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798022216-975072
X-HE-Meta: U2FsdGVkX1/AzPT8GGD3SO75bCeUqSn8YWUWcdynmwvbHcLFm7yhcXKr6koEuEC0x3YfJz3QztEPEYRwDoucRaHSMxPEtnbmYwbEWSYhO5KcCSYui6lmsX3qyap/7p8AHAV9WNxB2kO3cHmq+Y7EnRiVXPuNX3mzT7sGJzj3N4aoNCwPRG7K+VoLPF8P0vsWpRnyR4TB87qAst2paKP+w/1JVQoSix5/Vt9KDeQTKbwjbXcNCyPhRlcqBpk9NXKJY6im2EiwPwhkkEC2Gp+a1KMHDrPfm1pFO6kz0G0RNZPsUs/8tuogRHCX2DyxNU1CfqpDeygp3A5nHY6f/oyD76LfSrVNg7W/gLatJv/H7KzyeoDmlXg04+VXivhL3lh+ZQRSMwgNYhvwd3VCD18ZtkUm6kfofygbhbjSB6Sp4fOBcETjZ0xYnTO8RqQZUv0zgtAk7Xd07CYqSI65jL4FfiHHrW/niuoq94AqDgAEGXlEtQSp61KEfCZyy577dxadevRhDo0HFcaLJvxZI8eu2H5hu7BJa/4va43Pvz/+NSxCRA7USLC/EXP0P3eBXavv8QeCc3unappSkdCC4qmXgissYRN8rw0iRLvASl2FIWvQas10omjpSIfYYzmL6UrzI6d7EjqG/hQ6M7h5/bKzhVTTIXdKTYp1SZFNzQUhY+BKNIF6uA6qlUoayaIYpXSXEv4GHAvS+9GU7Wf6S2iO+bTWfltLUghKLKSGKZzaKfCGiqGV2c7phwEKIqMVSGUmXpmWhK4+Wfa2VzBtbw53LaAZugpGS5jiWmHZF7+OOlTrBwYOieCx6+D4kuamoLhvbu7ckb8U5kxV132oRgzrVZ9G6TPLR5vLy/f/EUZSGpHQ5njRYiOANt8nXlHiap2LiaGJrrCzXHa2Rrv5N0q37VGFB/Am+HZqMz7n/b7DNdZF8/xnZBgGgxLi6aaHPfbG+gkB+Dyr9o3GkX0jLB4
 naTPfOC9
 urXz64uXgOEBDwmeya/U0JQZpaS9QxJBML/jvu2znAoDkdr9anuzgxl4CbDFiYAZMtzvlxvdGXgLiJ497kJ0zL49RKIjnS9zuVe+iiUXYjg7qsUnKED3qt1T7ZekYPQu78rLP21Hm+hU25UAeIO7VZD06VmWUS0bUPxkYOBop1G456nVFITl/QNgG1Lu7lySyuezYEeL0eYCUF3MbWD4pUG/tvavKH6nJBGQtqFGEg0zvKLpuMaJcq7f0f92ITCDKJMg7/Rn077jRo89Ez+HZmeBYQs7V64K0fyJk0RHeXHmpJtsa68NlRrr9Hx48v1Ih8O4d5BNv82a1ki31rkxtSTR90ggFxQkBWEEOcQ2dabyETaExHY2xUPBcv+FzTxYuLnbruaG5NJJyfhwo642r1/81qPZnHpXjj9mV8pjaJuwMLeQ64U+wgzr8cZWCxKxTHHq5cDinU3+OWoOpuaZcVCALaQN5gNhCtq+g76voNxw80dfxiTSjwfkNwQ+KY5PHS6ch
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:


 [ ... 65 lines skipped ... ] 

>
>> @@ -439,12 +429,14 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
>>  			goto free_buffer;
>>  		}
>>  
>> -		page = alloc_largest_available(size_remaining, max_order);
>> +		page = alloc_largest_available(size_remaining, max_order,
>> +					       cc_shared);
>>  		if (!page)
>>  			goto free_buffer;
>>  
>>  		list_add_tail(&page->lru, &pages);
>> -		size_remaining -= page_size(page);
>> +		/* Sharing-granule rounding can exceed the remaining buffer length. */
>> +		size_remaining -= min(size_remaining, page_size(page));
>>  		max_order = compound_order(page);
>>  		i++;
>>  	}
>
> [Severity: Low]
> Does setting max_order from compound_order(page) defeat the order-fallback
> latch when the sharing granule is larger than PAGE_SIZE?
>
> On a 64 KiB sharing-granule system with 4 KiB pages, when orders 8 and 4
> fail under fragmentation with HIGH_ORDER_GFP and order 0 succeeds with
> LOW_ORDER_GFP, alloc_cc_shared() returns an order-4 compound page.  That
> leaves max_order at 4 instead of 0, so every remaining chunk retries the
> failing HIGH_ORDER_GFP order-4 attempt before falling back to
> LOW_ORDER_GFP.  On a platform with a sharing granule of 1 MiB or larger,
> orders[0] and orders[1] also round to the same order with identical
> HIGH_ORDER_GFP flags and repeat on every chunk, contradicting the comment
> in alloc_largest_available().
>
> Latching max_order to the orders[] entry that succeeded rather than
> compound_order(page) would preserve the fallback behavior.
>

Updated as

 static struct page *alloc_largest_available(unsigned long size,
-		unsigned int max_order, bool cc_shared)
+		unsigned int *max_order, bool cc_shared)
 {
 	struct page *page;
 	int i;
@@ -368,7 +371,7 @@ static struct page *alloc_largest_available(unsigned long size,
 	for (i = 0; i < NUM_ORDERS; i++) {
 		if (size <  (PAGE_SIZE << orders[i]))
 			continue;
-		if (max_order < orders[i])
+		if (*max_order < orders[i])
 			continue;
 		flags = order_flags[i];
 		if (mem_accounting)
@@ -381,8 +384,14 @@ static struct page *alloc_largest_available(unsigned long size,
 		 * does not set __GFP_NORETRY.
 		 */
 		page = system_heap_alloc_order(orders[i], flags, cc_shared);
+		if (IS_ERR(page))
+			return page;
+
 		if (!page)
 			continue;
+
+		/* Keep the requested order, independent of allocator rounding. */
+		*max_order = orders[i];
 		return page;
 	}
 	return NULL;
@@ -429,15 +438,19 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 			goto free_buffer;
 		}
 
-		page = alloc_largest_available(size_remaining, max_order,
+		page = alloc_largest_available(size_remaining, &max_order,
 					       cc_shared);
+		if (IS_ERR(page)) {
+			ret = PTR_ERR(page);
+			goto free_buffer;
+		}
+
 		if (!page)
 			goto free_buffer;
 
 		list_add_tail(&page->lru, &pages);
 		/* Sharing-granule rounding can exceed the remaining buffer length. */
 		size_remaining -= min(size_remaining, page_size(page));
-		max_order = compound_order(page);
 		i++;
 	}
 



