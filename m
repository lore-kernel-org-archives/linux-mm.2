Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98728606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:31:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ipx4ce/d
Received: by kanga.kvack.org (Postfix)
	id B94F06B078F; Thu, 10 Dec 2026 06:31:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B45F66B0791; Thu, 10 Dec 2026 06:31:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A343B6B0792; Thu, 10 Dec 2026 06:31:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 80C1F6B078F
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:31:13 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 1310F1606B5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:31:13 +0000 (UTC)
X-FDA: 85527857226.13.4CDD926
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 4C51C1C0013
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:31:11 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Ipx4ce/d";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796902271;
	b=ZV7atrYyxJlyNka5VsGe302ZS3FbCyZ2I4aM7RrtyZ4zCGGnJUVZwclc7f5V21j4Seeslb
	t+rRghhGob3OTiapNytcVOY+cjeREnTNYQvW2ydxfg7KP0hd2xpc+QdQU00I5RKGwsbLKN
	MbArTucJcCgJBx+0jCZLy8S7FPh0jMw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796902271;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9M7q/EZo8EN5iNp80e3ytJyscAdrSdsFhXfkVz5ZDY0=;
	b=ti8B1966CuAE5xtu5DbMg97xk3B0ZJMbgUGsgsmxFIVCO8bK1kDl9HoBuWmCmjsnfttTTs
	Zog9bWMD4AW8s1zVRBjpbsVtqOG2k3SGuf5d9YdhBzqJZfRaaqYeh1LzAXBXg5eqmX0Sdk
	dTJAMkzxkdUzlnUf6T6mJWhOuTslO7g=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Ipx4ce/d";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5EF7044E1C;
	Thu, 10 Dec 2026 11:31:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31A4C1F00A04;
	Thu, 10 Dec 2026 11:31:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902270;
	bh=9M7q/EZo8EN5iNp80e3ytJyscAdrSdsFhXfkVz5ZDY0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Ipx4ce/dRnnns/piLKEi8BpLleciKpAjETIH4zWHHDqAzzp4AXLEYZCNtb+W9hhTi
	 yVdsNu2OVBFPuTBJa15FYIBY7Xu5t4CiIVefBtjV3h6rEVYJqV+RCDYsJ/ZSzx8XFE
	 huteO8Opbk/TfP4j+OgIrGZapXqDMOmPOtJPbxDcRtaM/fQJFtAIqneNVUkIbcKlTk
	 gPbSRMWea7z/4RhCM5FKwBb+E3VGUOEGFP/UhnVaivn+y4dKEqD64LEjb2KJs++XRV
	 0CmpjkPrGjshpgUE4qRJkBW4mtqgAyUB7tUg9PQ9/QrW6G9zIzgUhLHXJp4N0yWTmq
	 icHtAuhovcd7w==
Message-ID: <744a9f75-bbe9-4daf-92a6-354e910f9ea4@kernel.org>
Date: Thu, 10 Dec 2026 12:31:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode
 tracepoint
To: Jin Huang <studyjinhuang@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>
Cc: Hongbo Li <lihongbo22@huawei.com>, Christian Brauner
 <brauner@kernel.org>, linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
References: <20261210111950.852198-1-studyjinhuang@gmail.com>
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
In-Reply-To: <20261210111950.852198-1-studyjinhuang@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xu5rnhribsc88qmigpp5q1jhrgk3pijc
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4C51C1C0013
X-HE-Tag: 1796902271-464170
X-HE-Meta: U2FsdGVkX18ydiWDgJZoJeERxq/v9IVJyjejdwzA9UbtS+iF8Nv8u3AvJEmsyslTciXVJbGJWn/xWEquKI4i7RwSIYVY5sEQ6fsr9K9zo0eCmYfHDwORds1b7DqNUNtE5Oz0V4ai9PjbULMycEaK/tZLSJUPNimZExi1pnMQQfIE8O1WgPH1LmWMwA2a6fyO2mV/y3P0bk43lABgXayCGYAIXzwB7UP7p7oPAv2V3ruXU9pJPx0Q+eEpz+i4e/IRQtyaXNf2a9G3JyQKPtLy95jFCsmEUa5PwchJ42g5E5poP0UTqMxfTm3YF+tuuDsYjm1rzQJPZNxl0uVCbdoaxVwSTxcdbsL205WfeNn1NBC5SZJp9BjCXa+VRMXNCv9q2J6mxncvdFH12xmeCfvGHAvpn1yAlOYLyCP2M86yUV+Wan+z9+iZjnMVBPhc9Mcf6KBHczBPY8HFzXvr5jDBDF/kJTt7hbNQHgdT2O6Dw5AGZJezz+rPyfCqeEHnQELWn+l5UH9O7sj5nW6BR/t0vPEkrtdJvZyBmOTVKqsHcsVZjvD5/z6VZC0jCrDxzjr1YWXP+cGSyTz5Ne87Cl2Lm/1LwnO8yQgbFxLFXUbl5bIuPWVf7JpgZ7z5XJgD4nmkd6VsCobFjyHeB44BxwaCz0xfH39j9ldz2lHyjvjt1QV0KphORJzcu3QOpznuS3y78wVOB1VCV3KYThZUKRQx/g9Sivnx0UV2SATR7j3mZGU1+c/KrCxXUIwIm6+HF5+bQwC7ZCT+j13V9L9zEjsz8LkqygBB1hHSmIB01kgtMwJ60H1b9YNt5rJEO4ScEjkoMcS1650e5sxY8ZSC1hW56F5F85AA0mNeE5g2Z6nHL49BxpKjC426bi7cQftGSw/e0qynhI8ESGgJ3mP8baOMTO/y1uWaTkPMY0MULkls8cqJiJ8a7Al0gm2gXijkiPc66HkOGKGwTN1fDIugIii
 e5tJ9saH
 q2BWGzS03lZvimhippugspHqDXiXCAl0DEDuovawnvRUeK6nN5d9HoyBwXb0h2NVum7UaeKNtG6McYDJ3p64Fn8e0J7bjDhz2yBK6eWUKFHFBGbA7Gwn0rcMPH+j4usvN+PlWxWdUBXhDQ6m4dn4R0vGxA9/XOJ2NhNcwsX5AuS2FmyfTSQ2WpLaj5GDWHUcCu1+6sH04FgQoq3YanWXy4ouiIh+12ITFSKYRwULz+KbMl4lSXvfkXPNVZi7SXIaWUNudJ4jElKA6EjHqZ4l9KKQCb8Ts2tA/dvCNLTfFO1Y8JNjEdr/6tXTwNL1xDIe9pA3YSvBi9tBcLnP7p4btUL5sXhGBRo9Q1CiDxRSDRcELV4Wo6X0LyV40PNjvU3pCx0zanCmxKltKwtzoTV4pxc136+a57mmT1/trJcCZhG+VdjG32amgVvuGEjJS6Q8OIM8TaxQhFxKKfb3UjRppZL2I+Q3C8tjpi1TtrDdvDb6kjqWDhnBqu+fjI9MuO4EuBnbEa3Qk12qriG/BdsfzcWl79Y7XFksM+CSHm//NO29rRzTans4Gnypil/fOisHTNUvFNuttj2s70TPJsbb1EaDMwnpJAzfKBC5SaqdBY006u+Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 12:19, Jin Huang wrote:
> If security_inode_alloc() fails in inode_init_always(), e.g. because
> the LSM inode blob cannot be allocated, alloc_inode() passes the inode
> straight to ->destroy_inode().  hugetlbfs_destroy_inode() then emits
> the hugetlbfs_destroy_inode event, which records i_mode, but nothing
> has set i_mode yet: hugetlbfs_get_inode() sets it only after
> new_inode() returns, and inode_init_always() does not reset it.  The
> event thus reports the mode of the hugetlbfs inode that last used the
> slab object, next to ino 0:
> 
>   hugetlbfs_destroy_inode: dev 0,62 ino 0 mode 0100751 size 0 nlink 1 ...
> 
> Zero i_mode in hugetlbfs_alloc_inode(), as xfs_inode_alloc() does.
> 
> Fixes: 014ad7c42a69 ("hugetlbfs: use tracepoints in hugetlbfs functions.")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-e475efcf-eddb-4811-8c0f-aa346aae02fc
> Cc: stable@vger.kernel.org

Why is this stable material?

-- 
Cheers,

David

