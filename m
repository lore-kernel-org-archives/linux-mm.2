Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83611606A339
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBnQqLeQ
Received: by kanga.kvack.org (Postfix)
	id 8B15A6B00EF; Fri,  4 Dec 2026 06:58:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 860686B05B2; Fri,  4 Dec 2026 06:58:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 728956B05BE; Fri,  4 Dec 2026 06:58:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4484F6B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:58:35 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 441231C3A4C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:58:33 +0000 (UTC)
X-FDA: 85506153306.29.C87CC81
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	by imf29.hostedemail.com (Postfix) with ESMTP id 6D959120005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:58:31 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vBnQqLeQ;
	spf=pass (imf29.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796385511;
	b=F864V5Sh0NXgQ8xan71t5bl+9jdXrKQp+q2wDuZ1L5I9Zj/2PwBHeLpiDp9r9oWdsQRZSu
	VCwq/CHsPtSWIOcVVheCcVmVfUkW+I3jV85wL3dbNukv0C2yQfk3RX0aHVbBHPFFIKPgZM
	5oey5rMuLdfUmQ1uqqrQywj6YQrV8Hs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796385511;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=62h6+STNa3szCy3HrqwHwAFdp6PerEEVEzS9QoC/f9c=;
	b=WoRxlgId3HJYvpJeC2bbMn3PEIM/HZJWdO2JCQoIdEyRPgODF6qQtet98HGOUSxcgh1wxP
	tFKXHYs4momm1E+gdh7RLcpZAL7dJ8wCLXH1ie45ZgUuENNWGgjxyb6/xwuyLlqGy23zWZ
	oNIUyy3tQLH4O4oQuOHangAL/CtwOBg=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vBnQqLeQ;
	spf=pass (imf29.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.47 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so5732585e9.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385510; x=1796990310; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=62h6+STNa3szCy3HrqwHwAFdp6PerEEVEzS9QoC/f9c=;
        b=vBnQqLeQWFL6fdpQLHUoAfhy5JgZyfrHgDUzhmqhKqFYxF+g3n7wzWvRqReY+Jiw6C
         vU6pibugRbkoFFNVPV8eVIdA/MsVjB8WZNX5rPl3A1vY1bfbSLEaiwcEY//dl5hcZkZ9
         1H7ixT9xZPqjnGPhVviK5y16vVEZX/Z8i1/Su75INJVPjBwv1qDPGuib/Y47ldyRAMNv
         +ldaPp55aHNBGKTyp6xb4SbSCMiH4y1DWFBnlm61qCpvMHTV7FSYMTzMCZ6CI1y8pK2W
         JWT8pd8S1SBcwAseU7+hSFJMKq5wi76gTvHs8M5zeI16lTtc/vhe1c6VD9LLMLkVZMz4
         94Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385510; x=1796990310;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=62h6+STNa3szCy3HrqwHwAFdp6PerEEVEzS9QoC/f9c=;
        b=dwDHh8LZ2PK+fvDwvp6DiC+5xvlU4v2PKQPHsjmYkXKs9uxS0MoU8GVElJJucWALsg
         bQiBTSHFZI8P59IA7z+wLAY3q2GMj+P57/m3h7M8fwM7ONS2jaBq2cBj4zqpRRorba8s
         P0OgXOUzntJ2/U7U1FkGBXlVZd+v2MLdbyjLXwtPMD+jOh5d56khpTTn1OaOj5uHzlui
         YiNlOwFjkP8AvkgYkMBnbY394xajzpl5t95x0s+nA9nxh4YyhWAVK0z5W+Ea21/9Tthh
         a3+JSxzXVlGjw7kZLPbq4sNdKMnKxls5FnRMmmj1hkhVICuS/JdF68LnF/OWxSh5WZpl
         GEcQ==
X-Gm-Message-State: APuU4Z/fJ+JeFJAwk9dDZHBnHeE1KBrxnSHofyuJLcY9+SZlCw1taj19
	BiAc4Px9hMTdoGRpjmu48c3LzBdQQTvbAlSFD7OAMkYk/6XKP1hBuZSK
X-Gm-Gg: AZFdTZdxkFB2oXBnYRWmSnE+9qwb/3k7uyyi8rAeWG99p6JpjolXd5BpyW6CQSi1PIf
	1anQR/DNXG5TTUYOa2THeloCWuA7CCt0ju3HyhpoMecPvZvJZoL2avOiMLuMu2z27Fy1AA4n559
	N2RalA3V+EQG3HgRnh16rpFu3nzxOaZRY017hDHbjfjMvRHfSvHA0I4PRPb4mYMv/tTdsRUhtMZ
	SzLuBfMmfB9QTsfxQgwfAsviuZ9bp4m2ga5G/O0XiMqLiORVNCyIXmIMEdN8Il/ebbfwR4WQWiw
	kXK5mjF9rmKaoc+ItQQ3b9wlbcJa9ZYT/3x3WxdCUFVhyCt5UIkz2hKNHDOj1kFRs0MKF75ffXm
	9k40PIajQa7yoVku/bZSfup2KOLKG+R9FoAebHgVdExacWNsDHfgotMNKZfTU4WF3zDKtZ+TcKj
	y1JhYonR/7cqd3ZhqPbcTr3Gh6y/g/zqaLyOVVhpxzNgBMo9nJR3uqMOvB8iv7SHB6fHdlkgdH9
	9cyEPLmh+WmMZTZv/MimomGJ9vDRlJBoroYpEIjl668S2Rs5kAtQN1gedmoN+20YQiR40JOVlOe
	RUXyJy7i1MUqFBUMAOQ7KI2M3Kosm0Z0Otas+ZUJnSoCgprAVQDZT87PNe7zXqNnFs4k6v2Grik
	7
X-Received: by 2002:a05:600c:34d0:b0:4a1:e6a9:4086 with SMTP id 5b1f17b1804b1-4bbeb602533mr30376805e9.0.1796385509866;
        Fri, 04 Dec 2026 03:58:29 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25cd84sm48432435e9.3.2026.12.04.03.58.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:58:29 -0800 (PST)
Message-ID: <01912241-753a-4a89-bd8d-49c5a870be3d@gmail.com>
Date: Fri, 4 Dec 2026 12:58:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 33/35] mm/hugetlb_cgroup: track in-use folios per
 cgroup
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-33-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-33-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 5n46ec783oap5c3t6g4cm5o7ns5d57wh
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 6D959120005
X-Rspamd-Server: rspam01
X-HE-Tag: 1796385511-212655
X-HE-Meta: U2FsdGVkX18Thxd6WpZHRg9eBvHPscGtImd50zPar4CoqSEFuA12G7/YJM5CnZ4uBF9PbYIUpNz6EB/epEpn6Scg/Ifqx5f2n+Vie0kzps3g/MW9b4c+MPKL1/1GFSEe9H1nPO+efR6cuouScupVw5aU9fuN+SolmVX6cC6g6er+eoF2kmQ7JeARNdKEwitEAxAvzWoE2+zZbKP5wk2PEP6bz6xb29zHbL69p1+vH4V/5A8VBycPj0Ff0HepYgTmvMM0In7bK1HSGVwn8y/l4mAQgbgm/Alu9v1PiMfKMK58U/6Jv6xtHnYiYzDvzaUiNiF/2wdZpoAscWaN8+vvs5RLPcM5oiUpjNbYLL6GFreq+5MLV8X1+NUU0EKLoV8rSuX9bqrRNCKv0RdQ1Ugm9+fn1oKu6wO0OLUi0fREOD3WUMhdAI6qidl7Fid12rD2Q7gy/31KA00bCRdTZnezCHwSeJe9Oxah9WOSJzm9Yz0a9+AHSGyyIXs0TOGZSKAmjN3witPl2rqnQQavncgdcsqI3UI6z7C49f0YQPlKmlj1sXeYN+upweGZEMEkmRK59s3W0xdHGryXbgA5HhIH0v+zQshEmYgh0ceLx6RT+ZdQBMGzEFkxOToHUyz3S09TL9fs6mmzB9yp4O8IE3sada/2OpxNZaEE32tDDPWLigJBuE9RX3H8q6PQDqkeKlUiCxNIawSY9C//Y3Ys+GHspuSOO1nxXlzA70SV5LqTHKcc9cS6LowdOJcCI7quskDJVwLM8VnBOSEV05YqZ2QQMjnr7pp6sUYu6h4zqEtq76PBDNRCEpE76u99YrUUtvOYlj8unSVaB2u48tp7+u9R5/08oHGqEx299QWDsp3zIVzlaFOB9Pci3M1/l3E4906lPUfjZYohwrfA2OUWKmaRAbgkZOdJTKxOayimZGAXujV5KJHbRPdKnJ/cyBktbsVNoNyJ97uq6o40ZZw+lyE
 s8sN6+nE
 4u5io/qZn0J10zbjeInw4a/xUSoudYjx4YMdIHZ6dMyXM19oKPDH4BcWlibV7/CbKa8pfwxP78CBwGlcWSh+2XB8e2jiptyuaumf5LybzZMcX8WR7ZeS+1T4qhOsUP2UfN5LDYLtEzrUo+WHqzF/ahkjxjYoqSWtEkfwPG7+uR5oJC6n03H4OWUooMZN5oEPJqeZuOHrPOEOvic3MuUvBlxO2z8aeeiC+WEopMfC++4mEJMCu9gbHI9XIKOUILHGOsEiKkUQ0ELKEEyoLTu7ceM5CwhE798Xq3lMAp0ZPHomS0wEnQpHvEqboZffNHD3jmUCn1ew/uzTYDDZyNSXTYx4aAzQ4tbfYh0jBTfIXTE6vSNYA2uvUGT1/pfSIHQOlYh0Et3aqRHyfWkKF1+Rr3vdRZ4iVl5SuddXk9jP1AWMxn41FjZw/QiYQdR0YI8ywPo1jHST4uQZ28to8RuZ4DasJS18gLW9Funh1CaXNbeCY+i9qftI03Csgu3tcP6A654nn2XeC1h1eJxP9gK6gqeZxCLdftpFuWgv5iTAZv/vKewt07qkMC3C1IuNlThGSeFfD9w9J8QctYbZ11Pd8ivHJwoPKXKwl4H5/hVIwZcBRaUmw2bxYitnfm6XpUzz23ubT2wrGgItsy74jmzjvbCvTE0lUhEVl14ohhTmf90OtqmgM6+dCPa9CfVcpA7so4POlggrk8svld8cX0YfB6eEpnJwUObp3bLd56MqMFMImc/ptrMPAIgqHPyN8UNdwOTTOiDsbRZmX4/w+wzYMuxj9W7pxILS6BLmpO0fq3lAqdhfwe+K15JMdXLNuCLMrWs7l
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> When offlining a hugetlb cgroup, hugetlb_cgroup_css_offline() walks the
> list of all in-use hugetlb folios of each hstate with hugetlb_lock held
> and interrupts disabled, to reparent the folios charged to the dying
> cgroup. With many in-use hugetlb folios, that can keep interrupts
> disabled for a long time on every hugetlb cgroup removal, even for
> cgroups that never charged any hugetlb folios.
> 
> Let's fix it by keeping in-use folios that are charged to a hugetlb
> cgroup on per-cgroup lists, so offlining only has to walk the folios of
> the dying cgroup.
> 
> Process in batches to not keep interrupts disabled for too long when a
> single cgroup has many folios. Use batches of 32, like reclaim does with
> SWAP_CLUSTER_MAX.
> 
> This has low urgency, as it only matters with a lot of hugetlb folios;
> let's not CC stable.
> 
> Fixes: da1def55919f ("hugetlb/cgroup: add support for cgroup removal")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: add lock checks, add HUGETLB_CGROUP_OFFLINE_BATCH, simplify
>   comments and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

