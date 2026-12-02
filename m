Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0047606A688
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ixnA3bTG
Received: by kanga.kvack.org (Postfix)
	id DBE8A6B05EA; Wed,  2 Dec 2026 03:32:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D96046B0605; Wed,  2 Dec 2026 03:32:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C85A76B0606; Wed,  2 Dec 2026 03:32:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A980B6B05EA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:32:11 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3C2478020B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:32:11 +0000 (UTC)
X-FDA: 85498375662.08.DA78BF3
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	by imf09.hostedemail.com (Postfix) with ESMTP id 27253140006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:32:05 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=ixnA3bTG;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf09.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.113 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796200327;
	b=nOnN8MKPlyN+LeRXe2/QOCSJxdL04uIu4QfqsLja7LemwLaM4QI3K5rsKAL/3lJiBANMd2
	N0g/DMN6O/0pNWgLTNgmPG8mR+xFzMSyCTz6ln1OfdU5V8tIIlXAoTKF/KUyjracgZMsWV
	+imIrhuJi1vx6CR8jj4z5chU1bDETQU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796200327;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vJF2nULP1HV2KdgZZN4783ExZJRHxtgruPatlGfKziE=;
	b=PCqxBsTBKcAzI3Dfh4rs8KsPZTPRtYqmnerI6W46tqpsAA60PleU5ca+1ApTetckQKrABz
	Nrt0Oyfsmfo9DTT26kf/Sg1IVTWP8pl9OHQ0Eddy/rekYmi/wl7/DwHkuvlSDRUAg4Ib33
	RXUxVEUDba+VqYsJirAT+4wyzFB1AO4=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=ixnA3bTG;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf09.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.113 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796200322; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=vJF2nULP1HV2KdgZZN4783ExZJRHxtgruPatlGfKziE=;
	b=ixnA3bTGOBoKyrcKsKLpzcfl0oAVJiYCPq60JWIgvP2Xs/C1tCmVaC8GqL89PJpHpXQSFVniPS9OX6oKq3Z/PUpF2eeGyu7+RqonckDx/SmKzCe/E9ihar+7r7H44aQKwY4/VfIn7quQpb0LI1ZssNhdoI2T/aesFPZ3XEQriwg=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R921e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=81;SR=0;TI=SMTPD_---0XG8XEoq_1796200313;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG8XEoq_1796200313 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 16:31:57 +0800
Message-ID: <bd785a68-6240-4649-8ac9-86f7a4c601b0@linux.alibaba.com>
Date: Wed, 2 Dec 2026 16:31:52 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/32] mm/shmem: fix commit limit bypass with very large
 shmem sizes
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Andrew Morton <akpm@linux-foundation.org>,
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
 <20261129-fixes_core_3-v1-4-f66094116801@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129-fixes_core_3-v1-4-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 27253140006
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: oxpcgu4nx4xby41mt4e8fb3x5p94ycat
X-HE-Tag: 1796200325-850164
X-HE-Meta: U2FsdGVkX1+/a2aCUt33IXjVvSOda6xVW3d6BbzAPoQUkU32CDFLlEYGuaIsGZvJ7r2+ZToxXZeDWpcc9Y93Kc0hbCAFdQccx8Fh54RYM9KLFwzpoo6Oq6LgK4Ok16vlnO8TebwjUONkAs86UaYqCtelmFFL4ZiiRUzlpzfvw/6FGDVQjPjYixvNVB1vna9QsZk7HiK6NOJ625fb5thoPplvO8Ny+F7+wWkojdGi8dBY+uOwV359464ZNU0Ry29g9tu0UvBEq4uGkm4krFRYQHCdrG5lVcGxK5gTxrokuTSq0dZn9T3YIr9AB4AYo7AXHSNMIPxUg9McHUmNrSA8I3Xzms3eFV3tG+ZHbJ1Kn2T4yeIr+bmRoBgAwWPn2TVcfsaHmQAzyx9CI3hK2PDRYtVfBHO8KqNQosWcVsMmDxmcj2npNbWxc1rqWw7ke2D0amviKm06RxmwTL5QX7x1ybw/DusLBjisbuVoIzvIDeIaEB2NEjy8xaDpYmeTekSzL+HPA5zIFuntXmydRf+hnczK2TVcjZ8kUAzBNlXU8KsZkeA+LyPwN7CcUhMXDwnOHdRtpYzTtjCiJhOVGdC6qGHmV8AP4AHzXzTiAVFTdrGS/lkecVjxOcU+asd3a3mZRAMqOKh2+4jb9ialwp+eAlT+r4o/F3gjeQetcxHa09kzPmccyAUc78S8KRj1Mme7vOGun0aa+B7ebe0/gvWK6okk+VDh5X4cwip1+XMOODkYYswNPEUJQQStVtDhgvPg/HdbS+enXCQngUOmjIbhUZ8SDx7feEmuK2LL/88y2Qm4EBaEigjMWC1LSnBjkq/bvmhNC8mMQWJNwEv1iXqm8lN0Oe+E2S5/ZEUPPD2vEUkoeUC1HbZW/nqQkz7Bo8Xuw8zyT4nWkL9qUw811DoqUHkLBurjO5/ojGTbnBE5eg6R2cY6uh+RGwJK6poLaEUNL0UqTKzAJeqAvpxsm92
 SVwLUbal
 W3DB0ZdCjzkRPy43cECz0xtjJu53D8Oxe77YQ+iXbrAQkoR4bb+oJllOVNR1HnGB6y4hSrt34sPJYrYMyF9KwoFsr0tWPwmg3DEEgDJVmRGFBYdV/+F6SgKK+Gf4uxhZzygkbUgPmmDrOBVBjnTleiY7eTqmtRbdXWP4XvpwbR7J/AuY7zORXTICmCl5J0Sfhyx5RVXjFAo2YLg6BXNiI3Hn1z1+NqwrxKr5n/viDbQDPZ/uBb4NkOuPz3osaIuTyEoS3cx/3MEYHJAfmWZTkvDscJwL/I9Cr3/Ru3f0VZwecOBbY6RrfaETrAajaGKwtGGGQ2KETp10nZyqfh1HH/R0BzbVwShw4MhFNBInrCDKiTV2UIaEkEDOmCjaOv709CbCzJNeKk9fZVxeflq/dMWE8Qk81PYc0w3LoIj48Y22861qkcK4mtIy7TS8W3JyweiiBlwTBvxkGLASFmwrGdeLtw8teVBu1MfX67pQR2r/h0TnIe9LrwvWPHz7gR0XCcUEz3zs0xFWrCt+QkDY7A+xR1PytzaZficxju2+UwYKBOME=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 6:06 PM, David Hildenbrand (Arm) wrote:
> VM_ACCT() uses PAGE_ALIGN() on a loff_t, a signed type, which overflows
> for sizes in the last page up to LLONG_MAX (MAX_LFS_FILESIZE on 64-bit).
> 
> With the default shmmax and shmall, userspace can trigger this through
> shmget(IPC_PRIVATE, LLONG_MAX, IPC_CREAT).
> 
> Consequently, the resulting negative count makes __vm_enough_memory()
> succeed and lowers vm_committed_as such that it will go negative. This
> effectively disables the commit limit with vm.overcommit_memory = 2 for
> as long as the shmem file exists.
> 
> Let's fix it by avoiding PAGE_ALIGN() and just using DIV_ROUND_UP_POW2(),
> which cannot overflow. We now reject such problematic sizes with ENOMEM,
> like any other size above the limit.
> 
> On 32-bit, VM_ACCT() can still return numbers that don't fit into
> the long that __vm_enough_memory() consumes. However, only ftruncate()
> to 8 TiB or more, through an fd obtained via /proc/$PID/map_files for a
> shared anonymous mapping, can trigger that, which requires CAP_SYS_ADMIN
> or CAP_CHECKPOINT_RESTORE. So we'll leave that alone for now.
> 
> This has low urgency, as it only affects systems with
> vm.overcommit_memory = 2.
> 
> Fixes: 09cbfeaf1a5a ("mm, fs: get rid of PAGE_CACHE_* and page_cache_{get,release} macros")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

