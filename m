Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67ADD606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 19:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NTeKlUGU
Received: by kanga.kvack.org (Postfix)
	id 8B9B46B05B9; Mon, 14 Dec 2026 14:59:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 889D76B05BA; Mon, 14 Dec 2026 14:59:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 79F906B05BB; Mon, 14 Dec 2026 14:59:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6333F6B05B9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:59:14 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E72E9140E65
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:59:13 +0000 (UTC)
X-FDA: 85543652586.13.2F0D8F4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 18E571C000F
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:59:11 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NTeKlUGU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797278352;
	b=1DwYPQlqgh5/6JbrQ1r2M1jQVdgLs5x+5beavFAJ7iQuzC8p6SdtwCb4rIitZqFrTW1JYX
	BtpaltKXbg73VlQBFskEacGjzMMAQEGhvPTmpWREAsrNGzLM6ZAa+mYDCkjmz5FoYVeLJW
	4QNGEnh0KcwCxGMxmry2Q3o3GHetsgI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797278352;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wDKT09z63/0MphWMR2tmdv5s+SgHGs8oNKxny3EAJSc=;
	b=KquCLOhnIpGV29gCygP5Xijp64LGwU1L9FZ3uPiQX8z/KuvB+Slz2gSjrAfR2km3/KQzK8
	I2m8j/jhi7cwNy537+7kMxIji9WVHhlQD6NFQzCVJT9q/NnW/cM8Vj6IZ6H6efE+/QdT6F
	GrOeqemnAQpOBHUXali6SX94ZJ8348o=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NTeKlUGU;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6788F40948;
	Mon, 14 Dec 2026 19:59:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AF861F00936;
	Mon, 14 Dec 2026 19:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278351;
	bh=wDKT09z63/0MphWMR2tmdv5s+SgHGs8oNKxny3EAJSc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NTeKlUGUj/pZZbO+cwPeStvUhG0x9m/by/NZarJPqbDqGvnNHSHG1dJEJYOdqVBye
	 mqylSG0ER8BDrYO8gFaZAM4W2u98f0mBLkgH/jkF7wY8guXVkdqX7XPAZXQqJEr2YH
	 kC9358ww7vk0eUWWywD7PDcW/SL0ePnl3yVhl4nSESU94DwCmj+CCJB4MBGGq5zEK9
	 fJ9LTLcvJCD0vXYaZxanarnMfNV54kAmUqfJg39V+OWvHcVMhHbr2kq1EHObyBAg4j
	 STrWejNCWfRJ9nS1c9NgP8t0w4z5RgeeyBalqFJ8eg2jsFv6TZVOAVAJLKOx1XkRNs
	 +hH2SHvBhj96A==
Message-ID: <7b8bb333-422d-4c21-8a19-5e650ea108ca@kernel.org>
Date: Mon, 14 Dec 2026 20:59:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] MAINTAINERS: add tree for execmem, secretmem and
 userfaultfd
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Peter Xu <peterx@redhat.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org
References: <20261214-weirdos-v1-1-699b26b65b3f@kernel.org>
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
In-Reply-To: <20261214-weirdos-v1-1-699b26b65b3f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ijpbjj3to7otpxnc4du6thpfi5p55ck8
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 18E571C000F
X-HE-Tag: 1797278351-410086
X-HE-Meta: U2FsdGVkX19t0ssCsSIhTzeeUokSItM5XsBtNZIo4XNJa67r8X961jWGDCzX2Wq/18euki4fNUrxApVMDVT9Movy01FC1PEYOJl3N7yjMlJYev1RbAbILYDIKUBObaULC15V8wStH7WdMgbLyJ8U8z7XjJd/nJtxtZs5/80B29196oZCXPKndtk/JviJ/nG6D6LgSC1IEZZNgtdS7zzgTjIDES35xG+ecmE3bXb5x6d7dgFhY2JwMkFfO01LUKbDSrUTMyQel1w8cBuApIjGQGn+dNQEQqxA2iZye18RPdXQazx861Ggnr98RfEV8K5lVODw6VSgJV/b/Suwvqg2Ri4XaESnMsm9kyGcmxXd4i7HRWvV2VPiIIKnmli549VZfkICojiTIDNgx2XcpgCQ1/rGb4lLLkbzMJKCp8LBBwtS0jrem/ibp8pTIpeVfcgx53Pp1KkAJr+Ms85gjEjMVAXFrwN16nXRDki5dYxLxoBYrAUKByYqGIcDwVyjZgXzTrsBN4h1Jbpy1fJGVP+kTeFZCRub61iWugHETidm0OBdxJKz2t7dc3wKuKRAcotsQ00NhWAw4MlU/t9dyUH7AV2V9JEcy9XvWpt+iu4a3kXAxMj6G8Zb23Oz0Z11gXJ8oZxoltqlt358CC/MYWuPB+9hWI/QkhY/Bpw+K/InGr2KOL40roF83h2/eSypyDaB3/pLMwxGqcJm+SxMeqVDAJrOuQr/WcJ/+h0wPVx28bE6brGRkdpQuDeWWAwuSLiiCrAvf1gb2LplZvXSjoWBTvNkWbAcdELkmw83PYhSV4QUubui112MzTtPSuk0IfjpQWNxIpM9dWm8in60cEBuAD2Po96q5jjgTudFHK/VBk5mshgSisZPN10r2qiKdE9kWGXreGDGTousapxzZNoEigQbUIgn5VdGdLxQKPyr+uSizlHHCos4osJuTxOi2F/e0MlrDEUiJ72Kyd0o4md
 CpZCP8fx
 TlycIa9WpBofQFr/pJALxl97jm2zYuwWVlqvn0HjPslFTdYp5ZcRFx5AUWKUMj2+0ZknnCFRZmunxR+rffe14nxSn4uYtf3hKc7IElVf79cR+qJ6dZEFqrA1eStgCavdMz0kmQCiGTnNV+j+hCgaGhpplk+nVHFgZI2FceUzKk/BqseN/N3UoseEXFI0i8s1pjeZ5PF5XFoBrNxbAgh5QwKE06p02qyfAhn++yFsj48CMNJNCS6FsSTxnvrwt0ZeRkEUXApwnanM2UzPYTwneUAeMmSb393LonCWcZNVB46MTJUWfhkW2tBEAqCli/0YPkHepQkcVWaFBRzBQE6FEukbwCxcOqElXDiD/DY+3ypp+8AeyvGxC7Hej6pow40vl7FPgGoGqEYKJ1EPqtF5mcC4LaJiahqy7SAVxM7/mrgkCLYhkaqgidxt5fL1rlyqmKKSrWNgVqUC3XpegGZXh7MjtGDPG7twsztsZt8t70jH7dOnrSXQi9ui5RLQlKBfXJ6Fk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 13:27, Mike Rapoport (Microsoft) wrote:
> I'm going to start picking patches for these components. They really don't
> belong to memblock or anywhere else for that matter, but having a separate
> tree per each is too much.
> 
> Let's put them all in a special tree in the mm/ namespace.
> 
> Suggested-by: David Hildenbrand <david@kernel.org>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---
> Andrew,
> 
> Here's the MAINTAINERS update for the shared execmem, secretmem and
> userfaultfd tree.


Lovely

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

