Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 277FF606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UXXhcEsC
Received: by kanga.kvack.org (Postfix)
	id 4D0EE6B05B1; Fri,  4 Dec 2026 06:16:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4A8F26B05B3; Fri,  4 Dec 2026 06:16:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BD986B05B4; Fri,  4 Dec 2026 06:16:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0C3F56B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:16:54 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 5548DC032A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:16:53 +0000 (UTC)
X-FDA: 85506048306.03.4BF1AA0
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf22.hostedemail.com (Postfix) with ESMTP id 7477CC0007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:16:51 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UXXhcEsC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796383011;
	b=nPVvOsNOEYVMuGveyHwtslpWdc9lceT+SXcWOPrkf5mUm9ynn413Dgxqra20OOypeJ0wwO
	DXhohB8wex6JCls0Td+xDNgWIuXSzs3/PWwpKWcqLsBaGEi9d3tmVd1lZuKfAng3lZnB/1
	0jA/PLmFYEan8S632vilRL34Yw8hCrg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796383011;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HaqNu9B7jyO0DKg3SDp9iLIHTs9Foo10g1HDED8dZCo=;
	b=3tKBoqJE+kNy4ZBY9u4xU/2EIlLrQgHqnNeqCa+6GGLuEhrLzhLFUXof+oUZv32IG9kDVB
	TjlwCoIoFaTvVHvaCIpwmvmVHna1edwm1x3sRiwFLsaPFV5ZsQ9ftYozXoXhBuutFAbNoI
	8C2R+JoRoMtgyJcSszzogy3m4+jh3pI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=UXXhcEsC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a358881793so370933f8f.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383010; x=1796987810; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HaqNu9B7jyO0DKg3SDp9iLIHTs9Foo10g1HDED8dZCo=;
        b=UXXhcEsCIC0ks2DJu3BLMGt9ERDCncbSSZx4CIP6LckI8WAWzWc1k6gMPJihp/ccSt
         HBgv0qMlcHA17lKYk19sjIOO3ogFjrJ70y99NNnA5kkKhP1R6mDxQKV7/g4Zi+J5sqC5
         UfG9LFXUv9P+/B4S+1uGk/S4oaTjx7oRUC5tfJY5VL+WDQxD9vzglU6nRrjuE7RQvHbe
         4lqjpF7Mdy3yGymDTu0VLW6XRYAHgxKOCplaUeWJnyyhcDzmWWsQslrZih7xUDPBTdhX
         uxG/wQCsnQadgfnpsEhFhVh5MM5//66VByqX3LiJNWJN2/3FbwXlvBHQnnbQBHZ/W0P2
         uthw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383010; x=1796987810;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HaqNu9B7jyO0DKg3SDp9iLIHTs9Foo10g1HDED8dZCo=;
        b=tAl+LIY1zwGVOXK3LC5yqZ4plEtXvI6NfSqqHSCzZQkPBodeFs56uVweeDRMhHjnN+
         KpM/IIwJkMNiIiLKB+rjOOqXYQisIlvnrY4cQ+LgAdjcE8oQyTVUBwPK0to/EIERdYJZ
         E1bbclhN8CuVJ3R8yYfFs9dZctrXXIQtJ3KiP74jiXwPj+lGiPCVBO03hnGlBo6RHVx7
         6hFa03BbMixVrskU5bHhyVjOENVUOpjhYnaREgp7+GNhZw030izR/dxkdyJBLvdBeLV0
         31keboGUnkAbdcF6V5JYwZsKSuaXQEp7a9m/mL5CdqoXkU1JrBXq3azwO020FEA5iG6K
         +6FQ==
X-Gm-Message-State: APuU4Z/BNQ9vdq6Zn+IM4TNEdmWub/cD9HW3aMvgy8WF2ZFjnN383j5f
	uj03vIOiKu8qQypFenV3sqZVWjrcarZuMz7akb79OgpIJyGhodqD4BVD
X-Gm-Gg: AZFdTZcz3CSu21qroyLUEJzksexH7lEMYGAMPDi4giv/VjX/nb4Dso3YEXIy6E1m2PT
	k5c0gHXnZlHMyTROZhpymIC9NCN3CwJPOgP8xEwtGaDoZKbNuL7ZsWPhvitNmVQW0tszpRsFMvU
	fejSaX0MqV1xQ8eup6Zctka+tth0kQXM9vyuUwGnpExz/P6cBUJJbKQLRP02NnLX3pCWUSOcQ+d
	WMwAnbTj+ORVNJBHJ0cInyaB6ImwNGEtjcSk1l1P9oNEKWQKbNRGQmXTsJKQOfudOfvWHlRpvWa
	ypTlGNJSsY5BAU9wcDpceRGi1xaGJrWWStlkO/kVYvardqmtsoE+dePKEXcJ5x7nNyfxxyxg8IM
	go4GFfcDd3iFhv5mAvQphSogc3hxhm6DTclA4ghOhGtFVBw/HO+Rtt8iEveP+bENDFlWvnqe/IN
	TzW3Qer9NxhDyRTRBXfgMj4VDZLx7dKvF7yZW2Tc2SIbLGtPiEYyoTjylgtSHr3frZZVRSoZKGY
	2lZVrf0WMIsLRBCUhw3UA7BraqUEioN4b/hErSJTOkxOhJ3xJ+QSpp35njccJ22IVfgBIw64Sbf
	GxSeBborO3oP8mOu2yoFVJZQ8APyLrXKbBfLR1RsP44uQyjjhwCa3H8D
X-Received: by 2002:a05:6000:2907:b0:4aa:8da8:4bbc with SMTP id ffacd0b85a97d-4d1eae45516mr3380890f8f.36.1796383009978;
        Fri, 04 Dec 2026 03:16:49 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e3fsm5032093f8f.42.2026.12.04.03.16.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:16:49 -0800 (PST)
Message-ID: <85a03a13-83a3-4666-bd1e-193e936044f3@gmail.com>
Date: Fri, 4 Dec 2026 12:16:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 20/35] mm/hugetlb: don't zap non-present entries when
 unmapping a folio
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
 <20261203-hugetlb_fixes_2-v2-20-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-20-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 9w43cd9m5yzef7pkuctm5k33b58r9msc
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 7477CC0007
X-HE-Tag: 1796383011-909532
X-HE-Meta: U2FsdGVkX18e02z3VGVzRbThPOFKJAALEF7Gh8saQJ4AxB4TCWJq3DFN5K1ZK5UIU1tZapbXgJML1XtoZUGV1N8uWusX/WxZr5kQxKTt7zFJ0T9xPvQZ1qczlHtFIQeyVRZTPfvd1uDrUFF/Olk7/Rqp9hvHgMpD2Cm7wuZ3vYp92v7lCT7XzQ7D3a+Rvh2fmiaMQynh1ryiupdNwtkE4OS7nz2dCT6qALlpLj7NSUAoPytwwttv331MRecNbNkf0uIlZoB+21GH7EbOakkqF/lkiBM1FQQRlIl25C6lR6vF4ppJ1/11AcYM+M4fprBBZvaYbhdd5EB3gqXtUQQYglKSDkNr6lbf48+VfXQWg9kaFC6Ve+4TyHIESQNAm+2P7F8fAVuufYVyZCycUhEMmFLbAVHv0ZlPGg8cG1mdkwz6tayo9FfmkNKPTt5sX8jUciGrturp8LtVP0KEDXz1wsgiYbTJH1sgsjwDPYpQsz0TA3SJDYmdaKtM+ikI9bArWbLTN6DvNQriFpxcAzUZbwBAcGuHqSx0Uitdk+YuU9Xphmf8tmXI2a4A9XtyMx2u6TXvo2FmO3FMjukFIuE4ksGlXgu0tb6QZ+KbqaTuwAHj9ONGjOwmvTXUKGQIqnMBmJsQYzlkV4xJtSPcv/+9w4xd7tzugMgjzA4B547VVFKRsqBU9cExCqfCI+xJ6exeqVVznQGV0wG7KPrKCNiic+E2MndnB5egqQQWIMG4FHdpbTLAS1O1ViMgpbp70dCt9X5hkO39jNjdvu/V8Wp13hN4f2nE2j6xlXVNvcxaJPpvRJLq0QDih4kWbgG+u4REYVLURwrJo0nzZ/R/CKrZTYZcpcla3kyhcLneeq+qoZb1b7RWrEjs9/eDeX2A3urXOQU4QRPV3B6QGyq79k9jywY0fXdG/VBDJf8fmpaBCyyQ3QJQdSNl5eEx1EvvGhtIF5w5zOvlQIH846MYVnm
 87PFywHL
 rlHG9VF2+VNLb66T43slwYThuvLKqF7kgvI+Nv1Se7ROTzNS1kjwtIgjY+qP2bNvDGtmT2QM7lymJiD8BBTB5EX6CUmqquqwvFV0m+ixYhUHSIkuCu1l4mkj6BSNmlw+HdhjF0jSHed93HaIfjE1Qfs64hLa4tNKf9XUf9T58u7+3CqRRoPuGMiPg9DegPvWWgiMCefwbJMMa4fNPVJs4jwqgwYpJd+D4rKq8+pNJaCsBRFp3mJqlb3o/wJFaYiCDUs1xma2hW/utLlaD2bJWGvpgSVNDO9YaM2XRlQ0ASKQv0SQZdFgT/tst0N6avStGwNwDlfhaw8GgJ7HY4HzmKbJwcHVbcSdQnN483uNtjHCncOX2mf3W4NQO/PhqE7aE9kMxd8Tt9iMAlhcautMJoeWc62nVuTrC6XgOtCOxmBhL/BSS8g9Zi6UTJAjRVCs/dwvtIPsYmtMi67hoE5GVRVhkqJhFlhEPr81EuVhyU8npqt1J1oBc9+ozrn/XB3FxD9O6Msaa2qr7TAkJzrS3KNrQGCEhif7VEK2jG2slWNqmolt76bbs/J7RkT/d0gIS9jh7dDLbVrT6abZUbJ7nS+I+V8Q0tkiiN/+wDE2uWN946+H76cG/TBOL7vbsc2uiUzChkakqlGFIrxUIu3GLvcz8SiSGJzkNlpHSdtDFuUtFTMgEdL9wG6PxuCOYYUpMagSgHwWqNkb4p+/thm7AGE59/tXRMNAEZtHNlE3CwqkqPwLbZIXjqhcZ58C0ZE7xqcMpZFWaMiD5N8iY/jkPwc+erw==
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
> When the owner of a private hugetlb mapping fails to allocate a folio
> for COW, unmap_ref_private() unmaps the old folio from the forked
> children, and marks them with HPAGE_RESV_UNMAPPED, so they get a SIGBUS
> on their next access.
> 
> hugetlb_unmap_range() is supposed to only unmap that folio, but it
> clears non-present page table entries unconditionally.
> 
> A child can silently lose its COWed folio while it is getting migrated,
> or a hwpoison entry or uffd poison marker, without HPAGE_RESV_UNMAPPED
> getting set. Consequently, it would not SIGBUS on the next access.
> 
> Let's fix it by ignoring non-present entries when unmapping a folio. As
> the folio is locked, migration entries of that folio do not apply.
> 
> This has low urgency, as it requires a failing COW allocation in the
> owner racing with migration or memory failure in the child. Let's not CC
> stable.
> 
> Fixes: 8c4894c6bc79 ("hwpoison, hugetlbfs: fix "bad pmd" warning in unmapping hwpoisoned hugepage")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust comment and description ]
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

