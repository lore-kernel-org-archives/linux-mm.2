Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8054A606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 11:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTVqJYs3
Received: by kanga.kvack.org (Postfix)
	id A68C96B05B5; Fri,  4 Dec 2026 06:10:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A3FD96B05B7; Fri,  4 Dec 2026 06:10:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 956386B05BB; Fri,  4 Dec 2026 06:10:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 657CC6B05B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:10:53 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BD3C31C3896
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:10:52 +0000 (UTC)
X-FDA: 85506033144.06.EC2EF0A
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf15.hostedemail.com (Postfix) with ESMTP id 97D9CA0013
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:10:48 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NTVqJYs3;
	spf=pass (imf15.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796382648;
	b=7fJglmYPiif/uBNAJcQhBpu0FoIoBbyMBTOmXW5f1+tzF9LnDQABEKXnii5Y1u680hUVUK
	qFw0xbRxyfFCQQEeBkAjiAgXdZrRbek0I5Ul1SpzlQgcvr0V+3vUtw2LpgySbzOredy8Ns
	GmacMUEyYs2BrcVPEWztVdnC0xoVOUE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796382648;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s/zWNcH1PSsehJBxSy4dQlrNnt3oyJH4gbxF8Vsc7vY=;
	b=WWOfYbdh2/COqI5ONp3L7xijLCYhFcSIJjPddiMziyMplzryMr24K49APp2U/TDkW7QOGt
	DgdWLaSWdwIYw3eKYjxi44gawkqP7UJwF3tJ6wdhjb/uuRJW7MWljcnSI9mawMWB4BtEQY
	63QEDe66PIDXlkvsiapagXA3nTK7LAA=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NTVqJYs3;
	spf=pass (imf15.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so4721965e9.0
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 03:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382647; x=1796987447; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s/zWNcH1PSsehJBxSy4dQlrNnt3oyJH4gbxF8Vsc7vY=;
        b=NTVqJYs3wEz+G8w6xDSbkxb3mU5aMi/njfix4qzgh+a9UCf3fKJ7aYsa5JpWCCQ41D
         /Xe6Z+HalKfQsr1Pq1gwJ8D5zvCGDECrotUI+WBtIKxbfMzA2NIYXwXzJ/pbDepj+8/r
         XohYD3FY3W20SxtabPXY2UBpA51VU+quAS5xxkC/sdw1q5wmnDuo8m5iAKjptsNqIPNR
         ab1Fs90rkTwEVw79huh+oC/APdBqv3A1CdKraDN/9hkC4OyEcCZNZLZ8cIArFZJfiqJq
         2DqGLhKZHC8YotZ3XGdtM41ChzmPjCYdAne80GTWqDhMpsn2s+1ZEXfAgh4P6RuUdvuA
         zE3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382647; x=1796987447;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s/zWNcH1PSsehJBxSy4dQlrNnt3oyJH4gbxF8Vsc7vY=;
        b=Qc91GTs0cmQRX2IlsBe6oTuxSvibzgoCxzEcbjGv21ykU/2Q2bbPwiWu94Ftk+bddy
         qDuzFDVt1uXL0oWsKFRzsPf0zj/RL4We6nnRlugmX32sCec9PGVOeBHNKAQ8ubpNQEXY
         YKr9xWu3Vks+Nm5JHGwXd9xIfvpfxWZTMQLiZ4kRCATEyJAvhxLlmN+iMfz2vZtsp46d
         UeXmlvUdMSAoNnb2J64hCQbijb4pc666G5La1LG8QBrvwMjiFuah0JcM+X/hCDO+0Q+E
         i0UEuGPnt9Ki/7SADXnWBbzdRXt6/geOfhRLk9iHdZvTT9W4HyWMM+nXh8VO/HjleCJE
         JcuQ==
X-Gm-Message-State: APuU4Z8LmyqH+Xtbyl+5MG480DS/nisC0sM+JdHbMQSIjV6pbXGeWip1
	q0MKookBytUOgaoyXqlRnfNv0Cy47vuH808fveoE/UbW3I9JGT3mAkuP
X-Gm-Gg: AZFdTZcLiPcg8A8/oZMzHLlhvkGImmedl1V4uUXxxMHw7TQ3rQB17glJkdE9gkA1B11
	w0JqXEbWJJaKFuhO1prHwozyB2b5udc2catE9ffomGTl3JnbcOS7ArbpqZB4mYV1rKpnufSvD4A
	kg0atIm0V4lkcmxG4ztKOnmmn4FQGYMDCqNaEI8x+STWE2o7B/c4XeQuKi6pmu7p160mq+1taJ0
	uypdOiRT5IO6x7CJCNEmvbITk7I6glOn0DITCOJosRpZryW4P0sxQbrjNmHn2jD53OK5Iqo/Jwg
	fA6num8a/IFO3MgtFbcSIZDmGh9v0pwaLwfw432uTx+b3OKLvjem/PlkIyE3JywRcLArj1pZPAD
	eYjmHz+8nEsyrcOekuH2B2v3g3rPirS/KZo6HObR5j9ct6Z323C/h0lk3XdDUoJQpDSuso4XJqt
	Pg/CWCWD6YpL/6cRd4rKXVPmdpD4jr+lVuf4yqYA/jo2XfAYiNHrCc8w9gkHnRNGk0py2C2yH7h
	EdEVPLw7OP+Nk7hribXUP1rpmtMVxrm7l7mWZ2y2c1mWL8H8EjBJY6aM+hFXy2K7VTmz0l6fUKF
	Smfpub3wzsyw0RPq5N1ke//DoG8FO/WSu1LuD+smVQKdkuowY7vmC3c=
X-Received: by 2002:a05:600c:c8c:b0:4ba:761:c0c5 with SMTP id 5b1f17b1804b1-4bbeb8bd834mr30904045e9.5.1796382646855;
        Fri, 04 Dec 2026 03:10:46 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890bcsm140246705e9.7.2026.12.04.03.10.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:10:46 -0800 (PST)
Message-ID: <e4096b26-b8f5-4ebc-a55b-826426cca1ac@gmail.com>
Date: Fri, 4 Dec 2026 12:10:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 18/35] hugetlbfs: don't overflow the end of the unmap
 range on 32-bit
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
 <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-18-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: agz8zgymi4rnbraakhokg4jxr56enprn
X-Rspam-User:
X-Rspamd-Queue-Id: 97D9CA0013
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796382648-10739
X-HE-Meta: U2FsdGVkX18o+wn0/Wl98ZvbahOOp2DIVag1J4rmNCf+YK9C3nbdcScCqucTbEQeE0Mn1uBhtDJ/iD/PieI2BIqoR88+6GNyB/7ZDg5gseYLapwLx3v8z0DaRv+akS7981EMhg+ueyR7yfxRWWDRB3nVmpcXHc38I4WqdCkKnE0bW5MfU+PqVQ6n0jeqrfFmrEyt5Hl029/Je3ZI9eONPmeCbImpU9fm6Prmqbyhe5IlvFgTH7VCouDdRG+vF3S3L+8nobCUydLsPMTNAuuhpXT3upCtY7/EUdv+8akW6iRCWtlC6kGEl/TgljxLWyAeS3ZoWBdCKoNbzdLTIVU90LqnR2Zn+/wq+LdTYU3Ih3Hy6XYyDK3faFgSWWYIBnzpjGFb82swf8NhPJ+3ihdyr0bDaUrpqbYa28NA6SpvvfFUAVXW8bX3eMEX6+TUJgDmcQ0Y1/OfFBaH8EGqfVQ4SSTh9SxZRCCj7rJCwTBlQpDJx8KoLEb1Ffz1YstX6ASldRrY7Iy66Z7o0xNcVpvNqdlnSX3z4q8Ky/5788QGLMeSRHdlXx9z/djq2G/9EixUTsYbO2LT2qZUQ/JdHyObh8dMcWXCwMgSOI0cVnwkAVQZvQHW/UL8P7XfMc6w9BKle0I0NBenIxGw/5wOgKHOxcLtojI9EPeZt4TYuAWOHiXN+AIdYcTXyyFcGgHf+JqNVDs3Uvag7aKmJVzOKU9h5SWgtf7d83KmnaErTyMzehYGZ8PEuBBFqMb5GHgYN1c5BRoH8TSeBFGO8DKZi+fG5mJyvVrF5V6jmGDHFNCGRa1jbgsKhcK3IFJvzhyc43vicnP1BpGEDhGgPQbpDTbg8AJbI137hi3VHNcau2HD/wQ+QgLnmw1kvNVbai+yukimT4exCFTK8GBDC6rsT4BmAIePVGEHefiiXVKHGKdTAiMAqT7soecj8L6M5qv5SCk1iBpYzulz0OzLYU4TvDw
 Ch79zB5O
 y3Lwbk37AcFEK8v7W/1NBug+dTSmAfghs+8lW/i5tMXR3U+HyXGxsIKAvJ4tj1MJI96KmKGOVBx4vKT8L5EdcHrLfg4YU8Eu+uNvqZ2ahsnBJA5dniCOwgOelHq5FqK1YHB7HHmf8EBClyrPJZRf8MQdxk2RfTnDBx9WXEG/EABhzMqwvXM3k/TJh/w+HmcYkdtxK9Mj0lvSIPR1MC8NAik0HHRcNqyLLv/1zTRAB2nd87SUby4rFGaiMoPmti0yHaNqD4sFsptBWjp5sEi9YlZhXgu/AVbITBp9c9GCt9x+bj8k5CdzdAPZGsHOC17eFw7hFYzdPEhu3HSDbRzKRJtItKQTGVNjFhU8ybWl8NV61FhGnWQIOp7yFQzEO7tPqAY43XMeHB8PgB6b4EbliXz5DKFiuFYofVNGXKvF3PSu1oignIPIYy3tfz8PIjW1kuh8TWLCOL3P9/hUrc61Oxh52Xrth7iK1gacAmpQ3jFcfa80kBomWhx75/SfRwRdTM5bGnkw5BPUUT3fpHTb40DlUHeTG1BBYDbadIfMkn8XeQHW/LQr/SLKaKVg7EcuPPSnytqIAjWSAFmzZFtcK6fi5pJ80hM7p5RQJDKNs7QjkQ3Xu6mw1F2XvOUOaQ7th+VXzedbMKivBzNAzqHbeM64lvTz0MUOFyZ7DiAyUtA9y14dnZgmtQCrvxANib8/4k5Zsq3RoKH8rF1+5sDM5Ll6kV8yWnqpJK/1hK6rZOORLUohLdgYHiMLpzI1QNobj/7xC7I6yMng7lEccnWrak7AXBw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> When truncating a file or punching a hole, hugetlb_vmdelete_list() uses
> vma_offset_end() to translate the end of the range in the file to an
> address in the VMA, limited to the end of the VMA.
> 
> However, the end of the range can lie far beyond the end of the VMA, and
> on 32-bit, calculating the address can overflow before we limit it.
> 
> Consequently, we might unmap only part of the VMA, or nothing at all. For
> example, when punching a hole covering the first 4.5 GiB of a file that
> is mapped by a 1 GiB VMA, we only unmap the first 512 MiB of that VMA.
> hugetlb_unmap_file_folio() later unmaps the page cache folios, but
> anonymous folios in private mappings, and for example poison markers,
> stay in the hole.
> 
> Let's fix it by checking whether the range ends beyond the VMA before
> calculating the address, which also simplifies the code.
> 
> This has low urgency, as it requires 32-bit and punching a hole that
> extends 4 GiB or more past the start of a mapping. No need to CC stable.
> 
> Fixes: 1bfad99ab425 ("hugetlbfs: hugetlb_vmtruncate_list() needs to take a range to delete")
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

