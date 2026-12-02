Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6DE63606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGy84Qpr
Received: by kanga.kvack.org (Postfix)
	id 82AC46B05B7; Wed,  2 Dec 2026 16:39:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 802C26B05BB; Wed,  2 Dec 2026 16:39:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A9BC6B05B7; Wed,  2 Dec 2026 16:39:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E04986B05B7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:39:41 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 738F2404C5
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:39:41 +0000 (UTC)
X-FDA: 85500360162.25.70B0DCC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id A92BC14000F
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:39:39 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XGy84Qpr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796247579;
	b=yXySu7TjjLSGANBSSOxflUjiq4ucsYMbvmJ0tnh+mkOfECJOsQomOyJmo3gsc/y08rSVS2
	gy7k73ZsgOu48hjGptMegxQ16J2fnwiKZ6mJLQ+3HBLOoI5i454htJ+qG0kjzmOz2YnkxK
	c2SpuoGiZzU979Y9E2d3OO+B3Dz04MU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796247579;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2BY1TWsIGKzoM4c0vKLyB1/98C0BXpzI/GFynGflMq0=;
	b=GzHE/9tMOFV6ahbPaDYpi6PFmu/mueIfRNxgCQ5LdKRRlRTgOF1FQlYnssUBfpTrZjepPR
	bbjkTRXt66X3ayHvRYjDuKoS6Xn7t3ot7oXH9Cu7e7SttAYG784DpYIciecdRhE32Dheio
	fTCIMs535EpVVhKKOkFkX7jIV/fX6i8=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XGy84Qpr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 353DD6012A;
	Wed,  2 Dec 2026 21:39:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3124C1F000C1;
	Wed,  2 Dec 2026 21:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796247578;
	bh=2BY1TWsIGKzoM4c0vKLyB1/98C0BXpzI/GFynGflMq0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XGy84QprYiTPy4IOLnacVkysOvm9RvCqFiFL5KwxKtm8b4z+0/Ot9GPlCCob158Vs
	 +KAAjSzCPSKl+dzbAh0xP2PhFIWetZiB7wsoI6rTWgfsih9BRdxUu/BnxpcZUA9ixd
	 m5zYntbRyVWSzKEGzYx1ZBiL3l7FPcH4cRsFiUoUIdBQOVD8X4wDzkGkwzTFXTmoTZ
	 HVKQAJV0tg1fHCqB2B1IlWggZpcx59KN6a9Aiosk/4ZE1mFbS3PxzhNAGQsjWZKTpw
	 N6I8RvZ96VhT/wZHW35zZvgrHyjDzf+H4BYrlWbFhkST4wAFQ8Gm71l5X01ogyn1GX
	 5m26QSsM2bVzg==
Message-ID: <b03c9034-cfd7-4b5e-b680-1ee37ff0a52c@kernel.org>
Date: Wed, 2 Dec 2026 22:39:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/32] mm/khugepaged: flush file after unlocking folios in
 collapse_file()
To: "Gregory Price (Meta)" <gourry@gourry.net>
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
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>,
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
 Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-cxl@vger.kernel.org, linux-rt-devel@lists.linux.dev,
 SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>,
 stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
 <179624712584.2841792.3669492131184045443.b4-reply@b4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179624712584.2841792.3669492131184045443.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: sqea5rqkn6j1dtq1dx3cnj5eqkcaxh19
X-Rspamd-Queue-Id: A92BC14000F
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796247579-994750
X-HE-Meta: U2FsdGVkX1/GxJC9/NNlJ0q6MRcG8Q1m6xj4qXO5QrnpwKEmOpLVL8nxK0/G903NNbm2WnhG4wbBaNQicwApGk+K8TWbQ/lLLUApB1O9Sos1dlZOlUfeL+qwL+dz6qQvMmJvgrQ8TO1UjlQsH2jhDj8ojAMHjKHk/8yYI8Msnlfu4r4np06ijT46M/CmbwSm4KjtQY3JjzK7/6IJAPnb1R3Z/D4f8lF9V/2SPwqHuLRsPkxFbrCC1laq1CpWCaTHrv+P6UEEkYb9hQWDk7z6DKrKBtr3G6unoN+Aild7EKltfEut9ld1K4ZW2kWxlLAomvQxLhEM5ypsEg9Y0zBYEO1Fzst0gH9SEGP0vb6VHOFfAY9tPx+Sob6onJ4SgDxYB7CRpuev/xoulwjad5Ut/8Ujf4Cy05bd6geX5iTypTe14kAhEOcwMqyl0XLRGDk5VCYcj40L9AVncV+SVNzD25MvcIBr1xA/q8LjdnHi08051CQ4jPY73HFzXNMNTP3iCVe3lFSdSrkiRzOCaR0HModEe7EcamT4JxRugyqyG6Wud+FvXeD3qfqlE5ftDHsJIRRNUyUHboF+vmBhqIy/NjZgX976FulZ3E/sAnoBjYgSvceVyKHtZ9rG8lzFOf78Zvvz++TpEfLbkFEUj0bZpYJz7MwSq5ZY2uHiK6jmeWB7ohXOLfTyiUr5ZNoFZSC/F1/ZXNMU8Ti56WMPyQpAQqWkQKWOzypgdj6mZq62N39S8w/GhNDqrjRPJ8swktwbSjUlVtRYrNfDexzE6dpVjunacTSjfVvzzMGUfW3QMltqKBe1RNzg7BluhnSl1qb8kUPI4DlFa8BhMooBZVEOrg2DjHgseZ7NjvYaAVa6vN5hf6JmRrQ1WhiJP4QGvkAcoXy+pC4eIZR+XMSpeb6TRgBYtADl6E5KV2sB1x5yYMCDKB4lcG777l4IPzvJNLpATguzP+pr3UPTTvOehJ3
 BFV6JLTC
 iGYwhBl/qzcG1B1XzjzMG6LlTbkYq3n0nJcJY/JA5bX6Zl8eEvD1B8+IHDBdrmAbwMWUZXtnNHRC98vvzyUoYnDA9geOsNisGWWfULaxxhv6N99g7/X4RvHI5P0j08lqVsAM7Zsl1Thz16wVOH8JXzsrvPqqJR1C/Ibz85BX7/BNls/ttB6j3d32pMDY1iwAlpe6Cy+UZ/bL+8Fn1eGa00LiUtvia8evMThlAb8c0C8QxTnQ5Mq+SfvynEQHNdDHqEMMeEYjWwXJ5mJIPqw+ZRDeGBBuWFAe59D+I9JD0kWUdhDNUMpfLSRB43vFvsxxlrTCHnfa06huWs1KvQrqxNix0/nnllFLLf6j2COLkAzM4yPsCmfFAkc8ETBgcCLhcsDM8nns+ptYvl6hpnqP9eDpuBE6EJSo6lSFrAcocMgwBdJ1kk+A3Nsgl3MprE+pVR+8/89JcDavWG8tWQgyd3zUF1Nm67bg6+U7D/ReKQJOKg5f2ZpjCq88LIBRLYwdQpid7b/pChGjPU03ycBYMLxCx+FD/aao6x2A7YDAdJonvlhb7nkNkVZYdC3RBsNrrB2eR77jlgbA1nLcmjqys9IwnFrAgn1HeUJCVpNPVm9q1ZGB3cgz+V359eQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 22:32, Gregory Price (Meta) wrote:
> On 2026-11-29 11:06 +0100, David Hildenbrand (Arm) wrote:
>> From: Chris Mason <mason@kernel.org>
>>
>> collapse_file() calls filemap_flush() when it encounters a dirty folio in
>> a file that is not open for writing. At that point, source folios earlier
>> in the range are still locked. The writable-open check is racy: a writer
>> can open the file after the check.
>>
>> On ext4, the flush may need a journal handle, while EXT4_IOC_MOVE_EXT
>> takes a journal handle before locking folios, and a journal commit blocks
>> new handles while waiting for existing handles to be released.
>>
>> Consequently, we can deadlock: collapse_file() waits for a handle, the
>> commit waits for extent movement to finish, and extent movement waits for
>> a source folio lock.
>>
>> Let's fix it by deferring filemap_flush() until rollback has unlocked all
>> source folios.
>>
>> This has medium urgency, as it can deadlock ext4 in some scenarios.
>>
>> Fixes: 75f360696ce9 ("mm/thp: flush file for !is_shmem PageDirty() case in collapse_file()")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Chris Mason <mason@kernel.org>
>> [ david: rework code; simplify comments and description ]
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> I wasn't actually able to reproduce this deadlock, but i was able to
> confirm the dangerous ordering in a contrived test at least.  Were you
> able to produce the deadlock yourself?

If my memory serves me right, yes, all things involving ext4 were reproduced.

-- 
Cheers,

David

