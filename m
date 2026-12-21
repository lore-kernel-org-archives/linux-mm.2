Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB4C3606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 03:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZjgyWe8b
Received: by kanga.kvack.org (Postfix)
	id 2E0DF6B05B0; Sun, 20 Dec 2026 22:29:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2925A6B05B1; Sun, 20 Dec 2026 22:29:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 181246B05B2; Sun, 20 Dec 2026 22:29:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D0AF66B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 22:29:52 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 450F716127A
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:29:52 +0000 (UTC)
X-FDA: 85566561024.23.22DCB83
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf10.hostedemail.com (Postfix) with ESMTP id D033EC0004
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 03:29:49 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=ZjgyWe8b;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf10.hostedemail.com: domain of gshan@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=gshan@redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797823790;
	b=BHRwMEt7pBBH8P7JVK7pCDm4VxOUgJRN3F7vaOVdoHgqHbRC6W4/xkNpwrHKpuAI0kJkyX
	RwjfjZsGQKf5sUECDGwvad5OMUmA4shAAJTMVP2jqSp/+dJx7L9hNdw1g1TwPnq+QFM5hO
	VjHIzBofssVPhkJ06IBOLbRRleFHZyc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797823790;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nce4Ro+UFQTrnk3WCoPDi7mtlP1hCsDEw61Umt5icaQ=;
	b=fZpUGMfk1NDd/IOuzeqU7XsJZOMmz9TKilhsi4pTZwGpTLSyz9gm0v1Iar61o9fJMEJN7o
	8mDCwQ0KWZqPwoJV9s2FfVHHduMMLxvAQiHPhEgGtuPBYaHUYh03ZfQ1ANn44G/lZ8cIIA
	CdyMZS/AtIRrbcvs/M2pmppcylkqF8Q=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=ZjgyWe8b;
	dmarc=pass (policy=quarantine) header.from=redhat.com;
	spf=pass (imf10.hostedemail.com: domain of gshan@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=gshan@redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797823789;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nce4Ro+UFQTrnk3WCoPDi7mtlP1hCsDEw61Umt5icaQ=;
	b=ZjgyWe8b/dYUqw0kCs9Rk6CpTizFIwjqQTL1kzyz08+7eUW0zyKjGsl98XOUz4pdTWSLwA
	AhxUsZtV5UetK8cvv1hGH9rZN1YOYW5Ci3Qe1WVsqOL+ZpqdoFLPFknTEDIgrJCZUV8O58
	MraNUcCXoJK+esRDGYhKK++8wAd+jpg=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-177-HeDOsxP6M6ODRnn9mCQflA-1; Mon, 21 Dec 2026 03:29:47 +0000
X-MC-Unique: HeDOsxP6M6ODRnn9mCQflA-1
X-Mimecast-MFC-AGG-ID: HeDOsxP6M6ODRnn9mCQflA_1797823786
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso4383313a12.3
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:29:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823786; x=1798428586;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nce4Ro+UFQTrnk3WCoPDi7mtlP1hCsDEw61Umt5icaQ=;
        b=1kvQAlMT0u3mz7vLlF1eSLgZZSJCJDViQ39eQHNYJV4BoRmT6jvWkMFKYegQW9fgEy
         EWYA25luza2Fm1eR4xhCjltL6gi0TwugaetZ/UBJDFneTDTSiCdcSEEGpc0q6JzHtchH
         JuaY1I5ucscyHoBz4DiY6hdJKpVCaJDm7qsRhLUWMbWuvQlc14nGGfiGwwBXYHRkWnBn
         q8c+U5l/UFEdOtHXWCyIp+7JowknC71VF8UPE/zPM4Y0qsz8uwetM68LOScEspLZjQHy
         JSc2PfV1R0jVzM56Zh2pa/CBWnRNJ+WphUalKwBNaDwrhIPrH/6VarxTqJyob83Lp0nY
         iuCA==
X-Gm-Message-State: AB4q+uGTAsrY5xvzdzhJH8Ft8qksnfyQkkWSfEN+6TZz/saLSyMo7V40
	o5e84XuKvPZuYjk4ofPjzgeO9ZO+mcn5o95Ve3u6lByJc7d5NjWqbFP/nPbn7f2sfpJtL5NbcGl
	wIpw0ITWDn3s7PMLpnb66zcXkGsZa0pmDLjp91AB2Hx62Eu5sYz2n
X-Gm-Gg: AZFdTZdztvcQ+9Jl6El8VmnZCx9fWp+Xgnqfp3pIQ1R5eiGHoX1WJAOuiHVd+VYRDeR
	7T+noRoAOpttCi8Xh6l5a8S59kOZyjl0zmTFzKcxMdU/RPVKaoNdcpSpSG1oDD4nHxWpNzWAdWv
	sGj/Fqk2/2s+4o07XKwnqif2YoJl0EK+ULZRXl3NvMN8hBNK3NQkuLlNDkINA2OVJYq55xoDNsv
	CgDPov+U3MmoySn6vY1XNGGuC4I52Klbmq/PpYEAkg94q75uvU5BCUO8eorMtK6a7nrTvzmVeu9
	XAF0LNqbdjD15hXY9liwdniFSxVT1K+bBbKUgU0pNUZsQhkjRjsv+5EGpwa8C2fRrUEk7cOD/qW
	wx9+lGgYdquf54Ert1iBBXtsq987BKMwBVjvtvM7UAtVS4PkkDndCpHUTG/CWPCVzBsFxWHHS7X
	AVDxmkREregIOmoz5kzmgc6os4Xg==
X-Received: by 2002:a17:90b:1dcd:b0:3b7:e5f1:5d04 with SMTP id 98e67ed59e1d1-3b9b41e87famr4521356a91.16.1797823786195;
        Sun, 20 Dec 2026 19:29:46 -0800 (PST)
X-Received: by 2002:a17:90b:1dcd:b0:3b7:e5f1:5d04 with SMTP id 98e67ed59e1d1-3b9b41e87famr4521335a91.16.1797823785736;
        Sun, 20 Dec 2026 19:29:45 -0800 (PST)
Received: from [192.168.68.52] (n175-34-8-244.mrk21.qld.optusnet.com.au. [175.34.8.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm8058145a91.2.2026.12.20.19.29.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:29:45 -0800 (PST)
Message-ID: <ca5441a3-454a-4bb9-8915-e35dee8bda1a@redhat.com>
Date: Mon, 21 Dec 2026 13:29:34 +1000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFCv1] mm/mglru: Remove protection on prefaulted folios
To: Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>
Cc: linux-mm@kvack.org, david@kernel.org, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 akpm@linux-foundation.org, kasong@tencent.com, qi.zheng@linux.dev,
 shakeel.butt@linux.dev, axelrasmussen@google.com, yuanchu@google.com,
 weixugc@google.com, baolin.wang@linux.alibaba.com, peterx@redhat.com,
 fdeutsch@redhat.com, shan.gavin@gmail.com
References: <20261221010121.157247-1-gshan@redhat.com>
 <CAGsJ_4xgOPOL1YgCoLCHaNDydpchGx2J40fCz+aFw8_RCsXMkA@mail.gmail.com>
 <ayiTWkhHDy7Q2mpn@MiWiFi-R3L-srv>
From: Gavin Shan <gshan@redhat.com>
In-Reply-To: <ayiTWkhHDy7Q2mpn@MiWiFi-R3L-srv>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: UWaANNg8agm6XH1d7VtgJcyb_l18A9OJ-z9YXmSy4mo_1797823786
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D033EC0004
X-Stat-Signature: okkbdaqck69e6bdoj4gnawpekw3ezm4y
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797823789-178664
X-HE-Meta: U2FsdGVkX19nbOK3maI/V1ZlEnefu7RQf9ksraxp8yX4ZUcFxY/ZzDeeQX5v1QqpknK1CCaMvi/ABMFyaAggu2KO1YYWi2TNG1c4rPuQV/2wMZ6FgfM1QUxS0mP5ABPLmt/oGMny90dXvIlMZ9S22PX/PEuIgn99Zj1UIB8W43d+AkgoSwWNAtZdnlNPTYtH/oUw3uZyecFX8up3I7u6Czb68ZjbwAex9Keznz7YoouJODuRPGy9Lc/WtUFVRcFYIlyZqAS0DgV+aeUeBOtOsjxypOgyTAGSXHXNDvqHIAHAPeNcykf/EvhXWcDWzqkeiNDA6dxd1e6nD1EH1Zodjw+KGEtwz7DQ423NrAGK9/TcpcUWZgRDQsFLoLzuoDeKx3E+mbhyJQ+xzgOQb7mIIvJI5CAXfyfIILnDlA/SKB6J8+VFoV5piFBjX8uVEsBw9K9ZNQAM1UnEL9dBCjvmYbYZZzQ13XyeccR3Frg/PCuw74IPXrHB5qrxT/uKU48lLWNGSW9HxBQYKB8DSTBaijIN2IppFcqjqLFX2CZ6XrWiFoU4NxgKqFSK/1G3ZJaTieb6/wp4CVzpM91XKzvzarkFWSzwNQDvRGLu3hv6O0JIuqu2PPhjNc2MsBrNrfZG4M/uQABR/y68/4ENzFyxyI0cqd3rea8j1kgQYCqcSoi/JHBq+ilehebSQn8EMZeJXPEGDJ5fD50xl+FVUyPaQW1R5ZsuPFwixqSfcNvnXer6Sg7MAzOm5wlons4BU1SvD7n6TBmxZu+45fChyjtQR9uLNs7eQ3PmBPFpbjmNJAOGX5TRBPonjQ4Viwyrnvuy/InUdN9LGK0A4cclLXgk9Niv1rGPVxqjXWq9io5xjvNMjC6o9JS3HQ7t9jen5VRypaUEcx33GQWnqemyFW9oTELmLl+xVl2YIT6I0RJ6poFbpsjq49T2E4Y7djyf0fG473i/GUC/onR1yfAcXti
 NOZS+eYq
 1XcXmrhAhdGGHHz2xjjZclEi75ONLfnaAPspfJVLMpkNRQfXcKC/l+Ql/f7+BaCbnZ6EEbrFlK5ntT2yo+EebuYCCH/y2vHgNfQGI/c1/wk/7QmbITrkAEHmn6ZIC0k1YGY2FbjGEU9n6Q6m7aN1PLesGTO9k4lf4BmmdtRMv4W2aoimTN+XTKyMvcW8V3J1mHX1s5V8OtyTdZznABbMxtnQR2lqeu3O+1Qwb7lPdUEbBwyoqlAhO7nO8CeXt6pzevsKXkrvrohb+YgmDB8cNGzBDhVfyuv0k82OX80liWSapfPc9YVTHMVdb1An0ag2TCILEIdIs1Eh6ibYx2R3be2tMhcCYAJbgAwUfoSHnfgylOjB0FJrf+xhBDX1bKbYcOpky6UI4K5mYsQcrZOqtPQxaf3H+EJTGQeiCoo0Ne+YmlBCtz8BwWE0R6ckXJwvrlNajvUX9vrR7Q+q/+KTfZkfeyln7k05woN947MPTe2pr8vf3Xk5De642k8q8WGVoUCgCTi0Q0HAA2GsPQzciEdQIweSbZ/ZTnfmFmxXVqkWuhMd9r9XGZwAej0hQUmEXvgddXAm8RWW4r+Xt08VL73T98WAW+bPdJhISHR2R/oTOP/SvWSCZZnk1XrmahMSzfMeqAMwC6S/eVW3YZ93oC9FOOCbaq71TljkuceK8DupgjOf6m5MPSEc559GtYo32RuHv2FSg5rK/1zp8OgEweF5p8iayuuA6ue4ltwm0Fi4MyzY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 12:47 PM, Baoquan He wrote:
> On 12/21/26 at 09:22am, Barry Song wrote:
>> On Mon, Dec 21, 2026 at 9:01 AM Gavin Shan <gshan@redhat.com> wrote:
>>>
>>> There is performance regression between linux v7.1-rc7 and v7.2-rc1 on the
>>> workload, which compiles upstream linux kernel (v7.4-rc7) using 70 parallel
>>> threads on NVidia's grace-hopper (arm64) machine. The workload is put into
>>> a memory group whose memory capacity is limited to 4GB by 'memory.max'. The
>>> commit 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace
>>> folio_set_active") is identified by the git-bisect. The 'time.sys' bumps from
>>> 17m42s to 43m20s due to this commit, as the following statistics show.
>>>
>>> grace-hopper          prev(6cbdd9726fb5)  post(6cbdd9726fb5)
>>> ============================================================
>>> time.real                  1m42s           1m54s
>>> time.user                 20m15s          20m23s
>>> time.sys                  17m42s          43m20s
>>> pgfault                   88,639163       86,123877
>>> pgmajfault                14,122409       13,282367
>>> pgscan                    79,976508       88,642151
>>> pgactivate                19,406347       59,429531
>>> pgdeactivate                   1973               0
>>> pgrefill                  20,281314       73,771169
>>> pgsteal                   39,485398       37,409181
>>> pswpin                    16,405654       15,037986
>>> pswpout                   27,364492       25,034661
>>> workingset_refault_anon   16,684391       15,284005
>>> workingset_refault_file    1,575057        1,789412
>>> workingset_activate_anon   3,703734        1,172488
>>> workingset_activate_file     375772           38907
>>> workingset_restore_anon      802809        1,172488
>>> workingset_restore_file      197765          360263
>>> workingset_nodereclaim         7097           30323
>>>
>>> The above statistics are matching with the changes introduced by the commit
>>> 6cbdd9726fb5 where all the prefaulted folios are tagged with PG_referenced
>>> by folio_mark_accessed() in folio_add_lru(). This causes a true returned
>>> from folio_check_references() in the reclaim path and it avoids them from
>>> being reclaimed. Besides, the PG_workingset and PG_referenced has been
>>> wrongly treated as being equal by the commit in lru_gen_folio_seq(). They
>>> shouldn't be equal as extra accesses or references are needed to promote
>>> PG_referenced to PG_workingset as we're doing in lru_gen_inc_refs() or
>>> lru_gen_set_refs(). It means PG_workingset has much stronger syntax than
>>> PG_referenced in the MGLRU design.
>>>
>>> Fix it by putting the prefaulted folio to the most inactive so that they
>>> become eligible for reclaim from the beginning, unless they are really
>>> active (hot) and promoted due to it. With this patch applied on top of
>>> v7.4-rc7, the 'time.sys' drops from 31m09s to 15m26s on grace-hopper
>>> (arm64) machine. No significant improvement of 'time.sys' on x86_64
>>> machine from the similar workload (compiling x86_64 upstream kernel with
>>> 60 parallel threads with 4GB memory limit) is observed.
>>>
>>>                            |---    x86_64     ---|  |--  grace-hopper   --|
>>>                            v7.4-rc7   w/ the patch  v7.4-rc7   w/ the patch
>>> ==========================================================================
>>> time.real                  2m15s      2m17s         1m44s       1m30s
>>> time.user                 46m29s     46m12s        20m43s      19m56s
>>> time.sys                   5m39s      5m20s        31m09s      15m26s
>>> pgfault                   69,862879  69,962103     86,337818   85,336517
>>> pgmajfault                   879259   1,028847     13,219104   13,114315
>>> pgscan                    12,269202  11,241585     86,592992   65,297162
>>> pgactivate                 7,417443   2,684173     52,727864   18,494109
>>> pgdeactivate                      0          0             0           0
>>> pgrefill                  12,162582     560835     38,834787    8,387390
>>> pgsteal                    5,890211   6,059571     37,967408   32,216680
>>> pswpin                     1,099748   1,270668     15,062860   14,756183
>>> pswpout                    3,366730   3,557115     24,863093   19,671482
>>> workingset_refault_anon      761392     887002     15,306522   14,944730
>>> workingset_refault_file      911354     910008      2,943197    2,004202
>>> workingset_activate_anon     149325       7698      1,039350      324700
>>> workingset_activate_file       9640      12457         46911       25996
>>> workingset_restore_anon      149325       7698      1,039350      324700
>>> workingset_restore_file       34005      46964        296825      180914
>>> workingset_nodereclaim         3712       2176             0           0
>>>
>>> Fixes: 6cbdd9726fb5 ("mm/mglru: use folio_mark_accessed to replace folio_set_active")
>>> Cc: stable@vger.kernel.org  # v7.2+
>>> Signed-off-by: Gavin Shan <gshan@redhat.com>
>>> ---
>>> Hesitated to post it for review since the deliberate tagging the prefaulted
>>> folios with PG_referenced is dropped by Kairui's (v9) MGLRU-FG series, which
>>> is being merged to v7.5.rc1.
>>
>>
>> Yep, that would be the case for 7.5-rc1. However, for older kernels,
>> I think we still need your patch.
>>
>> I made a couple of similar attempts [1][2], but your approach seems
>> better to me.
>>
>> [1] https://lore.kernel.org/all/20261016213115.70515-1-baohua@kernel.org/
>> [2] https://lore.kernel.org/all/CAGsJ_4zY5PrYgbFvY96R+52Tftp_eVrMkSbf_-2b3Tw0r6FgBw@mail.gmail.com/
> 
> 
> As sashiko pointed out, do we need change back the code in this place?
> Otherwise, it may cause different semantics in different paths, e.g in
> folio_update_gen(), promote to max gen when 2nd access, while
> lru_gen_set_refs() need promote in the 3rd access.
> 
> @@ -850,7 +850,11 @@ static bool lru_gen_set_refs(struct folio *folio)
>                  return false;
>          }
>   
> -       set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS, BIT(PG_workingset));
> +       /* Promote on second access */
> +       if (folio_lru_refs(folio) > 1)
> +               set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS, BIT(PG_workingset));
> +       else
> +               folio_mark_accessed(folio);
> 

Right, The code and comment aren't matching at least. I think we need to revert
this back to the original logic prior to commit 6cbdd9726fb5, as below.

	set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS, BIT(PG_workingset));

With this, we're promoting the folio on the second access in lru_gen_set_refs(),
matching folio_update_gen(), I think.

Thanks,
Gavin

> Thanks
> Baoquan


