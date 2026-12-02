Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A90AB606A68F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QzKnY/OL
Received: by kanga.kvack.org (Postfix)
	id BD0BF6B066B; Wed,  2 Dec 2026 10:35:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA8936B066C; Wed,  2 Dec 2026 10:35:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A70DB6B066D; Wed,  2 Dec 2026 10:35:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 818356B066B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:35:25 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E35A5A7E5D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:35:24 +0000 (UTC)
X-FDA: 85499442168.04.6C92DCB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 1E9FD140006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:35:22 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="QzKnY/OL";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796225723;
	b=L8rrJ+sV011hq0vBBGIsNc8qZBD27mc4Ao5Vo6kaDhYcn6FutdS+rGn15Pe0N3bPncmYeE
	Q+7BwIjCQxnoT4hXk+nh/rsgqJEIeYhQcMHkiLp/cR8uXzpGav/3Fc3IFUd8FKbidcIPCW
	OKdtyLB50uORWcOjvPttpVRktb4C9H0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796225723;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zQYqXbzfc165QZlWz2FUx1yGrlPvOMRKr+MnrQ1kbCU=;
	b=wLBUSz1iKYc6bcEujX4Db06VKdhTIbpundFaw2h06h+VHFBjprMAlkZMHlPMwVqwbKpcbh
	40ivxw8FLG14Wh38c4aaW0+DBxeZL8K86VpJxhY3Ml/52GHMVjKy+gvCWR6nn4J6+BIxzE
	Er9vKAAZy5ttShS00De6o9BkdCO2p9o=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="QzKnY/OL";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3CA6D43B25;
	Wed,  2 Dec 2026 15:35:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D2041F0089A;
	Wed,  2 Dec 2026 15:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225721;
	bh=zQYqXbzfc165QZlWz2FUx1yGrlPvOMRKr+MnrQ1kbCU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QzKnY/OLj0m3juzUERiNF5IMjocXiiOD0zV1fx8IzWcAbHdRrkQhbbCWWuYwnldot
	 q4SKRVIO16KDeyHKxMmLVXLd6ddOkh1yYGIrYWefnf02G0RcsvHCIOvwcV09pu1AN5
	 +0T7YbtYL7IdY9DTMX4EfS191ty8qH7yHxneKVgnlCGSKza8vFlap+Z7uUNiMTmncw
	 /x26Dk1+f6UPGZZhxtMEBUQL+1Fm5sDyK0qtBKcRbWC/0LXYs5lWzEaQskBvFTiYTq
	 PuwNHf5PJt7FCgg1SCoeDBq2HZeIPyIvt4aixLiRPbQYJLmHo56AUFUSJEJ3fOKTOi
	 dSFG4WaXyjCVQ==
Message-ID: <2a677bfa-6800-4c83-a5dc-bc791cdbb24a@kernel.org>
Date: Wed, 2 Dec 2026 16:34:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 21/32] mm/migrate_device: mark folios leaving device
 memory dirty
To: Alistair Popple <apopple@nvidia.com>
Cc: Hugh Dickins <hughd@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>,
 Kiryl Shutsemau <kas@kernel.org>, Manfred Spraul <manfred@colorfullife.com>,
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
 <ying.huang@linux.alibaba.com>, Hagen Paul Pfeifer <hagen@jauu.net>,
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
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-21-f66094116801@kernel.org>
 <aw-ZHVSvnUWE2zr9@nvdebian.thelocal>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw-ZHVSvnUWE2zr9@nvdebian.thelocal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: b9pbdgxn347pujf5exz6jjykt97dqb5m
X-Rspamd-Queue-Id: 1E9FD140006
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796225722-262291
X-HE-Meta: U2FsdGVkX1//JDesfpOdyAbyYOiWYac74PhEfM//8sidGZdcHVaf6KHFkjKaEdHsO5Yd2vBiVyt3pFACpPZpv7TDQ1XbiYbpo3zNNfpLugouzo6rTkteAPNNLRluwtK7A3a58wKNXL7jFViCt5YJ5nw7JuPnx6Oyexa9S7TDD2DMKPSGl1e+WKPySSVBBm4HTL0FrIeJRiuQsjziYbt0WlnoqhLySl5AyOthOOVJLUQDWgmXyRDkVWnRpF46XVIlwkxSVf1s76DRXeXwrxX3EI5W2TBGvt7zwBPOll3zY0mEgVOaEpOyF3jOmVJdtzsABkrtt61iqVCGDQrx7BfS4nHgOIHI9dtQOWy64gfjmeRO8AUCVRljBg/kQRKlEwHP8V5/jm0Uu4UeIVUUarvf4qPOaRcfWIOZWnbRO1zV3jIJ72nIBa4rkWvW4nif0zANimHOCPmtBdN8iCnDFlDsVrkRjx7VKvlcQh4dH6BbgNCaaFZI83LI91U+pN1WyiMT3fWOmvvJtiUUJ8c7TP1H28TyhG0l8DIpnL2ABvW8FRHMG4m+3672S3r6NQTAjNoI7p8/2hhUKvVtn2z0fqkTf1Nino8fLX1mL/OSOxGIUAWBCSMVXXNMhLt85Sm9xGt1CviJOYYTwBHlf9YHz4p7Ca5+XISkwxXYMMBEi9F+8QlF6dhDht5bhvJWoDOSBbroSAVKoUJi+8FmflMRN7qkcIEzwC0Zx3OgEna7qKTAgaLtmL9cKyBpV/Np4CVTxsbJoJikj8KiJEcli59CrBu/bgFrhBpB7pkQnsChz3Tyeg4hGoNuLJhbb/7MpM0oU76liwL9xfEzHdLd0NwoLKcjKoyConxIkX+KMswUzTOzN6KJvxZUWFIdoVpP/ICKW3GJo1R8+34OCDpGE/O0B18o8XPSAGEXG7TXGZdccZTcDEXCfa9b0I54BrexGPF3gdc7KrSQL/BzAXIHd823RFf
 FGRDjYEQ
 x0XcyHX0l/msrSeJIeGyq7dwNCfbsQMoDFm0Terqj/k0ZhqDKOj/bw2Yusb+VuQwYzZQx3Nn+XEh+wqrZnz/aiOZMeJNSkZbjj+Pd0lTqlJs1yGHVKam0VykBs2F9edZrmGv4g8l+GVPY3d9LfBFNCp8TaoTy1j6Iz0hYsq+TFk8VH/I8GZWftsEoSAAXOPwT/bCR2lafKVJQwxbZFSA/vjl3Mn/x5Gly7kgZeEhzVyUSb+NJTbzW2j+0Ibr1YxTOSV/HHoVwPGxhvhkRKSAKMi3IMH/oxxcNL07n9rBpi+QG+E0+HwQjFw2tuEfFliXd+YskmOexbt9jmePkH9ZupvR0Zoqs1C1Eed9u4GDk5xe2Ltq94CRYwmUDC3D4IlnTp+1mqjazEp/7+DxXFQ/0X5mrpq+c8EDte/tS6yuRU8JM2wD93FJ6zbwzHfrP4cXtdn4m9v8Xl12pWrMFuniyvSmzoXTeqmPSZTQSALLZTqyrqcDxlG8jwEIT6QRNcyhKWobOzPHF17rOLPvn+Z3PyFyGg8lsCEqVYOoyWiVORdzFTWTTBxfAUQh1p/qRvhdEndzriD42qMqN+W7mOnMnYJhDfC4gDkPnH88D70CnmamGjETOHPxVulIzZopc6rrO70TA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 05:15, Alistair Popple wrote:
> On 2026-11-29 at 21:06 +1100, "David Hildenbrand (Arm)" <david@kernel.org> wrote...
>> Device-private page table entries are weird: they are non-present page
>> table entries, and the device can write to the memory without the CPU
>> noticing or the CPU page tables reflecting it.
> 
> However the device itself could know.

Right.

> 
>> So there is no dirty bit on the PTE we could sync to the folio. And
>> usually, nobody cares about the dirty bit for these folios, as these
>> folios are not on the LRU. Device-coherent memory has the same problem:
>> it is mapped through present PTEs, but the device writes through its own
>> page tables and does not set the PTE dirty bit.
>>
>> There is one problem, though: when we migrate such a clean folio back
>> to system RAM, the new folio will be clean, and will be mapped through
>> clean PTEs.
> 
> Unless the driver marks it dirty before finalizing migration. So this could
> be part of the driver contract - it has to copy a dirty flag into the folio if
> the page might be dirty. Of course no driver I looked at actually does that, so
> until such a driver comes along I think this fix is fine.

Yeah. But the question is also what it buys us. ZONE_DEVICE doesn't really need
the dirty flag. It's only relevant once we move back to anon memory ... so any
such change would need a proper motivation in why we should care.

Thanks a lot for the review!

-- 
Cheers,

David

