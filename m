Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C64BB606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 19:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AjDld0sZ
Received: by kanga.kvack.org (Postfix)
	id E564C6B05B2; Mon, 30 Nov 2026 14:44:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E06516B05B3; Mon, 30 Nov 2026 14:44:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCE9E6B05B4; Mon, 30 Nov 2026 14:44:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id AB20F6B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:44:24 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 00826120C1C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:44:23 +0000 (UTC)
X-FDA: 85492812048.04.4FE0758
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	by imf05.hostedemail.com (Postfix) with ESMTP id 167DA100009
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:44:21 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=AjDld0sZ;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.51 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796067862;
	b=wVzmOxypy7XCaEoQNemaYPUUuK302H8x1//IHI6HYODhwc2JwXf1gGHlICZeSdFfgJG5eK
	NlZ7fWNQe13h8xBuIARCtAipJnlux5lTPYwnJiYnyY9qGLFqz5d/EnbTIRjoPc+9xKKdKF
	1sBc4fJxw5+G54HvbLOx0dD39qOR4J4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796067862;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
	b=Xm8bUgC06KigvGBasNQ9ErdxnVaG9WptjfgrtTom9YnuGF2+PpzOFHXCYKS6DBWJirUCHN
	Gjir+wIWMhiHLy1YpEra0oCzpxF1CKU1FExnKWJHagyGaF/IYinwFho5QyS5KsOWXhHhUs
	d90c7tJ6LuY1vHCH45p9aVXvd0nX2wQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=AjDld0sZ;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.219.51 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92100b756b0so83312176d6.3
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796067861; x=1796672661; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
        b=AjDld0sZ7gqtwl0NGpl4sVtAjn1RdrHFTqGNqMPvOeyN/pkShjUs4y/5NUiz+D05Aa
         b6UGKHgLk0rlqvbDCXgkQv+1LaD6mat50J4YJgV14Qtt5GlSqBNVG3STZKK6MYfd+xLc
         ecxTmIDYHREQIT1OviELK2jIeTXkRuvkHNSPB4jiyZgl30SNg9WZ5HpCn5iBUM4pykE2
         AuvtN5E0Aje9i7kZbpStzCDsXU5jWvHYNXIdkmPDoX8wvEcfnf/RtauDj3Lh5Xx6IdTb
         U0UUsR6LgKd5oroSxlYbpr/Bp5i4j3rCqNc7sT0cw+2zMF2ultPFRwnMpeA+odretKi6
         sS0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067861; x=1796672661;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LjtUeufZ+OOYgMivXJ2jZf8z82Ifhlrm+/jjbseXwbI=;
        b=h2BQLMqnkj8Fl2IUMs3KhwOUfK6o3qK7CbAmv+SBnNHjqfumwLqhrht6Bw+xKl36Ya
         tqZdMbj8+Jz78B/hd1T8tP4b8caCUH72H4kgCUq//64MlVrf3kIcp65NbTN9I3P3fQWy
         cuEVOQSgTVUyMOU9lhHWyet7dsp8W0aDJFrSW/9onzJTVqo9Ssgu02HnaOMM8bN7SuwS
         SPgNQ1fgo3P3M+EW0+pqpMkAyZgxslbCl213fiYJZzlL0t+rTBe1mR7UL193J53+WK5I
         zyU7qgb1c+rQYFJNG63XJVj54N+pOkE2TRPTM2EGAoghlmcIfzriqpHSeEUmSIa8XzGL
         x3Ag==
X-Forwarded-Encrypted: i=1; AL+hErF3gQJ89ePU1d3ZXhL4n29q9tL7dChWkbTvNwP7/TFOIqUu4Kw6DKuiEVQjG2xQc88OWeGtKDpFFg==@kvack.org
X-Gm-Message-State: APuU4Z+zjLKPHlswRMYn6JQOYCuQ1jkfJRcisD5C3dkZUJajmymJz/oh
	/JFpanHN6x7gIa7wP6c4lSkj+/Zlz+CfwTIbX/HkuVB5Skwr9afn9Mg9L42/jArEWNo=
X-Gm-Gg: AZFdTZfSJUG6a+xaRn0EYjiCkdwFXxZtRJobg4T2RUQyEfWw74R4ht03PTEHnPDD4DF
	XXuN9gd50TKmxJPLggbhmE7Mtrp0zfG2ytnMOXTUNxeMsicuhn5xIkqTXRzhLDRxbbkLDtJC5YJ
	uowFkPWq0uaJRXTGmM3Mb/w+EPbo1ruNLD6P9E5cxvyww4ApHcxXvEtcJ5hQMmu2/XANR6N21h8
	qtXyLGh2gZFJqDgyD7TS6pTSLRzDLGp1nvU5BAzDiKN7c9lfRslGKIJtFaP/n/hxwJZSd7QhT+3
	UcykDctXsdJwy+mqMWGmzMpOrgHHOriMhZVDbO2Qwj9wkQpzFyFSm+x+mCpYWuhtUcaJRgACnSM
	NiXof899G7kbYmOgG12KuXfjoSs91z1vfTEHWcCs/vK1fV0RTkSFs4enCAe30XuD+gPKZotLVN1
	dvjFkXb+poodGYPfBmH1QEoMQGC+r6KqxvbRuxVHIRZfy634Is9GhOSCpQiCM2EeAWWw2BrQ37D
	1XgQR/+cTnNJJ3jZzZLzecOXf+9xdBZTUku7GwbpjI9jVZpcWMgFHi0SC3PCyYYNBA4dpvngMYg
	GcLxqmr141ivM7gXIk/dY2ZpVd//6iERy4C+Lh36LFOmZHkRes5A7WbZbW6RF/Nrmo0CZZwH/uT
	w5v66LA2YlivOsnDqhp/46usbW3qa
X-Received: by 2002:a05:6214:5904:b0:921:a41c:8c5c with SMTP id 6a1803df08f44-921a41ca2eamr146460876d6.38.1796067861223;
        Mon, 30 Nov 2026 11:44:21 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b50besm300319356d6.9.2026.11.30.11.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:44:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 03/11] mm/mempolicy: reject migrate_pages source IDs
 beyond nr_node_ids
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Yury Norov <ynorov@nvidia.com>
Cc: linux-kernel@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 linux-mm@kvack.org, Rasmus Villemoes <linux@rasmusvillemoes.dk>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Jens Axboe <axboe@kernel.dk>, Peter Zijlstra <peterz@infradead.org>, 
 Mel Gorman <mgorman@suse.de>, Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 linux-mips@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-block@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Yury Norov <yury.norov@gmail.com>
In-Reply-To: <20261127230128.111933-4-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-4-ynorov@nvidia.com>
Date: Mon, 30 Nov 2026 14:44:17 -0500
Message-Id: <179606785774.412063.4544398580306436192.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspam-User:
X-Stat-Signature: ps5wph7qj817ux3uw93odt5d93aq4dzc
X-Rspamd-Queue-Id: 167DA100009
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796067861-368678
X-HE-Meta: U2FsdGVkX1/yUuB34fPPOuGvaR5s43oeCi34+Xvzr35kvcWgE0j5fpQiQUt/6LPhp3p9EcuBBGjOKtC6ZT//kkcBBTnpG9cGb8ekq2tMvVl3vIdWeNMg3o6qP7eth99iNDY06czYDVYcWKE4Jatqqgdt+cWUNgJeD98rsridcZc2BXUvfjDR86osHwPsKyJykWa5oENSi5GcVUNx7YUtprDJreP085gIfaFo+NO1t0V8ALyYR8UYRfzCKZScG1G40T1DzWXsNpo/W6gpBPXobE97vH7vLfrWY24ndmUkKX7HeH0W7Zac4kt4A1nTTosK1NeGUKBSN5/HWGj1siGnEuc8m2HCQYXFA89ksmW8tNX9FLEqbRZpXTVe43aChpLhFa/KJfBJ1VLiUsUpn9IJCoBJWs0NVRDAznw9pRrZbhJ19um/20sa99z5wcxW4tUqZT/f5Olv1v8UJu85p38l7khSoIyjK8RlrMNfjjobRpCQkpyv4UpI/+GdTE5lNneCfYBv91rCwqJmI3wBtP/skaxmdcaUH0IknLMmDugmlOw1d/0yS5U6NVG2/bHGIusBBxZg2ykyDWu2jizXOhmdCJf/QvbyI89c3PGxxg1DXZtATIvQ2S4jtKLuDAqnS29OExvH1PprWT+Rj8c3/dP8a6npIkB8PfvA3p+7rc+jTwOvVP4vh/yIs2kSGL0ZuC5V3nHswgcgl7EuQvh0HbogI0Ro+PkAtCLbdVsr0DVvsA64FvlGZ18+zHp7ovp04K3z3BbDXmjZj5qIX4Pai96ZFDcusuzO+LEIeueF9SIqMiDfGFKD1Tk4GJgRwPf+FMV4wg2y1e8ryHFOTN5GXCz3hZsDRokfzvY1+JT2qy0oL/4pvNDriYvYGOOz9pBxxnGQND785A0Y0fHTHliN1GvCtcquk+vY0sjCimzIspmeECgcThX2RhvkvdkHx7LxBah/m50eiBGYTymuZXgJ3Wr
 cNYuOM8X
 5lOyfuIXR2izhFsZJFCWX/MrJmpBpF3jhoELaLWWQJmRtIC1K8qxMgyn2eWs98wyfpp06IcqMynNXQ/yblCYTQRNDgC102Oo0oXjqwYbkCDmnWZhgakA/A+qnq418v5mMB47LadnOSeJg+uvu3ANYSq7Ja4C94ra8bIILCi0g1TI0t0peVEyMVLX02l/E5t1wj46rrnKGRI3q+Btskpnc7/2HgrqliMPDLBd7VY/GTLVykRsthBDgfNT6F9ySKQboukbEvcpBTCqPsMiVTLchP80/H/KATcNwfWqDQtYoHdo/Udx/X2PwTHEnPNfbFXz6S9Qn5jHbE+oziyQHine9didrQV0sebBtQFMln/ekbZtginJaXVzPMeDZmU0fOBnIuE9ST/QVqnnbUlk/IXrLEBSZODqCb9fexoWe5ke0cR0vuShOllyvaFl4FG8JtG+AXLZ3ZDkshGCuRLBK3/WrB/mJ8eIT1Lw4MCA0cS4hNjtGHeoa3AnA9LmGjaODsdZEsuUOO2e1gzZI35ha0Yh+J4D83ah82qD7UHkyeDUz5wogjHupp4R2CfLnUQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> The runtime nodemask conversion limits source iteration and weight
> calculations in do_migrate_pages() to the runtime node range. Reject
> userspace source masks containing node IDs at or above nr_node_ids
> instead of silently ignoring those bits during migration selection.
>

So previously a migrate_pages() call with:
   nr_node_ids = 2
   possible_nodes = {0,1}
   source_nodes = {0,65}
   dest_nodes = {1}

Would have successfully migrated memory from node0 to node1, and
this change now returns -EINVAL.

> Check the full MAX_NUMNODES-wide mask after copying old_nodes and return
> -EINVAL if any source bit lies outside the runtime range. Keep the
> existing destination permission checks and the do_migrate_pages() API.

Can we just strip those nodes from 'old' instead?  That would keep
userspace behavior the same.

-- 
~Gregory


