Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7BE95606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 10:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=M3C6Kudb
Received: by kanga.kvack.org (Postfix)
	id 4C7AC6B05B0; Tue, 22 Dec 2026 05:54:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 477BA6B05B1; Tue, 22 Dec 2026 05:54:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 38D756B05B4; Tue, 22 Dec 2026 05:54:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 16F196B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 05:54:00 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 8D747C1861
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:53:59 +0000 (UTC)
X-FDA: 85571308998.12.0CF8BF4
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf18.hostedemail.com (Postfix) with ESMTP id 7ACED1C0002
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 10:53:57 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=M3C6Kudb;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf18.hostedemail.com: domain of suzuki.poulose@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=suzuki.poulose@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797936838;
	b=0X3k7KogPk/B2F3dLiRxzNeLIe0JsLx7CWengyaKA9v8uHs61kPzSIY3WXnPSdAzHlSgn1
	XG4BD2Ju5vH2rBi2rYdTL4/IyVWwLTviB/fFzvQWGloeR8EK5ICVkPLHn9DjsxRBRruXBR
	X2mKkGPzsB5Rb0QQRDZQjnHbBNA1euw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797936837;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q1yuqYZlbX2UIvTgK1jkajDn/Kl4jUVfdRQi+PueoaI=;
	b=W3zb62yBYMqg+ufuJMFsl4CtKs7Ky2zrkGvS0g+Wopfxe0Ue+HzluXz7jaQSF0rajzv4wQ
	tqBu5/NvTvfsbUeJELeVXAAt7x3DLOdr8tWXLXhazMK4esIyR6/gt1LGpJwD6CTvtGKtKT
	i4NKadZg4VCPHp4YLsYlZfmPPeGqNyM=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=M3C6Kudb;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf18.hostedemail.com: domain of suzuki.poulose@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=suzuki.poulose@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 80AF7152B;
	Tue, 22 Dec 2026 02:53:53 -0800 (PST)
Received: from [10.57.33.133] (unknown [10.57.33.133])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 507793F628;
	Tue, 22 Dec 2026 02:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797936836; bh=PvYkfdWrOFWuoR32FL7+01YNFQirySokW7dFtBJoCw8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=M3C6KudbN7AFjs+1qHhA7QP3B9xRJ/xNptCZeh9pzdnOF1965pgUlw06ucHGc4amP
	 FLHrWpItrFqoddCAi2KWjc8c1VyuSc95Uc0ilbbwP5P8uvCMcRRQAKM0OJT0vrbDyQ
	 8aqeTzMMjwvOCh2S1GuCkdoW274zjOn8FUhou0sk=
Message-ID: <921fd4ef-4241-4fb3-965f-0ef70bac35e5@arm.com>
Date: Tue, 22 Dec 2026 10:53:48 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
Content-Language: en-GB
To: "Reshetova, Elena" <elena.reshetova@intel.com>,
 Jason Gunthorpe <jgg@nvidia.com>, Alexey Kardashevskiy <aik@amd.com>
Cc: "Hansen, Dave" <dave.hansen@intel.com>, Borislav Petkov <bp@alien8.de>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Heiko Carstens
 <hca@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, "Cui, Dexuan" <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, "x86@kernel.org" <x86@kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 "linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>,
 "kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>,
 "patches@lists.linux.dev" <patches@lists.linux.dev>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
 <bb45d726-52d9-47c9-ac91-9083bd88bdfe@amd.com>
 <20261221151744.GD130723@nvidia.com>
 <IA0PR11MB83027546D22CB22D699D4710E758A@IA0PR11MB8302.namprd11.prod.outlook.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <IA0PR11MB83027546D22CB22D699D4710E758A@IA0PR11MB8302.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: qk5kqezioe7jqon6s9qw6jkfyjgea1io
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7ACED1C0002
X-HE-Tag: 1797936837-891975
X-HE-Meta: U2FsdGVkX1+t4C6lKMoHO1+Hx2uurhnvV5sAYULj2cIoEJuutg6MV4ueev2G1pKMsiL/u0+fEORMzunhabfh83qKVDvAzTixh1AF8/JfzqkKZffn8ICn/XWWKiL9d89nhktNIDSDLcyn4UgYaAfxSKiFkEKb8RyzzEezJsgBmaWcsYao8z+XyH9hWBiVaNFGT+2jumtMEDr5vrAqZ3sXnUMsMsCGNmXSAW+mKuhe9JT3gkopKX2IiqDe2WHfopMKAwt7tBX9rf5a3JrELnpKWsf0Ugq3xbF1mo9T32jnh1Drn/hYn5i18UphKb2eKM2zd0eGrYK2IGuraH55e6V40We/uzoi/HyLYgdRWRKcWv/4ZEVVo6KTMEhADtNozwQ4eERgPBzoOW26GfiuuMWGd23qKJq8OmbXMBQOQcaQ8PkEEDXlD5UMu6YgTzT0MSsDUhLH2XB62qhNFaDohMK13MAvClNmuT94O9URoQU4iJh/36hBB2iyY2FFEHDEI/ZL64vcSql1qjYbH2Vbk5YG14WbtYZLOwtkwuXCuxpl/rdjuYzueBMlGoEZUOzlutW2Vd75o6ZLKqce+QnTNPpfJVBjeDf9gNE6KxVDW6x3Y9zbSE7A7D1qs8WZqm4jyvVhca5zxtb2WpYwdVxHZozpHqsch4o5FlpUn27nBZIlDpntUljPPVwFRKBF+rHZ/P3jfYXkGbAGN++t4rdSL8UORMZ6Edmo2Z4HYDOt/s8eMSVCtJuGreoazoFOMUb8YmOv0STeND95bCX+9WZNMFB2LlE/HIVOr544VBAG7D0cpBps2TS/cdHfyGW/41ZQfIieaDeCWs3UJ12Zbd6s77hKVtXYdM9jp85rrI/XGi4dKn0dRzhVKS8anQT0pjhyyyRZxjUZ1xIkj/F1ZbcD/ojdMJDZcLvlWth+ZWN1U3SMV2UNYXhFPue2wTDI1uEGreSS185k5ffgOgWWIv1YdMg
 EQjIBb46
 v6jy7NxpIytgdKDoXYHhc7UwHN+FyfZyO76HoNPmDLIDCmz5RfqSgrZI90HkRtHK34Zosh8Y8Y6YsxSykQSBy40XE6oDdgXMobglbpCkV1y58Oc4b0BHfN7xIlj/hjDPKdGaeIjtvxFmLo2xPiaoa9L7O5vkeGpU+2th+guqO0BdsG37vvyonXBOa+DbmphiXf9rGAU/Zfkf4kK+RylbcrUqhfs7DDaqg4gsI7hTpkLn3+q52ddzwnv6PN+uy6THMC0THG3knLxIZyUBPVgm+qGLuXoX1s7Ec63ZQP2JCb9sAdcJI1w9M+t++4eCh9pPW8Qt5iQnzNcVs8ZNiLG7z/vgU9vB2ZOUeOkiFrVQu6fIj/qyU4cvq1qDKck1xScSoVja+SmSfZvnsjKiwTs8OSktyrZtrEh6rUV/ZdHveHef4VRs9Js+YhLKcJbg9aeOAlEW/sDVBsbrQvpMEyjLE9G/BNHZQyBaFU+eZYgROyCrUP3B6zzWliwflX23RuIbhn5/t
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22/12/2026 06:15, Reshetova, Elena wrote:
>   
>> On Mon, Dec 21, 2026 at 05:27:28PM +1100, Alexey Kardashevskiy wrote:
>>> I'd add that there are two distinct cases for zeroing 1) hiding
>>> secrets or 2) getting guaranteed zeroed memory. And 2) did not
>>> really work but everyone knows to not trust __GFP_ZERO so we have
>>> memset(0) right after conversions all over the place.
>>
>> What? That's not true at all. GFP_ZERO works in the kernel.
>>
>> When we have an proper allocator API For shared memory places will use
>> it with GFP_ZERO and it better return 0'd memory back. We can hide any
>> arch optimizations here about how many zeroings are required inside
>> the allocation. For now we should zero during allocation and zero
>> after set_memory_decrypted in common code. Does TDX require zeroing
>> after set_memory_encrypted too? Or is it safe to read from that kind
>> of memory?
> 
> On conversions from shared to private, TDX Module will zero the memory
> during TDH.MEM.PAGE.AUG so that guest always gets a zero page when
> it accepts it. So zeroying it not needed in this case.

For reference, on CCA, when a page is converted back from Shared to
Private, it is not guaranteed that the contents are zero. RMM spec
calls it "UNKNOWN". It is certainly scrubbed, but not necessarily
zero. So, a guest would need to do memset()

Suzuki


> 
> Best Regards,
> Elena.
> 


