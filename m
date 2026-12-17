Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2B41C606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3IICI/C
Received: by kanga.kvack.org (Postfix)
	id 4BB676B05B3; Thu, 17 Dec 2026 02:49:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 492E16B05B9; Thu, 17 Dec 2026 02:49:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3824A6B05D1; Thu, 17 Dec 2026 02:49:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 072AD6B05B3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:49:16 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 48955A78D4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:49:16 +0000 (UTC)
X-FDA: 85552699512.20.45ABB33
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7CDA540006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:49:14 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="S3IICI/C";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493754;
	b=FoeDZI3E+BzAClLGAp5fawXoh+pp9Na3d15f75L/yyECfGnkF7VBi926xJZ3sxc5v3TAuh
	vxhMvBFMHJqX3Y8pujSymIwP9xCk8fAy1yF+DgbEEPO3PujRyfvJUzNMWPwpOPMMZSCdD/
	OHFC8qrNlersgXGGlGqHaSZTL8qi8zw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493754;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ydo+CqO9eaA+i7qFdl9b9Vxh2wlEll5BfweIFZ6ECvI=;
	b=NVJ3gfcXR/bOOqkCEcsn6GjeD0PCCSvdselhMFXKcg8sncPkBxmGsIX94syL+vZ1Q24Sw9
	wfGhBTDQZHRlx0CPL03G+soGcldC9fswhBn5UVyP5Vkejwrtmc7T9OqksU3kCzHjvFCldX
	acAfOo4HRvXqVnmmKh7uSuLnhaHM3s4=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="S3IICI/C";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 999AA43645;
	Thu, 17 Dec 2026 07:49:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CC0C1F01566;
	Thu, 17 Dec 2026 07:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493753;
	bh=Ydo+CqO9eaA+i7qFdl9b9Vxh2wlEll5BfweIFZ6ECvI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=S3IICI/Cl/Ykk8ifwfQliqj7fAvsheDa8Mdnm6xjh6EBaepPtvB2rkDApgZEvbpc4
	 y1a8Hj1HSavtVS2BxAH2zfacyyuDLJLtRCg5QmeTqdg6s7iomRkSMXOk//vRqEPG2Q
	 t0fwDYQ/P+NPRu3UIIUH13apxtVyV3GtI39VQYNr7rZvTv3/RKvjXZk2gOyM4Aitq5
	 CUcP9S8eSeh5gMjzzkJxyDqn4ehBHnSXkDO2pEOXPcI9BTqS5aIBkBTVMa0zsPYfdf
	 ddB4+0nFVN95hKMjy1N6P8i0ACob6RDLWmhirP6jstHpIqWMhXjDKcN4kyRznOg4N9
	 r4JQ5giJxMBnw==
Message-ID: <7d68ef44-9c1b-4ad9-96e3-1e6a8381a356@kernel.org>
Date: Thu, 17 Dec 2026 08:48:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 23/28] mm/memory_hotplug: abort offlining when the system
 goes down
To: sashiko-reviews@lists.linux.dev, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 Chris Mason <mason@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-23-294d43c772ab@kernel.org>
 <sashiko-outbox-274715@kernel.org>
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
In-Reply-To: <sashiko-outbox-274715@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 6rq1cytopm5aia1rpwaseoyu6adq5qw9
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7CDA540006
X-HE-Tag: 1797493754-20950
X-HE-Meta: U2FsdGVkX19tVE0stfUh0a7XA8c6RAwegbDx4l9HvNuE66qlWDMvOToXCjSzZK+S1KtNPjVcEe91g7k7vwNLJgfobkXxR7egeuob9Z/lgDC7oCdRQmW6p37mtYVN7mdDPngxFMjiYQDWo84W2fd35YHEqOEnw2ZdLWuFKoOATEK05vTYk/3rMEceHJeHXY5u7TPSokrPhbvTsSXM7OP3lc7hGjEjkDfzF59LH/h3yrWG6zPSzkpca9nBZx79nrkWJm5qg85RS/y5K8709VBiMspBhXwEnYHxrfL25ZpAFw+BUJ58MiTVPuWynknZjaNsv+eu51pyWn4gqKjfLFD0OC929IOv5NqUTdlJpK/uAew9TL+JherLFUOK6PhG7+Ru3/F7ZkakoLLtHmCSh5MnAogOC1wEUVPdHhC0NxUb6h69dTlJpUlcGqpynYol59nS06zdw1QKsxN0UgeLsJv36oJ4lZtZhUDeoehvCHMc9uAk8MbqhjuLwawZq5fHXPsV1tJqHytE1b34zPUCwiM0Z6677rpXq98ziv9lP16Q0c69KyXhJL5a/7i3OqthRW8acMaxXqEIvv7SIXEml31fHOWC31SjXmlzH0LN5iocyEw418FkqlCcTAC6D0s3lgC1aoydMD9HjvTXxFJNUn5sXtRpTK5BBWrZmxmruf5eNQj1DDgo4b9HFrNYgdpGVViWVL/Eqny4ip7lQIUaq24mGOUlg/l1JdwjXEOgu7dOEfwt5jx1EcRI+VlCOg6f14wgKhOqZAVX5FjsHBnP/B+xFf3w4q8MxJMoU9Tgg9nuIHuHVFGh+r9qy9WB0wV3dxRqIHsE+nHJyHAtNO8AYGzYApWm/mEESjkJECEIethG14IBQjReOYgeb2sICpEV7YyNM7drbkrBifYT7E9KZ5o+fTZPkPtRm8kthnuS0aigWl6csUALxasCT52x8UWQ5ZU8P6YHlOK+fvk4MAmkXZJ
 UdGwda51
 gHMNzQ5FsbFIjLGw8zoO65Gdkh0EqJ7PpjzUwd1ukY1kSX7Nmu6TuP0f858dPhQiXW650bjjRhODpBgTuoksytuLQ7q+VdFEUtMlfJQgW939CsLyEcyIXVBi9SEcrEUu52k9bQIHFixbN/LUirw9/YLski0EyFX+emqntrrPE115KPVlcrm6XRaDFiHp4rBUdOn5Oz4WLW3JT2TZ8rHvIOOw5+Ql+7qjYhv7GLkJYcZMzWDOhxJopSiJmDdz1Nfop0BNJsIzexkDK5OgAyN4yKHuu77//XG1TGCXishmKZ7fbWGn0BKL1cTmDbiz9EvQCxF94fZU8JMvisOIkT6w2KH6dFSEp/TenrFSHDdOBtZm72MdYi1YxOqx1bSEP6GicN6MTKM9wVhgIXf90q9XQfmmC+C12s3MidlV173il5tizvqRd/59RNWShVp6pj/UgkfjnNitTHyhbFI26y+NdCdiNeFFSUfTyAuyCz1Cy+9hAtjMSxVrwczRZ3s6h7RJZ6ZVw/uAGgTRDT6SJmBCTaHEdHOJmT5dtLs3Ovqc9LOwoidSff4GRyCnZHGi25t8m96VsUFL2ihuu92YE8ESM4wDyrXy87UpEMhHOblIq1XeUdrapcLaTTFQmlJ6ffT8GaHyo
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 08:39, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] mm: late shutdown check in offline_pages() repeats per-block
>   global drains
> --
> 
> commit 9a91a0919512e278a0c798429b823ab906caaf66
> Author: Chris Mason <mason@kernel.org>
> 
> mm/memory_hotplug: abort offlining when the system goes down
> 
> This commit adds a system_state > SYSTEM_RUNNING check inside the
> migration retry loop of offline_pages() so memory offlining aborts with
> -EBUSY when the system is shutting down.
> 
>> diff --git a/mm/memory_hotplug.c b/mm/memory_hotplug.c
>> index 2db2df0e70fe0..a1c4cc48e2176 100644
>> --- a/mm/memory_hotplug.c
>> +++ b/mm/memory_hotplug.c
>> @@ -2079,6 +2079,13 @@ int offline_pages(unsigned long start_pfn, unsigned long nr_pages,
>>  				goto failed_removal_isolated;
>>  			}
>>  
>> +			/* shutdown may be waiting for device locks. */
>> +			if (system_state > SYSTEM_RUNNING) {
>> +				ret = -EBUSY;
>> +				reason = "system shutdown";
>> +				goto failed_removal_isolated;
>> +			}
>> +
>>  			cond_resched();
>>  
>>  			ret = scan_movable_pages(pfn, end_pfn, &pfn);
> 
> [Severity: Medium]
> Should offline_pages() also check system_state > SYSTEM_RUNNING before
> zone_pcp_disable() and lru_cache_disable()?

Lol no

-- 
Cheers,

David

