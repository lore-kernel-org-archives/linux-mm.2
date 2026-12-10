Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F34BB606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0x8WPv1
Received: by kanga.kvack.org (Postfix)
	id 8B94C6B0795; Thu, 10 Dec 2026 06:35:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 842EC6B0797; Thu, 10 Dec 2026 06:35:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 709916B0798; Thu, 10 Dec 2026 06:35:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4748C6B0795
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:35:51 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D45D814068E
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:35:50 +0000 (UTC)
X-FDA: 85527868860.04.D0615DA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 0D5BB40012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:35:48 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E0x8WPv1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796902549;
	b=ou/qezKKu05IN8Mnaf9HAkXN9eg3Md88WCKbwoEQdOuqk1FiPLnl+x5/H7A1wXa1hars0S
	QsXUldCqOzDWNQju4dVip6fQD/+B5dv9ZdjWCBlRrRuKzUbiT16YPj7KkuCY0R5VdVAIZY
	iqtJq9PJYlJQrYdclQbDRohoY7xVwWk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796902549;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1t/9WIonwFSfhx/kdCw1ZGWqW1GFlxB8FxffuvGvY7U=;
	b=ykHmLBdLHD5GWNNigWGGZm2/QAyW6br8q0sQ0eszcqPUdgcXn3Cd2aYjsGhvQn/6Pwb8q4
	ofThA5L0LzaAmMgnCDwqeLzKco6lKG7yISWYXfMi/u11qK9Z2CpIkT1VATzWXPKAQeCw4o
	pvZgwTRTYhnDWTAZ4oR8VB1OudQ75gM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=E0x8WPv1;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 345F743DA6;
	Thu, 10 Dec 2026 11:35:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B39A1F0092B;
	Thu, 10 Dec 2026 11:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902548;
	bh=1t/9WIonwFSfhx/kdCw1ZGWqW1GFlxB8FxffuvGvY7U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=E0x8WPv1sAbOqeReh0kuqAUX74Ww1hGUQCUm1H7q9mdcAEe0JgserruX8khUrb261
	 +UuebEIsPiDkXwWPwnRkM7lK7gU907B0HlyL5sSgDIPMQgYxXjVwPqB1ABrD8upZ6z
	 dy5BPXkFZ6dx/nNZb0Dp8FanIyrfHQAtc7U7ZFC9XoTgSSSM4c3iAuVst6f2Hxg401
	 gLQJ0s7ULEiwwiVIBFjo2lyxgg7cmJrEOB3ZHI47nrjxw4nS1TO7e47CqrM0+X1tPK
	 AQSOoOBO8xTKUr+wP4N1vepnZp7ATRX86maXNPZbd6WD9RFdDWCoobD7b1q+4INz+X
	 iYbRz7zKi7BLg==
Message-ID: <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
Date: Thu, 10 Dec 2026 12:35:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: Avi Kivity <avi@lists.scylladb.com>, linux-mm@kvack.org,
 kexec@lists.infradead.org, Alexander Graf <graf@amazon.com>,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 Avi Kivity <avi@scylladb.com>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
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
In-Reply-To: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: wggykbi5huf67ytht5phkxjtni31gxt7
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 0D5BB40012
X-HE-Tag: 1796902548-162358
X-HE-Meta: U2FsdGVkX1+6o4fogN4AFmX5bMuBSe0MdcrDCE9ik55BjZ+On25+pf7uhzRKnqTuahHF9ZPB/I8qikWNjJnBePjJ8fKK7U2Y5239qDH3ZvE1uL3R2Lg5NNE92hXyelw5ikyiPCvbhKs+3L7dNOiZV/Tg6S+6RUPw476yaZGy28wW0qiMKYmauvtPrB/wrD3whL+GLEKgmHGsfrGxmtBLZCWjOrankQ59Zbifmf42Ndqwt/CAi3g+Pdb/Z+PI3fzS9ndoIlqK/0ihQt5lL9+Ma2bjBZrsG7LOE9Z7oC3H6z3ciNapFIkX5F5mHP7uxHDcZOI0+wywt/PNnV52dizeAoSowLTys/xprme1p4VdylH8hPduKdLzLcdWrG2XvCuFyT47nzuzkQsmbR2gOxYlutfDHhH5Eo1+Y+JmLeUZFHnos8m7czVPHDocK+cnIBLHfMMteyAXjKECduf9nlHwH4xZYXpn/hrNbQeGBDZXg8E8g9PsO3yk3bsevNEA3SGXiBba06eX8etJj2UTt2Ccsxj+4ayJ122h6d2GC7wRNta9nCCnaoXmb8EVgdKo9MwhKNHW/LeHyhXnjpAYUjlZEJ5UUo5Czoczl6R5/ArbBjt2nqsPxZ5P6AlMLu1d46yyt7GrkKr4gC0sL/07q3BtMU0GIcAIk7W+DzasZn9TX7zaCyo2ufdeKxyvbNAoDRHcn6U7ccfa61scG3XnPJf2NRAnxvPU604n6oLRTk40v8KhZHV9P46VmnrBAIqwoehO0TB2BkutBJXoimxYKLIdT+JgsA5xoLyIKzJQLE+0oM5T6OA8mbJhO7kX6XdgouhBJyt0Vcq3C00ZmbLXe513/CKh/r6AOr+MivbODdMv2AtKUnWKLAif227l/R5Pgz+lwzVWt0G+nT3PbxRNTk5tKvH1N44uXXwiYDYQAvfsDLhN3BcopHlmD6CBo8pHls0qJiRNlN2djgwnmLNUd6y
 KN6gvO/G
 Jem7/KgOGpDRtzsj8/6P7C/qVKshVD11XxRBXBe7HdZtpW771rIi8/ojFi0I+iyl2j78LWJwq69+aJMva5wi02tFWrDyqTilyihHQ3Jd9LHmBlNu/O3cYmGSaETXzVDKRWGD7jbGzlvqA6QpPbGYF479h/hIBwHu8VbMwzvlFQUCBedFEw65AymGeJanKTs9B2W7CLqhNoEsKd1vJ5E0kIx/dn0FwxVg+TMuKqTb5jslTJ0valxgZsjCbDWh+rH+hGOzW7MAkG3DmVgFCjNcqhYmF3ykZoiTCtC+3YVuOOeFXPcOXEW1LBk8i5+DHMB9emAZGkKZWVzOKxMTAw3s8Ubkue3RIDaydlrZvpKsJ8HA2QADf0P2cH7RVzNbk8Zz1K3V7Ox6k0c6c+ElWcXGCPY45rUOFFZzlv4qKwbmKuNo+mLRRXkV12enrRs9MHFRqVX+/fLJxQWytQJP/ei8fTFKNLJITGspkgCR2eCarn10cv8M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 11:33, Avi Kivity wrote:
> KHO requires a bunch of memory to be migrateable. This conflicts with
> applications that preallocate and mlock the majority of system memory;
> they may start, but any reserve they leave for the kernel will be
> shared with this reserved movable memory, and OOM will not be far away.
> 
> Since distributions are moving to default KHO to enabled, add a way
> to back off without resorting to a lengthy system restart.

Find a simple way that does not require any core-mm changes.

Like using a cmdline parameter. I know it's nasty, but so is having kho as
default in distributions.

We won't hack around kho problems in core-mm.

-- 
Cheers,

David

