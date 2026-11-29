Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7776606A325
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 20:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gP4BNuyo
Received: by kanga.kvack.org (Postfix)
	id BBF2B6B05B5; Sun, 29 Nov 2026 15:33:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B6FEE6B05B6; Sun, 29 Nov 2026 15:33:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5F016B05B8; Sun, 29 Nov 2026 15:33:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6E2396B05B5
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:33:10 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2D3CD808F0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:33:09 +0000 (UTC)
X-FDA: 85489306098.28.C247CC7
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf22.hostedemail.com (Postfix) with ESMTP id 432FDC0008
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:33:07 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gP4BNuyo;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795984387;
	b=iNPCGRjuacMwZZe6YbdXv9vU2ItBmdr0w/ATNZ5XW58WnvMGD5ukzDzDnEg5aKLgoeFZji
	lXPyuMLKnwd53gOISyTsgeiCoOjPWfFalrmiDEM2fKRvYaRuPetSh3N8ncfQaUTnw/t1t5
	HPH0IT3IrDaZRi3Awf/0fACKwMU9a3c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795984387;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4k0uZBXd6h1HrgiDdv3UL7fM8P3iQFAgbzHSgHs7TKg=;
	b=8c0oYIXHqBSvcV0SuDHTU4qOOc5ey8TXxLsSIjilecOkpg7SGuFsihIlpfiXta02cClBqa
	MfzIpifex1FJSnK4tkg5N58oJhhlgVzKASdv3KfYGTVdHKHW5YF+4BjJuhDLc6t7KGVciL
	76k1pzX1ucRXrXSAHVYYOodRzzHUBYo=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gP4BNuyo;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf22.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso4314263f8f.2
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795984386; x=1796589186; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4k0uZBXd6h1HrgiDdv3UL7fM8P3iQFAgbzHSgHs7TKg=;
        b=gP4BNuyoBovt8Sjepfc4w5uKgvaDE3Z961xgt2rmQpZ4bzrJM36m2f6XdH7dPDJl1L
         MH1QMsVDWCJlLJ55x//Ofwebydi10KQAgwyeIGtM10zw/mTYh+Qq6Zq3vD/Yn+EccMpa
         Eq772V11z42ywSdmFj/7SOrRznIVnaSe1M7OlCOE3ScE7ikXDjOd4bd1r2CndUD7AJB4
         fVqDlspbeJmtDiE7SujmGolxJwWjYuBbVijibdH4bAZFcABRVSp1xC/fbtf+/dDdDS5X
         mkWNjI2GXPz/suJ3Nb5G85m3qtN6/8Gtg3gRBTMbLl3ZGbELBZSIMiHGsWkI4TXMlr1R
         OcFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795984386; x=1796589186;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4k0uZBXd6h1HrgiDdv3UL7fM8P3iQFAgbzHSgHs7TKg=;
        b=bxpgAwZBrEcJM4UH0BINls248VUIHqkOL+iPpv5cpgD5Zuqjwr+wloVwGMmHEl7Gka
         4PlvVZ4aX1q7iKRQdQqt12Qs4TvFNH/8le/eprowPEGSe2WWAU0n7T8B6z8Gvy5atKHw
         BYEzp+X1kBOmD2OhZKhdIEHSrY0ED/HhRY6VuYGWFnh00c4z/RN+Hhv9EwgfnF4Y1C5v
         S5CbBbXsaSiyPDtR5lvhMop4UU8zu+//qg4NKYWJ+uvP6vsBKi6azFvyh8ujqL2mgNWE
         KUtJm136lY/y/j3KovPDc6FqV8R8Uhh0TAc3XP+Uo8J5Ef2Y/4puycCsdzvE30nQAGgC
         XUpA==
X-Gm-Message-State: APuU4Z+LZ6r/hhMmH4+Qu9+teq4OGKJlgn2vc0kW37YkkiiYxIAOa0VW
	v1cCFDShHzGMQ6O4Co0T7NridlTTRVXCJnR2L0geYAleE/NYHYtN8EpM
X-Gm-Gg: AZFdTZel96nDAgdRIo1n1SnWpGFzxyzHPtcciiA5LIPlcvMiYXIDiEnWg2rL8DtRcL0
	MCymq0eTUURZKuUbWlUxhrG9NwV2VDbndeGdPe9s8zOn4MpDUmdXXCo9lDQJW4b95G6aPJ8UnkC
	N+Uz7Tcn7x516fCb5hH0zDlcIqJqSEWuq7Mrde8z9cUCBwh1p2n9hKsHpFpx409EmAajQGdmaPr
	FNC8rTRev4Qxpop7u9VP/I3L81lfVbCup/Ftl4wT9Exj5oeDEfkeViNdyWV3/lPyUxZp2+hv6Ww
	c6g1BNekW3u157+xvriaebBz1lOqLbhgXWy/7lVRSFP9cO7ByI3AvxdK1RrqDbjuivpwmDnSn2t
	rpNt3JMbVkNck9UsZmNzk68MZLT7tAT30XOxES4OyoDLb6jzIbn8Zt+FmsfLCPAUCFKxQIWbwi4
	r5Z8NIjfEWFnjP/5PnK+mpSgAC1sXypk5ykn5AfhZD4kkVzioGo/mStY1bmWM0YWQtkRlAjC0gM
	oZLOYI9hVkdJo7LbBW6LiCDS8nhjD9Bpdmt6W7zC7dm80mbg7g5itOph5jpG2lgFsKW0rGuS5Ai
	DTTJ4mhvP4iMKb7VB9qTv0tl
X-Received: by 2002:a05:6000:2883:b0:4a4:39bb:970d with SMTP id ffacd0b85a97d-4abab02c469mr59645294f8f.2.1795984385748;
        Sun, 29 Nov 2026 12:33:05 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm62177808f8f.20.2026.11.29.12.33.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:33:04 -0800 (PST)
Message-ID: <15179680-6b0f-48a4-8100-ba63a0e58927@gmail.com>
Date: Sun, 29 Nov 2026 21:33:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 14/32] mm/huge_memory: split huge zero PMDs on unshare
 faults
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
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
 <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-14-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Stat-Signature: wqesrdqf19oeqtnzpgrpapskpzppe6t5
X-Rspamd-Queue-Id: 432FDC0008
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795984387-321397
X-HE-Meta: U2FsdGVkX1/PwgNpGTI/h7mcXK6owDg1i3EjXTrBTn+jzEu91i4/G7EibcyKwehPGCuXiiFnQJsxE3JiLYsO7j/IDXWCjLvB/V83Hn52fnf4KsojFpuuQOJBHWzI95ygwjqCdT4bSAsuTMVNFI2/0+OSGIHgPLmkfUi91Hs3Og8blXAvoL0os/lgLYj+/5J339CKYpm+a1JlW1MnDzYSILa/sZ30AtpbyIMgVNOKWYyK1bQ4OBdQ7kfXfk+PlehSl2B+ualG27qJqBdvyGCRezWrJ77OWJztVicQq3biNk0QbICx1IZKc6Gtt0o6zchwvbdKzvtqOK4bGlLCn1wGWEJtiozQSTia32YZkJoVxQNnamfSZR/FQwRn5E67DJ1YrupDHPMnJTk+oCSPv9tG2ua77OUuTiHbes7WItq6uMIUKZi6BKho1nVUj6D6hXroUNIZsrr48hswTBecadL09hU8xo3r9qQ/EcRF/u9i7x87mbLgM2V+jlLAns4r5Ue0WsLEJiaC+1X5GfASBW/LHGM4S/a2S4m4OqjvdgpSjIJHMtv4RxPOZ5iX7BCLVx+seBdgowogA3fTvFGxrh/BrhgNDB597bAc+FHatDwI6VaGoLc79PaWuMeY9TK7NgOfdwPGWzzob91LgNyNcAQ1tLWnmqdA42/h9OdWcDx03wx9+YOxZgLrslA6hc0u+871d66PW6NqHczbWWqKF8BmLklh2iHOqJQtab3QsCU9eYjKoBJg7Sc3IhNDgwxXE+i2+idwL9JKb0h7HgD8Hx/WDllIonXQxMi/rS+YB3XiAase3ctu4GXybVzVp96EYuK+V3kZlRA5hW65dn3mGbnqzTydHfbfehAxTxZfMCCddJOGUsh5XYWYdSxCBRY4CV360CP35Dm95GvXkAAt9CdDx7Qi/rtvsFK4YmFjIEgvt8/d7badOzcp3IgVIgfSrCLO4L7tQQ8yrAVha05SJlk
 McxWC+XL
 um23pIrJYLKs5gOI4FH5VQM+zvxyp84+ESSdocEdMR7Wzrh36sXzrpFCKeEUQtTcdT11CBIdRQHjV3R3PKNOBGUMCZEpcNsOOY67Id9iQBKveS8WfRxfbcAl/41wY7yOukv9Af/Jq+6rqKT+VZhdv8gpmhHeyIenbKJDeZcBmgp+7gGA8A0xJQJZ5M+DdErTdd8SDD+lLLmMQGtk3rzo8A09CoEeh6/lKQc9sWOYmNSlX7Kt0xMDsHMhFdfKxumu47jog7QkkYofd0649WdJu5et098fNC516yx7h2w2G1XRqADxq1TkbaP1s1DJlyt9KbMQPv2rRL2UHOqRIdY/5oGYY+2lZgPmtT7MUpEMEo2vhlNm2tBFlm4Jru1+DNbhvE3KhTGorzHm1QFGrV9Eqp19+k4P7x48hd4wOjXmTVUWExMfOI0J8AOoRQt/sLhR1pEgYbo4q4Epr3tN+I/61NRPtHiqktYHlDB+u9SusPhhoj9cY0S/+lgtpjeMsbUaqHpD5yM8JruJzPW4heaF5t1JdEsOH1HKEo9fQolROxWyX6X7rLyQH27PxFW4pyQdWe0cdKhrvkTQMKQvDBrOo9YgaSDnXO7lFRtW6h1FKG5hxSxg8graHmZLE/Fc3Eo+m3hy4J/PjVKnNpAD5Yk5oqz5TOlshKk9LX9/5YK1VnfEWBohXjw5OKczgnxTgyTdywokMUyj7OkcMhdl0AZ03jVIPZo6+0O0AXwCgdXeuUWWsoErbNW+7B/sTEO6/GERcgju3y9Rlx74PILmMvdgy0erkHbPRqUT7MFXggkaAFJVssVh8HheRhGCEux0S6iBFOQw9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> FAULT_FLAG_UNSHARE breaks COW without making the mapping writable.
> Unlike FAULT_FLAG_WRITE, it must leave write protection in place so
> that a later write still faults.
> 
> A read-only long-term pin can trigger an unshare fault on a huge zero
> PMD. do_huge_zero_wp_pmd() treats it as a write fault: it marks the
> replacement THP dirty, makes it writable if the VMA allows writes, and
> drops any UFFD write protection.
> 
> Consequently, a later write no longer faults, which, for example,
> bypasses UFFD write protection.
> 
> Let's fix it by returning VM_FAULT_FALLBACK for unshare faults, so the
> caller splits the PMD. The PTE fault path already handles unsharing
> while keeping the mapping read-only and preserving UFFD write protection
> and soft-dirty state.
> 
> This has low urgency, as it requires a read-only long-term pin of a huge
> zero PMD. No need to CC stable.
> 
> Fixes: 1ced09e0331f ("mm: allocate THP on hugezeropage wp-fault")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

