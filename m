Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D0DD606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0G/ol7B
Received: by kanga.kvack.org (Postfix)
	id 541E96B05CD; Tue,  8 Dec 2026 01:40:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F21E6B05CE; Tue,  8 Dec 2026 01:40:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B9F46B05CF; Tue,  8 Dec 2026 01:40:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0974C6B05CD
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:40:52 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4238180B9E
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:40:52 +0000 (UTC)
X-FDA: 85519867944.01.45A4435
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 7B92B4000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:40:50 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="j0G/ol7B";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of chleroy@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chleroy@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796712050;
	b=YYaLxrJCmkXm5o2876xgJopY9m1A197S1vgQl4jR6vZ1y3WAPwOhAWdfJwZ2rJEV+fbMsf
	iFrf9aRTSHo2NL2QuoYqusuAffMWyrD8xu6OaeWZBamSdusjRQYytAVP917+8yXaU1UOXN
	OYVV5LGA5b0VX36YALqkQHL83CP18yE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796712050;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Y8ItjsHL4DMShyA8sHD6lby4wBnXWFz+K03I2fan3aU=;
	b=SYyI1pmVmDGdSNBoM8ix1lv0H3GOQrLGCMg53dCOLcFk/oLgOFbI3B/L6Txel9AuKteNNu
	MofyEvX2HfX6YCh5K/8gMp62H/OF9IUqn0EyHSiXnwo10EEO5q4oJGdggpH2RORu2OubsS
	5yA9i/GCiRFV8vnBdBlYManRCGpIX2c=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="j0G/ol7B";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of chleroy@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=chleroy@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9AE0A4161F;
	Tue,  8 Dec 2026 06:40:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CF621F0092B;
	Tue,  8 Dec 2026 06:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712049;
	bh=Y8ItjsHL4DMShyA8sHD6lby4wBnXWFz+K03I2fan3aU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=j0G/ol7BPobwclH3/Lz5Z5KNI4bh7LyS1p6j/Js4vTFbNnbkFh9lG8ZwLdnRiB52x
	 mlC8c11fO8SkNZip+O8AT+WJn/n+xaEq0lglHFM3grn+V3SZ2VxZ06RWKZDZNqWt0F
	 slSoDkZE1kPY5NQONp3qMsQjTv2fziTmCnWSQDdBuDhT80KnekD8Sf5YqseznwEpVj
	 Zr4LDjrv0hvzFzODgzFFjbzvS1uQe0BRBj0IrKpWJ40Qa+mZQj1eY7KMyiAPoTt+ZE
	 /3V6esQlOgXBKH4b4BLDeumk7VbSGgix34xkLpUqzuZI10ESdpCKa2wtOSzZ8Kmjyh
	 I7pB8kchjKdKQ==
Message-ID: <eefbe298-44f4-4be9-a866-8ca61df206df@kernel.org>
Date: Tue, 8 Dec 2026 07:40:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
To: Mike Rapoport <rppt@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, linux-mm@kvack.org,
 =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>,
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
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
 <axasUJOknSdOWZfc@kernel.org>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axasUJOknSdOWZfc@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 7B92B4000B
X-Stat-Signature: 3uses77xb9ff6idu7ckbnjxwj1ptscwe
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796712050-881761
X-HE-Meta: U2FsdGVkX18k7ZQc9P2ZQkw3NcNlz+v+UhI6h2rs2spQFffJ+BI3/mEd04lyM3304m76jS4nJ2DBF124/kCJ7czAyJmRYhzG8oBp04ZhlT/6QPpldvqLhcWQ+aPspR9Ks0IMDb8XDidGJWmbSYwJups/sCUKf53RkJtoAOQp7nom3MytWr5wc/QpFawvWpJEzNHiyLL0LjHBHCbFUewKGa/Wxa+fZNfEtm1Vlh2enmThbcfNFajsroOpLhOzvhQwz4chWBUnukegjj4LM8ZMuDP95VhwbUJIw4Xs7OCzj6h9NQS/hggVdOV/T8COAQlthjzVY4JQC35pJ34rftkkIYxPNhmESbAYCzUdeatVaSussSZHs+afqJ4TBauI3OIjQsRM0uII1LJ6K78psOVTr12skZNbka99fLKmcrnbd5H1Nvq/Fvt7lDsoBK5+QlirUoX10DcKVvZU6QmFv3CBosXWOUJxkgh1yG77i165Naldpk9kpjqlM+qdLKafTZJ/G17b7wRVy0maNSYjlfdPFtY5ytLVcv7kpJOah/20KGkyQxPsf4k4ayAZeboMjKGaYkxg8O6Kd5HGRYtW1lJIMGGSyDKLZft0VI4TGziythR9LJDbTmPSeCRL/9FYHwIgkRKMmp227DhPnaKeDBO3+hOJik8+gy7Y5726HG9qQw4M5Amvy7Yj+V+Oixgm6QTvhSsyrm0hUqlwa6h+Wt34ccOPM6CUluhrOu00boEpcDvKSRv7nAKWqpgKqhYDAYvL8xFON+Ct5eJtqRehgpvfZurs7pwMKcRh5u15xqEVVMIyc0gHVAv4oYeyHzSZwKFp4v501gWKoluXIwtT1LDlnILCpLWrS4iNv2jX5rZv1E6pzcZlREW6C8k/RGMRlGyawcD1CEobZcwdxIeXEHHrwiCjF8BiyO7DGPY/rr/Pet7CxI2VyZMKT6sLJhjbTfjqd4CZ6AFLRmYsOfnnadJ
 517nyh90
 l3NO2UII98fWddpZowm+iTPB+eW+bbsOP2luCdPZ0vDPx3pSEtyW3uLQqkQpsH1PV5MeFrWWAq+68fJzFlmGcgSEVCIIntCwCVauoUDZ5c8B+k5dta7ijj5aeOn2o7VfpAqVJSjGowKpDfEEeaAAenwpAZ0EBh/OZA57sc3uUmgczJDWdcPkTSDP/k3am6r1NAAJjDW1LFtVa6Uz9OgjsIHS2dEhJTvm6v90vg+fjpKOFOdV6+b5JCH94kOmpJwN7NogNNjvxe+Zljrun4gM40Su4ES1mZqJ+uXo6H2IHyuACM3mP6ygsjVpPW8BsueILuW8j0DYbXFjdy4cydk/4IE3IYCx4LG6Ec/uW2NTsEis6A8nY8sgmXUx0kgGxdpnlTU1HSSt2MPQtr0uaiDJEBzjBAsC65NQvfVtlwiChx0dtRQjMsgjVIjy/iN29WBjeG6CcQJi56MqHvyCRYELzO7w+jEZhS8ibBnlPZ1+7XZMOQqu7ca2TsJeXr2xy0S7vgoTnPdikYqh73jXXCT0UC0qp41OmU7YIP36L25LX4oBFEE64UEb38x9u78gBR+jUT59QBb/tXKAtjTM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 07/12/2026 à 13:53, Mike Rapoport a écrit :
> On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
>>
>>
>> Le 03/12/2026 à 15:30, Mike Rapoport a écrit :
>>> On Thu, Dec 03, 2026 at 11:49:25AM +0100, Heiko Carstens wrote:
>>>> On Thu, Nov 26, 2026 at 01:14:59PM +0200, Mike Rapoport (Microsoft) wrote:
>>>>> set_memory_rwnx() has no users since commit 33bd8d153c33 ("s390: Keep
>>>>> inittext section writable").
>>>>>
>>>>> Remove it.
>>>>>
>>>>> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
>>>>> ---
>>>>>    arch/s390/include/asm/set_memory.h | 1 -
>>>>>    1 file changed, 1 deletion(-)
>>>>
>>>> I'd rather keep it, since it would be useful for execmem_force_rw(), which
>>>> is doing set_memory_nx() + set_memory_rw(), which could be replaced with
>>>> set_memory_rwnx().
>>>>
>>>> set_memory*() calls are quite expensive on s390 (I guess that's true for all
>>>> architectures). Collapsing calls doesn't seem to be the worst idea.
>>>
>>> I agree that it makes sense. riscv also has set_memory_rwnx() and it can be
>>> added on x86 and maybe others as well.
>>>
>>> Since the rework is going to be slow, I can take it from here and post
>>> a more general patch that updates other architectures too.
>>
>> RISCV names it set_memory_rw_nx() not set_memory_rwnx().
> 
> True, but the essence is the same :)
> And I like RISCV name better.
>   
>>>> Something like the below maybe?
>>
>> Yes would be nice to just do like for set_memory_rox(), with a fallback in
>> include/linux/set_memory.h
> 
> I'm rather thinking that all architectures that support set_memory should
> have one-step set_memory_rox() and set_memory_rw_nx() and the stub in
> include/linux/set_memory.h will be empty.

For powerpc I'm fine adding set_memory_rw_nx() , it already has 
set_memory_rox() anyway. Make failure handling easier, avoiding partial 
changes.

Christophe


