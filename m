Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52692606A683
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 08:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fdvch53+
Received: by kanga.kvack.org (Postfix)
	id 73E736B05B9; Thu,  3 Dec 2026 03:35:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 716146B05BA; Thu,  3 Dec 2026 03:35:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62BE16B05BB; Thu,  3 Dec 2026 03:35:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2E12B6B05B9
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 03:35:12 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A9A6D120578
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:35:11 +0000 (UTC)
X-FDA: 85502012022.11.A76A123
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id F2AD340007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:35:09 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fdvch53+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796286910;
	b=vKR/qpBRVZbYSSKSemw+RTlO5J6Gu/YwgkctRBvpz7UeRcmhAVpW+73ymnn0N6D+jmFDy7
	Fi3nCYuTv7w1KGaM+B+nos38ZZ12DweTPPeOmK4nUco03Lv/RIQapVmFpztg05m7J8bvNx
	QOaOs1cWb6lPk+vX5OnnbAF9QeWM8ao=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796286910;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NCb/yctCMn2nRWYJ+XoKEvvRsDuLZpjgt+XAGgjlkfE=;
	b=6vHsUCyGhiZxW+KBp5PVO/yWbSBrVl4I+TqoI+Tp7syWCUkUuyXNvmK+B93JZEffP28ey5
	z9J8ZvjnsWYcz46UXxWwkME/hDR0LdS/Ujzh8HvpN9IaslK3bR2B/cJf7SR6DjyT8YXCsi
	iY2BbXktEEXWmzmab+CkTJt55g9cuLU=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fdvch53+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8D2B260D70;
	Thu,  3 Dec 2026 08:35:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DAE11F000C1;
	Thu,  3 Dec 2026 08:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286909;
	bh=NCb/yctCMn2nRWYJ+XoKEvvRsDuLZpjgt+XAGgjlkfE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fdvch53+wznysTFk3Hud61i2I0YdHOJVPWEswdny+1IPK7WeeTh6vXD/8J0eF2zqZ
	 TUyIdmNf6hd7pwqEhbwtc3dfKqrQXDJX9Eh+5XHqojYlzLxZDSyvF6wAlepf9Gw/jc
	 SaG98Y9Ed8XQMwkSEY9HuyRxPKl+HdIpU+6kgQRyRT2g1n4yqHvLpltp/MTgUkt2l9
	 yyfF6FVxIjO2S1ARhNSScH2iht5EO0eo3oodUU1QVhSGrozCurogNn+QZWSXo39yEn
	 FDzsXmKdmLk7ijToatdVncjwbIyxguvrzcXZvnR0RoT3rgealOCBsxKd1R4dAR38eh
	 qzVKa+bTWl9Nw==
Message-ID: <25f55909-5b67-4561-871f-a921077cd1ae@kernel.org>
Date: Thu, 3 Dec 2026 09:35:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] mm: add spurious fault fixing support for huge pud
To: Jinjiang Tu <tujinjiang@huawei.com>, sashiko-reviews@lists.linux.dev,
 akpm@linux-foundation.org, ljs@kernel.org, catalin.marinas@arm.com,
 will@kernel.org, mark.rutland@arm.com, ryan.roberts@arm.com,
 peterx@redhat.com, dave.jiang@intel.com, linux-mm@kvack.org
Cc: wangkefeng.wang@huawei.com, sunnanyong@huawei.com
References: <20261117020237.4037980-1-tujinjiang@huawei.com>
 <20261117020237.4037980-4-tujinjiang@huawei.com>
 <sashiko-outbox-219925@kernel.org>
 <0ca5bbc1-2101-4a13-971d-b5a14e56e5ef@huawei.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <0ca5bbc1-2101-4a13-971d-b5a14e56e5ef@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: F2AD340007
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: tf8sffkri6cb7n1agsmn5bznmj4hkfdy
X-HE-Tag: 1796286909-544514
X-HE-Meta: U2FsdGVkX1+dLUjg2vnQRtRTrl4iS0qfZuwbtFhr1gGt8FFtIZ0YfNNhqd5tHivN4+iUStPVFLW7pJpiNSxiMP/KGiCAwIRM9Egf0OszUD87w1cV/Il97R92Deb5nnqGS5od/WLYiX+XlBbeqEebz62LsjygYB7Fdp/tSenC1WM5pA1H4brubqsoc0E0nLagS+v4rJB1dm+6IB4gd94mVfgT4g92cahJ+IFg1JuPDUCXBrAzkeoOleOgYEEBWXiamErsGPNinQGKBxZh/1Dp1VxCcKjrwtUiHI/mbwK5b9KKstzdKIEPmlKE6gBnygU/9g6VV0l4+N2c/VOSeIn9IPM3f/lIGimWMzm0aEAlNZPKLRPfgO99k13VWtD8kGpzxJ5OwDkD63e2z3DTCNdEWVnUQqkSEaEyllYNf6veNPaMVy5NTeIoCSw+YhUa4pDkiFQ7zQ7gngm1K1MzbNHQAGQej03Al25o/JlPBNVZ4G37Qb2Upv+m2sz3doFGCtvSI8IdYTW9W/dIQvg50Q41hKf/23luZi/6wDDC6E+TJhv+KLzgW6UzTPuYfEIlXW+fvrWMMIbs7poRphqsE1MgEU83vJA85GjBle5MUHiaU//1rPFbGruHdnsJwsrfVynyAW+H1TAZD28GsH8sM2yn2P7i/8XZqjgK9dymvwzkkPutkM0trV4K4TwegO+p3eQWW19QZ3lD10pWdPDBiCBDL2xD+9AbmNWvxa/gwmS71d/6jMC1LiPI2VPfEdgMTA+MVcph/025ZI4aRjZaJc92aJl9Y3r7VkbLITZ2PbR2XhdJJ/kp6juo+2ED4psjQfPxKeT3qAO2miwR4xK+0mff6bk5y7XaId9+DbuAlLpzqYT/DOL5CcDZP1b5lYrbZAj+eVHPaaWeR/3lXt5KYN7L8pK+ys4sgwJklro1TQcb9az6kJCgb6RXMwuEVVZspZAK4Tlf111mAl3ZtPUdsEx
 S6LNgs8k
 2mCQo19iVZIFk1JwEqex9Cok4T+42jUuJdiNnYFw62bVQe3EOhbuX9+1cDOz/2did5SK95ioUdwF8Lx/0z2g1dKiIQ9G72Qw4pjuwYidccT0DN+7dB6qv1+K4lx3T0jojMKN89gJFBY/np534JPX86uPNxo8SU7mXczW/7Jpsb8rxQ9UbmXpqJOwAr75yF1i9GHLRfDQomBtmnNBp68q/WnV0V+6LK1Za3XnhM/vgGIKYEPzd0teD8qOUL5tGuBd8asEkLmTiLGSlJaI1hX2fwVqdaUJyVMiHwQk7yK56PznTxWvwxd8UKA+tcXAaqdp6F/1oO9uhUJwVWF8nzUrTrYyRxK4CZaGqXgdw3rvI2gLy5/F1yqLNYxe+KUokYNv88lxjDK6U8ec1THbJ67Is/xUGgHLPuZIU4rBPhl3c3OZpF+APjqFTWPjoN1ACfMC4O26gZbgYiIjX6sVMjZSe1KARZPpg0eMenWoI3WeFPry8dXFW3NYaEOQqWcAXU7d+jz1ibQUp2Bov7GYwKHv86tfVtUDs/tF0KXWlOrLbwtyow8oHPUR5AsRvLw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/18/26 09:45, Jinjiang Tu wrote:
> 
> 在 2026/11/18 10:03, sashiko-bot@kernel.org 写道:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Low] arm64: mm: unaligned address in
>>    flush_tlb_fix_spurious_fault_pud() flushes 2 PUDs
>> --
>>
>> commit 89132c364112921acce9427dab367c258f86db04
>> Author: Jinjiang Tu <tujinjiang@huawei.com>
>>
>> mm: add spurious fault fixing support for huge pud
>>
>> This commit adds spurious page fault TLB flushing support for huge PUD
>> mappings and implements flush_tlb_fix_spurious_fault_pud() on arm64.
>>
>>> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
>>> index a06b0f5c34111..3c1c000cc5dd1 100644
>>> --- a/arch/arm64/include/asm/pgtable.h
>>> +++ b/arch/arm64/include/asm/pgtable.h
>>> @@ -107,6 +107,10 @@ static inline void arch_leave_lazy_mmu_mode(void)
>>>   	__flush_tlb_range(vma, address, address + PMD_SIZE, PMD_SIZE, 2,	\
>>>   			  TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)
>>>   
>>> +#define flush_tlb_fix_spurious_fault_pud(vma, address, pudp)			\
>>> +	__flush_tlb_range(vma, address, address + PUD_SIZE, PUD_SIZE, 1,	\
>>> +			  TLBF_NOBROADCAST | TLBF_NONOTIFY | TLBF_NOWALKCACHE)
>>> +
>> [Severity: Low]
>> Does flush_tlb_fix_spurious_fault_pud() flush two PUDs instead of one
>> when the fault occurs at a non-zero page offset within the huge PUD?
>>
>> fix_spurious_fault() passes vmf->address, which is only aligned to
>> PAGE_MASK.  __flush_tlb_range() then aligns start and end to stride
>> (PUD_SIZE):
>>
>> arch/arm64/include/asm/tlbflush.h:__flush_tlb_range() {
>>      ...
>> 	start = round_down(start, stride);
>> 	end = round_up(end, stride);
>> 	__do_flush_tlb_range(vma, start, end, stride, tlb_level, flags);
>> }
>>
>> Whenever address is not PUD_SIZE-aligned, round_down(address, PUD_SIZE)
>> and round_up(address + PUD_SIZE, PUD_SIZE) span 2 * PUD_SIZE,
>> invalidating the adjacent PUD range on the local CPU as well.
> 
> Yes, confirmed. flush_tlb_fix_spurious_fault_pmd() has the same issue, which
> is pre-exist. I will fix both in v3.

Thanks, separate fix. It's really low priority.

-- 
Cheers,

David

