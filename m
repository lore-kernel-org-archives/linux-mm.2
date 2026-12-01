Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6812606A322
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 20:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HducbSr/
Received: by kanga.kvack.org (Postfix)
	id E5DD36B060C; Tue,  1 Dec 2026 15:37:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E35546B0629; Tue,  1 Dec 2026 15:37:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4B246B0640; Tue,  1 Dec 2026 15:37:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A4EB36B060C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:37:21 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2E6FD161047
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:37:21 +0000 (UTC)
X-FDA: 85496574282.12.0A40BF5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 5A059140006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:37:19 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HducbSr/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796157439;
	b=yx1NxQmJB6CDQ4rZ3OkPRlxF3XAdqj8eB3w7U+zBRAh62/ixKM1cB+KKlrJK4yb8snllgK
	rwdOwZLPhmROtsUOkmGmTrIk6rsZhfc8XGrCNLVUDOP/dlGcNHu+dLJwCNWyEHNerozjjy
	nFuXU5Un4sc44TO1Y83LnLLP2CqzyOE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796157439;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JiGh/KBJLRdW5QT8YJEIlOqK2DTxiAAia9zaaJAZy0Y=;
	b=2Y2yQaUxOOEVif3/GI7utCFWP0XKmBo4YAc4j3RL0JfJM1R32ohPtHi1IG7BFFYYDkTarM
	AM9huey31b+NIgVKPYBrCsi62CxFBBUMr6d1qQ9Chq/ikS/gaVw6FSAKeKiqCl6YqHzBON
	iPX7OcjUrhPi0lA9ix7YlEb1sdoUSJU=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="HducbSr/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A7DAE43AAA;
	Tue,  1 Dec 2026 20:37:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 623C41F00893;
	Tue,  1 Dec 2026 20:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157438;
	bh=JiGh/KBJLRdW5QT8YJEIlOqK2DTxiAAia9zaaJAZy0Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HducbSr/cPVOlGIeiDfusOdDITu61+7MJa+AVX1hkF9mnz33PlPRBdAZNdENRSF1u
	 HIN+a7gEit/qRsUDcdMbFAjc31Om5ROUT4+x9atWaZiYMerkP9JDWXD1F1ZA2hdrw/
	 Ao/ueydYGH2VIKQjYgc3ZdMcKx5m9eS267TnLef+wNMTkCtcojVe59oltGXIKCTEs3
	 bp7sEl6AzjY6pYYoOROINKpRw0Ucq8CUbC6fSNqphn2C1yBtc3cCqQnW2y1/yVJPDa
	 C4Fz/CGaw4W96M0WNEhwCBew7WmQQLmLsMvByOuBEWs+9aUVUynQPmbGW41bKM+ghA
	 TWMrWVYmXSv2w==
Message-ID: <3e4f54eb-02b9-4e2e-8c95-5108ea4164c9@kernel.org>
Date: Tue, 1 Dec 2026 21:37:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] mm: gup: allow long-term pins of CMA-allocated
 HugeTLB folios
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Michal Hocko <mhocko@suse.com>, Qi Zheng <qi.zheng@linux.dev>,
 muchun.song@linux.dev, osalvador@suse.de, azpijr@gmail.com,
 lance.yang@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Qi Zheng <zhengqi.arch@bytedance.com>, stable@vger.kernel.org
References: <cover.1793850539.git.zhengqi.arch@bytedance.com>
 <818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>
 <aw6PjVj1Z78xpqnF@tiehlicka>
 <a62c7f39-3638-4e2f-90ae-a8907c7938ea@kernel.org>
 <aw6jtnFk2fZi99-H@tiehlicka>
 <3eb941b6-6cca-435b-9ff9-ad5aa044588c@kernel.org>
 <20261201122831.7ea6961660bd88cef8994fc6@linux-foundation.org>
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
In-Reply-To: <20261201122831.7ea6961660bd88cef8994fc6@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ofzxa1esk7obxsiq31jgfa7brdgiu3af
X-Rspamd-Queue-Id: 5A059140006
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796157439-946152
X-HE-Meta: U2FsdGVkX19NpFoyug7b0TS76DjBI925UJRwliScJ6cGvSpflYH/XBFljRlS+7xrbJFuydWblFjb2am85w+PkrDiMDD6dKytRXP3toF3UiYfdEJK/8kSmb6KNHPAQqGWbEE5ub/1N/qQ0q2g64jd1j1RH8oPSrs57+GtIe8DRt7rdiCWDsWRAF+caO/XtztgY6cVAYH0E0H9DFDEqXXBoxk/kawdbzJwjFmmhXwrDUGTp6iyI0wwF0Oh9NMLUwd2Ze3LmbKlVB2y1sQmSmlwwQ+z8UvH25qx03Y1b7UrkavEPlmzYyPvwnNDxvOSGHVlaY9+eS2YneMqPEnDSdDHwHCzawnGAGbY/78Z2y6mDfsVsPsWH0Sh5LiThklvSEVAUx+hUQezkb5gBKfq2e0gmUXXwiWiXJnTvT4h4CvHKTfEsJBan/pPcCRYTKe0CgZUazcmdahsT3M/PWEt0XNibpynZt/WDIlBHnIRlpJNO6g3IUbQKPhpaGEs/cLrL3Xfkd02tGFKg3YJJV8VXtcx1WUWL1IdpwrMuPd0f59TYrrZoMsWDOL+02uQ8KDRuRaoXkh3ac3tRguiug9m1COynf6A1kMow4j0cvl95SngtU2b6ervT4r7TsNHc9vKV7PawFR9Y7jv5UJU0uThe/y/YJENr2u+TCte/7Z2WqPuvLarI+A5+rT0r7EdfMdap0Qm6PsvmG1tD/JM+OQn7A91duAoLh3/4VhlKW1jXsH0oS7tprSozNk6e4FU4tgGOeWwb9WO0kDsul5uj/jnpoVEooNpKMInshXCo9lJUU3ISeEtc/3t0LbTcyA0bBgM75FFts0O9O0M/W75E1hJUvJAzrIy5Mcis9sHjqd4aR2NLnBkWFoytitx10/HPLX7HnsyMl5bymswRg1Lt4F8B5oAYsrPnLWSGzcez1G0NKUltdR+Y2w1Op8jj4DsUVy1n6qcys1LyUTt/dVDAZaetOz
 St+3j4er
 kwNSm0EsDkNGG9Ajq1hgd18srRpkkj+GmaTjqqnuQm5fZECncLHr5yig8VIM+6I5v23QM92BIopxqOL3SqTHsXuW0vc1y3OFvNF0eO8u3JOFBzDVe5oUA3sVsFISPg0yxP+KinAIxCi1rD01GV+FgmffFhD6CFgCPfmBQ2lQL/biyWakF+wTxuExuqus2KZ9XiHsC9XrdG9acbrX3fDRG1Xxvt7n9zCnzV8PETOEBH0JhR4YJTBKo6tT2rB1qDTnWlLHPaU2aqmlMQQLBIEA8xgc3B6WpGUuAeloOSDelcPPU6F1pmvhdxP3i/eUlKMWxpAps8xyJvHvdwdmHJEBU2avW9Z9ZGYoX1sf+TwN2Mkn7wpobYzQG1VswqYK/kZdWhe6iKXI2En1i+oB1mwSqDDrGy/ESrZyEFQ5FZbVxnj+vspCZ4DOZMUs2NfP35jHppzh0vBBILsh59zUOl360J0KbfKD9yGxEChs7nFU5dwIE05n32AIJWCl2zBJl9OJRn++o
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 21:28, Andrew Morton wrote:
> On Tue, 1 Dec 2026 11:50:01 +0100 "David Hildenbrand (Arm)" <david@kernel.org> wrote:
> 
>> On 12/1/26 11:38, Michal Hocko wrote:
>>>
>>> OK, so there is an explicit request behind that. So probably good to
>>> have that mentioned in the changelog so that we have that for future
>>> reference.
>>
>> I remember a discussion at LPC about that, where people also raised the demand
>> for PMD allocations from hugetlb areas [2], which apparently in combination
>> makes that easier to hit for some workloads.
>>
>> Yes, we should highlight that in the commit message.
> 
> I did this to the changelog:
> 
> --- a/txt/mm-gup-allow-long-term-pins-of-cma-allocated-hugetlb-folios.txt
> +++ b/txt/mm-gup-allow-long-term-pins-of-cma-allocated-hugetlb-folios.txt
> @@ -12,6 +12,10 @@ through HPG_cma.  Allow them to be pinned even in ZONE_MOVABLE, since
>  memory blocks overlapping boot-time CMA areas cannot be offlined. 
>  Ordinary movable allocations that borrow CMA memory remain unpinnable.
>  
> +One use case is VMs backed by hugetlb_cma whose users want VFIO device
> +passthrough. VFIO needs long-term pins of guest memory; currently those
> +pins can fail or unnecessarily migrate the HugeTLB folios out of CMA.
> +

Ack, thanks!

-- 
Cheers,

David

