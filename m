Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 371CC606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cAfkkxLM
Received: by kanga.kvack.org (Postfix)
	id 3EFA86B05B1; Fri,  4 Dec 2026 05:26:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C6AB6B05B2; Fri,  4 Dec 2026 05:26:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B5C66B05B3; Fri,  4 Dec 2026 05:26:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id F10416B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:26:55 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3D6F1C031F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:26:55 +0000 (UTC)
X-FDA: 85505922390.15.F49655C
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf18.hostedemail.com (Postfix) with ESMTP id 45C851C0009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:26:53 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cAfkkxLM;
	spf=pass (imf18.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796380013;
	b=ub47H+jzi09WoIaI1YEcrEIjfqhuE+Gne9IaDumHk+PAQ9/eE8JsDF/Pq0DWKKtics1DfO
	+JakKxhd/b5v0G6tYitLvDAQjuvDMgE2pRYGqnCamNnvtmUYZaCluySfIBroz+iFciWwXD
	u86Ph2P5+zh5KZzauR87gBz7I+1FNns=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796380013;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C5ONqeKV6DduWy1M7bUIwMSLQTbf4E816RmFBZZOxQ8=;
	b=lioo93LrimKukyPjDZTE03oFmuD75TYmmQT4rUuffk+9HCz2QhsBh7BpJq+meGURHpRL9C
	7K4TI7X+yDkcvmTSiDrHW2uV/AgCUaHpb6Cr1aL8nr9P5JI8gLf35FpD1H2BevLWDbBO7e
	vgzAZHD5GH55ewazRz4bXZ9iCaqSpEc=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=cAfkkxLM;
	spf=pass (imf18.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dee593f18so780530f8f.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380012; x=1796984812; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C5ONqeKV6DduWy1M7bUIwMSLQTbf4E816RmFBZZOxQ8=;
        b=cAfkkxLMLr4fKenB0NboXLPBJjQp23KQhn6CGWsnX5SAmGICGUkeEpoj8VyVanPKga
         3SpGDPOKuqhPTB5sH1B87q8ZpQ3MV7voPa+nAuSuQWKYpL5c4dCwZ2JDKWQTL3/DggQz
         76SkkxncYRnAHb/Wxkr/t4u8iChbFfLDDHxPDqzkeeOguoyObPf4dxgbvAeFQb2W+YU/
         MymePm5PC5GIO5MKYp5fugt7hByeqKH5jn6I8h5sa2OYXt539kiZbbvRV5WGcpM5JCc7
         YvBdakH+fWhMvVXVjcX6/wqONJ1PGLgjLNq/Di+1ABh4C+vGaRa7e/dejHmQScGVDTsh
         ChCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380012; x=1796984812;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C5ONqeKV6DduWy1M7bUIwMSLQTbf4E816RmFBZZOxQ8=;
        b=xR3eq0aIYkxkMXCdBtIk3VdIg/n/I5rLn4jTH5aiwfaurhZC0GLS+Ez9N0RkRLaNGj
         ZStuEeAd8zCVIFK3GscLosQ+V7igh3FpFQ6mx6isFEKD7E/M6BB3i7+ZhvG+/QOWhDKE
         NDgHeSOSeUmACV2j4/Tawm0RlfNU7aSt9ntKoNKQvpnic9xOvrbi0gyTgCxYXCCZaaPM
         jdJRIJn4GyTPt/KWlYttHFL24hUL4WTnZ4m5Vr+gOFJqZX5H7k5++MrzmNNGwb2fWX93
         vv3henYLjWFcFR2w/qQMc+SHMlNJ10rKKGJElNDm1IYpVg5M7V8EDz194dLhUznz4v6+
         AWCA==
X-Gm-Message-State: APuU4Z/i6t5WCM8pdW75QKoXFckn3l2rML/QlG+MyKxlOhjPLiDygC8o
	6kFQCJad/AYGb5G5UuiqShX746JvGgsfSRqwddD/QOwgDhwbPQQjZ92Q
X-Gm-Gg: AZFdTZfdotzhkvTOqxNwyZ0tYdL//aAXOemPOngehB5J4QUti/m2v4DJZ/sFhdrP9Bo
	p3MbCKc7eUVbbVwjmKVQCeP/EwF1lzDTdizRHibF1itqtO0g3Y09bipLls9SPGB6BrxJK056zzz
	sVs/XFP1CuALGShlEU7O7YyjLL0o+73RYtds4fBFcaK6ZbAaojYjZwejxIEpyjrXk5+HRPhaxZp
	eTVCRShsVkjQstmYFJv4K3PQlCgEY9i0CS18cVim3OTpv8HUtA2GZVZQFb0B4jnnZ2ZjiQn0bME
	l0t+gHHrmCJR3BVqyr7v8uAYvYL7mRdPn2eUuM86ggvPDPReFXNe6s7aWPBLqOIlpa/2AWTkB2j
	hMk1BzGPzp5zvqHTVOr4SerG/S+RUB+3sA01Es5t4oUFt1TySRO9TbI0l13DwLFKZViVMLf5Tq2
	hr1nt6vQsxqpc0nDeV3cS3VCTU5mqI0l7kdHFoUbAyVlZo4BLsE8nPpN5heNyNMuZbMEDKkZxVx
	zNuE20poh/wRVYoAOTRRqKJM40ocjLibkYJb6T0ZhpOBiEvFI8qbSEEwk5qydYtFzoCumfUbJ/+
	BSJXAynwn2ADobgVj7lHcSLYUA7SfEYb6I7NPV43SDhLYzymWtQ72c4=
X-Received: by 2002:a05:6000:619:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4d1ec91ba67mr3084653f8f.50.1796380011516;
        Fri, 04 Dec 2026 02:26:51 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm5677413f8f.9.2026.12.04.02.26.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:26:51 -0800 (PST)
Message-ID: <8104662c-d870-49e2-a92c-4b4e7ea609f7@gmail.com>
Date: Fri, 4 Dec 2026 11:26:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 04/35] mm/hugetlb: return the reservation to the
 subpool on error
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-4-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-4-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: fxk8s6d8z9683tqpcp474qynxgsjc1ws
X-Rspam-User:
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 45C851C0009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796380013-488538
X-HE-Meta: U2FsdGVkX19AwIdKDJk8bx8PtW1gtnPxSLcWGuYaxXIguBOYgUXh8j/l+L9/sJLdSkHElrpadBIIxpD/4j6J4F8gHP49+0lNdmRBoIHOFNwVGIfvj/Fw1Se/QjIE9ASJPX9gZ3bsF4Jn3An+TiTmPHYjG0K+2m29BhKnfrzG3huwWzqm75r9OzmmpFrmlwEEYcNMtp2C7KCyh0OS0tO8OhPTlOwaHIRjDvhOJEL49aPC0yfQvEbsLNRaeo7MIFdVpvvQX4qQDB14kdwa/SWOvSNe2ITG0FLTnSOkiJTFNxj4khOZoGONvsG0jk+EO6uOj2g7eK/ZlCJIF4dA2fmdOfE5kni/IQE3EbG2kwtqwmY/tWb9CSx+wC6751mAsLpGiwwDokx4T8H9pagFkfEHP3wyfm+tIiUrYs7pwTSU5YqgQ6A6NpJzvMtSAAqdqnvMpIV3XmsQO0bhSpO7Bw8lymt2TMz37g0dfjktyYxqdHtZUuR9kiiV7H6TFnbpw7GonjItQBmOxKDC/1lyaKrlW0A9CM7qELHwmcvEBPxaTNBe3IcdSQcVgidsbQTgZmDe1L1NHy9otXs1am9ib5+OR5KdXEzwhU0ghWSW9i39bxLbJrpoBuD5MjYezmrusgYfn96YLPj74ZIM7gerH238xafnvknEaTJpA9yLTDuuZbf6a2w6ecowUOvavXvP0i0NDoTD4AUYdjz7lEULcNk8HPJDW/xan0D1NaBCk8lJlf4t55NbghmRzxlrR15OOt2Gb0Zcie54HdFtI4xFiLUb3jcf9SwFDAUTWZmf+67m19jw0kmDua/9/2XwK+jwInrR3ScIzQgk1DP/4WffMBeLUgRzmc/OZn38g0h62DHUdkXqhygFA81syBuoZmzD+D3j9z3uhTYA1+bRefL6aal4Y2Jh8n6/67sXZSoLz3yrXHsKCOoIoDm5nivfoK7o77Sbvw+GerXdfVkEl0ADJ67
 BUUG6+wH
 dSwRULiw51KViUjpKKvnmnLocBXDezHWORtMk/ZNLuGOBWL8VdHw9RWGucKv8VzQU6zDg/zRI395iBliH1eOWHKC+gnuzwvxsPKJjGlzWbiLKrun2sYSZeP+akUgPvebHwoEGman8YtYajWpOM2yvpGcu1CMkNFGQrV8qq+3afK99wSs/lNco1w5V+JA37awGwcHgOJ3cIX71f5+vwWfkTVM0Ghxj7dNied16/3i0Q+eWuUEJJBeRZo0+gx+yL1HBMXu8nJlfGlCniVt3t7OwcZVdRb3WWoLKSbnfiF+TBH24vyUweVvOIXEE2WAOe3mo1mExUuaE+WHD9hHTpckx+5/2Oqnuqx+8+C1HE33ow8Q2/LjaC8wZIV0u+gP0OCzsFIeULf6aCpPLGHWzPQxex5kMmSdxkp3d3on2y6pVUDjCVd/WxdZ4XMN7gPSatNJ8AxriSMo52uRKJxYIoUzPOSFRbEPS8qohZIx4hrqzp70KcZHEER+HngGyT78jpQ9e45CiEJWUKtY0y3GS/hIJeGiruoih1IdfXmzT6j1h8KecnJpDR5Z2XiOS8b+3SwYPKZqY5JnIcFxV64UNEdDNpyw+HFikGG4FzqW4sV46KSI5UG0tja5LzLF5SCtpEfvTX355WVgpJvweFCNEivM+zUH2P/M2/inwzyhSlXvRMVL52UsTd7ymRu/Wv1vfV3yefw+eNJ7vFBF3P9zLvbWXrPlM5oA5dkGPgJpspb0vWJjPIKDqxhbaUbIeJbLJ/pgSGDfkk5fTzUithuvfygtHqEgHKA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> When we fault in a folio in a shared hugetlb mapping at an index that is
> not reserved yet on a min_size= mount, alloc_hugetlb_folio() can take the
> reservation from the subpool minimum, and we perform the reservation for
> the folio's index in the reserve map.
> 
> If something goes wrong before adding the folio to the page cache,
> restore_reserve_on_error() is supposed to undo the reservation in the
> reserve map, and free_huge_folio() is supposed to return the reservation
> to the subpool, like we do for CoW mappings already.
> 
> However, as the folio consumed a global reservation, it has
> HPG_restore_reserve set. So restore_reserve_on_error() keeps the
> reservation in the reserve map, and free_huge_folio() restores the global
> reservation instead of returning it to the subpool.
> 
> Consequently, the reservation from the subpool minimum is stuck at that
> index until truncation. As vma_commit_reservation() does not charge the
> hugetlb cgroup reservation, a later fault at that index will consume it
> without a cgroup charge.
> 
> Reproduced with a failing UFFDIO_COPY on a min_size= mount, followed by
> a fault at the same index, inside a hugetlb cgroup:
> 
> 	hugetlb.2MB.rsvd.current: 0 instead of 2097152
> 
> Let's fix it by clearing HPG_restore_reserve in shared mappings as well.
> On success, adding the folio to the page cache clears the flag.
> 
> Note that we have to clear the flag before vma_commit_reservation()
> now, such that the race handling can set it again when we raced with
> another reservation.
> 
> This has low urgency, as it only affects the subpool minimum and the
> hugetlb cgroup reservation accounting on min_size= mounts.
> 
> Fixes: 1c5ecae3a93f ("hugetlbfs: add minimum size accounting to subpools")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

with sashiko's points addressed:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

