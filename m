Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6B42606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+XkxZat
Received: by kanga.kvack.org (Postfix)
	id B61E96B00EF; Thu, 17 Dec 2026 02:59:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B39396B05B3; Thu, 17 Dec 2026 02:59:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A66F66B05B4; Thu, 17 Dec 2026 02:59:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 8CFD06B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:59:08 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 7DB1BA020A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:59:07 +0000 (UTC)
X-FDA: 85552724334.25.8540171
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 93A4880017
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:59:05 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d+XkxZat;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797494345;
	b=FSMePev5TaZaAIWWADzO1J8kEUs/iEtiYwF686uzsmFeFZFScChO/c+tzKQSzHOceA0ess
	chIvJ6yalcdW3vdPGy3HVETprwDYEltKklJKAt7Y0T2p+4dqGBjNzHON9z/UIcm8ZIU9wU
	4mQS826DRkUuC1wKxesP8/tpun7Drig=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797494345;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=USPKkuRYzdaYxYVPTgBc41HSggrNvpRLiBdzRWumh+w=;
	b=t4cHl4J9uKLR/WCWeu80+Cywu71cmSBrGA6iCa7uOKSHvoOvONAVDAkg/7y37Zk0H0Sr5d
	CiDouxtGVerC8myZPJSOt2zUYJ7N6sQTKj7g2JlYKT8n7croNRVQs288GT6cpJkRwwfmfk
	6kfDn2ViwfOkCF3CDDJBKyWwGPYDybo=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=d+XkxZat;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BCB7C45277;
	Thu, 17 Dec 2026 07:59:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DDDA1F00936;
	Thu, 17 Dec 2026 07:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797494344;
	bh=USPKkuRYzdaYxYVPTgBc41HSggrNvpRLiBdzRWumh+w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=d+XkxZat5zWGZE27StlWQwYPrkItOaTtt9tyFVLPtprolqyNgcBvFi/keo2/tTnFb
	 X+IQtlcG51v4O9MQ1Bj/tjuDISdH5vh8uz0nRBcsUgdAgwRpNlFaaveFZSwo921uE5
	 GGFG43jvRj8gF47+vuhkzyGfj+9JBN5aRBHe2vsrovLxWR9KFhR87feVGzpAPVs3H6
	 lQt2OxPZYZD5nC0x3xbBIKkZ1pnuh3VPRf6nx/++fXBWCS8PwPBcWVvmNlC7CVUG6x
	 ho+gcAELEazs8qviGxn4NFJ+Pyvl73ehS6T0HbixNLCs2bWRXEEfDpILL8hfp3sF67
	 Aa4GhPJuxIFaQ==
Message-ID: <9e8f476b-cdaa-48d8-8f0b-b73a88b014ea@kernel.org>
Date: Thu, 17 Dec 2026 08:58:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 03/14] mm: synchronize pending TLB flushes before
 installing page tables
To: Ryan Roberts <ryan.roberts@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Dev Jain <dev.jain@arm.com>,
 Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-4-ryan.roberts@arm.com>
 <aa672b22-ca2e-433d-a162-f13361217184@kernel.org>
 <abac76c8-958a-45c0-948d-717501933bf7@arm.com>
 <0f86e4c8-4c40-46f8-a161-ff0ec27b813e@kernel.org>
 <2b4308e1-f90e-4966-8aa8-bbcdb0822110@arm.com>
 <d0950985-6963-4a86-b18e-80ec6669d175@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <d0950985-6963-4a86-b18e-80ec6669d175@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: jrn6xrg3rmjhe7rchuo9wr75yum3i5hh
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 93A4880017
X-Rspamd-Server: rspam01
X-HE-Tag: 1797494345-688094
X-HE-Meta: U2FsdGVkX18jC3BqUxUFatg4p7k8S9IwEop+u5IaJhjxFaRke/3nTapAX1N8m3avdJBoxB8K/ZGD9Px+3jWyp9eB8UjoAklahuvq0p6GHfWPluObhvVraQPN3GdhML3ASs4sCpAL0FUxMOmTWWD2b/SxipOruPqCWNIsjaRmKDmZT5cb279Iz7gU2D6QKjVo25vY6O7l/p8S0xrj+14ISDbQazc5dVZCifblX63Kv9gmW83SjhnSpBJ3mMKvIve5slZJTrFRbKZskGG0E2z93ceG/JkKuc0Gg77MTw/Yp5sogKa++wNLJ8Z8ILX0xaOrbV5Xga6wIR78//n7iqxXl9demvGh7k39+0Xs17bJPOGOMQCzk6vsgNyAKXhiwFE5mDeCPf1JLW9r8pvMWKH5jkfcgtQ+A8vB5r+Lh+qbmcITwFGc7NUChMyGU2+RK9AVjQUaQrrlP/qRMfS8tj5hjobhJYY96ypfCtZ2sdGH7OVHAHNvj81hNAuMLpPymGl/+PvceGNeWXI8PzF0Ffyu8oWyLLU3ryk+3Jlt4+Oq0IJs1mN6PPA8kaFHxnQ848eojkWtzL3itMY7fZ1LL49Y1voyp8yAef/G1zkwsCasrQDQUA0/0H8BK53t66oorWhG2J0s7tjQOqqlOhtHP070ABaeSlR4GmXZLT8ddT/By8y9RhZ80jutMKS9K8R8atAgaNJU6BmTEsnCWvXP9BFsuCBWSaLsr1T1/riizxWhqgwpsJB+D+gAaFAuSeu/zo8IJ9r26WhkzcoO4S9TyrYp2TCVdUplk8D8GYDhEGNxEwKw4hBSJ5x23weNkIDkh3nZrX9NcKDwbNmp6bH4gcGCIbZmed/wfCVwwyPTqOzK87+56qgWftEVllD30TNygSfOqdqD9M5Ydm12/StizeA5XWal6R4WwykNYBfMPOwYMQfVcIGj7TGGbauzGd+4EWGKg5uivhdS3Ro6nnb+L6s
 dCutNQvf
 cB1tjQkgEfc75lr8mbtXZu23GMpgX2WEmpHXhWi4gjDVehQNDPmmrMmplCH3cY8i7TMbt7iZfvDPioPxJoC+TqzQkBhd0HOHHT/XZsR/I+TqMsaYuH6vsEp3d68iKUKzB6uWfTA3DsdZWP9c4kpzBbBq1gMJZJEZe7RF8HwkT/6pDxn/xFJF39C5qVqv1/QeJ4kWDnX33qigCkCTkU7ja3rUb/OMd1q/FgGbaOYa/N5yGM2YfxuSzyKYO4cvhSW3zfuu80i0Ny2vhAfn+v74nCG+rQipBjHb1ETvyII9VLkG/Hl3YZ4VRTKrhjcJDRkYV67/O+0XziMT2LN8ZTTodAUm4OvEv3l0FMglw/QuQxKzdO0OToUwVqargGMSeS4E93rc7dWojio8xWjywNRcaWmscWFI5BbvkEqYVoEnLhTUiAJRPje3qMqBNb0Ab5KIIoYxp+JsLEm5NPqFdVhF1OkFER8W/VgvBAhyd735Q2oWuSyI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 09:32, Ryan Roberts wrote:
> On 15/12/2026 08:31, Ryan Roberts wrote:
>> On 14/12/2026 19:35, David Hildenbrand (Arm) wrote:
>>>
>>> Hm. Maybe we need a new set of helpers that wrap this and clearly document why
>>> it is required, maybe?
>>>
>>> Right now it's really magic where we have to use it. And people will easily get
>>> this wrong.
>>>
>>>
>>> Its all pretty ugly.
>>>
>>>
>>> Maybe also for the setting part we need some proper helper functions that wrap
>>> both operations, and clearly document when/how/why they are used?
>>
>> If we want to make this less magical, I think we should try the approach of a
>> special helper for an *opt-out* case; that makes it safe by default, and
>> performant where it really matters. That's the approach I tried (and so far
>> failed at) with burying it in set_ptes(). Let me have another go.

Yeah, any of that works for me.

>>
>> If I can't make progress there, I'll try to formulate a clear spec for an opt-in
>> helper. But it's hard to be clear about "if some completely unrelated previous
>> operation could be racing with this one"...
>>
> 
> I should also say, we tried the approach of modifying mmu_gather to always flush
> before unlocking the PTL; needless to say the performance of various micros
> (e.g. munmap) tanked...

Yeah, while a quick fix it's a horrible solution.

-- 
Cheers,

David

