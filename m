Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4BEC606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGKdwBWP
Received: by kanga.kvack.org (Postfix)
	id 0FC396B05B4; Fri,  4 Dec 2026 05:21:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D4D66B05B5; Fri,  4 Dec 2026 05:21:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F2C356B05BE; Fri,  4 Dec 2026 05:21:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D156C6B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:21:02 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 58EFB1402F0
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:21:02 +0000 (UTC)
X-FDA: 85505907564.25.69CB55B
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	by imf26.hostedemail.com (Postfix) with ESMTP id 6AB0A140004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:21:00 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jGKdwBWP;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796379660;
	b=u/HfhqZJ5xAUup+av2leYmE/ZaIFYOwl3tMVUOUVj0b/N6KYaaPGwUse6G12Q6CHDPwEeE
	Qe0AC8BB3ZBe4afrnjkAIEp8YA2FgdbuRcGKcGix4aNkmWICMJsGCm1lWvZWW/FGneAjx6
	UeHr2OYocJ03qomekt0Zftm4tnzhimU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796379660;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z4qVy/ovfwOQiv/UE33C/yyTv6t9d+fmwD0cwZvnpFY=;
	b=HOdo690Fz785HBlKBerKceNtdqzNzoS9kAGfACogFAZkonVkcmDicSra/DkvQ1re5yl6LI
	NtaZfPUhbWXkG1q8KjJ5R85bnkA5Ez6DV4BgU3i36uu/bVxyg5KOOIoD/sMFeL4L0leJIJ
	SSmjwudENL6B9sKR4eFNA4dTa6UXD88=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jGKdwBWP;
	spf=pass (imf26.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.46 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so6362515e9.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 02:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796379659; x=1796984459; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z4qVy/ovfwOQiv/UE33C/yyTv6t9d+fmwD0cwZvnpFY=;
        b=jGKdwBWPaNB86d3ZwUlvDAO8z+585jhm3K4cTmk067AsJj7WZLW2I12sjPUP2BKfnQ
         VW6jcAhrnJsJY6pOUYy28Kad9syug5BwLZRjq6Io1MsPS9FTr/xtmlz9neJ9K5zsGUsS
         lzOUTsxV7nfOEOjjJKqc9abfbk3FOGb+BNuN/yKGrZUkcr19RjgkvhhnkYD3w6mDNH8B
         E9/1JqYFOmFA6OXa7GNOhOo2aV6K8KvnhXvBcEVx1a1ZY8y2Yoc7nttsGw9KCuRBn/wC
         I3OWfnh7c/2Nkej+XNpw2z4xcrOsNIDs1GsYj/XkUr9oOlJno1LhPNSHRCESdlKbIdyu
         UjdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379659; x=1796984459;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z4qVy/ovfwOQiv/UE33C/yyTv6t9d+fmwD0cwZvnpFY=;
        b=RbS7G95B8mSxZhKlYEIzDBzn+gFZuHmFubZDfuIDqOF7szC50exFhyP5U2rF6JNXoy
         Sp+AZSzfr4JdCvRPEBtnkAfbzF+zeq1QQhbC2HJ+MdvpfB2yRXpAB1vszA9vKTTOFkUQ
         N3eRMZvyXZKS8XJ9okRuyPU/mLQ2Ir1HnWYNusnV0id5+zV8K6yHWmC6EPH9y9wVMoj4
         5VK+gaFxvuwxMwI2K096YfroQJjkON0kJJ9TbXWF49q1Qy5ueJ5ZEoqAcJ/SvnBL2Ia7
         1xRH2leKLW4bW2ryl8rTFJHeaRYrYktaP/Ea7NwIDleaDrtbHuAtP7X8vijA0SanwIkJ
         35RA==
X-Gm-Message-State: APuU4Z93mQY4+96I4AYmechT6Gar2HyaVeU1gISWMxqmCCIQuGfPDWsn
	FyC2Dt4jWjJjOYNayhkTZxrlvNTcj08ZPj5JSlgvNZSHhM/53XfMppmq
X-Gm-Gg: AZFdTZfquJd61tqtGRi3PiUKvZvSGvoHpMo/f18qg2g2kIQDSq4apEnGZD/BWF7SJWR
	CGbtoRao7rQvfrvzJlWMQhzb0mA+rv50n+Lpw/f4sUwr0XXXITuloMG8bAlRbCjtqLnztfrbZJQ
	aTAvTySTajqQSR2qiAMvOwXqO/IL9FkKyPYC4Ze68X/MfH5d7PumCIvDquphYmd5SSI/6HEQrLp
	HMYF0lzQxKVLEeJzDAqEXSuV9vOhtnVJbT9Yv/Qya5vSiNRevKb1K9IAA89PLqjW6reRw5gXXfx
	n3b6nb6UC7p3LrBe5eCDsx5juVP/mrPBbdUZl0Evnx6nMu533YlfXuYKslpkVDDJYOISRSdOohD
	etxgkAOb0+NVQsHOeRFRaEzmIgNVuGvH8uxjMBNMf4nqKoddqM1mXphXaUo/MXJUGzgw5FDqKYP
	5qz3085tkvDSBB5PAcn5sKFfL2qMjwgl48b/jY10L3uhyYJvRJS3GlX6FEI8pn93w8bDesEvzov
	+98PRlXjNblzZ4u54dneHM2eOpN3Ozu5ZpRJwWx/GmRzHxjfxmZNGBoVdX+DjmgtbDW6BuIFkfV
	+4DOMsv0TVWPX0he68qai90fl2J6bImKC8h1Q3QtxjIENs1mm9Lz+W4=
X-Received: by 2002:a05:600c:8b10:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bbeb8bf30amr26676455e9.26.1796379658792;
        Fri, 04 Dec 2026 02:20:58 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm4619349f8f.47.2026.12.04.02.20.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:20:58 -0800 (PST)
Message-ID: <8a76df6a-de51-493d-8a79-61a6222ddff9@gmail.com>
Date: Fri, 4 Dec 2026 11:20:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 03/35] mm/hugetlb: restore the reservation when racing
 with another reservation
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
 <20261203-hugetlb_fixes_2-v2-3-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-3-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: zje5h54mswqf7b4t3i69gzikna9fq1hx
X-Rspam-User:
X-Rspamd-Queue-Id: 6AB0A140004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796379660-417195
X-HE-Meta: U2FsdGVkX1+yQtDF06bsIWxL1RbTuWHJ2z8AYC43RRd8AF+kUfEwiCpnZ0IKqUGq6R80ZNQzBaR6ZAPQtgbJcfyxmFC6wh87Iu4dkGYxLbVmzHkq/WxnnYh6sSR4f3IHKGzEIOadYtSI3ggKgOSkrl06PcS8nmpntTFYMmeWlmucWeNhiSrfMC5m/MqaC9PUkPjmHxwpq0VIvCHKJe2pSiJzxj4XbqK6mGgaRoDKmyD8iv4zigxCJmmepi2julYeMM8rIzwrAvxzaHeuYCXcBjw5rGZouofFmxVtcCwWWOLDgqAd+vxgrBM9KGcTMM7W6YKJiKwX0tffu43YgYhoexHIquSryFQ4DtEBzfZw58ug3ZpVkQvZWbYHPQhXKro1xxNIRmJnN+CAqcC6RzPXGWW1noSt/yHU8e1QEYboYpjDltThufdoraVdMPgXG3lo1PFDzEAfE4zPhtRC66fSnnD718rUdAq+cJzsQ42TOElcKuRbiT6zF+hWColA4AwOC5S8vo6U1YOGFmpvFKlB1VZ9qX445NHKhfWUmfUDAKirdSMo1r/Q3p6JnQTSxiBFuuS3fjrBjPkFjZFm3mcUHj/GxtJmDSfs6YC+OukFJtQk/y3dQNU8suOXzIK1i+dWz6swolUYfrLPKkx6KDKgzXc9QgjQGdqp+3NGgz9nQCtpAepb7v5SrdjpHp7KCSQgOeXvjBmZgWjwtkW6tQUcc2H2H+zza995ZGNqr5or/ETuUrGR3vLCsIq6oQwUS1pTX89R3ES8OIxCZ4hzfCvlvxTpy8r7cj1tUUJzD2gDSrC70yDg3t7Tg4vDcj7GaM3tnei69vZTzv5PWWwSjCHGKWleuW2ZGuzqd2BPnkrWT64T3Vjve+ZeW3QyndNh5fG0DxITKP5AN9IpTHwMtO5oF43AfaUEui1SAs0phdaWfvSN2EHX4AZMqhnT3z/HZpXeoLe+GKpcszzo6KmytKN
 jsluKbVk
 5BRY6rSj/ZWnaDO6ObfHCzy/SRvXPP+d7xwBFf0UmLkqduDMQ2xyOHOZ/xNwDthi6tWOX1YIH8+U3r+ouNhz18nIcPwbLPZn9vXHdTJyJWeMIypVRofsXywLjqrqoIhoI4gQhPEAJ7nhBuO7mZUAzc938D/koL0xy+H2Zsa+Bz6oXd1G5y/iWRx2XxYa7Xh4fbwFlXm/u69q8B69adxhXFjteJA3KU6L+YarbX5N3N7Qjr3VL1T2R4r8LCgWx46xvjMa4fpQHMGk5JN3O3qhLSsT5Tvl3KBL7yI+qRaVvA3R5OERlqq5bNKxQFABfSOevhDAGeW89vXsyulLQhSWETG74TR28KeW57HsHuzaKCHDh9FWNMOEaGx3eCeN88X35UzOSGZ6CqTZr5/+ZEuFvI9/zSBkehl+molc4onF9cX36kkvsSy+hY5pxmKhhJZyh1Ueth9UbpOpq66z+jWxX7d3bQa2J/YNgMIa39IGQKni1XnmEp+91W8FJknpoEF0OMkDpfr+wYqOgyDjGBXAZ24VHTtS4lj3EUw5gZ+eUaxAhJqV85ybR0AnopRvTQNJfIO2U/xtXeIRRk7lvcR5lyiWQ30Llu3YjJ7Iup20A++ltImcdh2YwKNSdpO43ARUMIxUjuMezGl/XMeov1CG3K/pU+VdzBzZGUV7DsVUKmDM1gYcJkELbhKkGiQeDizOIHBgwnodEYAFqOWe1pOGIcB9fGReiwQ57EJjSoDNIgOER6JTRkh65/IQ7XOBXGiCaZX3Jg/azVRQ1DcjjLQxqGmxn3g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> When we fault in a folio in a shared hugetlb mapping at an index that is
> not reserved yet, alloc_hugetlb_folio() can race with
> hugetlb_reserve_pages() reserving that index, for example, because
> another process mmap()s the same file without MAP_NORESERVE.
> 
> vma_commit_reservation() will then find the racing reservation in the
> reserve map after allocating the folio, and we consume that reservation
> instead: we return our subpool charge, drop a global reservation and
> uncharge the cgroup reservation of the folio. However, we don't set
> HPG_restore_reserve on the folio.
> 
> If we then hit an error before the folio gets added to the page cache,
> restore_reserve_on_error() assumes that alloc_hugetlb_folio() performed
> the reservation in the reserve map and removes it, and free_huge_folio()
> doesn't restore the global reservation. The reservation of the racing
> mmap() is then gone, and a later fault at that index can fail with
> SIGBUS.
> 
> Reproduced by artificially delaying alloc_hugetlb_folio() right before
> vma_commit_reservation() during a failing UFFDIO_COPY, while another
> process mmap()s the same file: once all unreserved huge pages are in
> use, that process gets SIGBUS when touching its page.
> 
> Let's fix it by setting HPG_restore_reserve, so the error path keeps the
> reservation in the reserve map and free_huge_folio() restores the global
> reservation. On success, adding the folio to the page cache clears the
> flag.
> 
> This has low urgency, as it requires an error after racing with another
> mapping reserving the same index.
> 
> Fixes: 33039678c8da ("mm/hugetlb: handle races in alloc_huge_page and hugetlb_reserve_pages")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

