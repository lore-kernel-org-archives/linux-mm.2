Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DAF34606A32C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZCDwVvwe
Received: by kanga.kvack.org (Postfix)
	id A098D6B00EF; Wed,  2 Dec 2026 21:07:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9BA9E6B05B1; Wed,  2 Dec 2026 21:07:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D0876B05B8; Wed,  2 Dec 2026 21:07:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 629EA6B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:07:26 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D31ED404EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:07:25 +0000 (UTC)
X-FDA: 85501034850.29.A37EEF2
Received: from mta0.migadu.com (out-90.mta0.migadu.com [91.218.175.90])
	by imf05.hostedemail.com (Postfix) with ESMTP id DC3FD100004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:07:23 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZCDwVvwe;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.90 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796263644;
	b=s0POGxLoPmUw6MHH4Q01kilOU1Iw4k9Po3etmbTTq6OLjT9HlRacrYukW2TsVftdum9J6F
	C1yq68gP1PlFf4ovkSI6fox00j0x4LWQBCZ1fmCHx6ZJH0rKf0rdNxS0w8E+E4Ic42z0eu
	oJcJfW3xJru5aYNamdoQhs2rdSNVbb0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796263644;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VkgtPgv5ibP5hDS2o1C/7oMKg+gpOrw+PEn3V//LTAY=;
	b=ZcTOKKIeYWcriePQ9YWaQQqjf7+7uIBv5D+ID4Ti5IoVcNl0nHcFgmM5Qqj1SU+rmj/NCC
	zgLy/GNnVj8XYe8tYkE2oPnxrGoof5t11GyXr6oYgAc3wJa4YG++4x+0JM2xNPRqAWpcgD
	lcy6hs0V5S5bN/LZDFUY1I7ej5lQl9U=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ZCDwVvwe;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf05.hostedemail.com: domain of muchun.song@linux.dev designates 91.218.175.90 as permitted sender) smtp.mailfrom=muchun.song@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=j2fWCnWsBNHTGuQOirL41bwZYGMx4dj3G84jRdLfxZI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796263642; v=1; x=1796868442;
 b=ZCDwVvweEWb6cn1WvJDYbRMGr0fgAbmJePmpQ2dmNDXPw+7fIVQyqUyx7gK9Z1kcVVcWgq51
 UtvvTxEipFGTkdDtxovn/5zTIQ0nocww+HSrCUSlgHj9896qQ/4X/xw07klNkTydFHqqQ/T86V2
 xEuLKOCcM/YXlzR4H4hUOlUo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 06f4d182655c6178;
	Thu, 03 Dec 2026 02:07:22 +0000
X-Mizu-Trace-ID: 06f4d182655c6178
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 0/7] mm: Generalize HVO vmemmap population
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <axCiBtE_UXTe4_Mb@chrisdown.name>
Date: Thu, 3 Dec 2026 10:07:07 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 David Hildenbrand <david@kernel.org>,
 Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>,
 Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>,
 linux-mm@kvack.org,
 linuxppc-dev@lists.ozlabs.org
Content-Transfer-Encoding: 7bit
Message-Id: <6F0D4CC4-B4F6-48F2-9284-1AD3C1AEED55@linux.dev>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
 <axCiBtE_UXTe4_Mb@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: DC3FD100004
X-Rspam-User:
X-Stat-Signature: 6ddfd6ixts8kx9t65r6gqzgn99fhs1az
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796263643-793818
X-HE-Meta: U2FsdGVkX1/Mguu0h7i3NZTM4fnitbI7ODmaOwg3e4gugFTubQOFHiRhEGXjd4BJK7UiArPUfSdWKNO6pI4E/ujkKq/uT4AYFbXWnKp3EqAb8Fm1aY52fjJI5lEg/JGcl0dBeYKfHG6dUpV/8OpHAgMzZMYgSaDbk/fcmZWR6zvc9/VtboCN5Ddmh9OYGUgpnVsurWY6utup5ZjHuapxiRn7rC7P5mnTGCJjNUS923UYuRChV7QkrYRi4kRM02ePvBM4jnb4uZrsRlYK712evXi8P2ZjZdpliW+N8asM/TouHASa/usxgWqKpWAyiopgtnCvn30cmlfJYQjQW70zu+wSQr5HjRTKP8xK38w/8S0qfiV+X3xY484Hehh9xXvt61ALXv16wfv+5N24FnlrjpnhA1FzPZmbYrPPdhOThjGSdHD7DoG1VL6/DWQtD2tMo+Eg/OFU/qrV0vRYoPtEWytlIX9ppqVf8BorEgSAATB31dHonzRSaRbfyKNVq3g4tzPqdmoPHkW6Trt3hu4pxxF3o/7lLVj7G4aaI3EUu6CHP2xMXJoa4cBx5jMCWuWEQ8eXiqMdkktHbZaQhfkqo7ZZ2DrO3ny2+tpd5oEmILy8078iSsbKkk4Nu7fy7JK6zojQhYk3ZK4YDrODTG89fq/kiGPMVZZTmnT1/Xb3XfdVxgZlCAYLRIaJxY1mLB9gExwMg/90Svy2Oy3k/ZSJUcq26enxYCy3zV0uVwpUBSB+1fBzVeBmhbL1c9bpt1sKv9JK+lJtBGu6SfZuEHk/a7EFiUVY/m8VLb3MDiDORyfY9alTd1jB1CW97p9p13yU+uLk7KcdCqV8U2juw+MHwwmkRzmMCCR2fApQ/yzxqHmfQTF5UHPQeM6QtUyeiW/zKh+9Ac91qGbi1gU4rzydEf8oVsu63ZSL1Cc0X6EHvYFWV5X6YKpNuDIMfrlcc6wKptWmCJsFqkiqiLIlcmS
 vbLdms0V
 XU6tK2KetCwOLj6WNSUt9nSURLdW8u1M3gUG6iuXyo5JM4u3m0ot99NrIwBr0BVycvQYF55tL6TBQatKiFDho91ikGsoTq3yR1V2LNdjl3FoSeg/Iz6IH3UAFpEUKEvtyNW5gq+z4rIOslV3gU8+jjpH0xuKQjQw0n3PU/7loRZ97DGF004zZLS1L8ULoVZ+yWIbxJvk1l5CdoLMZ1qoV0LRCeDtRK9RTQHez1EzrX1A9rQof+yCNpHnAddYYpyuC10LOLoBBMjHOm2GsPbIuR0qJhWlOW5f6BKNnchm/4+B2krpTAsfdBa1Gu4sOqXAjgyROz0pbaq9ihelhWZkN1U8ASPmWwMdAQhzgYyQTFL7ewVJ8xldbFqRIGJF5aksm0d8q2OoMEU1iC7/9p7zCpuLNERNQTB2LYG1EKLbw40dVei4EwxQf/Ls6oWNMzIVfzNpJffFfJyX2saQwLB/VjP7ETcLl/HUZiiAnJ1P/VzakwOiQCwwH4vkMGouNZXgMucpoAqG5Z2mjUqDLMuicObi3/2lsmGONXWcbAuW1sWiSQVI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On Dec 3, 2026, at 06:56, Chris Down <chris@chrisdown.name> wrote:
> 
> Hi Muchun,

Hi,

> 
> Thanks, this looks good, and it's nice to see the powerpc copy of the HVO
> walk go away.
> 
> I ran the series on x86 with device DAX at 2M and 1G alignment and with a
> boot-time 1G hugetlb page using HVO. The runtime vmemmap PTE tables are
> now constructed page tables, they are all freed again when the namespace
> is reconfigured, and KASAN and DEBUG_VM didn't show anything amiss.
> 
> For the series:
> 
> Reviewed-by: Chris Down <chris@chrisdown.name>

Really thanks for reviewing

> 
> For patches 1-3:
> 
> Tested-by: Chris Down <chris@chrisdown.name>

and testing.

Thanks,
Muchun

> 
> Chris


