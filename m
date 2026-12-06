Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98BC4606A330
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 14:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJI2zpFl
Received: by kanga.kvack.org (Postfix)
	id A1D0F6B00EF; Sun,  6 Dec 2026 09:59:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9A8986B05B1; Sun,  6 Dec 2026 09:59:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 821A86B05B2; Sun,  6 Dec 2026 09:59:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4CDC86B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:59:05 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D5CB1140722
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:59:04 +0000 (UTC)
X-FDA: 85513865808.20.3974895
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 15E1D40006
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:59:02 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TJI2zpFl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796569143;
	b=uGT3c4p1kIAtN9FscajT7ASgOlcxhzp8zdoeTfi1pvU0Rs/y6+fJnUE/YAeVWjiy94kMa3
	x1bYszmPKudH7/EmfF7o4y6woTEp7+tcNK/ObuoKGGHzTldaWB0iOrOqJDZxGkpaymQULJ
	fDPEdVgMxw6MkMOruit8WqZ5N+137Cc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796569143;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=umYvudanBwOVcvVjh6OT/gnopwotZfP1qsUSGFjhnyA=;
	b=ubIuLSzG9D+rz+Yr32cyckb1tN4oiCpy/HSS7KhsQCXY+GKg/pBzmo4VfNjafv8m43yj7x
	0IxonJCxXfuH1S1PyAoaL120WXtFwqtM+kEIBo4fg3N7r5UPoUdMOwstwsRIX6l8a3UePw
	aNtE8LgPNkGJSpnYJC5qHR9UB/PpfP0=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TJI2zpFl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5178343B5E;
	Sun,  6 Dec 2026 14:59:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2D671F0092B;
	Sun,  6 Dec 2026 14:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796569142;
	bh=umYvudanBwOVcvVjh6OT/gnopwotZfP1qsUSGFjhnyA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TJI2zpFl4fn7pZsyldkrAIoZt9bRvwgUaEzqGro/d9fM/ZoYHwXTflcA6IkSgT1Ns
	 4nsJ9OgEqqtwBVW0UMpZHWYg4AXW4DV1F8UKTahf5IUg7HbFvDknKA4xQqHUaHUpks
	 iWTN2YArEohGB+kMoYTMN33y0cugZIKeLxqxAWVejFi4/VO0SeGSe42ezW6VxOy4tl
	 uG293sGpNYyvScnIxzkGcXgAatYP7jBqw1Pp4gBc0cOxYY/I6unjJwa1uHbNsS1NCo
	 cDYDXZUIqY516Vw7UslDFB8FShcuml4MWMvp+P1fWIRTneKhqPxi7t2pAK+YDu+FdB
	 2r+Lg4r3bpyNA==
Message-ID: <903566a5-0235-4c94-9a86-272acd9acbce@kernel.org>
Date: Sun, 6 Dec 2026 15:58:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/hugetlb: stop hashing address_space pointers for
 fault mutexes
To: Zhengchuan Liang <zcliangcn@gmail.com>,
 Muchun Song <muchun.song@linux.dev>
Cc: Oscar Salvador <osalvador@suse.de>,
 Andrew Morton <akpm@linux-foundation.org>, Davidlohr Bueso
 <davidlohr@hp.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261206004239.3250411-1-zcliangcn@gmail.com>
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
In-Reply-To: <20261206004239.3250411-1-zcliangcn@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: hrdw1iebtfianemb9yzw9iu3hjf8xdop
X-Rspamd-Queue-Id: 15E1D40006
X-HE-Tag: 1796569142-807566
X-HE-Meta: U2FsdGVkX1+i77gh89VBZRw6ByjxHcUQMRFwQyfZzL1HW2FtFP6klTG87JzOGpcIEP/cw0HH2luBfkcq6vMFidojB40NVGS/nr3H+OZ4VgmheV4CmMBYqRjxNYlRbrfoaGcj/WXH0KBKmXnU96zSO+fuPI0xl3nDOzkEZ3cfe8vdex1jz0wbhse5yT4cMf6PaKCgKFySd6yoDSaDoFbVnrdNzSQO1566Jf/hOYZS13Lrq9EUtNumMfh0zWxH7KLMheN/j4siyccbQjSS2exM9pm2OhS6iDlN2v+UYtNSdoJViBx+9mxdhfTqMzL59Mgdc09U8TyzDQhcJotxGMeGGsqTUwVKp3eHazRFx/StMDOgYzBPoB6xKvaPj1wCpmVadBBWBMlTbOEfsKZHoT+BiCmAIo5Sdnwdu5ot8p8GDfBBNNgP+t3DWHzHjTbH7n3F6bM2xjL/Wq3RaiHP06M45viCvQWL+JrCYc1olG/oI+JY4SfSPPJeJjRz0aUlhULMPss1PVrc0TmRr983Wh2r+YVbSrxAC2RY8n2ApNPMoZCD8PITNqfUVfz7F9ColdENfYMg8YE8x7Mtid7gtoxwDprvEIbv5OGoKG7wjfWDjDGz4+0E6dZGoQhDAhODsuc8L1coZ1Bof/e6Dk32ni96BjKx87xZUysrXVEi8Ap4STpIt9I1nDO6bCWUyjb5YxWWcb2gdGcafPrva71ljx+fTNvxEshPfNT2jHOQ15knCWFm8dPIDTotxYJnhrqfXLlF6vW9LLsQLzFVbBAIg4ZZ7xxttZwwhPEgzpe1zqW3/ZYvLwIFh6gxZ3wxvRMDl+ikmA4SBeplzVy1+HLNUzrcSgl3XnnXwe/Yv4Gq7zde/7Arj1Vlnt8jnkekkIFoj+gvvMAhthmPWEimIROGPLZInyH2Ifkywtjo55j/FPmgXYXm2BIjd8irmfiScko1N2hds8N65vLFnW3a+oLwW3w
 gVNXCSR5
 9OdKk8rMq0Rbbytd2FAoWUd8IPK9tKoeOlupncMCFpPh04YMuTYKa1llDTpSVQenrEkYvWw+B9vpHZ5T8wu3VK3+pMf+ILW6B0Zc9HtJdM4YkXT09Ktp081g/AaYWyZo15/mlf3XELOmvj9p6mLvpwbVssC+w/KE2TLaub3VlSmuKumE2ZYSQT88L1A4byNk9Vuq8jos8kcKhWRGRRu94RJ2ccd1uzpEpuFq2uJvIehLz4LYzmRs6bsGac03vZKKQD2ugFAH0erHTFB3ow03USWiMD4ATNaJFYTdNaizwt7kidNwoy0vVpClNhb+z/caJllM7Z21MbgL4eRVBqgiu3vx7LlqH/65udgA3Vi29fJJTwqYcztgZ8u5J1qG9ykbTu7WS3ULl/BPFK/1ZQg5WU7H3HnsdX2TgRtu6m7i0EwGvfCp0esrz8qz372vKoX5/LrNZfcjcAdVUcLxnDHvX/ll3QuWmACbzmnYVQ8P29NXZ+gQOmNy7OdyVibuy0JZ+D2SJnPWBCIf6o+EFJPiIrQGM85N8I0ML+O+keibMro5xnKmvXxOcmh6vTEmyAYUqf0nnNcD1iIUdEwA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/26 01:42, Zhengchuan Liang wrote:
> hugetlb_fault_mutex_hash() hashes an address_space pointer and huge page
> index to select a mutex from a global table. An unprivileged process can
> exercise it by faulting a HugeTLB memfd mapped with MAP_NORESERVE. The
> mutex is selected before allocation, so the hash remains reachable when
> no huge pages are available and the fault returns SIGBUS.
> 
> Fault timing under contention reveals whether chosen indices share a
> bucket. These collisions allow exact recovery of the mapping pointer over
> the allocator-valid address range. Since address_space is embedded at a
> fixed offset in struct hugetlbfs_inode_info, the leak also identifies the
> containing hugetlbfs_inode_cache object and replacement objects if its
> slab page is later reused.
> 
> Hash only the page index and use mapping->host->i_ino as the seed.
> hugetlbfs assigns each inode a nonzero 32-bit value from get_next_ino()
> before exposing the inode, and the value remains stable for the inode's
> lifetime. jhash2() mixes the inode number before reducing the result to
> the mutex table size; the seed does not need to be unique, random, or
> secret. This keeps the same mapping and index on the same mutex while
> varying bucket selection by inode, without encoding a kernel address.
> 
> Fixes: 8382d914ebf7 ("mm, hugetlb: improve page-fault scalability")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhengchuan Liang <zcliangcn@gmail.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

