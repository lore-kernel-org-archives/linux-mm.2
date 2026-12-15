Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89243606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 07:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=q7iKQ8EK
Received: by kanga.kvack.org (Postfix)
	id 9EB606B00EF; Tue, 15 Dec 2026 02:16:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C3686B05B1; Tue, 15 Dec 2026 02:16:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 900E86B05B2; Tue, 15 Dec 2026 02:16:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6155A6B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:16:03 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B0F23803D6
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:16:01 +0000 (UTC)
X-FDA: 85545358122.20.D11F079
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf12.hostedemail.com (Postfix) with ESMTP id CF6B34000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:15:59 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=q7iKQ8EK;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf12.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797318960;
	b=sJzYHqh8xjiedqsMqbpt9jjzDD3UyPhPPG1buU4IqPHV8BvS8D5S9l3cHcCwXDHWLX7ftt
	u5bo14jxVAaTbD/k+azDdCje2DoCL3m354DCTViwXtjYulDk0D7Wm4cbW1Xe/IN5Y22qYP
	aYtlYvswP6yXvHNIRCknMqSAlbEZsoI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797318960;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RDeu8u6l2J9hjVq50Z//zAc4UlyGeQG0J3evVvi5IsA=;
	b=Y9vV+KqNzNRcqlSymbZwRvvgFh5DIIUXBDawhcnDcDMjRei+pOi74U+sRGGYaJFNsZKgvO
	MG1vyw1VOHa9ujWDAacfIzb0GY+4/mBs0qrzzPyvLaN9eUGv84NXziSoJLlSt4iQWEFFl8
	sWoHUDZ6kEoKLtxHUDq/DN+Ix3NZtt4=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=q7iKQ8EK;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf12.hostedemail.com: domain of dev.jain@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=dev.jain@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1D64D1477;
	Mon, 14 Dec 2026 23:15:56 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B6CDB3F632;
	Mon, 14 Dec 2026 23:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797318958; bh=f+AtORqQyWmbkw7fSNjcpj76KXbyIIcvKcxeZtBdseo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=q7iKQ8EKx+4CXuEwRfZanoYBAN5Zi1Pb8pCkkwx/uhBS9dWS+jh6aCI3HyZH4pP70
	 wkC02bB0st5vXp3dqM71Z/+RRtqBUFLrc0ryWCjkFBDkAbGu5p998HDTDlC7MljlM/
	 Mp5OtqUbm47P9e7AH3a2VV9NI8AvpA2ODePFCy8A=
Message-ID: <abe9f8c1-b0e5-4736-bbc3-b9af644cfa09@arm.com>
Date: Tue, 15 Dec 2026 12:45:51 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Ryan Roberts <ryan.roberts@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Nick Piggin <npiggin@gmail.com>,
 Peter Zijlstra <peterz@infradead.org>, "Liam R. Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Linu Cherian <linu.cherian@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mm@kvack.org, stable@vger.kernel.org
References: <20261214164156.176202-1-ryan.roberts@arm.com>
 <20261214164156.176202-3-ryan.roberts@arm.com>
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
 <64cfe338-9699-4900-9e12-99840fed2f5d@arm.com>
 <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
From: Dev Jain <dev.jain@arm.com>
Content-Language: en-US
In-Reply-To: <b1933fef-20ff-45da-bd64-469b4d8e8220@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: r1bg84m5q5g8tserjf8k4bjqj4otoa1n
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: CF6B34000F
X-HE-Tag: 1797318959-638030
X-HE-Meta: U2FsdGVkX19h70mhitlL72prpteK5AxobaamqocTF/TwrKZ45B9zVVvpEomFrDX1DR5t3LDcDM/An+54eu34oLDduDa/qXKgGUEKVYdJjqL1GDLywEfDkjEAptG1l6BVnzZ1qGJopDIOadS1KvlFWUAHY+5JDIiWRXLRNQ7SXbro+/ztMn5zkz9kjAZojSqciFevV0J5Xmn+LXVYywq44yP9AekOsUjlHcsqrYc+lVB7XIUaYcJRQwswJZ5GH6dmShrpymQAEv6wrTWixim9Eda2UfHfbq2VhaOrmYvxjZJ1hQhyE8Csc+x2tmCEFbipXTFgDl4m7pgiBkby7lpu3a2fRwMZsmoLb11NE9HO9q/ze3RnaOo3dG5gXnpjE2n57Ld6cqzqGTVcCImIMhM53KRkywaH+ife0slw2AVmt3XobbMLSISgD1ZddRjVOrHgfUEPyD6nn1LIRDt12oZe1lDwpZjpyHxxIb0urCVfo/kAbRwjURw3Bx0xYD6WK21BFjvM9k34SYAuzmT+9fhKTfn4o1Kgj7J7F6w421FVo//zlYZkl7OYQE48RfaFWuVz4uTRpFT68BAsuyzw7lQLAKE9LUJ21S8OlA1bejFVsk4zUvPfavM9gxBdr9BTbBT7vt1Hx6YIJvbRfH+uOALg0ncpz86FtmfVc8dZPy+8nGXrJwy0dl2GpcRDG2HSZtf7fmRydgolRqqcL8jRoF1tJQOwP6C+yQg614RoJlHUTI2N3oCTWKLq0Zij3MgMpRdM8yqrFRieFDug1kbIvhKbQ+R1o9acJlLtS8EwzmqFSBanVNfWGUwk5pjLVAozDUv41IeZ3X4UYNB76ozqlGrVba/bOexNRPi6cUiwcJEusFTqgFYhUwWYQRxCau9uQsCSd2AN/FzBl09vXR7vCqYD404EftJST6BhQUanMmAaeAO173HS+4Xlsgg0XhxqhT6pa4uoh8nJF6tl2jZyef1
 w67ayDU/
 bLRsBIbVTr+XrIfVx9pRsCyGFPas2IGAJ+vX4Hbxuwb46Pr0pE2jSNuhU0qEZvYfdZhsA9LFUnAH313lw0SLEK2KhT7RYKySY/OGVZ7sLnrl919nEXBSv46HjuwUQpjpMHWBoV2HOjRiJ2PxeZeiGFca0OI+UOFWPXE7xDrnvB7NTHLykFwlhMYV2ZWhNHhqHopnTFC4UcwVpvgP+8Zhj7XarutJfnIAJMBrx/mvSJbkaGJkg8KeriZsJWQupq2V56J24QiQN9TxqDoqNaD1sZCM4lKEDid8PUrV/ASwd/CClHKJOQkq7yhvfGmq6AS4KCaE4tSFc6ySZY1Jb1+6wgRSraOJcOUB7UxSV3UeeU7cc3VbkqjUyaKZWZxQdSNm2ncep2YJXY4GTyV8xjAPW3XoT2NicTwMSdKAI1TlqKM6INj3fGXoxlUtytVSyQF3kFAaGUvGi9c34KtYMCtjWhbmp0jEuZIreFG0QBWCYaTXZaiD7IaQANLntDA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 15/12/26 1:21 am, David Hildenbrand (Arm) wrote:
> On 12/14/26 18:25, Ryan Roberts wrote:
>> On 14/12/2026 16:50, David Hildenbrand (Arm) wrote:
>>> On 12/14/26 17:41, Ryan Roberts wrote:
>>>> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
>>>> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
>>>> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
>>>> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
>>>> zero page. Neither operation needs the old shmem folio's lock, so either
>>>> can complete before reclaim flushes the old translation.
>>>>
>>>> On x86 and arm64, a thread can therefore read the old shmem data even
>>>> after the ioctl has returned and another thread sees the new contents.
>>>> On arm64, installing the replacement PTE before the old translation has
>>>> been invalidated can also violate break-before-make requirements.
>>>>
>>>> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
>>>> =======================  =======================  ======================
>>>>                                                   Cache VA -> A (RO).
>>>> Clear the PTE for A.
>>>> Batch the TLB flush.
>>>> Drop the PTL.
>>>>                          UFFDIO_COPY takes PTL.
>>>>                          Find the PTE empty.
>>>>                          Install VA -> B.
>>>>                          Drop PTL and return.
>>>>                                                   Load VA through the
>>>>                                                   cached mapping to A.
>>>
>>> I think I argued somewhere already why we don't really care about it, and why i
>>> skipped this (and more similar things, like during UFFDIO_MOVE). In short:
>>> that's not how UFFD is used. UFFD users either zap or never fault in in the
>>> first place.
>>>
>>> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
>>>
>>> So I don't think we have to worry about this in the context of this series.
>>
>> Hmm, I think you're saying that if user space does dumb stuff with the API, and
>> end up losing coherence, when we don't care? Dev has a reproducer that shows the
>> user definitely can do this.
>>
>> I guess on x86 the user is only hurting themself, but on arm64, this also
> 
> Ah, yes, that's what I meant. "nobody cares" but in fact "arm64 cares for
> different reasons" :)
> 
>> violates BBM requirement, so left unfixed, a rogue user could theoretically
>> force amalgamation in the TLB, which would be a security escape.
>>
>> I can look into fixing it only for arm64 if that's preferred?
> 
> I guess we can fix this here for all. I was just confused for a second why we
> should care ...
> 
> Would it really hurt if we just unconditionally flush_tlb_batched_pending() and
> get rid of mfill_sync_tlb?

It *should* hurt these uffd operations :) for other places using flush_tlb_batched_pending()
like madvise etc, they do it for one pgtable length. Currently the uffd paths operate
on only 1 PTE under the PTL, we should (irrespective of this series) batch this path up,
and then we can have similarity with other paths ...


> 


