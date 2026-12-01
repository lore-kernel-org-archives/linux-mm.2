Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 582CB606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEWmImdC
Received: by kanga.kvack.org (Postfix)
	id 6C7D06B05C5; Tue,  1 Dec 2026 05:02:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69E1A6B05C6; Tue,  1 Dec 2026 05:02:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58DFD6B05C7; Tue,  1 Dec 2026 05:02:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3CE516B05C5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:02:55 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C82F51A0CDC
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:02:54 +0000 (UTC)
X-FDA: 85494975468.25.5FAFB19
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 00942C0012
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:02:52 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JEWmImdC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796119373;
	b=tnoxph4KIuxUOPUcryV5LAUi+dVeB77jlXnPKSrE65ie6+1q4OdB5/brEHDFlVvsTCqOu7
	z7AevyA6Se1WDi0YUoZXvx9IPykXkNXNjACuZtR9omJHVZugCLu62WCq4ExEA80ygbzu6u
	+Z2xVfap3obCU+ltwo5hflN80ZXWmT4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796119373;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EGObLZ071Dv+pkoOupeNNWZV1F6qTPqJipNCvplPLVQ=;
	b=UZsVoBJl3yBPQVA9PzyewidhHFJ3TcoznHAw07T/1JQCyAAexWr90QtQbjqFyRJZwdfmnH
	yxNUWBClImIjLpE+mO5xC4Ooks1YtuxJZ7Rt7bG/8w9aXOvDSKC8skCVqj1wDwc+FMpLhn
	iEgYJqFCsTjw4ygh2icgv1cDKmNqnpI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JEWmImdC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93ADD623E4;
	Tue,  1 Dec 2026 10:02:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87E331F00925;
	Tue,  1 Dec 2026 10:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119372;
	bh=EGObLZ071Dv+pkoOupeNNWZV1F6qTPqJipNCvplPLVQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JEWmImdCV55l0luirnvKMs1X1pduVViPmAHCN0ug0eSnjF/XJvUkVFcl3stjfh/fQ
	 lsyeU4eT+jGk1sePDZmGPGqXqiViWOylC9UFSNNse9RJxyL45Phak2ozP70Xrifo5P
	 NAG+8RLpQpdpLtfLVvLvPiq2dYwrYcO9w3KktfpS66UlY5DjzpPSga5rmZd9V2EcmK
	 +A7Sr7Y8dQEqk1Xf5a4q+loVyn5UKeWdEo+KA0miViS7ETQW9QK5b+AGtRWvK+l5XZ
	 +54R+HjznU4PJlvWO5yZLnmZn4h9OQ4JMN1rRPlKHn+S8uMQVlRISne6HlMTg/THZh
	 pZy80XS6BHfVg==
Message-ID: <0721e004-da07-4553-9a15-ba6cffed34eb@kernel.org>
Date: Tue, 1 Dec 2026 11:02:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/11] mm/mempolicy: reject migrate_pages source IDs
 beyond nr_node_ids
To: "Gregory Price (Meta)" <gourry@gourry.net>, Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>,
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 "Liam R. Howlett" <liam@infradead.org>,
 Axel Rasmussen <axelrasmussen@google.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Suren Baghdasaryan
 <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Yury Norov <yury.norov@gmail.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-4-ynorov@nvidia.com>
 <179606785774.412063.4544398580306436192.b4-reply@b4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179606785774.412063.4544398580306436192.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 8f4wsm8wdt96bqh3qma9gen1rr9euhqg
X-Rspam-User:
X-Rspamd-Queue-Id: 00942C0012
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796119372-940343
X-HE-Meta: U2FsdGVkX19/S5vweM/0YULFsTsJ9hnvyEhlXsL2bx6GrXq83w9AfhS/XN8HxlZ67lYkHmL+Kzv/NloCFlPOwC70s/OlqphQGxZCAq7acGkaIbpa8fxpfZkigo0ma1OoXomhUA9sz5LW040GITNUpiD+XAAqt9S5lsxG5VvMK3JX5asz9kP6/NroAayI6QAuFjH8vuaFCkQwWXsdBLoy9LPzcOo2A3XrWSI9UITVHYZlejzu4rP2uXVVbQtypcMBbfpy32+B35kMpORHfgbzJVzPbFJXDeBJ65bHK05CYJQcj9lzSqg+av5HU5tmoJ5Wu8NXL1b+gjkiLomyRDw9w1wRQm9zfX5pC7diKcNFhOZw2EPBdCupmYZYesk5UtTvwsW7WgFkhF1Bo9fkauORA3ZUXCEZypZbbyqHEUMX+4+X0AC/inh6VBffNRScGb7gXwZ/0xxb0+xyMSsJr9JE24Mec5+nITKwVdSh2FpSCme3DOa1/S2O+4OAbtQXngiCmpCdDpxTVNIAvCM7ptIrzm9nW8N4La8+eVr4jR0SFfh5MiJdBjocxgYR0H1J/p119hbIRWPMr9JX/psngNRP2acTuxcPfxgLzj24yVadHOHOg1zeDHnBShFEvwvcDb4wCPlfAcEWMW/8fBN7eV/fsZKYYdibf0Z92JynsYMiFy7kO9nFD+k6ciTb0dTt9icvnAKA8EdmMaWhe6I8MojFcmuz1rVlGYso81GkcpNIQfvsUslG9azvWxFVYZp+516pMvcroL0b1MA0nGxZscMILfGbxLdHjJGIZhNURqwvvAsO7ZqVzHxOZnC8IrTFCrtno6/l8K6FoKtlQF26QRVSs1HijOaYLV+FR7qq0UIVvWQPG4Gkzcylw/hg5r2iccTitluw54JrUly9WMvryPa6G/x6+K6WZJ6cD9kRX8KJ3f5d+wsvFVY4uB2wlyJyVW4Q9bTmNjDo1sNFp0kHm1u
 OgvDjKbL
 Ct015x2DI3iN5vPm9tvYcvcGGm+pWG2rIsjdqXpYDoLVOBGCb+JjxOd+7jqEnpB65h510tIcYViEZZ6iyrSfFOdFqJ8v+2eXrlGVTwShu9i/RwO4BvAtx3kzRys3EyHKMWml2ycxLDisDZiml73UI2YxNi/iar5rWJlervbkBkDZfmWNRmt2zDhzRiy7MV5haw8IHYdY0bckyjKed8Piznjb8gHvz5ZCdYnZlTNItt+BA9SwSAwYuOx079UifsahZVDC17jEruHV7QUlJDP679u4t3Ddgv0ono3XGVfArLxzlDzv5szmZn1k5GUAPgSDWoeDYiASMD379Mua9gtT/0nepZVHMqWRPGB08TqTIDQeSRgEY4u0XKEJFtMdZF+4KeN9WtDxEXbEFr2oXPM3obO5Zmvxe982L5i80kBAw6Ur+ecenMG9yJQxFD/DkcxGMxiYWR42GTAKTAJdLiTuZY5yzb9+4tNYnA0aWym73ARn+Mlz78dkG0ZNMUlUr9XwEhypjaQ+QXe7VWp6ptYxckqA33wOrsuduMwUHcU6uFD1RbxjIifEvpyTsVBvelrzsbYcz5JgdjIkWwa3tEd9pybnOSwpjvN4lhw2Z
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 20:44, Gregory Price (Meta) wrote:
> On 2026-11-27 18:01 -0500, Yury Norov wrote:
>> The runtime nodemask conversion limits source iteration and weight
>> calculations in do_migrate_pages() to the runtime node range. Reject
>> userspace source masks containing node IDs at or above nr_node_ids
>> instead of silently ignoring those bits during migration selection.
>>
> 
> So previously a migrate_pages() call with:
>    nr_node_ids = 2
>    possible_nodes = {0,1}
>    source_nodes = {0,65}
>    dest_nodes = {1}
> 
> Would have successfully migrated memory from node0 to node1, and
> this change now returns -EINVAL.
> 
>> Check the full MAX_NUMNODES-wide mask after copying old_nodes and return
>> -EINVAL if any source bit lies outside the runtime range. Keep the
>> existing destination permission checks and the do_migrate_pages() API.
> 
> Can we just strip those nodes from 'old' instead?  That would keep
> userspace behavior the same.

I'd prefer that as well.

-- 
Cheers,

David

