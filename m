Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37CC9606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 20:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yd47jZSn
Received: by kanga.kvack.org (Postfix)
	id BF87C6B05B0; Sun, 29 Nov 2026 15:58:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BA93F6B05B1; Sun, 29 Nov 2026 15:58:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A98106B05B2; Sun, 29 Nov 2026 15:58:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 746886B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 15:58:33 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0160B1C429E
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:58:32 +0000 (UTC)
X-FDA: 85489370106.14.602557E
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf04.hostedemail.com (Postfix) with ESMTP id 21A8D40008
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:58:30 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Yd47jZSn;
	spf=pass (imf04.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795985911;
	b=wBb7UsOisGRKytNwo1DLeNcB2gB9JQBW8Qr33NlAZ6Bay01anuIjoMMITWlrKfXGBMlQpz
	1t6ujfl4tgj9bU9jvFgC6Ol86BHLwTIzED8d7UuO6Inm+usVC+mKsBOB3UKi/1ySGtCjcq
	AZtpovnMSff2LE7/cUheo9YO/poOYic=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795985911;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
	b=WWtF1oP+5IJ5ji8WmW3wyg2htk+yID7G3qytHjKED4M7T076LpTwuVXix6WoKgDrhkTDbI
	oypej664NHtqdJvowwzHxgUJIGozAxJu4LPvdW8jl9IT4W7wXuWkMcvZDYUX6XvoED7VpS
	j+VSVLWt5unH/8bIdZ751lBCmrtGlns=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Yd47jZSn;
	spf=pass (imf04.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a32576da88so5612095f8f.3
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 12:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795985910; x=1796590710; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
        b=Yd47jZSnzrBCHLZ+To7rScTzjwsEfuCrtlQdWiZC9JrcsQIxaUxBk2ziIQ8e1WsiOW
         HOYZgfJLm8DGrNQM2UODYrgP+vFUxDsrkgSELR4kdYWbt4rUz2j4e9W1X70YPWnxvkMa
         Ip3uK6qjqHycftGITCdPFWspl3egIsPP5ojH666CdV2SHw7M60LhtDyLwJSubJX7bxip
         zYe9wyuwcC8m/bvRoczGfJweCcbSkr2aAYGJhVXZ88m5tK14WQPiQ+8XTaR4sFgv5paH
         RDbLBjK5qtg156uzOpiaRNlG+fDi+yQcHZ+89imtTn/DhQbauCbYeYBHMwFNt8irrynj
         VMQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795985910; x=1796590710;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EtOP1vdwfxryVb/tJEfCPKft4mqde4nAMMOSFL6/wvw=;
        b=fVeC7u45TD8cm5vd+2qK/9yXl8bZMz6wrNrrvSkH2DV3mRD4WxFWPhSNP7luZyCvMK
         KI8FwmWZbohR1t4NvtrbufUBqnqNvsLim+AJnxghtQVToSeJSdYN+57J2zQpe8uS5ILU
         02LC0BFwzZJdmu8Gx5LrrC06iJ05aVfG2TlZN2LvPf3GvKg04O5QPtEEhaaL80MOwszE
         DhUYsSikTY88qMoY4OtbQ78yrLNpvIosvPjJ8gHaWnnpUMidTP8k3NeNlC0GZii0IpRY
         GijornFOcLPUErNKiNgTnA+jGMWTbfIMkil0UrN+LywfLGo3RV0ACJPRpMExpHlvHnmk
         LlCQ==
X-Gm-Message-State: APuU4Z/++wX88z9/J1T/7iLMe4qRaFRFfN4+OD93EnCAXfrj+kcPsuaA
	PuIwAIzUmiZOfiJvbrWKspzpZMKaFA7eOwzlgldlXFJEoDvy8IWjLAyI
X-Gm-Gg: AZFdTZccyqgNCTsC3XbjdphxGvqjZ1Xvt/MTsoBPgFpY7oPhZzv8P17sR4hXRFbG31b
	LQTAlKa6GxP5N6oQiPpfdYDQ18Ie91/Qy5KXHWVWqbyeVPzUaKX0tlmFePNZtTGl4g3p5mQcyul
	Ry9p8Cd5HYCMfXsTxVs9pBw45nsqwmCJpvYAkTtIV6EQ92T0EDCVtzZjSP3CwhRyjsJPUhC4okw
	+5aYFUnoKbXLqJCiqbIoLvgI2MEgnKCmyoOrp3LLH/Hqqq1IBrl1FY8/aVZTCJaux+GV9ezM/ZX
	yKaVoiGVCCfHOmcfbHFvbHLxxAVUvjS3pccdjttebVR0Uvlq4F978RQrTdbqcItIbDe2v3sQc46
	XqMckhMHwJQuO20FwqP+qR+g0kGzU3NlooFzvO8T9CPw4MgsKmqXi+3AX8DMqEKW7JlEfZLFSl+
	NWcHrjaT50A2t5VAd6DDg7Yh+laVBrSZXMcyB+tLuOXa2gzSYEVsdeXxua3+vDl49h+w5xg6YBb
	EC80D+dFvghpjlMCdbldSTC7jJT/qLwUeCTXgMzyzUe5Zj3MLGr77Gbnc+ac100J5ePuGJ5w84s
	XxLrmZ/uYiYA+eu3LdRzVPAF
X-Received: by 2002:a5d:5f52:0:b0:4b7:adf9:409f with SMTP id ffacd0b85a97d-4b9384f26cemr29868229f8f.49.1795985909477;
        Sun, 29 Nov 2026 12:58:29 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989e3sm61751180f8f.52.2026.11.29.12.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:58:28 -0800 (PST)
Message-ID: <3593414a-266e-452d-9725-f7699f6976e3@gmail.com>
Date: Sun, 29 Nov 2026 21:58:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 18/32] mm: consistently check MMF_UNSTABLE when populating
 in CoW mappings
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
 <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-18-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 21A8D40008
X-Rspam-User:
X-Stat-Signature: 8hck8m5ck1i6wnd7fsgw7c95ap1qqfhn
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795985910-620745
X-HE-Meta: U2FsdGVkX1/NP5wQABfZuk5iOtEryInVZOh97Y6u5n9oduSOFdZjmV6pMGt4T6gPgwKXD5xTw5UjAX5zvBB9QUtF9ZKHdSxbOPf/EUTcVedJO6phZPhHJr4CNLlELTLXjjwhKNhxwaEzHyt82WyW8Uuq+Hh9gZ8DUjVBJarm8OCjK5+dG4BuwEZzPbs0LXzj6iYvUM8G811w0OCYwRDWrWSCPV1oshRF5vFL5ZiUMZD9OfV+YHP9hbB8/I59uX5khVxveOOlF9smYpow74es8LUwz5qVUk+JHKGR7niOiPt61t5UB7ww/hVKVc0rITFsMhRdv36rSb/yjzd03KiUY+ubfjvTmVhgDfyENyUVcR9aEvQxNlxUBMBlCyUQfNJ/XI+axFxrEJzup0kGyJ7S1buWRtOsT6QHIT/Rm2HfLMqSlAMVm9oq0/CRbOfDj0uCyFMXGsmwBZd+Z0AFS4IB6mdOaQNyhN0zcQvdrrBN/jFeQtfxayyTV0+er4R8gaG2oEmk8KO2cVXUULJ7f1z3DTw2bO3Gm5KWdPj+GZTI89IZcJzOGJV//COkdp9zkXlgqF9e5s+IHEgRkuUrpn2NEGxwaMI82bM0McUHpDR3kW6rNlgm7jdO4I9WGCxTor0LOli5rF05QYleNp/j1gw3cs8ON8Q3wqourve4F/KUODncjhBmx1gEnHiY3gB+ukLT63UXBo53KlV/K0FIfY51TifjVIsNJa9Xs5nfXhwgBcfQuXy7ADrSkjwBdd/5Jlq/4UP+l6vXQaQ5CEqxwEsIZwpjB9bn+XSQ8FeL0bMYluiZABSINJDoI9qNZiJYaG0aWQ7MMAgHM1hw0+AvWnF2/agkedB9r4sHEJJwWOFN4ZNC39gxgmfBRLvDFLKBpW/wQczHXOxfTx5h/mVpM1mvcx54jlBMxmahE1jMAboFcPk6vcN1tXU1m0Q2/E+XSZdw8dIneJWQ9Um4Ww2N1ug
 rIMLZF3B
 MtDo8WiDuwncgZw/rsIAS6ZquEd+Vo5+nUjYppgRYxvoNElFjCGLARQR0+aivNhaHN0dcDXOMN7IRSybP+aFXe77dKMlshKuy8XwLMpgDQBnw/OgZ3kv/BFIC6hp7iITpnPePUfen+UqiV5wiw5+lgmdHjLF/MAu4FIVJ7tMjQ3H7FnJ3SQrtsjPEiglqec3JhReJ0tL2MD/eSjzsdTPUGGxGXovJNtinWlRlN3cUmrYCPPaSgH6KCste8PRiznL+bl4hxawocDDzVNwT9CY1i34rELD0t7yxDkXi7pZEh4j7pUM59cCYu7oJb3BwgtDWMev5Wg2+dTi08/bfGLIx6PT3qEwPeSXOPtDUAnUlapPt5FNecOrxTdWCL+NMeuCB/U/pyjJxSEKY/9/Xke0dlUNpqrcUS4Y5s1jCFcP/yTdxla4VFQayXURtUFtNp2ajDywYv9LmClue15Y68K6/b87DfFIDz9OTjmzchtIqucQi4oMpJkMFsYyIPzTmWBWnQDAge7jMhmb/W5FH/tTnB1rkrW7oWBNFsG4oJk/cJYDvOGe6GY79qBasMJAF+DZ0tzjXjorujeu/PdP2xh2RrEVRNKFKB1dv9H7ZecD7/BUtDZOUbzGesP2kXWqcZw9dfsPlHjq0J7iUIplm7gKVqqiWUWPT3+tns7hA4ImLLVW5dF0w0E1EE1FTdkm4+W6xjQuskndBnG+BBOY0xOBPp3hiRoCULgYcwWUkUFhLfRtO3Jz0DtyyoZmbCr4KETpk6DQ7upzZzpa2spQf4ISBpiYOpEKZ3jxtWaAzGcnLbmh1CUWSY5dAT5as7MBUr6u6lsKy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> The OOM reaper and process_mrelease() zap private mappings of a target
> MM, including CoW'ed anonymous folios. Re-populating these page table
> entries is bad: it will look like a memory corruption to anybody still
> accessing the MM. For example, a read fault could map a pagecache folio
> where the process previously mapped a CoW'ed anon folio.
> 
> We must consistently disallow populating page table entries in CoW
> mappings if MMF_UNSTABLE is set, and we must check under the page table
> lock.
> 
> We are still missing checks when populating empty page table entries
> in CoW mappings in:
> - filemap_map_pages() (fault-around)
> - do_set_pmd() (fault-around, MADV_COLLAPSE)
> - the vmf_insert_*() helpers (fs DAX, drivers)
> - UFFDIO_COPY, UFFDIO_ZEROPAGE, UFFDIO_CONTINUE and UFFDIO_MOVE
> 
> Let's fix it by adding these checks. To avoid duplicating code, add
> vma_may_populate_pgtable() and document it properly. Also extend the
> documentation of check_stable_address_space().
> 
> Also fix the check in finish_fault(), which must really happen under the
> page table lock to handle races with the OOM reaping correctly.
> 
> After reaping, populating page table entries in CoW mappings now
> consistently fails (e.g., with SIGBUS or -EFAULT).
> 
> At some point we should probably consistently just use
> vma_may_populate_pgtable() when populating; also, we can think about
> checking for the existence of an anon_vma instead of checking for CoW
> mappings. We should also make __oom_reap_task_mm() check for
> vma_is_cow_mapping() instead.
> 
> This has low urgency, as the target MM is about to go away anyway. No
> need to CC stable.
> 
> Fixes: aac453635549 ("mm, oom: introduce oom reaper")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

