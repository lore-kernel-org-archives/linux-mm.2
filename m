Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D824E606A339
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 03:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ChWFMtM4
Received: by kanga.kvack.org (Postfix)
	id C34F36B05B2; Wed,  2 Dec 2026 22:15:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BBEBF6B05B5; Wed,  2 Dec 2026 22:15:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A86106B05B6; Wed,  2 Dec 2026 22:15:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3DA906B05B2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 22:15:08 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 049E61A0195
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:15:05 +0000 (UTC)
X-FDA: 85501205412.23.79C832A
Received: from mta0.migadu.com (out-79.mta0.migadu.com [91.218.175.79])
	by imf17.hostedemail.com (Postfix) with ESMTP id 802B440008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:15:01 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ChWFMtM4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.79 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796267704;
	b=70d/1tbBy4jCW91x/mVP60iBRq+GsyLxjtR4Iuy6Us2k3/hhLPYRjedazcZWU3QwQE78TG
	6YmwhiY0ao6RMz7NNqJ147KtuzYx4gnVSOGj1tW5FeA/a7T++SyE4UHvh8qShzz2YiDWdw
	iqVwaUYXvc42Sv2mnYH+nFcyDmGI5w4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796267704;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/nQWXXk+wjHHxlnVHtb2MEz0qUmRq45jB7dqP6+rpkY=;
	b=8akA+ZLvojQFKNIKXi5LYMWwXkODXIhzeamZ1A5xtTR+R3U6lUW6N1LOu1zstiNI0L8tRz
	yELsVfp5xmhMxVhiYl5S3xm/3JGf1MUiiSl3KNoOba+qnZuFY65Ew4qImQQ+6MI3Ss3dtO
	lybCR6WgSfmgQUKlvWxzYuK+btfMUxA=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ChWFMtM4;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf17.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.79 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=CMMY9FVNtW3JeEL1DPoShoMZp4vzhYmU7Uteq0wremk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796267700; v=1; x=1796872500;
 b=ChWFMtM4Y7lUQknobUxtA4m9ftSXFENfaO0MX/wYt0RPSWptyjIGYctkVAznYj7RWpy80+VC
 x5F6CXbSEG9/qKHZnaduTVKh2OuVFYVq/vkwX5URsh5TFFZRqCDszhw4pbvyKvPVuYwsYS9jLOr
 FfoyFe4Ms/iM/7wTp8438bss=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 9f9d45ed4135bf45;
	Thu, 03 Dec 2026 03:14:59 +0000
X-Mizu-Trace-ID: 9f9d45ed4135bf45
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] mm: use softleaf_migration_mkreadable() in
 change_protection()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <1b920241d08ed3c39c2cd19a5507529bb3af95a2.1796187429.git.chris@chrisdown.name>
Date: Thu, 3 Dec 2026 11:14:41 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Vlastimil Babka <vbabka@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Tal Zussman <tz2294@columbia.edu>
Content-Transfer-Encoding: 7bit
Message-Id: <9E9DEA08-88A6-4C5F-AED8-B2DA1F8B6472@linux.dev>
References: <1b920241d08ed3c39c2cd19a5507529bb3af95a2.1796187429.git.chris@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Stat-Signature: z17awwnq4t4zqpj3es78yer5imnudtes
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 802B440008
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796267701-737250
X-HE-Meta: U2FsdGVkX1/CosMAO5U2TFVJjH7KhSBHTvzRmpZvNLwUfy+BSgwKteJWdCD1UQhSMfMns1G3qcFDKWpbExUAF3o279kRYTPTVGijP5SbNVnEjgv4lJWog7MH8WfuGWs4f1Od5OZEmRdVn1xqRfSNp1R8EVEh0IVU0ny4ur2gKl7x37ooN99eK9gVi/6moThEUFGiUrtNfnIJbjwgfJfRjq5cCRew5FKMQClIinYhpcxymfGzU2LtgYM73xyHXLEWJtjfwfv5ApVKRS1TwxmQfRFzVMifys85oxjMtH49cziPKCRUBSgKY+yW0zD4j10Pxd9ZGRwPVguvVFdsWv8iAMFIB5Sf5wfpF5EioIDglChWUlQV8WDQh1Q95gyNdwJKXmvuAYBZkvWGnEH92Yx7nriz6p6/zR+UT3gja+NOHO7EEv6+N39BwSpCYCwbmtFvOTi1/LcNR/TAQoYqgim1bf9rtfPkHPxHkkgiERbw82hYqbDoHUEetwXMnFTGLNDrlWIOxanoxHQ9pAbSg8VAaMv0NWS1Fcvh+o4gSvlMh+itMMh5IA/V/trwOR8/uHgG9PdzCebYLYWi/16PEETw0W56P1IKz3OqhJrkEZNzQa0e4vhHKDfou+mYojmPrZX7zp4Htdw8z0Xwb9iHVwJQzGGXj1LXQtbKhhPbMWMaFLnQh0C9kqkUGWHVeYqU6HrjcatbToCQB2rkecBLgn3lLOk8pU0CAuFpu+wvI23QtC0t80b3wN+6dYYxBLDIn7qlmSxJ5w5+Kw4qzgg36dsdvm6M8MQRiWpQl/cBdK2QewsLg+CKaFO4CcG3AmqHFt8kzlyCxD6jJzUkzV9qf66be6yERIxeIa6ZgIVmkZWZMkb9Mk9nJ2J9wM16bcyyl/gWtSzYvMj3lL8T0TLAqcAgeLMk9Gnd58nZWUdVLXXTHFEIBgQSeLncPwflSUC3aRMUvxtjAA05o9UW8aIcXQ5
 IyfYHX4v
 9Pwt1oJ/ynV93zPDQPKS1YWBFdd+hc6mIcylhNGTwPQEYY69LotDBJL5RZn+xZa4zzFU+YUKLPoa7wzw5ukQWCSzIYpJT1+1Lvza+LYv/E2egKFBPR5/3tR7MINn+ZGCHufYjVXFUoz64C6eiU+hAPod3vHKj0jI4GLYx6FMSzPZhchZvYRa9Xc7WNgP0Dk6jByWCbhuSkYrUBRwmYVtrPNLsymIxnT0YoZZk2Q/wacLOcF3ZkvkIXQmH7dEhDQvG+Xgi4FnbwXqRxu/S9C6YKHeSWdgYDxWeCM7yWm92FCs/NVbcyIlyRd49vLhZFodKIXB6AUXmuPZEj9/d9dA1dhO30Si8+qUWpQRNO+U5DGy2wKdIoJFLp0iW+ckr0Q+m2of7UUVtnDJGv0VCneXrrityy8wMPHQpj+CiV3EBvzFCU/xEDxdisHpU9DTBgpt6I5/kKFEBeLIZgXAVa1yAgMdqmfj2G/lqQCXek/lokmRinDSD+A7hAg4ODyOQ0mhGA0LKA04vc4FsMC9OSRgfDg0teP/o3WcFJqfZFB3P2o4d/8Iw2Ol5o0RwvJcvw81h6AfjmjtJOcXmgPg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 2, 2026, at 12:59, Chris Down <chris@chrisdown.name> wrote:
> 
> change_protection() downgrades a writable migration entry to a readable
> one in change_softleaf_pte(), change_non_present_huge_pmd() and
> hugetlb_change_protection(). Each of them open codes the same choice:
> the new entry is readable exclusive if the folio is anonymous, since a
> writable anon migration entry implies AnonExclusive, and plain readable
> otherwise.
> 
> PAGEMAP_SCAN's write-protect path needed the same downgrade, so
> softleaf_migration_mkreadable() was added to leafops.h for it. Let's use
> it in change_protection() too. Each site still handles the soft-dirty
> and uffd bits itself as before. hugetlb_change_protection() only looked
> up the folio for this choice, so its local goes away.
> 
> The other places that choose between readable exclusive and readable
> migration entries, such as try_to_migrate_one() and
> __split_huge_pmd_locked(), carry over the exclusive state of the page or
> of the old entry rather than downgrade a writable one, so they are left
> alone.
> 
> No functional change intended.
> 
> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Nive cleanup.

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

THanks.


