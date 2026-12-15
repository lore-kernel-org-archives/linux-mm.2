Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6ACF4606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 10:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yl0MifG1
Received: by kanga.kvack.org (Postfix)
	id 8F1716B05BC; Tue, 15 Dec 2026 05:41:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8A2606B05BD; Tue, 15 Dec 2026 05:41:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76B766B05BE; Tue, 15 Dec 2026 05:41:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 571766B05BC
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 05:41:40 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EC069C06BE
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:41:39 +0000 (UTC)
X-FDA: 85545876318.14.392C4EE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 2930E180011
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:41:37 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yl0MifG1;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797331298;
	b=JxbYhpzDS9TkbpGBTN5uUKfL+kkb31+IHM2D13GK2o8dLsDOwgdGoa5j57i8Gdr4rE5Ta1
	OKKvOCPwm96BnB5a+Rc+zSerr9Q1UbklLs0c6lzMpRCuoa8n8aDnEn7lz0NDKpOie5x0Tx
	nEBU6h9YeSdbcKvqy8zDOU6qkQQOM6Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797331298;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QfpylrEdIUrS6N3nfwGNZllh9Agh8ZqUXVlOXMz5zOQ=;
	b=cxKu8cm1wkUjTsZhkvkbjoy3/F1qQ9xj+i6c+QmPa0ZlxdeOx/YFFQ6hGFUCBEfmxLpaQ/
	RLPiLGjvdmob3l2PoL6Vwyaa23Zajf63YSv0hKAg3gn5Ng+HnmowzOsEBboU27lYKk8vF/
	cEaU7t6VlbsGKK6U6saFwhHcGV5ypqM=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Yl0MifG1;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8B8FF600BA;
	Tue, 15 Dec 2026 10:41:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C211F00936;
	Tue, 15 Dec 2026 10:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331297;
	bh=QfpylrEdIUrS6N3nfwGNZllh9Agh8ZqUXVlOXMz5zOQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Yl0MifG1VaUrgNBtK98r9GmI65p8Y38RjRBH3TBfn35mIpopFqdVrVCwF+NRY+OWB
	 HP06YfduR1TvN06F14j24zuuTKl+g9g3jt1pw83DP2eo0Tfyn8bkOCaiaogiDVIbt2
	 nf+ZtkDO2jkc26j7C5/PyCrrVwSJF4rPsuLn0cGsMVMuUd6QtVsAHnQg0jRMC6QW4R
	 CS4Cddufs/WteOsLOT6hF5g8jS0BiQu/MT6ndD8H7k0KSWvQH6o2sBgPzjc9tJH2uy
	 kLJuciVBZ8B/qVIr197yXlN946CcprbropJ2c2whcvKOXY9LkGNFGnC2VAbBTaWlQo
	 GHpahmO+05CNg==
Message-ID: <8b0ef03e-64fb-4f9b-ad6a-f915256111a5@kernel.org>
Date: Tue, 15 Dec 2026 11:41:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/memory_hotplug: add kernel-doc summary for
 try_offline_node()
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Oscar Salvador <osalvador@suse.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212201536.20-1-ndokutovich@gmail.com>
 <c25c2c76-5d0e-44f3-b29a-4a5da90b3b1b@kernel.org>
 <966c1926b1819425381fcc851459e828.ndokutovich@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <966c1926b1819425381fcc851459e828.ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: wb578knh4zppzt4j85zenutsjxfkynrk
X-Rspam-User:
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2930E180011
X-Rspamd-Server: rspam01
X-HE-Tag: 1797331297-469446
X-HE-Meta: U2FsdGVkX1+MClJlGu5Ih2DMp+EIs5AghqnMCoe32siEYmrABV9GDCEsy35v8jdyKEQLF5TFTweypZ2zc3AqpkGjSSvzHhgV8ojB+7Ya98kSXXK//wSidwTMZ6kSFU0hn9ytCsk26KRFErCN6suKJK+6u4hT31ZAYa1w18wMAvK3iWIAv6onf9C46vOJuMsflq0FCJR6UQcwR75fN830VwYGXGWyPoOSzud90etM1Etw87gzIH1Y8BkZvuLh7eJOQlQfDWTsjzrz/97ithqcQ1fBOza1ruBo/dnGQrKaVGXXdWR9myBrOYO9Wef9J80QGrU2cOg+KPRdLOq28iyQfH3eT9lfJaY+9D/76TjDxvysn/z9jV2JXi1HPrs8TVi0NeALxQvZVNK6gVUkLLkE2R1tpcWtER6xn14xSY6+jUDR7PJtMIYvNPkZUWSQ1zNwhtTxIakme88mRZ/Er61OYOVKxBrkwIUAAeoQ0C7sPjZStrKDx0Zky/Wl7uW83/Y3rAsmuui/HESI/qEoEZ62mzCnb86idPHbOM+mSlWCNMrDltmE7qsdjmtyRfHpHPRDi7u/GeA1kVEhdpTRQlGzZl0JtHuG6tM8Mfx4g/LwtE+gVFGEUpyzJszDpMU7I9DthIlLDUECmVDoC1oaXD0eRzMcWY1EHwkdpGlmZn/WSThDgEg2o7/3b4OrboO7MBhf/ng3C70j3RmPHVgiAiBMpz9cNpog9NLcT9CHNKbYfrqzLehz/OD0uCn9FNhuIhkpvbLETwNIT1KBp3LrDVDV/7g6AYQThqkqIFvpeAng9hrFXUTswp4sfbyZ1mpetKPc9Q3CJ897SPDIrGJDnwz+4nkyy4vsnK9fVJzlzOdmN8dD2NraZ1zaW6ltB/Rl2yV39N4b+j6VKHwXWbccbfto6hr9uWwg1nJHel6wGuTwKtO8ezsV8IMcSO7KN+b1zJrVM8EGUYQRiuNltmCauyH
 2AH/NRH2
 Kk1iUnSC7RLQB4vinB0EEvkI6JkA+MYJQ/t8xl62HBni+B8XJ2+tTAeIxpSRZLUN9QAcpCkZN5cPbmiESt15yi6eWARlNGQ0LWymN5Ch34eq2Sq157aqW5D4v8DGPHc1q1nIojYRNqXJstdA7OELuWI8MfEurx7O0P0KnIlDwleJH6nQtsFethMY3lGkf/Ue74l7+6Qpf8e7/FPxF2jpRpYh4ayqRTXXhiVas73s1sX/S75O8f7+KMNkkl/pn6Y0O1qcX8LK0NCq6XNwxOq7KqJNxGztLSJW9J5F+y/oQE/mdlQxcJlSO+yPCBNw0U+lzpd0QBJYzfaLnfmurojPK1m8xPOfo4MIuefkTMxFLKHgzjTxmnL6b+lTFRqzGl9kCtrcpxnkPai0KUe5rWYXm+FADjw6Swc8nDcPeoFU+BSJgcYTGoTrg8qLbaD3SsPNgKg+/kDFFbch2ocZ50mff0fyXuNE5U97rp899eC7bfMKfyJMWFgB2+ZQEdYWKfFxWDA6pIQoux08IdHRHO5KClzUnqF0g5ELKjX0oLq/3kJEhNHEOzMZrfekKiDZ3/JeAAiOk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 04:05, Nikolai Dokutovich wrote:
> kernel-doc -Wall reports a missing initial short description for
> try_offline_node() (mm/memory_hotplug.c:2249): the comment starts with
> the bare function name and has no "function - description" summary.
> Add one so the generated MM API documentation has a summary for the
> function.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

I'll queue this after -rc1.

-- 
Cheers,

David

