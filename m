Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E01F606A685
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jep8dUMj
Received: by kanga.kvack.org (Postfix)
	id E435F6B05B5; Mon,  7 Dec 2026 17:20:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF3EA6B05B7; Mon,  7 Dec 2026 17:20:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C950B6B05B8; Mon,  7 Dec 2026 17:20:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 80E3A6B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:20:11 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E1630120B28
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:20:10 +0000 (UTC)
X-FDA: 85518606180.24.33711DF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf03.hostedemail.com (Postfix) with ESMTP id 0F88B20005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:20:08 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jep8dUMj;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796682009;
	b=DmGvsyCrkPgbCCz8l+YVgAcZ2tz/ZPizG+iVZrftor8+j+nGqD/iFE3WKSEREJt+5/Sq5c
	H83XdWU8JzD0XA/1//apw9SXAHjEhCg0+leyySc6BDg3EyvZBogIw3/aAoy8ZqYLTqWA+x
	HBd2fck2E/sxFXOLscSDzhj/gUQq/AM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796682009;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=URiTQWThNosTWW7MXTWD5fPohRcsgeXSSqcwCmc6teo=;
	b=pBSGdRnSC+9Q1EYyoLBOHaxK4JCtRJHDzGuJYJMlhI5fnh69neHaKzdp3o+AbuPD9nUH2n
	7BYTAd8AL5+80PbNBepcK1hJyWfPa94lcHTq3lRGnXOe6YkV5xBRojMhKBn8tuaJSBn25r
	vhYfqlBgC7DFAEnKJNUd6N5ZqwM8b6o=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jep8dUMj;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EDE514067D;
	Mon,  7 Dec 2026 22:20:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2767F1F00A04;
	Mon,  7 Dec 2026 22:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682007;
	bh=URiTQWThNosTWW7MXTWD5fPohRcsgeXSSqcwCmc6teo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jep8dUMj+uvSsvgV2jgN9TBIPMMzLDgNnal+0yhi5nWtN+S89WxHgImbi6Uf5PM2S
	 bDbvUIHj2zXIn8+d5qvVV3sKytQG8Di0gztOjHXMqOB3Xu+mVhFBQJSMJxf6eKTF2p
	 w+7rYxcEV30psBs6uZUKzFTe6Vo/Sg4wXCOVDSunvZkRuLoNlDmnN32Pcng/oRzyMS
	 38vYXwZpNaMTYZyhoEq9NsSpgd3hgxMmoZA2cpZxOSrkF1+o2Hwm4Zi//gRF0WpUZr
	 wnFccCbPhTjYfLdvnaeY9992j5M+MmAD3+w4blyMERTomkxW8oDAORuI6ZgqcgD32f
	 +KDRVPvs8Vzbw==
Message-ID: <00ed316a-aa99-460d-9be0-90cc22c6a204@kernel.org>
Date: Mon, 7 Dec 2026 23:19:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 03/31] mm/shmem: reject userfaultfd fills during hole
 punch
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@hansenpartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 SJ Park <sj@kernel.org>, stable@vger.kernel.org,
 Chris Mason <mason@kernel.org>, "Jose A. Perez de Azpillaga"
 <azpijr@gmail.com>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-3-9aad65727632@kernel.org>
 <axcgU_-Fxl0pmi6y@shutemov.name>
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
In-Reply-To: <axcgU_-Fxl0pmi6y@shutemov.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: q1wgnjdxy36p4jsm8byujwgj9srwgwrs
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0F88B20005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796682008-123520
X-HE-Meta: U2FsdGVkX19Gw5jtYrc2LCPYBiObgcx9sC4ZdxAkxb+ZzkFBWGAhJ/aQz98sPOuuJnvXGLUBuGqFfRI8WPZuSrpqPD9syCAe4ifmptoY9vqkirWfjC1lihotA0miIEmvbacUt/V4BH9qLWKzhmbquLJNA0QvzQjKsKKb0/LvP3gB0w5xRAsYEUTMYSpB5E2hCW0AZK+/6rIyyZyCsxGXBUuloUnHkFfTRnT1WkRlPhYMb0ENad09Bk97nhUcUGA+dLHdsRClSQrQIMbC+5GxvW7pk4CNVHS84AmHh2gFVy4sIH9finkNUsKrG4VsG4oCTAD5Q6dBPjRLAnFJ9uidvVbWN6uACm0KSotDIE096/JThvv7kPPohL8eq0krVjpnBDam1eMsuzHrerHRJ3Z0w6RJgH1qaQ6AxE/hkS2bZ7iqbC6+OLzG+m1UNuCope3DC9P/TyDkYrruQON0HFD9ozOywP26g9VJqia3+INbInoCRvSduTzzBINDiS1dcMnj+CeEOGpYIzQK+3DNEWJHUdr89PO9NQak9IuKWT5tAmsZKaKRufj7WcHu7qB9bzdQeCsqJHsFme588o93hsaKdmMOAHDS43ew8SGip9/ztFgjAn2ahZFgs7oh3ZtPt46VO5YsEAfLYwGVTBdeOxChgIKti1rUyIEGmofBeTusBjNVnlCDaJNib+pfn5etJhR7GijeOaS6SLRC2nnnSp2Myqbu+b02HT5Fqlj4VMpOt++nI2XcpPYd4o/qFOtHmVXHLo7yswlawtiR7ZXnnI3eIPzUIhwAktrz4hfgZKfV3z1PK6CK9FExHY0b4MBESRIYlp7XIEQ/Qgoxrov1y/byi8R+6i8BW0NQ/fiG3SqqtQeaCCtu+l18b8up+/hU8s3ddd/4xz7BrlBYg3fK7D9aUMoPyzguyB1Ztcm7+agf5V/gD5969ZLynfwIzu9nyJBW6Lz7HwloIwDIh2CsUht
 SPDT43qK
 TWJxz2RHJ4hNduHo6bUJ47Hl30FufwbOxyxprjim06E8gGINhdlsGQRdVe6xuREvGVREsJ/OmkcQSCxN697Q23QMe0D+dpIcJmjtqQMBYSMBpoPBzhz0m3YgOrSQ8bAOiNiYEZi1fkRWt1Dj1YQuGDBdDe2a5dOQhvRqnL4ErKWfLv3thyLmiBSjwYnpGCoLr541qWBxt5fB2MOrau3ww9MK8J7qBi8Gzx9kSTCGFnqZ+Jt4HJf83+R0npqWGI7kzLx8UKs5jyLxWN/Ava3n+bA9dARz0aVbi4uNf5RXLh7ckSANfcesxWw4xb8MwkrmL5la83dlb1GIN9zmoRnURFWS4/T2PswZt5f0cAZQ5SBCCtqwMhs0VDmj4lSsarrCzpZpBXsdX++FZN38CJvlflQzfB5qJXt9F9lXWVhkVvll/f67tp9X7dENuYQNL2eE+Lwq6cymJO/UT+VJNjpYvueXcRplcdSdVlKLtfR27NUrGJ5srz988SSnusysDI+q3wVqSyT2MxoEYUqITTk3g1PI4j8neh0HnNg6Y9b8EDPW234G58Qkb58tDDg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 22:18, Kiryl Shutsemau (Meta) wrote:
> On Fri, Dec 04, 2026 at 01:49:54PM +0100, David Hildenbrand (Arm) wrote:
>> While punching a shmem/tmpfs hole, regular page faults in the range wait
>> for the hole punch to finish, but UFFDIO_COPY, UFFDIO_ZEROPAGE and
>> UFFDIO_CONTINUE keep mapping pages into it. The hole punch must then
>> repeatedly walk the file's VMAs to unmap these pages, while holding
>> i_rwsem.
> 
> The patch looks okay, but read faults have a very similar gap through
> fault-around. ->map_pages() runs before ->fault(), so a read fault on a
> page the hole punch has not reached yet maps it without going through
> shmem_falloc_wait():
> 
>   do_read_fault()
>     do_fault_around()
>       filemap_map_pages()
>         next_uptodate_folio()        /* uptodate and unlocked */
>         filemap_map_folio_range()    /* VM_FAULT_NOPAGE for vmf->address */
>     return                           /* ->fault() is never called */
> 
>   reader                             fallocate(PUNCH_HOLE)
>   ======                             =====================
>                                      i_private = &shmem_falloc
>                                      unmap_mapping_range()
>   load at index i
>     filemap_map_pages()
>       maps the window around i
>                                      shmem_undo_range()
>                                        truncate_cleanup_folio(i)
>                                          unmap_mapping_folio()
>                                            walks every VMA over i
>   load ahead of the scan again
>     ...                                ...
> 
> All it takes is read access and a MAP_PRIVATE mapping, same as with
> UFFDIO_CONTINUE.
> 
> Do we want a custom ->map_pages() for shmem that serializes against
> hole punch the same way? It could bail out when the fault-around window
> overlaps the range being punched and let ->fault() wait in
> shmem_falloc_wait().
> 
> Something like this (only build-tested):

That makes sense to me. Can you send this out? Thanks!

-- 
Cheers,

David

