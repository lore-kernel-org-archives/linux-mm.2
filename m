Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9103B606A321
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROEaDOFQ
Received: by kanga.kvack.org (Postfix)
	id 94EDE6B05B8; Thu, 17 Dec 2026 00:47:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 924E46B05B9; Thu, 17 Dec 2026 00:47:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83B286B05BA; Thu, 17 Dec 2026 00:47:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 9008F6B05B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:47:53 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0F2A6A01F1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:47:53 +0000 (UTC)
X-FDA: 85552393626.03.2D68965
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 64798A0011
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:47:51 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ROEaDOFQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486471;
	b=lDtxPDhyQuAAbwCfnuXhJ+i7gkM5HtnINmOBvbVS69pIYzi5HYfC3D+3vECCcuS6dHyYrl
	XUcQERGuTAFvK0NGHpt4Gt7Bs4/fWqqVgUUyu3ZXMtOXpQTOQco9U58+93xGOOR75YbcLF
	MbBerEPkg6fHjQD5h/mVDAM7cXAUY9A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486471;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oNaI+SuETvGkGa8VGu6LvdW9FKIaQewLpIuh6JO6G0A=;
	b=BWjKbPTpp/a2crkUg27haRNWxcXkGrkJN6xwZn01W0c4TdBjOt1bz0qCooGWqDNsH9Tztd
	o51s0AE2fJxQy3XH2238X8NOXnRN9F+FECWS2J4hriAGm6kMELhSCkeipnQpCABUmnBZ/9
	fu8LEjKfA2VD9Kt8VN/xUxi5sKL99lE=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ROEaDOFQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E8B4F61FA9;
	Thu, 17 Dec 2026 05:47:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23D01F01568;
	Thu, 17 Dec 2026 05:47:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486470;
	bh=oNaI+SuETvGkGa8VGu6LvdW9FKIaQewLpIuh6JO6G0A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ROEaDOFQiXKpACUHeJa7oXYLdqD1jUCvrhcwFD8knOmOgybgm5xULfAyemzChtEKD
	 AXm3PWcJuoB8Wea82zPVDzr+Zk1WJeCYBoVK+ajiIg/WDvAA6q3VwAsSIzLqGJHbJI
	 Ny8UEQbRQQeZSXFQKiax/myB9QSgSABFUh5ipEvURfNhxjxhXIeE/+YCKFLQ2sBRPX
	 k16b7Lklwpr2AFvNE4lFQsBUDwt6IwND6Cc6zJAU0XbBrLMwgc0qqryXm4sWqEVyjH
	 Tk0wLpEhTscYvWEsCnuWrWlGBiaQ2dlVfRF2Bh4RnPcwe/56lm6p7+0IcMNoiRLa1R
	 IEj4bByOl3rMg==
Message-ID: <sashiko-outbox-274536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 10/37] mm: Document zeroing by
 set_memory_decrypted() and update the fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Catalin Marinas" <catalin.marinas@arm.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>, "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>, "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>, "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261216053807.127524-11-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-11-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:47:48 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: r3oz4cz4r4gj6689ryhtz58k5eb9hmro
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 64798A0011
X-HE-Tag: 1797486471-970804
X-HE-Meta: U2FsdGVkX19MIT9zH3iaFPlbJzfZY93Yh4mApm80IA414QLLim9m30NKRoI3tbeCc/93pndr3p0BGi7P7uitm31P4Loitmjsqwzmh4FjbyvGnZiEXZ7WJ/0CT0F8WAYFBBixQNiFzUniOw/APT7dsVOAk89pHd0Z2U5usxKySmDC2L/UF+jQW9K670OWZ1ZTdR2N43lSx5OLOmcAyXwnafsC5iz0Si7P4U4bjnZXHdY2bGNP/OvXMFyPv/TknRWS0gQ3JE/VBabvQBHvTeVG8xJGYMosUhF2G4Rhw2VqmfEmN8wJjnOtzvkrtC5GrJmwV1/6YvNqMLqUG+BJeYm6SbtX6lPs+gIla5aHT8Az60HvJfTMDhgFxYj1O3yphewB64UI6xuJM0DtR3R72lhTS9ZDxwsEHjInCTA/e/brjR6hVeQHHO6oMBveeOrny0m092ca+mDUMvyp34847sr+yRUabF2cDpfp8b/v5ZpwJpUN+yzVUl1nWzt8oOXw1+kjGoXCLgOdAnvEFdEh5WXaVbLt+7ThDao9dKIIQsNo+0sqShAby2YZrnKOaW8V+YDWKOai4EoL73I6vZ2a+ZY2cdNvdNonxcj4xPLDr4vhOST97FVG+BgUCHScl2U9boMMqjItji2U2AR74dXPiOSexDjA5pN7rJvyzO2cCxbLbcc8pGVeXWE8zCqGJAur7X0M5GnH2B0TIB+M4pr/tz2Rj6UxjsfTn1W28KdK1SA9h3Vz+2+TcOKujzPDEQNCWVBq/eWrs32t/lZI0Ru/U4NPZk/KIgmZLfh33UWJI+pL9M+hQ2ykZD52Zcsi8K+sUnIsp45wuC7h1AuSSN8TVWoj1Etc7bWoBn76qkPlE4k68yEt2ZHMU0+VHyW8jQTPIXG3bZ2u/w/Dp22MD23heDK6k9KqTdOoCrH0zbIvC6wCSWdyGW14jyEhkgbj7jrEuWlW4RLmn3tHUy5Ochw0bz8
 yOsjhEZl
 nHhfEOr0tb0zhYPFqm4dOc3qoo6uq71ouC0SSTHOmAGOn7TkkXQEgDGhSL+Ds9uFZkXBsJyfYS//zQUYe4oARztO7zx9yiuo7iPZ55Pdco4aaBDu9JTxLskvr9ZD4HKBepPLiZEootIbhXr706OgqK27J7v54GDAl70jSbBxbuIGXb13l6aplFyhG7ocXaWV+xxMW2B70NL0DSkuEW+LTCgSY3H+tUFshqCBkFILvuo9RR1rYz4b46ezrsVB/NHIA9e+4XrBHR5kck9DqYxFESU5Al343Pdp1kzU589R/5+z7c1Glnj7PTvm3E6NNYBAUjHX1FwadUjKrzhAQTYeUA8eHUN6wiBsZ+mAMjeygBSYUpcZyYZEjwf72WWBRgwfTzNYeaKJtjXo7/WyEuGXa5bsziJYUXkNYkFRSHi1QutGr1F6jWhhGqSHWUQf8TlMLjMJoF5Jmv3kL7hzoVwuQ2TVuaVhMDTKz8PSqFdgewpiXaNq/ivmNhshGOF7oyW1BJZ5r+hdi/l8BW1EZ3FdJkqdorRchV8wI6j/RjjP/9DrBQDaQEEwWjo9PqVHtWvZ9CFcADHu5/+jFIMSn2IFH18YPO6boYdWPtTPmKaDGaRx7X9Sj/Ms3YwVjrURgfpc7l0cVzl5Ba8jldIIZ7/8bj0Q9qPTFV91ICZyEaTaMDVRMpQ0/cnE7QRMHjEAxU83cYCAXOiAM3iNrYVUzUZ5VBe34xHAxM+otNvj0rr6KGJ362SEIxunGqVswuWhCMSvPde+XnUHtJ0OGjCLt2Dj2XXfDiCpTUHSzcABk3jaGA6AOCCDSTtqSWjNe5TMbGZhF6ANjXUhd35gaMAW+2XgnTnbhzDcvg71Q4eEp107Njm5pm00=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: stale no-op and arm64 notes in kernel-page-tables.rst
--

commit 5f3f82d7eb675de7408ad0c1862ea41635d549de
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

mm: Document zeroing by set_memory_decrypted() and update the fallback

This commit updates the kernel-doc comment in include/linux/set_memory.h to
state that set_memory_decrypted() clears the range even when no encryption
change is needed, and makes the generic fallback zero the memory with
memset().

> diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
> index 27c32fbabfec9..43ab0d62b87e4 100644
> --- a/include/linux/set_memory.h
> +++ b/include/linux/set_memory.h

[ ... ]

> @@ -21,7 +25,8 @@
>   *
>   * When an architecture does not implement these APIs they succeed witho=
ut
>   * doing anything, so a return value of 0 does not mean that the permiss=
ions
> - * were actually changed.
> + * were actually changed. set_memory_decrypted() also clears the range,
> + * including when no encryption change is needed.
>   *
>   * Callers that depend on the permissions being applied must ensure that=
 the
>   * architecture supports the required operation for the target addresses=
. The

[ ... ]

> @@ -186,6 +191,7 @@ static inline int set_memory_encrypted(unsigned long =
addr, int numpages)
> =20
>  static inline int set_memory_decrypted(unsigned long addr, int numpages)
>  {
> +	memset((void *)addr, 0, (size_t)numpages << PAGE_SHIFT);
>  	return 0;
>  }
>  #endif /* CONFIG_ARCH_HAS_MEM_ENCRYPT */

[Severity: Low]
Should Documentation/mm/kernel-page-tables.rst be updated alongside
include/linux/set_memory.h?

The "Unimplemented APIs silently succeed" section still states that the
generic stubs in include/linux/set_memory.h return 0 without doing any work,
which now contradicts set_memory_decrypted() zeroing the range.

Its arm64 section also still states that the memory encryption helpers are
effective only when the kernel runs as a confidential guest, whereas
set_memory_decrypted() in arch/arm64/mm/mem_encrypt.c (updated in commit
"arm64: Zero memory during private-to-shared transitions") now clears the
range even when crypt_ops is NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D10

