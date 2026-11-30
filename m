Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70AA1606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuI/1C2A
Received: by kanga.kvack.org (Postfix)
	id 7DADB6B05B9; Mon, 30 Nov 2026 10:33:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B2E66B05BA; Mon, 30 Nov 2026 10:33:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A2006B05BB; Mon, 30 Nov 2026 10:33:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 476316B05B9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:33:33 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B55D912099F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:33:32 +0000 (UTC)
X-FDA: 85492179864.10.2174E3C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id D9AF980011
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:33:30 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BuI/1C2A";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796052811;
	b=p0Wex86Ve5Oaegjtk6/4ac/BqqhuDElSwOGK1TMIuf9h1W3ay7h7bkNEQOLXyVR2Up2aaT
	BFpSKW1PaoBUE4XAbU4Q94YnwHeoxkwK6wG2lksCMjl5HZCMmlfvttzYnXuH107cXNSjWd
	o+e03EF7FbxGxZYhnqJu/0cgUdUhFuY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796052811;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bGm5gAFsJeoqFcNcWeqDfNNppo9b20LkjZ2UBtDyybA=;
	b=umcRiJCVaPQiDDEOvyn2ZjotQWpm8ARDGc3jJCT5zeR0YgDF3K0+ekqNCZ01SkIrxNR/B6
	+QG6lDxiCvwaH4Kr36/Hc/VRak0juTOriGbdwXtPLPkJjOxt/dBKUkxRwluJujXMuo7ODu
	ntrWS2MBq/kkcRAwHegTFzBxA5gMVEU=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="BuI/1C2A";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1B51B4337A;
	Mon, 30 Nov 2026 15:33:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DA1D1F000C1;
	Mon, 30 Nov 2026 15:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052809;
	bh=bGm5gAFsJeoqFcNcWeqDfNNppo9b20LkjZ2UBtDyybA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BuI/1C2AaRGQeCtd5hZbGCMOLsjC74enxB0W4nxjuG3PseL30efSUHi+OTtmSrYm1
	 u/T7TNX4N0C1CVnoke7KOKkyuatdvRK84KyRxUHBN9gzRWeTLzwVLK//02zA86/scV
	 Tcd3eneSu5/wBya22QNvleOWCwlP5LlnivydwpIlFaYX9CROhZAhqyHe9NxqC9y7pN
	 4a0EtzImXUqRcDCrEAlep25jTpPEoVq5mCr6vCRz1u1ccn4F8e82sjwSfml7vVz2ru
	 +B5DchokRwull8OFSM4fntDMoQaOzU429kwO+gA3sRt/to1g8dhCxAb19+bP5eo+KY
	 O/EuxOmsXe5bw==
Message-ID: <d88e0f62-5970-4616-be89-899207f11f2c@kernel.org>
Date: Mon, 30 Nov 2026 16:33:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
To: Zhenwen Liang <zhenwenliang@google.com>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>
References: <20261130125301.211855-1-zhenwenliang@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130125301.211855-1-zhenwenliang@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: D9AF980011
X-Stat-Signature: 8e6wjonppwh7q164y437bbk96q745mca
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796052810-125035
X-HE-Meta: U2FsdGVkX18cymYoGT1CTagMJ9nOds+70shsao5yu/dLZVi23xUAiYQpiio1UZiQTCmnD6gKmW7wGD9YAXeEvWZwv7M7WjDJ+1BOScoCwyspYaQs68N3iK7omhuMInJve70dsa6/cN5D00q+WRmMSyrAhvkM/ZrSX6kI3GwhQRmSAKPShn1L7PbBQV8szvhjDAvFEsSl1TnEPrLdLjreYDdNXDOw608NRb17x+VmZB9TZASEpTI57EFw2Ra9wDwKEdsKLKseO/Ut3fwzE61tjKSuYad2Z9c0Ke9RrXqO/vbTbYoPHS8iNetO0MASFXWFyeooeb0iYObKLHPZ57p5SfNFeoBriZNvQqXBGZJ97xXz5IyL3QTzzUsW95wx6c+zxPtF30OSLVCpvA6vqcc4CtCDWgQkVXJjsTIwiqTL7f8pucpTXyA9TbEwsBfUh/y5x2NhqY01b/zD6vj9b5UNqDiq572CoutFdkccPjTZsbC8f3OKR+9tsQHvvCA17ujC/oApRDeew7hxXdjTKrRvtfc+JyZaT5JqcyxM6SnSlP+X4VbA9sqsqdbOEp1dMmF9V++OfsnM1bEM5uzeEyKM8JpSPIzHS79+glwF7kgqRuhXy/+gxlFht6qRDU232TC0tjzx26wYX2gz20hwDMt4wwYmAMio35Nl+fMzQzqKIEDGeJODqdq8IyRhT/MiYK59yzFIR4OS6RtjWe/RRPWYzeE685v67T3fC1YifZufocjfMmUa4KE3DJeI86wKLVMRsywf/yUqnEB0mRb9CZKn7hvcuLatATgKMNpbdxbp1BWmCx9w3gQHxWKMrmeUFJTTI2Zj7xy8cmopHfSxHtM6aPhbhfpvHdpombqeI6l3sshDxVC8A7h6LEzIbL95jeCBRhShLzh7sEUOj+3vYtt8pyIyPtqautDOed0OcCSrWFqZfLBbrDw4CcocK4IYG74t8IzmPkBagAPKl9RL+au
 Vb6rqu2w
 nJBaNzcXiwgsUk0pVnBfs/PSKEuaDMvqbFMxGQXnXW4Og7A1WV0/9/9J6u+cW6qis9MhniNEWzJDW26/TG47ttyC3YVMXpEnnAfh6ZpkMfFun0yxLgrcPrZpikE9zy6KUcPU+qYIPOv2PFTxvbweHinfrK+QFJpYYR3D+c7H9ecLCDJ/0DF0PuaaVrbjByPam1Zri3igMiXgsF9LSAn9WRQyhwaxO0Z2LsCwgdY/6hIx+ZrSEn5Ra4f1UOGmej4bINPCkP8GpPnPvBdU1qzf+cpZn4A5qhT9EQ3/OE0c1DI5HbgnBNWirNSsFlpCn5ZAb60TzzBOk50cDNKKXbU2jDXl8qQMRDgLY5p6WDUyaG7vuMTu3390TVh8NwlpfB+owK0hTs8aGmyUPD/TVBHIUx7Qp157yTN9mZJ4Hk+4TExgdK9WEKMgbxde/j60RFKrHnrdEfs8uVjR0nsSLaSEc36M0tLUC2urZhK8og6sHC0YFEQHDKkwO0FP9dNF3/LVCM4YNEw6SEC98YgOfPfJ+BpWbpu0LTATDWX/fpLNAPfsHj7FGUuvuQWRuW3HwFGJnkJG1cVL+6J2lRjY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 13:53, Zhenwen Liang wrote:
> With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio() tests
> MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
> huge_zero_folio, ordered only by a control dependency. A reader can see
> the flag set by another thread of the same mm and still load NULL; the
> fault then falls back to a normal page. Add mm_flags_test_acquire() and
> use it for this test; it pairs with the full barrier of
> mm_flags_test_and_set().
> 
> Compile-tested only.
> 
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
> 
> Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic counter")
> Cc: Lorenzo Stoakes <ljs@kernel.org>
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> ---


Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

