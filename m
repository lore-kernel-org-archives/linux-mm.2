Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9DA1606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 20:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOMRwFZt
Received: by kanga.kvack.org (Postfix)
	id 9E32F6B05B2; Sun, 29 Nov 2026 15:47:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 96CF36B05B3; Sun, 29 Nov 2026 15:47:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80DF26B05B4; Sun, 29 Nov 2026 15:47:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 38C626B05B2
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:47:25 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9ECA1A0900
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:47:24 +0000 (UTC)
X-FDA: 85489342008.08.4A18B5D
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf17.hostedemail.com (Postfix) with ESMTP id A3A1C40007
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:47:22 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sOMRwFZt;
	spf=pass (imf17.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795985242;
	b=SXDRf7H2L8tRv6S2xXGs5kbOkraWF4sN0RSAirdI2sEkpRAQVQUC8QW+6eDun9qDEeGqPH
	tBr3+ZPAfj0LHRYtm5yFKcdqAQfgnc7Wji6SbcozC8XT9h0AvT4uCdax63XvWzZ+2bwYMW
	+QVbvi5KOx7+QPi9WM+ri0UGebUYvPg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795985242;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=APFES6StdiqxBzrxTbfgbM++Oc/4m4ShSkwR9CWVtJM=;
	b=06ZnNCiOoAICxC/9ezY0mNm41tmlAILUyjDQG3pbGy1Q+Oh/T3BU8KVjTG635iYE1bauJr
	ryYZpQFEZf1DRNqV0Oe5HY+DzL20KAScBq0cTRqmdV+i0Xbq1BsN5czxyoBr6uv7yJQu7S
	0Y8NucH+q5zlGUJIzxyEOGM9mxrHsNY=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sOMRwFZt;
	spf=pass (imf17.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso69150565e9.2
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795985241; x=1796590041; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=APFES6StdiqxBzrxTbfgbM++Oc/4m4ShSkwR9CWVtJM=;
        b=sOMRwFZt9vCrm3Ni0wZWP6OMpr7L6QsVLfpsqWIf02btKZ0slJOD17VqreXAk8gtAy
         wZkjZTaDXqHUE/ITsVsNmHuQkkQawDj7KBkc/1tIUpjR1IIAI4lEpZIyyR2j5KrROfOQ
         FNB5fJzySpMdT2fqWJdMcoP47RcdVojle9ijqCwvuymUFBGis+0sqhaM548s/xbiVgZR
         kiWZiyMmSdkgeNz8ODfubaJ7dyxi75ISqwEj2zDWHyWVZYKN2kjbna4Bh+0MSuzhGgQR
         ljV16WA9wEjA57m8UmQLvFTF6Xs3ynfjBI/9wLoypg68ql1PEFO8VDb7HyxRQD+WlQqJ
         z/ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985241; x=1796590041;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=APFES6StdiqxBzrxTbfgbM++Oc/4m4ShSkwR9CWVtJM=;
        b=Tz5prXeJNPMN/ZxjvMo28vx6dXl5/U9lLXfa9c8lQ0HzboZZaf5NBwWd6iOh7qSFjI
         WCnDwLPawCwpkYpbLQ9MeOVovoMnkKCwUB3TQpI5wOoSBiQxBu1YUyaFfjQlJL3Tit/E
         BUFJqrkVkIhzgStog1BM1N6W99dwYMUfNwLaaUehzxoi0A5tcclvagHY9GYt24HPr57r
         sEI4MhGAbqGqbSQdzYR70CEFeTDZ1rRgDAKVDCjAlC4JoA+wQKM/czU5Y4AX7N10jylQ
         C2FZ52Yd9P3vfrcqIQze1fMbBo5Jjx+Pg14PmiwqulZFIwfUCCqPg+Ift7qdtEh2lRkS
         BE8A==
X-Gm-Message-State: APuU4Z9+mUqfyCuYtQ43Lmt5kbaU6nJg3qnNeAONHU2PJLImD+NxK3SL
	yUAs4S2FBdZw5S/3WBazxpV9UxLGBVkhwEp0mNaCJkNVcyFg22Vp1owv
X-Gm-Gg: AZFdTZepqzDm4kB+/ceW9yu3mOBXcFG5H4DPuDlTRB4AkiL/AGd06BsJYsah+4fxZWz
	N86QQgJniHhirAh0zn/nSk/gkTJUbrXeXP3xLD9yyjqq08UNRth1iy6i6d7KgkwqeyESyhyh2p0
	TxFo3/vqj7ZHAnOAoRw7dJao3cYZHYHNQqivzrgeuQcprKam6ME25XGQD1NGOd8Mljjl5bIOOzd
	5St5VTZBR3J+kQxrwnhWlxGC0TmDZsMuu3raAZfulbr2fV2uqXE0vgDSnI6w3muZs5RJzh2lYDU
	OJtd8lJBhd/0oGIcWFI0fTlr516OpB/p/upKqU5KZd7ZWCukLZy6MDFfRBAAmYzzgKe1qY5WxCn
	Kow5pHKbFDBcaTlmsTu08bDx/bOkM0eLiTpxe7rxC87n+WLKOYvLFbsqBCaTaze33d2ZdO8MyB0
	UVMw34bd5lWrWMitNPyU7CRYiJ7CsxsliRMZ4+QxjajB1kuab00kQWoQtfNEgSiYf5sqD7Zu6b7
	36af9rruywTmUy2su+S4iaHpEzUNj//OcVYob4MUH0lMIGmAXLwjz18YPzAqkSovYl7U2JLulGS
	Ol25V7ZwM8e+YyvDLTuPuBJw
X-Received: by 2002:a05:600c:19d4:b0:4a1:f377:5c6c with SMTP id 5b1f17b1804b1-4bb8880ac6amr632242175e9.10.1795985240955;
        Sun, 29 Nov 2026 12:47:20 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm722357445e9.0.2026.11.29.12.47.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:47:20 -0800 (PST)
Message-ID: <5a4cce05-da45-43fd-b85a-730bdc06e157@gmail.com>
Date: Sun, 29 Nov 2026 21:47:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 16/32] mm/memory: don't clear a PUD leaf as bad in a zap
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
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-16-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-16-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: A3A1C40007
X-Stat-Signature: rxu7yqdj1d4yirdgknkg9fr4t7bejd5b
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795985242-205001
X-HE-Meta: U2FsdGVkX1/1eDpnNGtO2VZZQh2aAbnTMrD8LTkoWDQV7kH+OEtFdDlNu24CvMBo/lmf92InmhsZ9zN+g6N86KNmfNWib0jyK+NUjeXbR9VxCZIl6EmPZp4Ngskmj9VwQhJ/qU2MjrKu743oEcmuNagNFpfS0Mo7c55bpvOELLruFbGcnyCB3IX0KX/ecnaHuyH+jAbhNNvUyJrPmu/gzmdcZReuIxZG/IGgV2+2hG0Fl5AzDe7aFxdFyUfhVrngYk4dbRGoU8LzwRLvQJdDlLzRPPpIKnHxeoN0ayLkdqQc0jqBFCRp6NT1h/fk5EpEkPPaojmD5FLrckpSx4LepDQmws0eOIpGGLk6bnKQz2MZyp6XPRrwTJXO1QUpnWGJT6OmBN/WMaOXnnHsH/KRPhRxyzWZcfCvqSHszp/TQ4g92hFD1z84NdvYOtjtJot3bmMiH2Usg3DPqb3/qpTUCL+3M3ajiMTC0r99bQJp3k2ac1llYjfkkdVlzvRhh85HG5EALGVhJZ/5vcRd4EnrRyqXVdSdqAVTVcCdwB7p78smnPhsGhmrDTJsVFVPdHlSYNmZm4Z340LNpsNVumxxktOXf0nqfMDK+s6Okey86WJvqjm2wgTab7A+HErFfnnSYkIy3gOm9xX4N/k3diq/wrfiAtbKn2sx2gB5fRhzlYW+ZJxFW7hlcmI5dxWbPGnMOuAs7NOstwUtmPqpCFqoeaWEYJKAd01my8N2osHqIVtUT560dUar2fTw6myxiFSsFQKRC2R9HgtbO7QnuGCsXGa7BzPcFQQNp1rRRLMgBYFn8wbLD3kZfhRsaiJqiC6uqrrGVofSLN1zzsKZjX1coPWu0LgPiHHPive0lEkr3JBYNBzleB9pFn2UmvXGFh7Jp6xNc/G4Fg5e7jw7KE/HV4dJ7DR3wV7r0zOsiPL1BzaV27p8B8O9ZexbA/IIwfJWrOAvgUTgccIpZb358oo
 oub+yzEl
 PwLyvj4Hqn0cBXbrY7dnRd5/spefX2XBuXpgTgwvHJp97cjzJkcP1iW/So7tQdzjkBNb4iz5UFDQ0idU7+gUPROEiwXZdPEzq7QtN/Gq9qZ8VrUh7skXruUq9FRsGLJ5SqtFDvsBRN5MnTJu6ngn6cWGZ8qy67qtL1XolX04vjLuxD4c/vk8qjDc8j8QSGanldNM1PErXQI2V0lsNCGEdHsfaSNdA0kWJsVG/RRd6fxohEDLdhnkk3rHhfcDIY5ZnuQh7Mueg2ObfkhxBjXn0TOC0i6QHTj1x69wFd4ieQG6YPAUouOJufLu5JlKBJ7Y4hqjPp3f/24i3FAtezmsWC0oWTAzOXCs+iMc+o6bHhnGOhM2vso375zjquuY2FnPxgQOCfU7tTL3U/kI7+WgA6gGuTC0cNIrHW1rIdsYyI/m9EYu+5taWsP4LYub+5PTda1S9Wq/58T+SVHs6K9UE6wtu1j+YhykCgYkx7eoQepkUaLzGZM+646sjBaVtqZmc8A9gG/Z1EptaN/W56idCx11r79PV/o/boTRH61OGJL/4/Cijqflp7hlzRyiwVylVOGcrkM2JHoBm0YXa4ysGr0FxGpcRMFeFkxIgGccyclW5Iu2Ylbh/4UTKlY06TQjlEdDwBf40P+9nNAk11cOuNfoc43qI5i9M7r7Ug6PtaWFUpe3HP1hxvYD2FfjP/WBfoxtp8eyJDZ4A5qhzqeTnmW/GWDbhesCjxugFMqbBFqKgJdNP/QfBKh7IByj3WS8vvysrK2yklSwiS/2wabMPAHQrww==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> A zap can race with a page fault that installs a PUD leaf, for example
> with device-dax or VFIO huge pfnmaps: MADV_DONTNEED only holds the VMA
> lock in read mode, and unmap_mapping_range() only the i_mmap_rwsem in
> read mode.
> 
> zap_pud_range() reads the PUD entry multiple times without holding the
> PUD lock. If it first observes an empty entry, but a concurrent fault
> installs a leaf before pud_none_or_clear_bad(), pud_bad() will be true
> for the leaf, and pud_clear_bad() will clear it:
> 
>     zap_pud_range()                   __handle_mm_fault()
>     ===============                   ===================
>     pud_trans_huge(*pud) is false
>                                       create_huge_pud()
>                                         insert_pud()
>                                           set_pud_at()
>     pud_none_or_clear_bad()
>       pud_bad(*pud) is true
>       pud_clear_bad()
> 
> Consequently, this leaves a stale TLB entry behind, leaks the folio
> reference, etc. Worse, a concurrent zap_huge_pud() or __split_huge_pud()
> can then read the cleared entry, and drop the mapcount and a reference
> of an unrelated folio.
> 
> Let's fix it by reading the PUD entry once, and by reading it again only
> after we split the leaf or failed to zap it. Skip a PUD leaf just like an
> empty entry.
> 
> Note that, in contrast to zap_pmd_range(), there is no need to retry if
> we find a PUD leaf after we split the leaf or failed to zap it: there is
> no collapse that could move mapped PTEs into a PUD leaf, so such a leaf
> was installed by a concurrent fault.
> 
> Keep falling through after splitting a PUD leaf, so we would zap any
> page table that a split might install in the future.
> 
> This has medium urgency, as it can result in a use-after-free, but
> requires PUD mappings, such as device-dax or VFIO huge pfnmaps.
> 
> Fixes: a00cc7d9dd93 ("mm, x86: add support for PUD-sized transparent hugepages")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

