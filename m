Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94A4D606A32D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iwd4oa63
Received: by kanga.kvack.org (Postfix)
	id 8F5336B07F9; Thu, 10 Dec 2026 07:21:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8CBBE6B07FB; Thu, 10 Dec 2026 07:21:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E2FF6B07FC; Thu, 10 Dec 2026 07:21:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 5FAF96B07F9
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:21:04 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id F066AA0706
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:21:03 +0000 (UTC)
X-FDA: 85527982806.09.228BEA7
Received: from mta0.migadu.com (out-184.mta0.migadu.com [91.218.175.184])
	by imf23.hostedemail.com (Postfix) with ESMTP id C244B140010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:21:01 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iwd4oa63;
	spf=pass (imf23.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.184 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796905262;
	b=LOJsuv8oV7NyHDxM84B+oydX0fo8dvBDN83L0ATTELQVdL0iFwTx0fCJwFjOE0bgy5cZHt
	QcsjgcMJTAFArkcUjG5jANXJGg80FCNBU0JWHQSxN9lsqPwVlIM4LebkrEdUav6nnErjrq
	6nZI2qi05yDQTDh17OxA/AnWbWiPges=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796905262;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YWxTQ4PFvd3ik2/KeakHsfTdVKyZ6NkkGtq261KlH3I=;
	b=nIqbbS6sozEYM6qGb0mKAiDBI1u84JnS+8F98SNJ4hsxD3xAY3o8+OhaMsYQOcl3cQsM4A
	aki9ctzGKUnRc/deC/a2a0F6VLh+fh9Ok+aEEfEiVKcaQq76hsLVfgo4FHcRQ8fEDh6qim
	YFxzbOE7MpuLmnRW6ju8fHfeJmiFEJA=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=iwd4oa63;
	spf=pass (imf23.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.184 as permitted sender) smtp.mailfrom=muchun.song@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Yw2RNduQY76cuaAucLK0+u+CPdkOn3OJ4qYvByOUmmQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796905260; v=1; x=1797510060;
 b=iwd4oa634da7RAS9QDWPYMbkghZSglTwlmpVY4P3GoBXOJAYq6+YncEeeB3zJRikw7hwc8C6
 AYmwp8i9h0mqx6NvrzvGomtPTwJP+fGzc+cpTp4w6DuiriNMPwxxbetAVr4flQFiBZSwpSCO9VK
 alUsyl+gJutx+DAN+xQQuGW4=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id aae1dd296feaeca8;
	Thu, 10 Dec 2026 12:21:00 +0000
X-Mizu-Trace-ID: aae1dd296feaeca8
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 5/7] mm/hugetlb_vmemmap: add hooks for live kernel page
 table replacements
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210115613.2684136-6-hca@linux.ibm.com>
Date: Thu, 10 Dec 2026 20:20:38 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>,
 kasan-dev@googlegroups.com,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <7CF7BD0F-08E4-4C0D-88EC-5AD4009FFF1C@linux.dev>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261210115613.2684136-6-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspam-User:
X-Rspamd-Queue-Id: C244B140010
X-Rspamd-Server: rspam03
X-Stat-Signature: rmzo8yyhmcmjcc1c6np9wqztsekc65a7
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796905261-280351
X-HE-Meta: U2FsdGVkX186MewkuH9ByLrGIHz7DwY2HSG9rQTk7Lpom7dgJOE1jHQaYTf1OTOklBWUIYm294NXvp87EGMHJNzs0PvK5JvfUgLi1o4XwhIY58P8v57vPAGtbH6lhujO+K/VRwRMGzrqZNk72yzxFaXO3TnpISZNUe6aF1dfutFg2+I2doFj9kf+lhyEbNBclgfSJKSaNzm6IkhAtuZCXycETrboLnmL1vpS9mr2Bmrj6NhZgmOfhNItpMMngNgHvPoie6F+JCyyPD5HIJxCskYyCow5jQMZegzL144tOLDhEDjMJ3ZpsTak/6WADP50Kj67kLx5U72Rqd4BTn6bHzfjI1nqTL9JawLZO/AlEm+kyC8tik7W5w4FThwg8htjq5weJtotIh6+hgeFX0TXZfbGNqaNWG82GA17MSk/xzu0uD+qC0bDImFbELa/N5EsPDss1tyhcDYppko8K20CeVFEYZWjC61r4LKuXjvg46uHZEmqtO9aOUM7Vg5LRXhkhg80bGzSKcNFhoaKbK2QrAvkbxJz4AZ39W2ghCn3s+2gM8onsfzuexrEpFGWaq+ISjjULw4XdVbeAqUmer6J+Zo6JqzvkdTa/xEqos3QYiUDaNsH5M/Bgm3yx81HHcBd3XcpISOMrfYhqSTCbjM7qIJoLmfqJ0BnE8+vBJdsaGe7NX2FL9Qs9vW3D7TsTXEoMbpdl1biHUrZ/1wNfg46J1TP5PLVwH9H+3R0cy/aLCmXo+MZIJDLkRKUu9FGSMGuUQf0JEIT8HJERfCWd+0duNYdNMbHPmrZgZCY29yWzdwVZSRyiIWNQ6LAetVwa3Qai8C2HNYBuzNyYYDb9CYMw7Q9VQDfCkhGQpa78QDYhUAjK7CUakX9yAqmSk+GSw/i26LVb77/ZTaUAFqnpBeh4Qxv0+zvc85kV0sY1cFMooFq1ob/E302fEuMM5IPbBWX7S4daY55rqKlf2XfZN6
 czTKS+l0
 Q2Qgi8ZYUfCby7kTOfGndM3WaTOAzhdV2A6Gwv5VS4v9Tvhsyn8Ipp8gCzIxw2YD9GkIGa3j6IZd0++eVxS9zoRFMMWT0bRe0bYvyP7IersJcHJnnrsqfsAS67h0kUnhp98ADZPUb4oYv1nnoRLFm+IADXCDjB4kY8P5Uke/pdFcOqA89AwRwSsePz+2Bh+4fja2HlYI0o4SCBrQKvcSMFDX/83nL0HzVO8j/smll5zjtrEUGehtnTxL36vz9m8PJZDtby3DHTT474mPwu9jaxbKvi5UKGp8C8atj1vyrBDGEsrVppAQOya9vaPh1e9VoaDiXWlEsCSiGecv6bnmUio7MHOpMamlscKmZClQq4qNjdhBJLHxUEWQVe2ZqY3KZ6uron3k4uB6maJDAbWveqi14P12/YA1KG1aBKUaOYhLrk0emRLS7L0srHCfJCs5WVEq23x3iTgG1182VzyvmDP0jBFoL2rRbUWm2pRSh4VddbTh/0jxBvisFXNWPgo+amjUFl7AY8OZVuKEHPZdCgYUE27Lxbwts7neVTPM61BTEEDc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 10, 2026, at 19:56, Heiko Carstens <hca@linux.ibm.com> wrote:
> 
> The HVO code replaces live kernel (init_mm) page table entries when
> splitting huge PMDs or remapping/restoring vmemmap PTEs.
> 
> Currently this is done via pmd_populate_kernel() and set_pte_at().
> However, architectures that do not permit direct valid-to-valid page table
> entry transitions need to perform the replacements differently, e.g. by
> using special instructions.
> 
> Introduce overridable vmemmap_update_pmd() and vmemmap_update_pte()
> helpers for this purpose. The default implementations preserve existing
> behaviour.
> 
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.


