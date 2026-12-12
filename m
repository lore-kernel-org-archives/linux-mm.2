Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0CF75606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 16:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SrrOSen7
Received: by kanga.kvack.org (Postfix)
	id D19B16B05B5; Sat, 12 Dec 2026 11:40:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CF1136B05B6; Sat, 12 Dec 2026 11:40:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C07586B05B7; Sat, 12 Dec 2026 11:40:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A4C706B05B5
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:40:54 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3DD69140CEA
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:40:54 +0000 (UTC)
X-FDA: 85535895228.07.2780B15
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 8101920003
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:40:52 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SrrOSen7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797093652;
	b=BbFrrpYF2/pqdIUCivwDYfDciYdX/ZkiCTb7J8df66CDCo+Z4O3g5eJAqzYyuP2t1IfoMW
	GM+xPRsXfeXvUu/g/HGQ5Lwg5pab1qEI6gJs4HobEcPTzrEcgZuad6br2sC///nEEy2pV7
	UOwtaP8i9Csdu2mEfixPfE92CJBEpBU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797093652;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bZkIkqYKcybcyF3wjGxOS8WP5CQRzjo3pDQQI+rro7g=;
	b=dGVZGJTFUmm7RkCAGNGPrZwtlxaDl33D4o5HhBIaWhyWZYc0yvwIfIDBtWk/+pvBPqL5j/
	ivRRbo6ixeLmsJOLs1xFvWBwGLvVLUmwS6GDZdSCHdDx9MSF27Kyd7u6ZNHcx3JupCmJND
	viTQrG1bv9+LNaWbioASUi3l5zRFLvI=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SrrOSen7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DAB6F61253;
	Sat, 12 Dec 2026 16:40:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBF6C1F01562;
	Sat, 12 Dec 2026 16:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093651;
	bh=bZkIkqYKcybcyF3wjGxOS8WP5CQRzjo3pDQQI+rro7g=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=SrrOSen7vPVK06/MZUpU8Dp4X6NrT6bhPIUfC17lK/bedwFsjBUiGTvlSQVe2tLgy
	 sP2e/d3PoGQ8Kaq9+7lGDRu18Iob9cM0uq4GITLzN5vpomnxMBQFn1YhgQr/8gZNTw
	 Py4SEuvuVikR8KlS2MpiTPU32ScLGPtvn2PsuJln5ZbFcxoxeE6N+4j/lap/aN+VBM
	 P6JHHcbTv2wfMLZIi9HAEtG5cxP0XXAkcgG3lNT82Ozt9fzD+Ina4387IhuGCOvIcl
	 2fDM2ED5P9q3DQi43CmVnIsQOSgESE3wy1lwAGSqoT23bCiI6ae+SnpvbFthGaXTGB
	 wUJGLh09lWXsQ==
Message-ID: <9e04e8be-3fab-43e0-86b0-244a266fcb40@kernel.org>
Date: Sat, 12 Dec 2026 17:40:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 1/3] mm: shmem: don't leave a stale ->index on a
 replacement swap cache folio
To: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton
 <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>,
 Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>,
 Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
 Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>,
 Chengming Zhou <chengming.zhou@linux.dev>, Usama Arif
 <usama.arif@linux.dev>, Kunwu Chan <kunwu.chan@gmail.com>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Joonsoo Kim <iamjoonsoo.kim@lge.com>
Cc: Kairui Song <ryncsn@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261211141555.1093608-1-alex@ghiti.fr>
 <20261211141555.1093608-2-alex@ghiti.fr>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261211141555.1093608-2-alex@ghiti.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ciamyrcut6itxa9abensjz5defgmt65r
X-Rspamd-Queue-Id: 8101920003
X-HE-Tag: 1797093652-626771
X-HE-Meta: U2FsdGVkX1/0gqksDQu6GErJNUyiQn8WarXXKRHkNGEcTsEa3aEzYJ3ESD0DZvcM0g6JKOqHHF5aoJk6Itan6tzlEUE0TXrVph6ScbtlQhx87YsYmx0oCV3YqMy6dpB8I/t6ijnH/kcQdx5spJQZ7OXe6E/wxg8JBuOjIAsNafC9YqxQQ8YGdhz8qsvzTCzY5LUcUK4V/h5nOsZUvr8MUAqiKYjVp+Lpw7v0kYmGbTQFZhyqL6PGFjxGO9Bo3uK1oHrttmXZmOjIx9lrISzBYcXv6hSLhzK3wapg6T7Vp+FfKHnlox4ghA03rn03EDKIIZ3PbXFZCXWAkztQDWJ7Ey2ineFbt7VP7l15yFvO9CvBMCAQClR/6K/+RX+pikFHDivuA96RsZNjRFzzrhaUC01zTJ/mySONKysEXeAYAQfHP2WkQOVucd9sBe2GK7Uy/V8a/q+VWVd4DIZ8tPbxtKKfCOaHOEH2aGQCK/ieLJWG+NUB5X5gYsP62miL+mGXRFHs3jsCdmkm3JT6C/7Q/c1MBesFessi5fDmGGMQEdfQXkqlVeJEgzqtT6f19w+9Aidfhf+vWkYxX1PTtpQXGD1AaLfhwppM2hx8gbrnm9OTyCQEiXxo9atQHwr43LhWpRhiyrrb3tM9HvhFnkO5+/BoR47xFrdpkvLhKo4XAQ9jXEMC1sS1waDDfY0RIqlNcsP7mx5dvaO6f4DJqEtROi81U3yDGBRnusz7TIRdfwLckewi+dvel/k0yAUYPOPsXqdue+55cRMkPPJfbGTvmKW+JcrZfWJQEbfVBkSXYoqPhXZkdlj3C/wRRKw5Z+aovpuQTe/MfVAcr8y1fHYi6kfC4XudeFqAR4QSUsR8Ne2nhqcGIqMFuxsYyEEHrdDSqXn57mepM7yOjD8Kyn5i4PlPmg3168HYq5uWN0PjVHygJgfr9+PdI40pScLJLkPMlw06308BWff64GTlsOO
 DttgdR6r
 2MuhkLxmBpQ1ItyX4w/8B/S5iVvqdcQ7F9lv85IsLXBzxhaiYQUfslZpkfRiUBZjGKpFi2pyyNYCkfglCNNVMLSzyWJ8KY6IGTuEDgxoTu/MqGAFuNX0KqOP5E1GohrpHjklpV7aLZ03+MdFn/Ep852xwn+EAPIBhZCEOBeHxd6J0R92AighDTimeOfsMIfAlMo5H5YJow2eM73/x4CCUvs5E3h2swSwCxzeQJDnIMLzVTbkFJX8aKqnXew6bjeKXCecwmVvTe2ht+lDAwqJDXIsJdeVRzzc0bwKlp9EMgXcjKRiXezIGvDcVDcRiap400+hmG6P5yAHxNS/7IupANNZ8Kiv1ccCkC9gGRs1r3XdzxZtpB198aGDcwOkcO18btNfTgO6ObcJs2rmk3jMDugnGaGFj2PkSq9+diCyk6sknoOR5oQ1mKcrVvwqSd0OS+IPXQmPIaJvPrXjRTkTQF6T+q/d6M/suB6RpW3Xx/5KQnSRz89j3Jd/18fRVUCghY3GBa/gTPfIvLtMPlg1LRPKUrzSa5d5bf5GFx1sjufqEG+3YMhWDgDQcsuLUwXxMhuaN5qWqWRFIEZ4LLv6X7su04Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 15:15, Alexandre Ghiti wrote:
> shmem_replace_folio() allocates a new folio and puts it in the swap cache
> in place of the old one, before shmem_add_to_page_cache() sets its ->index.
> The page allocator does not clear ->index, so until then the new folio
> carries whatever the previous user of the page left there, and keeps it if
> adding it to the page cache fails and the folio stays in the swap cache.

Right.

But until shmem_add_to_page_cache() the folio is not visible to anybody, right?

So why should we make it look like it would be validly concurrently accessed?

-- 
Cheers,

David

