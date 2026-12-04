Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 05AF9606A332
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 09:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LU7nF7JB
Received: by kanga.kvack.org (Postfix)
	id 29F7A6B05B3; Fri,  4 Dec 2026 04:41:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 24F866B05B8; Fri,  4 Dec 2026 04:41:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 13E1C6B05BC; Fri,  4 Dec 2026 04:41:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C79726B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:41:12 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E75AA1C36CD
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:41:11 +0000 (UTC)
X-FDA: 85505807142.14.4BA95CE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 2B94E18000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:41:10 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LU7nF7JB;
	spf=pass (imf16.hostedemail.com: domain of chleroy@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chleroy@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796377270;
	b=ZUtKEsPImI657pXWT1bx4xGzvQlm3qyU45fEvPsyuLdgttswucqBGse9XXDSzcfel3JcS3
	cnwEHg6+CU1tj39BUC9DI7QeNOARPPGUPvSL7UNWh3qour52vCuhJDGzWQayYoHpn0ZLI8
	YG3/s6qSt0abIIABD17fsmSIQdm8EYY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796377270;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ckT589NiZA+Qa4qNF6J/0MPfTBKHQrxqzNCPw9h5Oyg=;
	b=i8TRnQdNJfLZj8Or/Fm4tFNKJCY3DEpFlU/YmvKDovpZC4EsTzFVirKQnbkLypI2Ln1OKB
	ZWzRM4rHRBxkjN49Pz9o1uzdjWtMCeDMJSoicMz4+VGPyJqLcyatrWkJuCMfOXiSvhDChB
	VoyATMo3/FitTXxTy4IzqpYVL9BZw/M=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LU7nF7JB;
	spf=pass (imf16.hostedemail.com: domain of chleroy@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chleroy@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5B27F40DC7;
	Fri,  4 Dec 2026 09:41:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60F81F000C2;
	Fri,  4 Dec 2026 09:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796377269;
	bh=ckT589NiZA+Qa4qNF6J/0MPfTBKHQrxqzNCPw9h5Oyg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=LU7nF7JBpyj01lraF4xUTq0JhPQaYVATObGnT/QL3N5hw1J975FgQhnKLNAKWFXt8
	 o6vH/IS9s9up5CzFnQ3yYdDKTUlV+1AR3T5sIbxE9iTd6js2pYSFa9/n3tnfEJuu1y
	 wxGbFcnpzZwZb5R/WbtB3ImvmSbRzJeSs42yI98fQBJotaeWnSYPfhRR/OG/n26qza
	 LyJhXdyektUEgEEsXokUTxblwQDga1UXgkedVMy2zuMJ++Ssxg+7+rk+yCLHBWraow
	 YwOOFQukjd0WFxZArLvps78078bzPY0GGnBiiWHQdPvDwpp0R7ZnplCkBPij0Y5uh9
	 jnz5XtnYGVnTQ==
Message-ID: <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
Date: Fri, 4 Dec 2026 10:40:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
To: Mike Rapoport <rppt@kernel.org>, Heiko Carstens <hca@linux.ibm.com>
Cc: linux-mm@kvack.org, =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Andy Lutomirski
 <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Borislav Petkov <bp@alien8.de>, Brendan Jackman <brendan.jackman@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 David Hildenbrand <david@kernel.org>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
 Kevin Brodsky <kevin.brodsky@arm.com>, "Liam R. Howlett"
 <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>,
 Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Vlastimil Babka <vbabka@kernel.org>,
 Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com> <axF9BESVLl_aMnLm@kernel.org>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axF9BESVLl_aMnLm@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 2B94E18000C
X-Rspamd-Server: rspam03
X-Stat-Signature: ip7iceho1sy9skk1khnu5oc4eiit9buo
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796377270-972615
X-HE-Meta: U2FsdGVkX1+uBJi8mQ65qHy76eUffeXJ4RcZox3GcS+4X70jTddAu76udFy8y6KHXDDAviZAv7VJt6cBTL0TwfnART1FMGKuuS4/5WKt6PjQCViLPixAHHoKvaIgnXl2BmbtnnDmaOGBQq1Orl2bO30/+QspxGSAObWyE7y/17LrtLho2DOvobER3gEP27jbs0ro9uQ1cgNy1x+PWh1yf16wjV/oKBjKtmPcDO0wn2hQ/9lrJunOrr8EQvTDgI9keZyGpyx1KRrryQpZOSKDT85GsYGn4axvGmQq5dSKafe48UBEk58o52x13B0pnfKAu8+tIx5ux8JN1YR/8T7DtKG4aRsGcy9uzivCBfAjfT3QDX9B3j7oz6lzxvEVjjTN57ofC2XOQpywAWdLHjwWfP2CVqeaN3uLCkREazNRsn4gCBB3OaJqTtX+PPi1lShYgisSl3xTIhxc+3waceutEtVH3uasLO0GaBCkz8upHVfVlKsL4FDmsdbvfkCrliTYpkmLgHDNrAyBWITS0TxcsuYBz9ZWy+5CavFDLKcm9EuCO/yfpD0uW5r5BTM/xi7HnTGmwKMCoZ4fZWAiBXYyqQtPfWFqykzfutvHQn4mg+uYgej4xkpzOKOub3eWHw9QATRfLouWn4E7ZCpardTtqGOr3pYwKumF7UCbttIGj7Ol1P8wf7iyWR1mftDLr+bSr/ErCcn4UXMjeqQ6Lg0OOfOCtanQiG5ptrLgmF1M8vrKyJnNk8ukQ3Py40VAR4UhVGioxrzIxg7rmGwKo/fpnBaMyNH57nG3wqr0WmNRK+3Zwy0JgP9xE2D28WMwbSmt/gAO42SqE9qFZDETTfU0whhTxNqNz2Ae/aPk9fsQ9aWBFWYMjUSzHBTM7/J1vcn3O7Z4vnyMYText24CLuQ+9mDXrEmy4dAFo5aKAvEEqhTjH4A02RpmaIT06ereJM29x2ACk+m7mBPCSIPze9u
 NfGTJTTy
 Btb73FXAlePlfA27Eb0V+OpnFdJn/VkzoDhHKGuXuHl6wlIysV6v90k24zeuU/R4e8rSvvus8WIZU3kL+hn8KYIPnBbfNcDes+L/srNdsCbAsZBC0EjTLcrfuSjyC0pcq/4phFicaVP6yv2X0RN43RrIvgYbNhzNwUPXdp1dSipBcCbqAm7ax7DFfXMDPT6U41DxZk6ApxYRbckiBq9txiPdZPvtPazUgYZaBz1c31aWxFld+I0BuAHd8u36glZXhBa82BM96NdOGoC5ITMLVqS2J6mfHwt/t53uM1LwkcgBIXjhJtEyb98Y9HZ6eZKg2KhN6uqy76M2M17vkvN6L2J8H0lv0jNOUJLGDo5NjHwzVdtggn+lGP0uBRoPOYc0LQdMz4OEvVcxwMhCuAFrHiUyZDTQHIuJSr19IvybSzuB/64CL9KZOhrsh8aNl+VHCAfLAD2s5ZVDIVNbCgy0hjh/871GDmusa1++w1to6y0RgGft/ukqCRSwSooaJUuJZwLXfel3ouo4gPokzvByvGFa3b8xKIZAfHV2lyCtjM7l9u0WqspI6wsYYvt5TB1YeNGVXXvRqPDOauBI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 03/12/2026 à 15:30, Mike Rapoport a écrit :
> On Thu, Dec 03, 2026 at 11:49:25AM +0100, Heiko Carstens wrote:
>> On Thu, Nov 26, 2026 at 01:14:59PM +0200, Mike Rapoport (Microsoft) wrote:
>>> set_memory_rwnx() has no users since commit 33bd8d153c33 ("s390: Keep
>>> inittext section writable").
>>>
>>> Remove it.
>>>
>>> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
>>> ---
>>>   arch/s390/include/asm/set_memory.h | 1 -
>>>   1 file changed, 1 deletion(-)
>>
>> I'd rather keep it, since it would be useful for execmem_force_rw(), which
>> is doing set_memory_nx() + set_memory_rw(), which could be replaced with
>> set_memory_rwnx().
>>
>> set_memory*() calls are quite expensive on s390 (I guess that's true for all
>> architectures). Collapsing calls doesn't seem to be the worst idea.
> 
> I agree that it makes sense. riscv also has set_memory_rwnx() and it can be
> added on x86 and maybe others as well.
> 
> Since the rework is going to be slow, I can take it from here and post
> a more general patch that updates other architectures too.

RISCV names it set_memory_rw_nx() not set_memory_rwnx().

>   
>> Something like the below maybe?

Yes would be nice to just do like for set_memory_rox(), with a fallback 
in include/linux/set_memory.h

Christophe

