Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3582A606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=AIxm6bFC
Received: by kanga.kvack.org (Postfix)
	id 5AABE6B05EA; Wed,  2 Dec 2026 06:26:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 534EB6B0607; Wed,  2 Dec 2026 06:26:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 423316B0650; Wed,  2 Dec 2026 06:26:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1CA1C6B05EA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:26:00 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 92C17C02C4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:25:59 +0000 (UTC)
X-FDA: 85498813638.17.B7FCC14
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	by imf11.hostedemail.com (Postfix) with ESMTP id DE67C40008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:25:55 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=AIxm6bFC;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf11.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796210757;
	b=zyI08MPZkhelIW+qLK0lJBlSrGYe00C4LGK0+cCW9N2rxXWiKnEH2uK7untuKqOyqinIBN
	Rt+t/o+FX8drD9y7yBcgMF4u5UDz41D7lKU8viNwAnAvt1XFiKUxmTRKJnTNAzMsEASZpU
	gVkf65pI9TJYcTo/TJTfwDc1LLWJhWs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796210757;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x4baiFFQZ+PMdJLcB/Dp8uFfMRQCVbl8S2ui6Rs/Kxc=;
	b=3WaoZa1AJb1GwK5BMEBeafbg8AnaCIf+6FP/ZS5rMn1gqDJHwhoo/09FDEVTiTg3lnZN96
	/QTxLuBQMXNlBnPgjFiuIEx+mPzKWiJ8XqKJwhWUNzH3od2cXamR0OLRiI37Hfz03q00TW
	etlx1qJ4oSnZrFrdViIp1hvmQaQJkBg=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=AIxm6bFC;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf11.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.131 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796210753; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=x4baiFFQZ+PMdJLcB/Dp8uFfMRQCVbl8S2ui6Rs/Kxc=;
	b=AIxm6bFCln1vGiAtQTRQGyI58CglWr+jn7HeoZiBKRela2Fey0XseqFSpfTjSrhijfUz0R18rkvp50hK1Ggu2TxQ9P2tQyf3wV6oUUSWxfIwNCMUMN2WICCikUigjEP9ycNuGwFkY5D0gjHXNfQYpQJR1FcH6+v4Mh92blOJ2Lk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=82;SR=0;TI=SMTPD_---0XG9kMbG_1796210747;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG9kMbG_1796210747 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 19:25:50 +0800
Message-ID: <d8254720-b966-48ac-b9f9-3e5c75a609aa@linux.alibaba.com>
Date: Wed, 2 Dec 2026 19:25:47 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/32] mm/shmem: reject userfaultfd fills during hole
 punch
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 "David Hildenbrand (Arm)" <david@kernel.org>, Hugh Dickins
 <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>,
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
 <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
 <5172b365-1e9f-45ee-a091-c5692c80b940@gmail.com>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <5172b365-1e9f-45ee-a091-c5692c80b940@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: xeww9bftf5cxhbtz9psuswq7dyirkb4p
X-Rspamd-Queue-Id: DE67C40008
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796210755-993218
X-HE-Meta: U2FsdGVkX1+eZZVv42IgvPG6ojf2WACHmXtGqHiIEm3xsWkh29XkRvyXKAS+fQ4RhRh8QSAI4RcHcg9CXJTha7QyzkvkWNDGy2BxsWt8Xe9iwEgoGQJOFa2gvYcYjUNzOn55H0/yuaB7TcNfQ8N7hEm4FB6Ws6sTFXJs5n+6DKvOMpEVyeVu61YE+3n2n0J85f0NHgKrdfTYKPQOBFz+3nUhLMu9wzMfH+2cvEOY2tYtBh7cvhmBU8LRKEOGtqEunmp9+7qETfL5PSmPaguXaf1C9Al4j/i1kS+AzRjt0dnDGXePp5XuOgwlSXlCaCorx6sKIcCaQF5Mx7Hy90WaP+/b6QdTcv0jpLGXckgzg4EfjEm+YtnbUPIegnmgFI/dxaPB8gOJdDI7BXZuW38Pb6U33cwPKe6W4+smIvv4adSclvfgLs4gAU8Vb2Izp5r4+x+TQH91db2N5NC09dY52RHRaePiWEpIidtlo5c055LQNFLRBHIfboIiGrpyDWymyfXQ97YmEEoLctdBI035oxzm6J//Sz79d+4i2JfvnWcqh/DcQCMdIjwD2QDwaakZ+r/KuYgvNg4Kfk4ez8IxeRABUCYzmgvhhE0DA2HYbUBvpnho+IUtNUwiSekAkjgB6HtS7MluhoNaJIpF/EUYz6AewzH2xAUoEtc0/nu0UGJLr3hNAl0GjjrbUiGAlxKLNIK3uyzRD9P7YUgGQbsXgNWNfh7NecnOJYpRUQeIqNISuzMAScb9xj8iQXBPbRoDBxiq1aCrzMum6XG4oGGpvUoGas5NWsoEvPsK3UPMhrQpVTHvv1e0KeVdEdNvpHgRRS+VkkFj4c0wV5vXA1zu4uE5BUBnF73xwM4X+7MPFRXOsZJRkrApO22LMJwXLpyhp6xVRfYpkihaItwtFpUguwYvK/MUE/PWSCl0tXDM4N2NlnuVE9w/jDU3bk+RmnPrytTgX3e3XPOoa8yPEsn
 HrhEoBCX
 6lB3DWYxDltNxOTypTrL7H/6kplzOkrY+eF/4+sLtYw0wCY35t8/BTO8gVOTopKVVM5hIqpkM+6hBcRE9h6Nsp/ke9qDhTIc6tcsmH3JWcQTMsyyfDecarxbWDbTFcyPTupS4FPjRbquI98coGPSwCyeksJ/UEEVbxMbeeQ7rNgkYSVtz98/CspQw8V3cdCKL0ymVOBR8+oe1HU2qeu6Yf6CKcF9S3WH0JCJ1oqEhp7+6VfwJ0b/FNyPXEEDQi2vSHaM69/McaG9OcuYBEjO8MfVjVIPsvDrxscBZMFj4W/Wurfjc1ldmEKLR+e+Yv8BGSf36MwQx8VDjW3uHCgl47+K3/so3qgYb5tLxDDVVpfuM96jWc4xDy2EyczYubol6Jo/eISw+fKCbPtYsDwiVkav0BwRkwthpGXYJaI5VdDjQjGRqLDwXeuFUhrXfguZeroZ1toh+Ogcp+7gg5/0pmHmtBvehz8NvyGl8KX/MlbTniJjSmaBXY5wEjSeDnPxCmuioPAb5Cf8WEPwkD1J6UIwgm8xYWWeIVC2rJnV8CoXc1V0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/26 3:47 AM, Jose A. Perez de Azpillaga wrote:
> On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
>> While punching a shmem/tmpfs hole, regular page faults in the range wait
>> for the hole punch to finish, but UFFDIO_COPY, UFFDIO_ZEROPAGE and
>> UFFDIO_CONTINUE keep mapping pages into it. The hole punch must then
>> repeatedly walk the file's VMAs to unmap these pages, while holding
>> i_rwsem.
>>
>> Consequently, punching a hole can become very slow if userfaultfd keeps
>> filling the range, blocking other writers. Any user that can read the
>> file can trigger that through a MAP_PRIVATE mapping and UFFDIO_CONTINUE.
>>
>> Let's fix it by making UFFDIO_COPY, UFFDIO_ZEROPAGE and UFFDIO_CONTINUE
>> return -EAGAIN when faults in the range are blocked, so user space can
>> retry, instead of waiting in the uffd code.
>>
> 
> the -EAGAIN approach looks good to me.
> 
> [snip]
> 
>> +/* Disallow placing folios while hole-punch or a pin scan is in progress. */
>> +static bool __shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)
> 
> to me this reads weird. I would drop the pin scan part, since only the
> hole punch sets ->waitq.

+1.

Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

> otherwise LGTM:
> 
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>




