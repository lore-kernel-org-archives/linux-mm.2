Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E72E606A327
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F59nLQm7
Received: by kanga.kvack.org (Postfix)
	id 621596B05B4; Mon, 14 Dec 2026 11:50:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D1DF6B05B8; Mon, 14 Dec 2026 11:50:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C1026B05BE; Mon, 14 Dec 2026 11:50:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2743F6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:50:28 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 07A511401CA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:50:27 +0000 (UTC)
X-FDA: 85543176894.25.C9AB286
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf11.hostedemail.com (Postfix) with ESMTP id 3E8294000A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:50:25 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F59nLQm7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797267025;
	b=XHlLsHk1FhXYUO3OId6KmAWGBOQCkwawhJYwhwAwRm4Ht2NDvUlQrMJNgKI8fmf3mvSPGK
	MGb9zng1eStboTbjxrnrUEfYgW/qsCc16mIWRHyt2xG6jNWU2xN5InhdVM0zUWVSZB4azX
	PR8Lp/U7GviMClxoaJfv8ulc7j5Ctg8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797267025;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R7NWDoHaWS8lVfyfFfmJ81cQm/fdrzQrM8N+pjl+wA4=;
	b=vMafSLRywC1PZxTYrQNHYy6DUaoNfwIGRcpDudHvJlbH4d5QV9ohlUv57LB2sjy3zOds6+
	EvCEh+eAfbgfuq3AlOSgatIF3h6ZLW09QEFMNOz9XbsfSb7gc0tpZxgQx4n4F8IP4JG7Ww
	v16v2ogpKTL6+jPMWTfF91htP7Zqzz0=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=F59nLQm7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf11.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AD3B8622BD;
	Mon, 14 Dec 2026 16:50:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ADE81F00936;
	Mon, 14 Dec 2026 16:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267024;
	bh=R7NWDoHaWS8lVfyfFfmJ81cQm/fdrzQrM8N+pjl+wA4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=F59nLQm7ak89zYcc1TbmgmcNPfpXxGllfUPND83mmU3UaetIn9tYU/iSVEbxsLEqk
	 Sa7t3T/tnNvM71q9mr4dFZTW6WryQgxMZhvoLe+H9VbyY8Olz+0bcDnFRTKI0D0/QR
	 Mp22BB+DU53aBjOllwv46RHbbgUVUB+/rQW4/34OUAJLA2fWMeiJ697sjZVvThdKGQ
	 cM6lELu5UgZWyNgMN0s4Kbb472Vt0wVnuP/D6CQVggObpndM86jjAHUVm3wdLd7+HF
	 a+pSGNB5KbxhUNiiJu3fFnFTQgfInBCCt/PfoyfZbioPcjOWYpTqHfrpVgMD/WE/6o
	 sYVskuLVET3Lw==
Message-ID: <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
Date: Mon, 14 Dec 2026 17:50:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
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
 <20261214164156.176202-3-ryan.roberts@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261214164156.176202-3-ryan.roberts@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: ewtsfxbaxwnkd46ckpbfede6em33ihmy
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 3E8294000A
X-HE-Tag: 1797267025-221192
X-HE-Meta: U2FsdGVkX1+jQnZCmPNArOLvVFU+KVgGAhNMH9knBDIB1qLE5ROnPL9dzHlVlaKc+H5+CGvvMpx7/6fAw+97UAaeNEjvdtuuxtf8SsbKKOQ8PDcGJfcVTP0+jLP37RfxHmtmot3uCibj9EEjud9RdYbkhX91vHNb1DeSg3TUKot5ocjF966MccePlRZu8T5OeNSGjRKpGZVPt5h5nggoA224t43HY6iFPh7H7DB1ZIgzgym0AnRkF8sODo7CTjqaw+vI4CZJWgCQ27n5aCcIRYxWr1z6CanFbUTl98zUZk+TFVf98nOZY5fb9UqJ4xhT8x1AkJbZ6rsMSTJrxaWQyGQacQKlQvn6SknizLe91e64Okdw2gdJrZUfPW9rgfs6JyoKGo4qnCczbX0mrSp+/oHN+7P8hngmDxi/ZJe7qSW8xDHDGulcBV97WZrnZipvhPYI9QcQd9i2bAGl6YwTNvyobHh2CbKAm8BGrGJ6UXe+oIH3XCrfwS7ACE+AqxDqvkd1L6Jydb/0SMuuIZZA9EI78KYdS/kNQk1oI8eJ0ISpni5C++ZQddDvyXXLTJHEfUJIjc9pEf/U4rd5TZaZcPDVejZqtP8ereR3End05S8U8vK5Nfl75g+DdMeV/IDHqPDBPp7SCnJ610WG4WoJWObAgwZwSfvmwa5EASTi0ci1VbHrE3BaYubOgsyCxQhudcY6WbjsGe7wwm6xotIF0PKdKeBxEDr9lEJmg6ymDxxY2Xst1MAjOzDWImzwIGzSiXb3bXW+b4K62iTZLP1PXcFJr69xaGLBlML3IMmP+sPB/Nd98+apemO7uhaSNYseUxNPlW+hNJvWY6fN/y4lJUKr1jpKVydYUWOuGd/8aVL04KJyaxeTUEbBBpLmLQt7HqsuR0JsdBTzInVgQPOPsdIzFOS7ZvQqovpCP7PP1MzHxnk5hgq7GzRR+x74wt29l4ZhtZPyI/gu94AXXnI
 Lm13eFNL
 cos2b3Z72/BRpsN6SMwLFuBP8rxK/A+PPAtiC2SCXsapd5r4D1JDZ6Dak2TuVBK18MdvzqRyBWyzfgoun3KweHEoFrneXm5GkybgjF9eNbrkGquuQJJu+KhlnRo0kAG0h+kBtcbt/bI/DkBjheXB5b2m8/yERwRAlXTCRXI0B/jWLFXwGGN350m1Fym+SRbMwlB8b6d03iQV2RTxlw9tECcI10zyCO2X+uK47oZgBoWaYaCHdJLZUcaLDvRxP/oJ4TscFk26guVbvYEFqOzSjQQeys3ZoLah0R8iCdw3+h0ZhRdxQAS/BE2UbfzHb9ADA/O1VnlSJhOCTEWbgS+3MQkG8oTOlL+rl7zeRwa2wR7+UO4OQBh2j53nq3ncBhyLGC5xGa4Y0rx6v/H+OyF0uF9RlVGu5heys15RKA9s3yn54c+aoYfLKbxgDTwMdv+tCssANZsRcOENapP6JsH/+V8pkvzxq4dwUBpTm9rWMFX5D8YA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 17:41, Ryan Roberts wrote:
> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
> zero page. Neither operation needs the old shmem folio's lock, so either
> can complete before reclaim flushes the old translation.
> 
> On x86 and arm64, a thread can therefore read the old shmem data even
> after the ioctl has returned and another thread sees the new contents.
> On arm64, installing the replacement PTE before the old translation has
> been invalidated can also violate break-before-make requirements.
> 
> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
> =======================  =======================  ======================
>                                                   Cache VA -> A (RO).
> Clear the PTE for A.
> Batch the TLB flush.
> Drop the PTL.
>                          UFFDIO_COPY takes PTL.
>                          Find the PTE empty.
>                          Install VA -> B.
>                          Drop PTL and return.
>                                                   Load VA through the
>                                                   cached mapping to A.

I think I argued somewhere already why we don't really care about it, and why i
skipped this (and more similar things, like during UFFDIO_MOVE). In short:
that's not how UFFD is used. UFFD users either zap or never fault in in the
first place.

Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.

So I don't think we have to worry about this in the context of this series.

-- 
Cheers,

David

