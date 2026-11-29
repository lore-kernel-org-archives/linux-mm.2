Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFCA0606A32D
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 21:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TsIDcbay
Received: by kanga.kvack.org (Postfix)
	id A39B76B05B4; Sun, 29 Nov 2026 16:27:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9EAEB6B05B5; Sun, 29 Nov 2026 16:27:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DC846B05B6; Sun, 29 Nov 2026 16:27:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 58B716B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:27:47 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id EA948140905
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:27:46 +0000 (UTC)
X-FDA: 85489443732.25.498B8B9
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf07.hostedemail.com (Postfix) with ESMTP id 1CA9C40006
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:27:44 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TsIDcbay;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795987665;
	b=U+E3cuEiZuloq2ei1ER1HouPOe4mJXPIaxJLfuUbatk58zcGWDkSrS8nCX28yIIkrL2vZ+
	vOQA0AX21WFNL2V0ZlQbz9JafbXoKFe3kINGIXxRI8Fqz/0WdFCu+29QemTDi3d9E9CFXZ
	nY4Fd+34y4qAm/tAyk1h28h5CQBCmqc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795987665;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o/t/0vOTfQke3VZjGdsG5gFXl3A1Ci3/GF7SQb4B+j4=;
	b=nmCwpT7ha2jel83fMFmvxckmSPpegZfw2DTzg0YY+zBkogM/8lkgPelwFBvNlj5V+dVQM3
	FdgFFc25orqAdzPCC3qGxWNhVSMq03/C1o7tEMHcfGLCHd2w80BwTS2YLD45IrJMGfcLDf
	dkPclMxL7Hn89Vo+NTIflXNasaLmjHs=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=TsIDcbay;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf07.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.48 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a2f4ca0dcfso5612738f8f.1
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 13:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987664; x=1796592464; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o/t/0vOTfQke3VZjGdsG5gFXl3A1Ci3/GF7SQb4B+j4=;
        b=TsIDcbayQt02xQVGifz/TnAvdwghLBLtU/TGk4b1DY347w4UhrriI53FYelrqjPqRE
         SXa/zK1Wy2c/YmzjG9b7CnFd4wHkh77tW8GgtttPN/Qc/amEuqu5v54pCV/GmwdH5z3E
         NJ599vRbTQ1UH0NQi1zdb+JARDwOcqYQatoN172V5Te4Gd3SOJkoO3aGMYpYKhMoRl+w
         xcCc/8OI04ENIDWXu51SeBEBsbuyJg2CE9k1P7eBusVLBOEeBw0/2Y7Trhpw0NCp381h
         6BdriLZq1fh+em0cXYf9003d8SxBIb9L7+t7Cp1KbpTx4UemJr9jsZsAckkOp/7kzShR
         8cyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987664; x=1796592464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o/t/0vOTfQke3VZjGdsG5gFXl3A1Ci3/GF7SQb4B+j4=;
        b=loY+6yKe7OVmYaRhmt2a2xmk6L8EVHBqioh066lnS/2DsqziUzUBQYf8ACzw4eaK4c
         28YXMGf7Lgsg+TAowcC3nFGGnfS05bzJLkRwPthu4Jz2hQWun5lcjhzDxeXIcMS2gwAH
         UZrhJ8IYULlUt7Fmbl5ESg3acDmg8c1ELRusHKVqhnWJ4H8d8WxpXDKuIJLiyKTbjerO
         uEpPQaG0r5JNfJhsabq5LhhBInpyqyD0UxLu4uwxBaTSP+gzNn6Oj5LgbHBEKkkrGFkr
         W8/PgVteRjF0PavgpgKsMJWDTbhjcmq4O5gVhAaoUSRYX5dplZz7365S6mdk65bpYZG5
         SKAA==
X-Gm-Message-State: APuU4Z8iKuIbCVhpU/Fa4GBhm/xrNXXt8K1bZ96X/h1biG+AN5KxAWlg
	i+We72YQcvqaV1eqxzVSVy9Yh1ZeWNcxD0PxlU+DQjK6U7fsk3syKvfz
X-Gm-Gg: AZFdTZeLa9RDx2Q/+0W2K2KeKCIVZI4Mx9oSetMta1I5l6saD5aJglTo3Kewnevwihs
	pbS7jygT4Or+Pr2Q5fwnmRApQV4Bg9GKSX/XqZPuQRncDt1YIAcXN/2EUavusEI4PLgAlxjTtq1
	1RMGXGQNAPj7Lp/tMtNOHgAzxksxZSPhYmatz/gNOyR8yR8bIHasPgZ1hq4bPnhr8hBjyjqR089
	dIf1vJMRkmNlO2GGkYHZDwaujEI6r9Q+6orZguKK1RlqNvBlt4Hb5RvCaxklktxdX8uUTb4pbId
	/zZGaWMqLrje3THzqfEWXo6Zg2NB4t3UaMT5jf7XRRqqMvQ6e1BMPn8xBN/zxe9WNrSxlYFQENk
	XPe+gcQQNSMJ5N0T40FMezdQgx6ZGmblnSsw7oDSQtrGOlWY3qCJ2N7fv0y90awiUnvbQa77pBe
	rkdXr0srHE1fp8zE+6oVgkmW3WzH+rbrl9m8anRTkH+KJByXixvnAC+vpx/9DgySvERiRKwDZDE
	BTib9SlYV64IsktBqg25ksc/djVm8wIobTKMcYy77xX/CzYYwMmD1bvL/67SrnVKv3bKbt0FavW
	8FJnFptHO4R8iT3NAXsV+yIQ
X-Received: by 2002:a05:6000:26ca:b0:4a7:1fca:e52b with SMTP id ffacd0b85a97d-4abb0e469damr64381801f8f.19.1795987663566;
        Sun, 29 Nov 2026 13:27:43 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm69370543f8f.24.2026.11.29.13.27.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 13:27:43 -0800 (PST)
Message-ID: <2057c2e3-a564-4703-ab24-f3b90c5ce3a6@gmail.com>
Date: Sun, 29 Nov 2026 22:27:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 25/32] mm/mempolicy: don't wait for mems_allowed_seq in
 kmalloc_nolock()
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
 <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-25-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Stat-Signature: dniazpxhitmz8joot4rrziqchxzuhu5o
X-Rspamd-Queue-Id: 1CA9C40006
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795987664-249656
X-HE-Meta: U2FsdGVkX185yFCV+XHJgeEkewiZn+kDYYDL8Fw1nizOXooWO04WOXDukWcpAfG8jHYr8gZX1HewwhI0h0Y/RdYZWZwfrB6U0qf3sr80GC0atRLbguga32szFVutBKQUG/zH92u0qRPLIb/k7sZYqiA8mzLR9nIpWaTln3egU4wfwcO3861hSjDBayXUjQTJ/+4crmi0VeDEaiK6g5wK+D+sHsW9h+ZVcdsjJ7t/aQWmEWFZkvkEK0Xbs5H88wUgQmV+5XeIda2vuyi2vdwxEFUBY+NUiT+Bo6R3oRc42fyS8ddPPg9kDNzO6ggopJ1jcmjwqGmSJgFPitEwHXf6YMaSuG1VB7NWNfN07Xb9rzEcydXxHtgrjasNg+rV4YzRStIx9YLgsqBEyd2We1ciPh4IT1brcW4CwtyTkKHFbUugJ+QsbBW1nFN1Cfy0Kzc1k7otk54JQ3AnWpcgMXErF4KnkMA6SZLxX5WlfaD09wmPj9VLyqV0RGNfN8gCdj0sxIc3R0YhjAgsZTrbB7orQTqNB/LjjAOX322Uhp42qMLduyL9mHm8VUG+DnMQxV1kVqWUhTi1TX/nRTTDq3NdUd6LkNV3GTSSenlgJShLJWsUHRy38frWCjtSpZ1xdzFpIklmFLELWNzKaIsWowbgdTjCYAmhd79LMOQqoI687U09lDJ5Y9MjOb1cIMs/XsqBSyY8iHduOeESpzOSMBCxfKGCLS0IKBFr5CrnR8OkONlosgL/Te/bqkGVk8R2V3Ti54vs31ftI+pDc9/KxoyW5bJuolM4qO5JiqNqmTy2ru41n+pXRW8ZkaO1WbsTV8nWzVkVwmaHkvC8FKnNNiaH1GPeG3yTDYnWnYXLNVhgNyBrKDRmt7ogoIxOAfB+CJO4JVcbvcrAlII2vWS8/8U0pngyyCKpqmNGUWWIfEmkMTENxBhZ1EUiNinni1NAb9AxdzvwRCSFqc2aBtdlG2b
 269aZJrw
 +wRcIQtyML5XysW4BYT/EZ/aSWRcuRCd40/JIkRW1kKF7GnZA7IKKgJV2ph8ehQU7JrUFbPJufwakaYwVR7a3duvfnxeM/Tqvk8Xj+FqzI4cas1zlOv7msRdg17xU+0/ffg/QJ4Vxca2C0+ZRTNCf/NAD0JKYxmztc72pNqm29IPlmWtHDLcJ2NFY3KFTs1x0pdCHrwo6ZlkXPOpzLNUrMF5LLK3SbMqMyqNDMihi4yj6WGfEYew4BLNA/mC5wwWnqdtePj+dWL3s5EkMwQD24DrWiCwiiAu3Rcq9dJgkaQjE9qVivxSP3VsxaFGVsEtXl+ZxJqZmsWTP1+tLtJQniwfJdpgXwdgr3M3FDRKqPjVC4xxo0nWmsRU+48s6z7DIXxcS7RQvyOf1U30Av99c8gx6Csy0+iZu/Uj3YbByK4IzQBOfn9UBaqsvIOrGT881uBOlQX1IwnUGKemO69rzoUnLMX3fh4RPmptMjeGs3a5M/jZOUi/mLPdNXOYSOYoI6ASIiHfDqoSA5LCDPBOhs62MFnFhT7EGx+NUM1UBt/Qmecx9geh0D8OZYu3P+TqmXbIbiWDw0cmeJlKqIlvGAO+I7zrtEuE/rxglzIrIKic/jSW9WVCAGd3XpdE4jdJReCbv9dfMFblbVX2R/7TYSmmdxpgknhPOBU1sQvZcBhr6t/JU8JsmdzW9soSDQfAW6ilf2pNL+PivJewCczTh7eZyZNe/M0IQ8atv7Abu59pr+9tIUn4VhCWUv51vfvmp4Z94oRKYSnIKtfPdBC799PA5i5MQO9Ntqiw1S9JaVdsSYeCdsxdalk2+R3DAVuQOOj2L
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> kmalloc_nolock() must not wait for locks, including seqlocks.
> get_from_any_partial() therefore skips read_mems_allowed_begin() if
> spinning is not allowed.
> 
> However, with an MPOL_INTERLEAVE or MPOL_WEIGHTED_INTERLEAVE task policy,
> mempolicy_slab_node() calls interleave_nodes() or
> weighted_interleave_nodes(), which both spin on tsk->mems_allowed_seq
> since commit 274519ed414b ("mm/mempolicy: protect task interleave
> functions with tsk->mems_allowed_seq"). The same applies to
> apply_strict_numa_policy() with slab_strict_numa.
> 
> Consequently, a BPF program that allocates using kmalloc_nolock() within
> the write section of that seqcount, for example in
> cpuset_change_task_nodemask(), can deadlock. On PREEMPT_RT, waiting for
> the seqcount can then even sleep in atomic context.
> 
> Let's fix it by passing whether spinning is allowed to
> mempolicy_slab_node(), simply using the local node for interleave
> policies if disallowed.
> 
> While not perfect, it shouldn't matter in practice, is in line with
> !in_task() handling, and slab interleaving is best-effort either way,
> unless slab_strict_numa is set.
> 
> This has low urgency, as it requires a BPF program to allocate with
> kmalloc_nolock() while the task's mems_allowed are being updated.
> 
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

