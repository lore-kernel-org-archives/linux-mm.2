Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F87D606A329
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=FwnMFvJ+
Received: by kanga.kvack.org (Postfix)
	id 2C0A86B05D4; Wed,  2 Dec 2026 04:22:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 26FCC6B05D5; Wed,  2 Dec 2026 04:22:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1879E6B064E; Wed,  2 Dec 2026 04:22:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id EE47A6B05D4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:22:18 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 84BD7140216
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:22:18 +0000 (UTC)
X-FDA: 85498501956.12.0F69C60
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	by imf26.hostedemail.com (Postfix) with ESMTP id 6D72B140009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:22:11 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=FwnMFvJ+;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf26.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.118 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796203332;
	b=i/UHaHJYYt54jWjsHD2P1Iav5LGdVFpLmUSqm+nP6kqMOcwOlx2EFNzwWTWPn02MHduaIJ
	zsRGgIIPu0Gdawp2cg9Da0iUTD4AREOyfb0zm/XJlrBCXsUNnmdQJbyuxqRYiw5UkmF7f3
	4CHJlVIHffE+qouvk8wUpH7IrCysJXU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796203332;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=whscy95Z2VH3GwzIF2OYi48vPdlR383m2UYWoQ+yoK8=;
	b=8IUzEabylrMxtPYU/f2JuGTmyQp06jH4cc56W1iTVsi1EVpO8iYgOVKuvw2lugnG60sJUs
	r3Yc2V8bSfex3URxgO3ArLflJWEq3DOyLujKrteEfVzux9OgKuelj9nNfzOY7LbYzlPZ6T
	cbWLjSZb5GmFFFpFOHlVr/mVN7K4aBU=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=FwnMFvJ+;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf26.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.118 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796203329; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=whscy95Z2VH3GwzIF2OYi48vPdlR383m2UYWoQ+yoK8=;
	b=FwnMFvJ+Yo/98moOVNqFdBN0yYbC9KXHOgqzIwZDOUlN8fOzWQzlJYn+2nDI/WgNN35PYuC4923XEh+he9Ssk6xf/BLzPM+2i6ic3NrzAeZt102FV8pjP7lbVVaPT/Cch2GQ9s+GrIGuxHBFray7mXBF2fGy2DMdLRtqHCtOrAA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R961e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=80;SR=0;TI=SMTPD_---0XG8pckW_1796203322;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG8pckW_1796203322 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 17:22:05 +0800
Message-ID: <7031e253-5d74-45dc-bcea-010572c9b0ee@linux.alibaba.com>
Date: Wed, 2 Dec 2026 17:22:02 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/32] mm/khugepaged: stop MADV_COLLAPSE on a fatal signal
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
 Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129-fixes_core_3-v1-13-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 8cfb1cixiamjwciw8kpz5ycebugca5kf
X-Rspam-User:
X-Rspamd-Queue-Id: 6D72B140009
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796203331-868058
X-HE-Meta: U2FsdGVkX19jOcVZP6yesuPFFHhBdzrj8kYk1fH1SUq0pPops/4If09em+ipteeXJRyVrrlTdmQr5PFgmrpbGYwRroaSUIiPZjiafRcrkvMftuOTD5FGeHjd8Lk364Giv15q2Pg08y+0TISU+s4KoJ+1lTIhxaJx0cDirVylnwIHljQSSMneCMIT3mDPq7yCeuXmHslKqWvkWYY0N+5uN3gYFuZmd0YuW3n4oNNsQznEr5BV6Q/A86r8c0n93MYiHg3hNe4WIW9w4nJCqTdT//51wh5rrqMCcAXMXQ8AgsRlK+L2cxDHT0aeVcUO1d/ChKHEDB5qRW0aYKipHs5XIj+F2HNSuUH1ddMm5Hd3w1T2v3beWzAjbDKaZY3GgOVsOl+IqOpCA7lLISAbXJelMAO0g5tS1iWyLm7G8SnUzdsAlq+MNR6Qxgm/wayYQm2hzk8lLDaK8Fb33NwYkqiv2//fvx4VpKEFnxkgj6bpirMfDJW+jNXpjVvmCbH8L6M3a8+GLLtV/moRgUfRx2ZdfFY8uwdsixIuKQ+uInijoXvorvpIxVWxOWqtJQ+nm6eG8de1b8oeFn6eq9QEtv/swqBe2J9b/mOGsb7hOqCxzu3MCmzdHzL4oUXWVP7Z+0FINY6pe0jhVEwfTaeRZqP7GVdmDaMKORsMu/tt9jaKcsyThNxlH3qkJIvFQTmNpQCpO8aekuxUxu1um+xbBjjynn2ab2kZ0JKMaZlAXQWSEl6lCSMtSMOkItMXSraY/ZbjR+kSEDMgF1ITgK5L3XDaw6j+hoIR3TjmWKvUKufWS7rTILwL5tv4ybr5+X/Nl6/H5Vc2S0TvHERABYhN8FdpN+K8kimPNj7iLlC3RgRgfixqs6v7ugb/bv6SyQRrLj58q7glVgjMpVQUJCxKnwSJuQENTfIjkKXW6pM6Fk3qAdgHpsorR+iscXNosac1NgfnCFRspyuiEx/Zol+SlKc
 WlLyiCyY
 534lZiBtBUjueBMLYpd7eHAJ3AgzngM78FQPRmrigR0fPGUmJJo9OIMK3CPUhDoGHmvGWd7wrMS6RfpFFs83MxHzMAuISeQ+KMg8vTM1zJs2uie+MrrXYSunjQrAeR6DGLceYPLVDnBTNZC4EfdFWmsipUarOLNcRo6i+SXPHhqYaDRGVnWWZrAnOCqCE+gQccQiBDVZEoVaqd/4cj6sl7AYles+A/u50+dKs9z5DsdV4EzdqY9x7+LuVr2OPN4Tjle7XKssZSxY6XOtXWHSdkF5b0GTPWtO3u6whBh4EZ5P8fHcL4NvLAyLl39THvwZE4ngz/up8OYVaBQ7Bn1LITOsVww2jD6OgAAUSMBbojdWmxha1a6IKA3vloe7zN7+6Y/ooSP8HsKOgbZnVZA3q8D/wy5hNziWCEGB1TIrNl8dWTyU1GlHIRgtOJyzzVQgEeioyKh6VOYg9hb6E1SU4YtVa0IgDAqd5f/DcWlxKZLbwVr2+tLQf+I2sax484pDH2IlqrHfg/xsIpqsm/fwEQXvROVd66wLGwAXQRQRgViXlDt+b+RC4ASGS1+4JCOPdaLXKCByGvbIJyLJpvwb8xHITNS/aV9R7QJCyS3YmIRwdGC1L5r7QAaFcHA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 6:06 PM, David Hildenbrand (Arm) wrote:
> A task that gets a fatal signal during MADV_COLLAPSE keeps collapsing
> the rest of the range. Consequently, the exit of the task can be delayed
> for a while for a large range.
> 
> Let's fix it by checking for a fatal signal before each PMD, simply
> breaking out of the loop. User space will never see the return value,
> so no need to return -EINTR.
> 
> This has low urgency, as it only delays the exit of the task. No need to
> CC stable.
> 
> Fixes: 7d8faaf15545 ("mm/madvise: introduce MADV_COLLAPSE sync hugepage collapse")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

