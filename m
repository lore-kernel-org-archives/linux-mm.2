Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45D5D606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qEFqcx5N
Received: by kanga.kvack.org (Postfix)
	id 2F99F6B05C7; Wed,  2 Dec 2026 04:13:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 282976B05ED; Wed,  2 Dec 2026 04:13:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 125116B05EF; Wed,  2 Dec 2026 04:13:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E2D8C6B05C7
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:13:32 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 7225A8020B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:13:32 +0000 (UTC)
X-FDA: 85498479864.29.A071086
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	by imf23.hostedemail.com (Postfix) with ESMTP id 4AD74140007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:13:28 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=qEFqcx5N;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf23.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796202810;
	b=C+Kb7NQUyFiqGqhmV3xOBbDhlTUkHkoAvWrhwZPKnV/8YbxvJX6fzZ5SqDAXr/aaEfU5sg
	ISg9aEkLMGZ9kBVYKeRfVWsradnJ9XSuP1ilyZRLwq2x7HhN4r1ZiNQRDhAf8n/RUJzl5e
	YJ7qGCS9/+hYFx4OQ9Xvl7JrnJpe0GU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796202810;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t07xegmjlK5YW4/DqBXXyaLkAAx7RnITaYnsW2tISTg=;
	b=aA2kZOgjcwr8FDVoG4knRSa/S/4OWL2ECHoSPBQFEIo8zEbjn4RcvjXmrAtrMwIMHcNygh
	6wsNMoyi8amzrd96cFyEF2im7cRew8JJwNdeJVzk/gS6xQrUvB3YBvdt5/fH7qDEuyhGG1
	yKeJAN2nUJhYLGGC294Nutiojy1jRd8=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=qEFqcx5N;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf23.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.98 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796202806; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=t07xegmjlK5YW4/DqBXXyaLkAAx7RnITaYnsW2tISTg=;
	b=qEFqcx5NhEH58U9IXIxG+C6nNcOgTHMLSzHIS4GFL4msvJZrClDCghkMdQ5lp/8O31tbverWMdRa7SRLfFwX+CMI6775/fxMLaaGegSL9YRU2ZhAt2BL4EJfrsHGNQdiFi9aYlhDUM57DPbxg+DSbpxwn1T1T4dCVLuF6aGVhqU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R571e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=81;SR=0;TI=SMTPD_---0XG8kfrX_1796202800;
Received: from 30.74.144.133(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XG8kfrX_1796202800 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 17:13:23 +0800
Message-ID: <7b18ca6f-3066-4b43-a680-b4a5653ba59e@linux.alibaba.com>
Date: Wed, 2 Dec 2026 17:13:19 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 08/32] mm/khugepaged: flush file after unlocking folios in
 collapse_file()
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
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261129-fixes_core_3-v1-8-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 3xet7bmsta1pskgbq7yum4ajqbci9k9s
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 4AD74140007
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796202808-621276
X-HE-Meta: U2FsdGVkX19qv36YMaZcs6/Hx7Wze9rdurlTMS9of+fZYVgEKnegww8+Pj0SAHa7/7jHIEAGCiQ951ABCPteYRhpY/S128z0nBIyKI3Zo3ZOsJli/MYeHZ+h95zijnTtRj9BYhXxz0utDkoIJ17z4zpCySjTp7PbYUwXfycWBRF3MKUnXd18jkhRMhzSXC+gXkRokxIqTHQSODr1ZCXpXFril4FFu249p1uvIrhv368HBnnl1vbDQKKE+6KQ3irDWe/CVYN43KRRDTT7x/D1tK5hNXvZ0BAn4RpxoFLCAmzKGRkFKSHtbBj/d4EX3LXXdz21W+GuT9CH+G2iGZFttLEzMMUveOIYdDT3CkyFPg3DHFHCtbvBpX9mt1zAl3z4sMIX4sGUsIW15+0BFRa6HVOtZfzJaaDLvXu0Q59tzFgETNW2XCEMecpC28Y39+Ij4qm4ht95WZ7pLTWflKxt3o4BQJlM24q6PMSqEF5Za8DYIRMB+OFj71ljsP2F6Rtl4Ydd+fBODggY1SMNQvhFKYkQoArT98w/Mn2nDBq2WatT8+adfzwcl/9zpIExGbnWkmJ+3wTFEEU9QdwktszKhAq33PrMid3N6PbzEU3kVM8LYvnVxz8Ow2ku/ESSV/o+yJOlN/qXSoj0u9mv9+ENPfGNVrBL7QSZRGWDYlTfV41DA6NcCEKFDYk983E9XJlvVyXmEMQjnOuV4RFDWoTrsfed+0xWYAl3lYgMp2vznLWB4L3rxg7G/MlU5l6ls9rEMuur8g72AdS8CI8n38O/cQrhvxUKiuSUw/REsjFdSUqNOSgFcnjh6tYl9ezgprCMXlZA4W0rzqBHF6O4sQtV1ys5Ker1SXfj5FCczeBAucHG5t/lWNW9p7SDxifEL0+zGK0HtRlZ7iYHFu3E71Ucarfh4dmDq8TwUvJSvqohq7bqVg5njDcAUdA+zju79EPPlrW/YjuIis2s0q9YZnF
 /fbKcbsO
 5oKl/5LAoA308+JcE8fH3NbpeA/lc1n0tmi7Q/gH70SN3LLH6lFrUmaGFxzgMio17p//DKR9FbycyY5GM/A6bQ14zBsW60RacwHBEj7gY7AV6QHtfQZ73sXPzX3/P11jkMuKVwXcJ1l9k3N+46kfctJM4LAa9MG3EXTAepG2Jo1NIur5e7OXCx6EboVgGaDO63DznYdRjBuZKJXa/oQU2Agehu1aiFvnVc0cwQ1uhyoJy47vfhu/lyb+yguOBG32dvsgA2h9X9W3ZDq7+pxqzIbccslH0EvQvU9qUUb5NY0nTzX+1jVoNICgHEK882tzUAqLhpLL6OItiitwAozKxeuWX0pnKSwXni3pkMmPlFWhCTUZbscVXcbUcpvY/SneIiOQLaDulpNx2FOna6IAESELW2vMOMClnXvfPl5E6duo38W0NNmQgEKaDMa4npcFYARegdibHrh0yp612UtgattjdDxxa6X1VjlM8zglN5zTdiG0h9h+5f2pXKxrJjseq35XLwicfaOAH7BDC0co30kzDpPt+Q1vlJbQtkr6AzFupikifsiIqdDJylkPgcORslONWM5upZ2PRy9UkuVfVcs/EbOCdo1PZ4x05CuwZzfcqsW5JpL0c2wDRq6hSjjN9CrN47r1kWN6wK+5zrnJrmaT+oL1A/TMSlecW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/29/26 6:06 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> collapse_file() calls filemap_flush() when it encounters a dirty folio in
> a file that is not open for writing. At that point, source folios earlier
> in the range are still locked. The writable-open check is racy: a writer
> can open the file after the check.
> 
> On ext4, the flush may need a journal handle, while EXT4_IOC_MOVE_EXT
> takes a journal handle before locking folios, and a journal commit blocks
> new handles while waiting for existing handles to be released.
> 
> Consequently, we can deadlock: collapse_file() waits for a handle, the
> commit waits for extent movement to finish, and extent movement waits for
> a source folio lock.
> 
> Let's fix it by deferring filemap_flush() until rollback has unlocked all
> source folios.
> 
> This has medium urgency, as it can deadlock ext4 in some scenarios.
> 
> Fixes: 75f360696ce9 ("mm/thp: flush file for !is_shmem PageDirty() case in collapse_file()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: rework code; simplify comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---

LGTM.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

