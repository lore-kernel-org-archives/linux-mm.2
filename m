Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CEBA8606A6AC
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 17:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mlc0+5Lp
Received: by kanga.kvack.org (Postfix)
	id 2C86D6B05B5; Mon, 14 Dec 2026 12:26:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 278EA6B05B6; Mon, 14 Dec 2026 12:26:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 167B06B05B7; Mon, 14 Dec 2026 12:26:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E25FD6B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 12:26:02 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5E41C1A0432
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:26:02 +0000 (UTC)
X-FDA: 85543266564.23.F82FB72
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf31.hostedemail.com (Postfix) with ESMTP id 86E2720006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:26:00 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=mlc0+5Lp;
	spf=pass (imf31.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797269160;
	b=bENkQqV+54MkjWr5uJha+hXimlOL/12rhSgeFSsxw/XzsjGG9aAa369ImQ9xeX+KsZhT26
	UlzJlKjWAlA0rqWzWi+N+axZBpfIhYBlqrF6z8PQ1tKLDhugqnmV1B/ysuQ3pDbDy1o1jS
	/E95YxM1jDD4JrZe1wAECpGN2pqtSIY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797269160;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MqE8T4nsdwEXLbWsfrfhTFARNxk9SH96B6LKSIrixdM=;
	b=yzwss4dB8eefp4AiwAdyD6DdbRRbSJ6bi7G8iKbnZTYdFo8lk12FKcbB8B2Y3+8wZlY/f0
	vrNJjU28sj0s4IGApqM0idjim6MIELedmCvBtIfc7W1M+/8Vn+UPYXxatbZuc/bRX4JHcP
	aiAAXhb5THBpxzRX5M2jpCruW8JLHNU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=mlc0+5Lp;
	spf=pass (imf31.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D6DD0143D;
	Mon, 14 Dec 2026 09:25:56 -0800 (PST)
Received: from [10.57.95.174] (unknown [10.57.95.174])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0BF613F632;
	Mon, 14 Dec 2026 09:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797269159; bh=B4IpheO2Sq1IHMzgrXHTa/Nh9iC2pUJKDElag6f+B8Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=mlc0+5LpIlyGlhoHnockJFHSOKj0xIUvq2O5MhpR4unazzePKAW4V06au0Ya7OXZF
	 Dr684vUsgUV07KMGyYP3uougfRKQDX6dRV4MPhrc4IR0f1vavLNilLqXAI3Tb3+wQF
	 w+pAZggVWZLuSyCVISClA+/m6jCZwd0LNl9fIyeo=
Message-ID: <64cfe338-9699-4900-9e12-99840fed2f5d@arm.com>
Date: Mon, 14 Dec 2026 17:25:54 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 02/14] mm/userfaultfd: flush pending reclaim batch
 before filling private shmem PTEs
To: "David Hildenbrand (Arm)" <david@kernel.org>,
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
 <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <ec77db77-4f99-4565-9008-4ea7e1ad8a38@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: u3n7wtcd7isqh3cx8gyz748dk5b1g7g5
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 86E2720006
X-Rspamd-Server: rspam01
X-HE-Tag: 1797269160-628242
X-HE-Meta: U2FsdGVkX18/FZsxwKL0s6KRI3CyFQcNfrlg5gmUpdlEAGDzWUYRB1530jAxmG7fbpQ2MkENpBehD4B4LXFXl1jJj6J8vTjPgAHAHCk1aez7RmEbUtnYjq/vJblsVyow3SLWubFXZ2naWgQzKAjLRO4zzuayqUsUB3+dMaZ6SmPq+9pbyzDPKjB3zp1X5FTf7uFjvlNgzAvvvs53zNE2yu0kg20HcPli2tj7qB1CM+LWZE7jcZn5ANP3w0RV4AydA0mbMDV3kX9MW+j/lAFqUIVL/artXLbFuwEaxLgw6dw3ghjGXpbN61PRZWzZNKolGAWKGIEIqpu1cZIxNmvx80sWPpkDOr568hsnvqJSnT83JX1yt/U9bbksltgYnCpbd28s+Mylif4Jp1GTGnfVWQfBYc7ORqIt/8ZDtadb77M34fyTXkIyRer2DsLd5axR4dF+867T7L/RxWJwcPy7RkzIPkC5fggCePGsZaC/iy2MHya4z2OUItj9xLXPMo/duA16DMt6GMYg4uHyDpcP15Hqgoq4JmbyJo08ejDrLX43oXoujzk+8kyRsPZvhdEhpsnV3GzOfCWGSdouFIMO8yFaBdgJW+H3NVZ0nNK6Txhvscwqs3poEP3OttB5uwD6zBqg59fc7haU3AQXtJrmgEpbvxIBfPZp/vfgQdvQkfEDGqd64w2ha4rU8I0v/OQcDvlWQfAF8doMoGOdb7Ck4z4Z0xs84UFHE8w8+H9Jnf7/ybFSHKQB9T62g54/+tRD4CrjTgvZ2w46/hydU7px5B+YmShdR0A3prVw/4XFiIEnDJcjm9xfJmSIpPZ1g6LLKGZPUNXXuiJnqQbop+MXcyvjEUT21dTJJB02s4dge/JZ3ro+J9ZLEPUzZM4spRU6BpGLGVnJ1EDsEPHhxc7dyJybrWkDRp05FyPALEHqvUK92f+wDgHcWHmd5uL4+QzIYl1YeYnvnZzNUknGzrt
 qhXd+6Z5
 K+Ks+l/SKaJ5ruvFyFohrFkwbVkyzVkMl799+NDv7pbeVONZBSZ8pFCgAZK6ag6UOC9t8OoIaR5KDZAodsFS8uxF68vXwT02ncEHGnq3PM0oy46AsxnI3NbTgy/OU8J3qf+Z4I1Th8Stb8H1I/tpPqTAUlkDOZI4uXxcdCiy32Bn+V9lWsab5eP07zq4d0hDz7KoYQhSKeCurm5tepNHl6oUQBwEB5tEB0Vt41yhq/H2oKvvAzhyP2j4TQya9prWBTsMVz9AKTv+GR1315ykvSUp5NpI3DrScIrw7bEc2btLV2+DHZkriToyCJhHMmvYVVh5YVAzLsVuDM8lIe/XarVIZIoLTB2ZhFymn6BGH4X3Zr2wIh4vgLQuqVKUJxpViRBWpUB2Q4VnBx6cAeOqiEGzjNSk57pBx8CvMtYAgZLkaZPKNaWkjlHsN2O0cSHl1ucp3eEQ5U0hOgeL0dR8OP9UwR4lX82WTcdagONxTKYYeQsF8cla/lEVLaw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 16:50, David Hildenbrand (Arm) wrote:
> On 12/14/26 17:41, Ryan Roberts wrote:
>> Reclaim can clear a read-only PTE mapping that maps a shmem folio and
>> release the PTL while the TLB flush is still pending. For a MAP_PRIVATE
>> mapping, UFFDIO_COPY can fill that empty PTE with an anonymous page
>> containing data supplied by userspace. UFFDIO_ZEROPAGE can install the
>> zero page. Neither operation needs the old shmem folio's lock, so either
>> can complete before reclaim flushes the old translation.
>>
>> On x86 and arm64, a thread can therefore read the old shmem data even
>> after the ioctl has returned and another thread sees the new contents.
>> On arm64, installing the replacement PTE before the old translation has
>> been invalidated can also violate break-before-make requirements.
>>
>> CPU 0 (reclaim)          CPU 1 (UFFD handler)     CPU 2 (reader)
>> =======================  =======================  ======================
>>                                                   Cache VA -> A (RO).
>> Clear the PTE for A.
>> Batch the TLB flush.
>> Drop the PTL.
>>                          UFFDIO_COPY takes PTL.
>>                          Find the PTE empty.
>>                          Install VA -> B.
>>                          Drop PTL and return.
>>                                                   Load VA through the
>>                                                   cached mapping to A.
> 
> I think I argued somewhere already why we don't really care about it, and why i
> skipped this (and more similar things, like during UFFDIO_MOVE). In short:
> that's not how UFFD is used. UFFD users either zap or never fault in in the
> first place.
> 
> Otherwise your UFFDIO_COPY / MOVE / ZEROPAGE will just fail unpredictably.
> 
> So I don't think we have to worry about this in the context of this series.

Hmm, I think you're saying that if user space does dumb stuff with the API, and
end up losing coherence, when we don't care? Dev has a reproducer that shows the
user definitely can do this.

I guess on x86 the user is only hurting themself, but on arm64, this also
violates BBM requirement, so left unfixed, a rogue user could theoretically
force amalgamation in the TLB, which would be a security escape.

I can look into fixing it only for arm64 if that's preferred?


