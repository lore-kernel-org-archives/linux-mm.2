Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B96E606A337
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 10:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjyCBlSr
Received: by kanga.kvack.org (Postfix)
	id 7F7A96B05B6; Wed, 23 Dec 2026 05:38:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7CF116B05B7; Wed, 23 Dec 2026 05:38:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6EA816B05B8; Wed, 23 Dec 2026 05:38:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 47D106B05B6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 05:38:38 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C8C5BA06C6
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:38:37 +0000 (UTC)
X-FDA: 85574899074.23.98103CD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 0ECDF1C0005
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 10:38:35 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GjyCBlSr;
	spf=pass (imf21.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798022316;
	b=aysyel8i3xk/MSF9U0dt0qu7xaEwnu5BN8S1RI4P7KvMBoyQYKllh0R1IH+ne/yIyCIrWR
	rhKxWTqzYMFjxF2/4EO2gLbIrnVTG4rvpOg46sjv86QpGFH2SRIYUpg33moF+G+CjWT5Ea
	iGCEVFbJIQsgvZlyb9VlFrFC0dHFxeY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798022316;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZhC3LTt61vIdt1YLO/Q1h/hdJzJ6U5fpZ+qtMAhqzfA=;
	b=RMbZJO/ryazoIp1E4sLRRln51i4i+f1J7/PnKwoUaUbLcYziyXE7xv3oKh3wOm6xxvE+9T
	ih8nC/pKGTH8Leyg75NLQJ4p/AEGXvX321Kl2PzYjITWRMv+o9NKwRL3PFwq82HSp2/U52
	/m3KqV/Pt5hSRnEXo9wClvlr3kQCIss=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GjyCBlSr;
	spf=pass (imf21.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 398804140F;
	Wed, 23 Dec 2026 10:38:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 417C01F000D9;
	Wed, 23 Dec 2026 10:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022315;
	bh=ZhC3LTt61vIdt1YLO/Q1h/hdJzJ6U5fpZ+qtMAhqzfA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=GjyCBlSrN4vBjVFU5bkn9TyS9rTjPjpG2b6uILU+qLTw5e4X9x/w0BoCK4NoZs9nZ
	 RkIASv2+JTtar68yvA76bCqSNRjnugCwloQLyY1zJKYZc/DefzRoY4zA08KRwwhhss
	 57a7+UA2Py7ptOVHczyD4KoR4ZFvkUJyn3pqa+3AgefQBeFELGCYghW2ifeenoCUYA
	 fnyYtfNh1YW4YYLY+iZEGUdhwKKttBmudSY/hNw44Wh1pMLWEOJjfhukCLFgYDw8FU
	 mysRKf3Z6CWD4N38Jqcd1m7gMmO8zvgpQf++rgKjnqb80zhON7Z6GYgJHlFgGJcXM/
	 UofAklboqY27Q==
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
Subject: Re: [PATCH v12 37/37] swiotlb: Make rounded early pool capacity
 allocatable
In-Reply-To: <sashiko-outbox-274563@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-38-aneesh.kumar@kernel.org>
 <sashiko-outbox-274563@kernel.org>
Date: Wed, 23 Dec 2026 16:08:21 +0530
Message-ID: <yq5aqzf8jn8i.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: jhzfucqkrq8umhhxeeiac93x1hzwr9ke
X-Rspam-User:
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0ECDF1C0005
X-Rspamd-Server: rspam01
X-HE-Tag: 1798022315-531171
X-HE-Meta: U2FsdGVkX19MUy98ByS/DG9T3h5BjKnfb1Dxv/9u7o4FdtMKWF76ox/k/4D4WhaHoUWP4oNeLAwBy05JFh/HDiyyhYovAQIb0LXSXm3wdG6oa+dQ+8eOtFhVsL7qtCanDPqnpOjwPWjFdjqnPEjMMqbhXQfF2+P+OvkdMQDQR21RuIXgvPa67cREmnozAl6T6fQ+rhC84PCcpaIfa0JYAj0LcYy156SiODt9AcitO8mlQCzsjuLDEo+BDkN1CYngGLWBv+cAbb92Qi8kGdZ/+zFHR/lbnNtoDq3PRgSBCMaaw3bO7gHF6ZncWErrS+ksXeBoKtKw+P6pedVCAw55iBbHPveqSoNLxgPLY3AZug4l4RqU0WWes0sCCe15qo+BYbXDp67TIop9fEeDTFbCXrBCtoE68xmEULhXrlAgMqBtvjU4JQtT+HJfRdePX9PMfgFbNxIyzfFMP58vdOwnfhNRtZQTz+lrRK6OQiKfcWmKDK6i1Nm2GOOMq89UWGGndF+c31yLTdJEdQRmKlyO63Ylqlw6jwPaxC2hmwsdUPFqG3Xs00d6x7WFgcbXHbetx31aAmBp/dX+KZtYARZ8OQ6eIBVqVKie5au4S4u3dhd8IA1BCirhmMARZ7Htrj87qImnkT8ak/FDT7q9HQfq5lMUb9/tgPMbX99glhP7Iq2kCeJH0PG6MymSPu4HpxTzXwoVc7HmbHzYmFiPSXZ0HjyIwjpTeb6kdOInd97wERbr5dJ/LeoTGLdiQD5tV9mu2T/LA/s2c2QAuTGFUlcMUyRhwbNel8dpWDXR01XmnAqHNrrIB+7hdCrXqytt9A6x2DH0s3bVBlCr2Jm1qaboN4JhOZ37esD5JJ05G743M1SGCXS9ytXB8fvbU3Lao851EcOm/cVkMKXv+mGzL64r9iOzZ3en/NUj4V5fTNeJdGFXv5Ivr7qRcBy8Z6n5NnAqoJ2N8FBIDUnpunkQxul
 bDJ48v4k
 eS6SQcrrwvRVHY2Kafv+8u5zAfHvRma6rgf8hDxN/+FBFFgRTyf1ZvWkZ0vlJ9et2pMT+cgVdNxN9dFWIrwjhUBAO2/Gq/dvr/xQa7KZY0JMws3M5fpHXzPe6WYui1xT+k6SePQJ1KnaFlZoUptH1FuKASg6CtrsA0LYAdS3hm6aVDiFtniEe8BgpV7K/g9Bc2p7nr1mlxeNeUC6sAX0Xp2IB8wnXrVLcaYiANQIzMhwEJRhfTRdwU5fV0ui4KMLR+tA14RnSluWSGJZuoAwFAE5GIuUpNcSYqZT1LpbvACqq5QdULhTBG5mxKbmNpeXSN5HjtuiDRf8ifIkYcJezPaRwg6VS78uXCcrUUBatVHKEbQrt/0U0T944/E0KgXYVrj/yzr521m9k+fnbUOEc1BPzSxc9okEZKqUtwhj53JbGDyyiEfpleUA0OPxGziqLxWYSi52IknBrYILfIx+fobiy2A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:

 [ ... 15 lines skipped ... ] 

>
>> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
>> index 9df16ac47c44c..32908a559bcfc 100644
>> --- a/kernel/dma/swiotlb.c
>> +++ b/kernel/dma/swiotlb.c
>> @@ -329,6 +329,15 @@ static inline unsigned long nr_slots(u64 val)
>>  	return DIV_ROUND_UP(val, IO_TLB_SIZE);
>>  }
>>  
>> +static unsigned long swiotlb_align_nslabs(unsigned long nslabs)
>> +{
>> +	unsigned long bytes = nslabs << IO_TLB_SHIFT;
>> +
>> +	bytes = ALIGN(bytes, cc_shared_granule_size());
>> +
>> +	return bytes >> IO_TLB_SHIFT;
>> +}
>
> [Severity: Medium]
> Can swiotlb_align_nslabs() overflow and wrap to 0, leading to a
> divide-by-zero panic during early boot?
>
> Neither the left shift nor ALIGN() checks for overflow.  On 32-bit
> kernels, passing swiotlb=2097024 on the command line causes
> swiotlb_adjust_nareas() to round default_nslabs up to 0x200000
> (1UL << 21), which wraps bytes and the returned slab count to 0.
>
> swiotlb_memblock_alloc() then passes 0 to memblock_alloc() or
> memblock_alloc_low(), which returns a non-NULL pointer because
> memblock_add_range() succeeds immediately when size is 0.
>
> swiotlb_init_remap() propagates alloc_nslabs = 0 into nslabs and gets
> nareas = 0 from limit_nareas().  swiotlb_init_io_tlb_pool() then
> triggers a divide-by-zero in nslabs / mem->nareas.
>
> Checking for overflow (or rejecting aligned_nslabs == 0 in
> swiotlb_memblock_alloc()) would prevent this.
>

Updated as

modified    kernel/dma/swiotlb.c
@@ -37,6 +37,7 @@
 #include <linux/memblock.h>
 #include <linux/mm.h>
 #include <linux/mutex.h>
+#include <linux/overflow.h>
 #include <linux/pfn.h>
 #include <linux/rculist.h>
 #include <linux/scatterlist.h>
@@ -332,9 +333,13 @@ static inline unsigned long nr_slots(u64 val)
 
 static unsigned long swiotlb_align_nslabs(unsigned long nslabs)
 {
-	unsigned long bytes = nslabs << IO_TLB_SHIFT;
-
-	bytes = ALIGN(bytes, cc_shared_granule_size());
+	size_t bytes;
+
+	if (check_shl_overflow(nslabs, IO_TLB_SHIFT, &bytes))
+		return 0;
+
+	if (cc_shared_round_size(bytes, &bytes))
+		return 0;
 
 	return bytes >> IO_TLB_SHIFT;
 }
@@ -450,6 +455,9 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
 	size_t bytes = aligned_nslabs << IO_TLB_SHIFT;
 	void *tlb;
 
+	if (!aligned_nslabs)
+		return NULL;
+
 	/*
 	 * By default allocate the bounce buffer memory from low memory, but
 	 * allow to pick a location everywhere for hypervisors with guest



