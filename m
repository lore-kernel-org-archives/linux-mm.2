Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91323606A33D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBDjd9q8
Received: by kanga.kvack.org (Postfix)
	id A56306B00EF; Tue,  1 Dec 2026 04:51:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A07396B05B1; Tue,  1 Dec 2026 04:51:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8CE9A6B05B4; Tue,  1 Dec 2026 04:51:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 53BF06B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:51:36 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id CAF4940DEB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:51:35 +0000 (UTC)
X-FDA: 85494946950.03.19BDAC4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id 0EC221C0004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:51:33 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DBDjd9q8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796118694;
	b=XcMhFsMwrD60M+TuWsGuIWWobPpYr82uq2bIfdvzeZOiv3LeDZ0pFD8zWxFQ4yWFRuT/ao
	8jWrlnsOKhTM7hjmo3cVcsrgWgfgka9aKItGgIrhxFYwsXkNsoCnQqohrVJdPsJtAAjEG+
	e+mYl/Gm1Iu+YJ+EP1zpA5wzP1ZDw2Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796118694;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xRmBROSkuU00KorseGyKbeIsgoxxK2wLPT8iK+yzSrQ=;
	b=75th4OcgNHaSZxtMi/tNzvYJSXWfHGwZ3pRnZTivke+WhaKM6BgACzPdKuDkh+MUdhasuQ
	ULJNitPzhoi20mfLG+H5OKalJK0hsB1yTBsIa+QRt6GEkVQa1IkpZQXeAfJnHUQ3Vf3cKx
	iQBJrAvS4n2atrpEKK0FmlWbw6N3LFU=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DBDjd9q8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 39B0C44098;
	Tue,  1 Dec 2026 09:51:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D9A51F0089B;
	Tue,  1 Dec 2026 09:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796118692;
	bh=xRmBROSkuU00KorseGyKbeIsgoxxK2wLPT8iK+yzSrQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DBDjd9q8TV7pisNU4sndR++2xvSzPkOJB8X0lnwFOQg5x5PllTv01L3hwK0OXQqNX
	 0pfkZWTti116Q8bdf+no/TNPy6U9EwuwK0EnRuDV4zjHVd9grl2YZKhOwWEMHpV5uk
	 NYIFF8bfjiVRHlH4l7ZP2JQynNtrZTqs5tNTzt+Fttk3u7ykZ4uMA7srImCiN/dVfT
	 DMKFHh02hYQpFZJGXaSrqf2T+xAywFdPolAAcgiFUsHz0ZcjbmhPhDtKqq4WTsEqrJ
	 TB5KVhgZEl80FN8FlZOc/U7PaUk+YUD1CrtXCCMC0hggtPupBnrq0nnetZjlro6jfV
	 bWCm1EEN5sH5A==
Message-ID: <5986c841-239c-442c-a53a-e6852b196d5c@kernel.org>
Date: Tue, 1 Dec 2026 10:51:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 10/32] mm/khugepaged: don't wait for userfaultfd
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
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
 James Bottomley <James.Bottomley@HansenPartnership.com>,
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
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-10-f66094116801@kernel.org>
 <8b84555f-06c1-4af2-94d8-5fed898977ef@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <8b84555f-06c1-4af2-94d8-5fed898977ef@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 98ndm55569iiwczggn69uq6pij771bet
X-Rspamd-Queue-Id: 0EC221C0004
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796118693-300624
X-HE-Meta: U2FsdGVkX18utMlTP0mGGVnxVkC4dvYwDnXeRtxgSScExhqCNIok4HzG7gGaiAdqSlHpDTzR2U8mxwIpogUu3H0RTMVkqYWcgYJqvxW63K4iKB24in7YTNH8LFOtzXazVa+IHZkzFPDMsw9B3dDNYjmSfrLuEmBkMsw+Mxmv4jLzYgrMqRfXHRmCg8nxNv2vpewFydgSb28J0xOr7lOwEeeWJfkEZy/Z+h/w46L/DhIWBp51XhKHh96HI9jPRAncpsZD0ZMQqjgGX+bMCHzrPE/NUEuH3bu4gFICdNgB5IIbVRvVayuTf1nPlHXWSsyYhX6RDeATib5xB9LILyd2aDD+TR3JqtILHj+lVI2C/E3/sqnq1/O5m7XGcDWVjSOKjww29RS8HTd6zaviljzRLpK/qLnWIl7USV8PqYTJpg8j/NfvO8pbwnD1cfz/Ep9Dpq1IrjQsSWU1mVQcuKvDEUdiuH3nuGqtH7j4zX4Iz6iDOjnUELe4uG8Lw4cnw5ZrkvRF7mF4yO5k3LYsTdGjB9OkChINSvfLkYctCzrKLaZYn7Ams2THp+CHF7o3/Zrhec+4pl+H53JY/is5JlhNrbjInDk4PQyhVoclQi4FXnf4tY6PmvLmnjhyZkG7bzyrTBVvFLhilYgiFOz1Vud5Kr63BPKi3Ity/VnVwHrn5hkIHp4J0ZLcrNkqd4KhHZibB7P9YU/nJBoj5gkQkYjSbbAJAy+d518L/6upjSrkzg/yAqf6V9iwCTi8hXx16U0CLrkipxym+wKK3/F/UdhL0QkUPlYPffUjxjw5QXYxFbV/4jJ/7ws5TRXkxI6sNh90vRzPSnRaZJRM7i+JQ0egzTsMhSoJG8g6hBteqX/YMaVbtS3zAgrvrzQ3fs3qiWyRZb3Vj9541u978ba72cR2N472eyd0oCaemb/mpIhCJhaNqVOVwuWQnuqhqWJLokd0tjbAtcrEqYEr7eLBJFy
 ISgPVCpf
 2M8Up0vXLWeuBJABk8yDRqmWsrQcer0uAToBovzEgLKqeLp/54S+etzbgwENKnp9jgkJzNQ4I4kTVNezYUxO5AUS7yBNxgsnf2jRpzyE8jK6XmVuJ2ivFnT0irSCM5wmd09rMWK0EdoeeJLLbzGjzOm1JkqL3rQmftvYCYDuTC4RdeiL2372a7Objx0zV/k0qevDimhX8fKwJ0/uU0UKNGVyD/6GHNizxFz4SZ659P7t7RmFEG3b+CesOOqjOSWK8Img5ePYOMJKwx1XbvpzFW7mQuljgWLydqNjVmbiT5F2Qpjw4aLSMHdTlLsIgpd92kGE9tJrOsEGGWuS9WGkk8P6QIhCw4txQBY/qg7958+t3kmtg7jnsDoHn8qBkB7BU8I0HxdXDerKYQczZCX6HJQ0UxITCPeO+J8kK9DsgcdRMaq5oKtvQaQgHXngTfUF9yMm4JXK6sWQywAFMQfC/mExJ9/qEB+EvtiZ6EOwyCjfQkVDCUiVbFiHAjO0x05rgbxfYjIpVgT93gesPMM4B2vIWTb9JlTQkJqnNp+DymzuqcSjrzqOsl3Kd9Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 21:16, Jose A. Perez de Azpillaga wrote:
> On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
>> khugepaged and MADV_COLLAPSE can end up triggering userfaultfd faults if
>> MADV_DONTNEED + UFFDIO_WRITEPROTECT races with collapse. The fault flags
>> are FAULT_FLAG_ALLOW_RETRY alone, so handle_userfault() sleeps in
>> TASK_UNINTERRUPTIBLE.
>>
> 
> maybe is worth mentioning that the hang also needs the range registered
> with MISSING, IMHO.

Yeah, that's a good point.

We can only trigger a read-fault, so UFFDIO_WRITEPROTECT alone is not sufficient.

I'll add that detail, thanks!

-- 
Cheers,

David

