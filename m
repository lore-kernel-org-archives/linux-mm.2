Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D982F606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkmnpmKj
Received: by kanga.kvack.org (Postfix)
	id E829E6B05B2; Fri,  4 Dec 2026 06:08:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E59366B05B8; Fri,  4 Dec 2026 06:08:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D6F836B05BA; Fri,  4 Dec 2026 06:08:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6EBAE6B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:08:21 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5D0454036F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:08:20 +0000 (UTC)
X-FDA: 85506026760.30.732A4ED
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf25.hostedemail.com (Postfix) with ESMTP id 787A6A0002
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:08:18 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AkmnpmKj;
	spf=pass (imf25.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796382498;
	b=TVBMjhLkwiJDVB0s1M1MumojBnKew3LDqCr75ZsXu5rgLBd3oJNhQag5wWLAXcPEJMXIkT
	T2Lnu7VABLu6UV1NXoN9tAnmNXz4P2b3odHDew+Bdij8P9fXYueTrMw92SQ6LdnFBneX87
	4duO3UTQwf/09hIbey8eb7z1dFTl9QY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796382498;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tPmHjf+wwd1yN5NFmUUemYASY478EB3ekSD311DnsFQ=;
	b=VdAWjz+ebFAVcajaB0qdgsmbXQ1AHI66usKkSpLjB8r/UgP3Kxepo4v/AFmXo1JzRRupMR
	VxjI3kW6z1WksXaL3hxsO3GfnBQ2J4sJMVGeUl5iUEqB3s+GEnyISiymKxUnfEX26bQvz6
	Q5LPvjsdEatsMQDGGuFgjdoI9VscDBU=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=AkmnpmKj;
	spf=pass (imf25.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so4694795e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382497; x=1796987297; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPmHjf+wwd1yN5NFmUUemYASY478EB3ekSD311DnsFQ=;
        b=AkmnpmKj7leeUIKTs8wzZBlZoXzYBaHE+/dlZFY4/SE/jW+4aB4KBa/2VRJ00XYOln
         rAbxb79ZvAIehDhjwQJ3OEnlN0KnjWA/a48qB638cwgEhtHeI6+ZkF/OyoRKP/IChK4U
         em7WZ6E6U1VBOIAgvlgtM4t9eQPzbUDHW/sIWvJ4NP+GMtyQOTzLpC441aaxoi3zz62M
         nz8Wk/IPMEZPkeD92gKsSkXlBB3QRPWvACTCuuTJvrGbl9+21QmWx7Gj5Ll9jxwXy6SV
         +lAVSm4QIeESYndVlJH7gT/COUuuyuark9SegPJag7gKt8fvtxa/w858CaPBfY1h6MIw
         zi/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382497; x=1796987297;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tPmHjf+wwd1yN5NFmUUemYASY478EB3ekSD311DnsFQ=;
        b=vCc2sR9BVQbCn7wtt8m36ga8wkrGYfJ5srETW1I2q1HfTsLXdKzcVvLLnqOzLD17FU
         YhU4Oq7QSOc4eJBaArysdjGmR/ECNgPtIA5zeY72etdrogXSKlSJWnG+9mmetVJDxdXe
         g1lfFNVpI40VQLTmp3bkf4ZtTa2SOZl0p+udRt1l325Mo77Klupw+tWo/eJiCOVJtnjX
         5/0rE/0mh8dnVJ5WmVxB09OifbM7Nam2bGvzeVxByVH4Q1t9wzCE6yK/ag8mroyK5pe1
         CgIcv+ZINJNiyP2rH0iP0Gqehv3nPqwEJbxnevj9Wvwu0q2h0gIz/FSacDTpTp2FZcIU
         G+/Q==
X-Gm-Message-State: APuU4Z+3Tmnp2F0ipp6hQ1YHBRU9pDPpONDNF9mOjVl1Kvud6NOdk41q
	TkuoGMCjYG9a5sUn4f4SWBO8p1cdaQZbuIuoE/WC865/T02SNjnGaCWg
X-Gm-Gg: AZFdTZfoAvl/BSlLrTQpZgoXwFiljiqyNkHa40bL6Qo4M6dpBBfM8mzm///NaUIIEJi
	8AXCKbc+HDqxF6/Bswgc08zeBiGsCnLJVz0jCoJAa8O140VGq5WChxtz3hlH2pbkwRRJrSCSJZA
	NTaknYLxUxRaVmqUIF57rRJrwry5bNagbpK8lIMyGxlfOhOAXOfrDmLF9TvJsrooIVKMXx02WUv
	XYu9cNARRQLzeldkmmp/L/WyWPfywbAPp1dqAgCNHAfH0JOhIJhTuaLC1JLBifYbjDx9iNe2E7n
	LnwpPG/llqucE7HWz1x0DMLZgJDm8u1seTg2Izsg+Dw0syZLwFHrwyAsDnXPyGK+qECxvUsPpal
	ai2VeEMgeq+0rOZqiU5WIxjHSht8vc4C19Jo8i5t1RJCsGmtMFUT9SqF567eQk3MAsRCquBEFkr
	pi4LJVrkVKlHTzEQcuxptfLdpYbGU/PTpKg50mwPqvn3cXrMZ7kg60RMaNnY9Mh+Dve0wiLoB4E
	ePcQ/tOyEihpVWJ7/TW4i2Ik8jJdeszSjATNyn9Xn5ipCsUl5FK2vMGeUh/6rokOZOpVqLNJdfH
	nZol5GpWO1lwwISHIToUxLZ6C2oLebFjIFCEibXm+Ph1VmVlJaXu8BU=
X-Received: by 2002:a05:600c:1153:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bbeb8df244mr18800325e9.24.1796382496954;
        Fri, 04 Dec 2026 03:08:16 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm158817905e9.9.2026.12.04.03.08.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:08:16 -0800 (PST)
Message-ID: <5d1510c4-0e42-4bf5-bd46-8a3ec8bfecbd@gmail.com>
Date: Fri, 4 Dec 2026 12:08:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 17/35] hugetlbfs: don't overflow the pseudo VMA address
 in fallocate()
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
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 Sashiko <sashiko-bot@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-17-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-17-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 787A6A0002
X-Rspamd-Server: rspam03
X-Stat-Signature: ufmzw3dfuxgmf8p5rw51uberpctk83p1
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796382498-830636
X-HE-Meta: U2FsdGVkX1+u/6FB7VkQMPZDK1uQZFn28YPHoG2B/1/lNYKoJk4kbQoUYSGwvcUf4naUXy93KTbnNMzNkwKda7Yn9cUMdxC9l6Ln3greIrzRAtfgx0wXcFpmN/NF30XC6+V6Jn5o4hw5sNlfLou0p64ChPI5cgifOUweiMnwB4ZXBapeeaPoeVW15uVLIfsUygP8RVfNgpWFPOfUOoSWfljB0I/6qvNbFddmVEemPfjMEHEbsY7clNdvwGcBXa7BlO8vL3lnKnjTthk6jQ1OXEKWYzcJ6n5ZuKIO0TXdGFlpEX3bIOrvqa0igNONkDNo6XFN9a+kaPKOi+IBemWX7QpZaxV6BfnM8puaLEtj1OeHydtX16w9w29Ulmc6cMnYT1piF0aEBBLIXbeMCMdB1ekbnfQ9LCjpM6iqq/+56e7coSXNOS4/HX/txCcuIaRXjtUdslAoAlvjJFVF6WCxWoBuzAcFQtdqOvDUBQ6y9crKUPx2AXySLr2RsaXuQoMKaAR7zbhBj8Zqg/FGOwQN2O1TczVkxnMoVBJwRPC7i9zgbTZyQH3E2+KYAWpgnuKvd9LchMv3i9CD93jJ2zV2s+Jj2MH41f2TCT7oEKIM+SP5FN9mfTexqFGKriAELOaFcKrdU5EmGXOkCc5Gsx2r6noav7qFC4LOGzIRiH5K9Zoht0rRf8VfdoSYuKizar8SAtgWl4+2EInz1VVuybJnB3Zr9WE/hRGoqV1ql/KAcxUBjECaDsoKl3nNQAqQImgLB+YAom9YTVPGsy+vJ1q6w6WnIWJb6RdLkWp37OGPzlJY2YYCROefgwhJ8W8/2c6A9wlf8UIMzyEymv/cIAo4K9T6C5JLtBOildpM9EqFItTrauvjfroRqHkYU8ZOPzslDjLZF61B4vWY/0DO2ma5OfVOKkWSrkRvvxCoylfH/kqoI6GwY8RLBYsRO6Qfylp+1eUgnOaeEEP9/Q5lMCe
 rKkcGlok
 Vewrw/oFTXpAaS1tLGF3PYfR3BXrfVBJb7YoEKaRE2EnzMG75XDNXuozvY4jU1qM8ryU7PmcPGpiWAIET4CSIhX5l+GL+U3Grg8DfxfThrNAoXhBdxHJB9d91fh3Qm8ADNDk1+iwrviVeQZeBnJHM53X/OTquqHKASU4NHEYnLavYcIxjSv547BfyTbqf1C0/35AFqS4JbZc9BeqJRIo5z7/m52i2uJlmMraVgz0CZ54f8oTxLmIFd1gDXd+j/i3W31ty1Z48uj9XPbjPFF3rO9yA47Y+O59zheqI/s0QS8WppDh5RjMLYoFTH/mtWbAZuscnuAE5HsfPHkRPkXm4YfqfhMh3BbMtPJDtwUcPhJrk+5PSd0lihfLvBwJ8n5FRi51tNoi7itRRhlLJMPT1gD7Mk2GQ9+LnayixP1bWJ+/1tfGYkrWmZBd8osSBKE0ktYRmMFYzGO8pYN3CSIeEOnPx8kC7Mavk2zLThyFgKqICxcRpBPGNXRsvmRtnJSAWT0qa6bYA8Cui+fqeAt/fraqFHZWDinqoRNsUm30rbAt3A2TfFY21Wz7VJKKPWWzgTaDii2gWCfKrtaa89aD0732zy8Qm6tYaTs+CBT5K0LSSMsQJaP+itipgmHJjg9x7xu703KB28cyG3A5JBRC9Uvfu4hUcVevp2WwMvrCaUC1zi5qkqNSSHkn2xZE8V/fSA6oGmJTs0xjZzEEEA9C04IzEdxSYFuXfM1JN0v7xElFibqVSenZWzhtKy3pFWtkBqHxXCwcWxUDCEzGWYcv6boopdg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlbfs_fallocate() allocates folios through a pseudo VMA that starts
> at address 0 and file offset 0. It passes the file offset of the folio
> as the address. The reservation code then derives the reserve map index
> of the folio from that address. Confusing.
> 
> However, on 32-bit, that address overflows for file offsets at or above
> 4 GiB, while we still add the folio to the page cache at the real index.
> 
> Consequently, fallocate() of a single hugetlb folio at offset 4 GiB
> consumes or restores the reservation at index 0, messing up the reservation
> accounting on truncation and eviction.
> 
> Let's fix it by setting the file offset of the folio in the pseudo VMA
> instead, and passing address 0.
> 
> This has low urgency, as it only affects 32-bit kernels with hugetlb.
> No need to CC stable.
> 
> Fixes: 70c3547e36f5 ("hugetlbfs: add hugetlbfs_fallocate()")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

