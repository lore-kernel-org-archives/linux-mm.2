Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1758F606A33C
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7VT7ODo
Received: by kanga.kvack.org (Postfix)
	id 2A78F6B05BB; Tue,  1 Dec 2026 04:45:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 259F56B05BC; Tue,  1 Dec 2026 04:45:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 11FF96B05BD; Tue,  1 Dec 2026 04:45:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id C620B6B05BB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:45:28 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 50BA6140D73
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:45:28 +0000 (UTC)
X-FDA: 85494931536.26.5A808D1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id 712F610000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:45:26 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H7VT7ODo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796118326;
	b=I1udaOX/mX3tqPuT1OGZJS0TVz0j6hT2ZYlxCknhcC+pjMlDWBQiuafEskz3xRYvXP+9tf
	LGgbGVOp/rGLBfQgGqFMVYYVF8YL5E5vMPQ8Wv3dsm+SGHmsPreKPT2ad/CVsOvjU5teIM
	6f5SQPX/3n6w3divfg8hHzsQQJPsABg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796118326;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pcrNQ9VNiiwrgR1w8iZLkwS34Vpe0w7okEY3QQxIL3A=;
	b=yuwiOI/r0cB4r0MH8avfnI1tLycz/wVcLEJdTNiUROlN2UXd1aTbUqalDuB1vAwh2yWgO4
	mYgx7ftaW5rY97fMnR/TEh7J6crEUYQnODM4Fx1YV+JsDRoTpvoDArTBUzJf9I6NhYGrmt
	n5IooUxwsa0LKnWICyTpBgH8jEalMfM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H7VT7ODo;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A4A9443DF5;
	Tue,  1 Dec 2026 09:45:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559D11F00923;
	Tue,  1 Dec 2026 09:45:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796118325;
	bh=pcrNQ9VNiiwrgR1w8iZLkwS34Vpe0w7okEY3QQxIL3A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=H7VT7ODo7HkUUYcwdrMO6OCOg7FeGKbdI5rrbZDm3SkJrrveRIPZvpV2BcAuspyxo
	 tLdc3HMGc7UVl1ZkcYIhO9HAw2R6okcd/Tf708+OIyj50tWnMgqzGVg2+U74+4Q7ht
	 BteMOFu9G8QgyerfrdywFtrF1olY9j9zutzSQ9KC7BBYDgfU5BxOM2Mf1THcY6YYeK
	 Xr0Y4F5rft21NH71n6at09XM43QRQ2i69Hl/kIZvB2KZ6RfousXgiDqyUPhJzvInN8
	 e/9Efxl21kN/7o3d77pWUQGNr/SnE61baUFBGTGvc/F2xMUxgPY+q2wXWCM7mdBnnW
	 ZVSJ543fOBIwQ==
Message-ID: <064c5db3-149f-4bc1-af9d-79445f3b623e@kernel.org>
Date: Tue, 1 Dec 2026 10:45:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/32] mm/shmem: reject userfaultfd fills during hole
 punch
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
 <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
 <5172b365-1e9f-45ee-a091-c5692c80b940@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <5172b365-1e9f-45ee-a091-c5692c80b940@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 6nbhg1thtbn5bmp7phdib7pi7r8zwn4a
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 712F610000F
X-HE-Tag: 1796118326-686759
X-HE-Meta: U2FsdGVkX18+aoc5zk/T2FlpEhlJ3Qxx51klnq9dWWpbdwD8AITMAkzS385ldkYpc0xBKHuWKyYI4NV6HuJDKXonDeO8fskBMl8MIyZVuk256vBpvI2+SyskwJFedMZjFxR6r25++oTV+KIXzdYCPFtsuIMD91HVEN+qCsGNPOlG5NWDG3R67xHEE2bzUhF0q9zh23FHeYsj++kAm1g3fkJpekY5EPkMDOcxavbfOrw1yxEPPX5ku3ubsUcp+MJ22RP0NpdxdrKI5O3bu4+bWtpOYSnTcZlcEYWmAqwqpdoAK324MITqHPrAQhoZqSBDWvTNnzDpPtOZFwpzMODuiko9ZB4eWP9QgioSSQjaynyJ0JS28NVluC/Aq3DgsiPA2XMeQ6vD2LcjdDJZkNoiwtBW+R9SvS02KOg4cfIPwHXSS/5uYPYwwsVreYz8NBPYC3jKaZJ4tT34V1kLphN1HAVo8+6jDz4k38jR9gPUr2RXUX1mOlnNWjq+cBf6mIwsTuBKzOJ34iXjqxPZh0WLcRvudc1SVYW3nMaxHwmBLArjdxC1a06xY3DqWq4wynoI4NFwXoPqPmUfbqXaf/VjK+miDJfdLIUnhdzJF3YcYDCCjz7ghHY1iwIlAnsJe8xuFKfb5XwGmizn5/orulDGLp5eI1bWAU8JXOLOpCmDXe6rrJib5WcFpa2j4cEZaktr5yISMd0+yuIqhZTTHC4ZwZYbz3IUjlc6MkKcyhEvC9Nztdkpbzxq461OlMX63n6tsiQbgFHpM/V6GQ/0AUca1xCdaWePxcBUqAEFxd7XQ4NELDng5fnt5gq7JcErsALGpT4FnwZPsHr9rfVuyWIemyzP7irDecm/hFdsoHrJLcD/XBo4MKV+fXV1GeoSe8AjYC7reLnPXda7F2ne6Az7EENQBqqap5Ty9CriFv24P4l3B89w6ScjQKM4Li9vLt98Ko6c8b1rAHcf6BQGapj
 BQ8w1HWO
 EKAz0i70k8PyYhNFycMaymnsgQDw3H8Ps8eXy4aeGt3+TGDMZKa7LvHg9Vq/mS0uNsXJ2ryNhodSi5300XZ7bIFOGXMbO8jv4nBn56dt4C3JbhSaAiMbYaNhC9qZ1+U99+jmKMdSJF0hiH827niQix6gb49tpZSdEAXw2TMlP0Tj9gi+FMvpoEUSMqcBSlvAE0GM+1PAY2B9zU+cUX0liWxi8ry3SgQlQ+TpTjtXPM4cykJaBrh/DKVHRunOKeNtQ7xs1z+LJ9XZJ4MCvVO/5GI/Q7tCjf7N8XgR9QS/4hPnMzarV+osKH6hAp0+J1iCQ53s+ofRCFc2YRfeGrhbz87V4AHi+UxAndSrOZMN2vGaCg+pww7fRtvIygHSgVZ30MbCHtZuzTi/dMiExdg2u6RoQ9VFzOtOON1vGYq4ro4pxdesOZmiAiVTiMuMyQ7l374DlKCb8V4cVjBu57tcSEeRMLZTw+uvmV/0nQTFBEi/FmJPRgAW38tlvl3UHtYhg3gcNDQkTiVQdZjLLpH2c2qmk152c0k+l+kIz9DSBJkW+mac21Jtw83dccg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 20:47, Jose A. Perez de Azpillaga wrote:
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

Agreed, I guess I'll just drop the comment entirely :)

-- 
Cheers,

David

