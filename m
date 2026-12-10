Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A045A606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 04:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IxuRcufA
Received: by kanga.kvack.org (Postfix)
	id BB7706B06DD; Wed,  9 Dec 2026 23:50:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3FB16B06DF; Wed,  9 Dec 2026 23:50:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 96BE16B06E0; Wed,  9 Dec 2026 23:50:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4390B6B06DD
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 23:50:22 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B55554060A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:50:21 +0000 (UTC)
X-FDA: 85526847042.18.47341F8
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	by imf10.hostedemail.com (Postfix) with ESMTP id DF7B1C000D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:50:19 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=IxuRcufA;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796878220;
	b=2w6A69DwR/iq8bwlhe8vH+Hr2lZMs8J+sI7ALpFPq6+Ka4n17cFrVKQUVmH4aNjwWqt3jQ
	nrB0wlhGOix1Cb67zC19I0gvc8pYAz2h7g8FxlrHGgEqf7clg1RSdiZkDEGJN+s8WHMNMR
	rcpEOl3kpNkxGpR6M62EiRwbANrbBYc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796878220;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CYrptChMnMVJpoyWKBtlR62C8sF34ELu66tYy08F5LE=;
	b=oZX+3Bq132MIufhUBzweLI4+i8YJ0Igh5dN2xMU72YwjYwQW6vdA6SmdRh50mrCF+aICC/
	Xmuf0M5SKUDxYP6rkakFRQ3tT3pgg61jBiTpykC1MnzPxQAL0OxjSkDRejl0dFVr0HSyTS
	7EZ8i13qH4793H0z1RZHInc5bzsUcoo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=IxuRcufA;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b30cbfa628so11903627b3.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 20:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796878219; x=1797483019; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CYrptChMnMVJpoyWKBtlR62C8sF34ELu66tYy08F5LE=;
        b=IxuRcufACSYoueY6uAqQskl9wB22tVaJKh5Pf/dOZJMQYNpoXjz2nEU3gE0mm1a/mJ
         hpMVjLOuiPjmRx+qcK4svXEG2xOoanSRUEE7bVIRmxQkvgtRXMg4IPpja/Rfnp1TQVD9
         UCykCVgCbYIFM92YAs6oZYDW97lyewd/+YxmM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878219; x=1797483019;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CYrptChMnMVJpoyWKBtlR62C8sF34ELu66tYy08F5LE=;
        b=iO1WqnSxrdNvktkfgumRF9u3wO4wHFMLxbnDP4GKjaagKKNBrwU0KS2zf42XvK80Es
         h0qVBbvXzFvcaShkLzA3ELqbtwj+62UM/4r1109yW3j6EW9UVSmgQuJrcjYwMMYj98Lu
         Orv5qVRHQghpe1opJQfefnDuUCvuHqpr6OMZkMNKYxvmNxpuSUYVswJvvOAO27zcHo6p
         wUqLaJfyn+yNx5J09p20w5jOlDkNpSq8Tkb578cgoXIPjCnYyRgb8v4uRnlnVwzj3YgU
         0hSts9Qu1WS6YWxONRRKWaPFQUdsHdWyUeqGJE76cmGDUeEhyZOlqLWHc2UOj/NfNhBQ
         c0Cw==
X-Gm-Message-State: APuU4Z/8rcum12WwOXL2hIPShYiRYyU9NhIKwat+/DIe+dlW00BxVn57
	3RpkTX8MjTSoLbM3CHpzyQC4YOOykR4SDWBWbeXwQ4nCcA8uMyi3g/tt+uty+WUEb1g=
X-Gm-Gg: AZFdTZeCfofhNMXU3z99v45XKxSqBrbWqtWwllbZXHygFI2WP2YRC5gVQMiOAZBYOI6
	8PnqHRL1GIOZcGq4A+zEcA+wqYLeLBsP0RzdrjMdPxwjfFSHHpDk62UguLEqRn8M0k3NwveIKrQ
	jSjtyyULbG5284J0MQFi4AlCFPkc3Buag32cSQ5CPKPec2pKnTSuh3Y/199X58bNWZKeuRgI2Zc
	wiF/Kn6GdWQpEzFilvqIBu1qK2+WmFEbjkxR4za1VMTzf9v29mdGcBGIqPIzlY/fbxW4AonjGty
	Rfa2ZbP9FPB5j6qWDi5J1uxYo8uRJrw2BG/9zg8g+LIya/fsETe5OT3v+IuKrC8jJ+3brnuNB76
	GYl5QkIiZ4JcNlUe3tea9g+RKDrz9QWLj/dUOxSAM2xIkxJ+gmO5HBEiVQen8K8I8bsBaIVjxhX
	XNp2SlEdIYQ/eFRky4g3DjoN75YayBn7PcNen08Lcr5j4ws9wsDgWw4Jf9HDjq1/6oCcTIohWXq
	WoqiLIjR0KphvOuKsvaNKREvm0e3phXe0nom1YfsHcfd81ln94kReosl6dgr27yqpGrqb8TaWW5
	CqmeZshObWWkPcH7V2WCFacfNapujsgAUPRQOc7p4irvsemJnjQV4oJySgaRCpSJvugTgCu3MQO
	YFZynpz2IgJ7dgnKhRuxSSCzcU/VC/Lu5OOpHmDjK2HaO0ifwPd7iqXfEBdrq4N7lWpOauARrsQ
	MdJlezm4ePceW9hOCIP2nHsChoYZl4FEETwVrjufaXgHeWOJCCrOTSErGjQl04SKq/7Om7pf2BE
	W+AzKp5BXrqeo9kbehi5/k6wkFS63IuZ6t+fiUg
X-Received: by 2002:a05:690c:92:b0:8b2:e86a:8f0a with SMTP id 00721157ae682-8b735b8b542mr23430877b3.59.1796878219003;
        Wed, 09 Dec 2026 20:50:19 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73666793esm19904427b3.14.2026.12.09.20.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:50:17 -0800 (PST)
Date: Wed, 09 Dec 2026 23:50:14 -0500
From: Chris Down <chris@chrisdown.name>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com,
 david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
 mhocko@suse.com, mingo@redhat.com, peterz@infradead.org,
 juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org,
 joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com,
 matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
 ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
 jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org,
 yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v6 6/8] sched/numa: scan PID-inactive VMAs for promotion
In-Reply-To: <20261210022805.3519876-7-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-7-gourry@gourry.net>
Message-ID: <axovhvtE9jShNrCm@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: tc1357o1jrc7tb767694gopryb3htq3w
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DF7B1C000D
X-HE-Tag: 1796878219-198391
X-HE-Meta: U2FsdGVkX1/KhpCgwlxS/6ksAXWcmvepKP/Ivbp69ACHYxsdQgp/Igw7OSETj7f/bihrFi2S5/zcQxhORG/KJj1Dugq8pjssaWi5e1ScQKMMDtVd36E9VMFMUytjrBoHAf1w5U5TroUVNDIOA8NIC7TGMn9assA8c5WfUwub++Ic1M4111Tyh7aYfgqgltiSmdXJQ4QSWn//U2xuI9zsky6EXIIGZOfyv0e+y0RhwJxs3oR17J47KIy3TNL6qimNP/Ram954CdVEt9IiLiW4mhbtk8+5CvOWCdTzs5YhI6CH8Bvnpvu6TzW4ZV4cKa844NhWjBNWamO52OpH7VhYCL4I0HViIJ6zwyf8NnLXOEfWc3TSXwi7QTYHkmCOcN7WsV0GToR27OVgYByrIRbWZCoC0cW9pfQortNtca2EY4QMnGu9f9s1ft+8VWayNDXo6fgI2+PD1PwpQwVQSKXQdqRHIqs4GuPDbWGzZJICjC+9Bkm8iWelXDvMlsrV+kk+/ODDQqZVm8ggAgQQmIouZfpbhcLbad8ayh/LlAzj/V+R27xRUk9oIC9icyOERTC+hmL5808g7P9/4aLMFh0C+Vfs3YN2V4tE4AqbJuLeZRes0UoiiKcgGA/Nt4Y4JQNfvqsRgXSm+CuWwCewjvsdbG8svkm45EQzYgCNHYz9xVwq9WEZo0pRT5cynyiydJY4V7eyZNGI4196du59VlTQKFvWsI1R0cOOrht09I+/LdSAMupJ3JeR0xVdFQpiZqvDEIncsDKNotnHiKAKOUZHVK6FSOjnz28XGz97HTKV+8bo2Q5F0nL5+9YehOV7Cb2ki+98AJKLkJXVyxv0zpFgAk7C8LSybCYXbF5unbSVoeTRzOEMq1Fa8mI3NUGVd3FzENyZZDXj++l8+gHbx20fQ5NRZSN4RX4KpuMACQW12y3LFj7zMFF/Rsa/u3jRZO4fWZcAJlt0Q7AQBRxCHIo
 Nt60ALxw
 EFvyLaFlkGzeD/f9KZmOnusfCgHGFuLcCKJ16MR/kgpRZtAnZpXfQa2AOk358YSEAVJ62tq1FbQYc4hhpUuO/KYYq7GwRaRAOqeDJilbbJQGDuI8ySqIz+eYGMdeNoNsbRzIVSxCQO5U3VMZ3XMr6FaFl19wbpu5suyDgN8sv2USb3Y8ghD6HiLEi23ZVkkdSx88H7LavBqGs4H0lWApNh4NWAIqauOOFurG0QnAa0Qu3aWPbSETdQYLOrpxRCnF+WC2gX8duTol/s3p0ZVU3yOONX6hhdKZrLMQdgjIxBZ/jkd6NipPM6jn4bRjjPpmWw2OmsdfQEgph28VbdGgKHx1zVdUQTnrcdP2EOfMSNQZ5pu5EgMXGu/Tfm7aOpszqV5cr6FfxbTSPvCRHoTSHXeEP0E9XnzTLfZP7N3cMUSjIsT+eNoCLw0AetIxfa4by5rwITM3nfpyXPXvpUbzg4tX/lechJAY0pmCGyQZ1P/WyvSNMDhXWHdEQuOvZASN5zR2rAmyYE66xFPhP6Y0fA+78yN5275XBQmUiYxSJDQmKAiddNIMm03dLvNoeFzaYE/UiebDGBgzwWcJsXbWQoivxEnDq6VhE7kYHJyrDQEQIoD1ZxAG7v09Rt8kKfqfg9N831WVHvFOJgudX2WMGrLtcANS8/MbuiK+pDyBr/k+UllmStN7KwZA1cl02RLkp2xXplXhdB+ye5+rWg0QNjA0akiYtM7dUhhXVhy7JZUUsalGyVs1PxomRAwjNYrQxEwkfjCyby5nx5FE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gregory,

Gregory Price (Meta) writes:
> 		placement_due = vma_needs_placement_scan(vma);
> 		scan_started = mm->numa_scan_offset > vma->vm_start;
>-		pid_scan_allowed = vma_pids_forced || placement_due;
>+		pid_scan_allowed = tiering || vma_pids_forced || placement_due;

Hmm, I think combined mode still needs the force pass, otherwise for VMAs
that are not placement_due a bunch of work that may be needed is missed
(like placement hinting faults, PID history updates, the starvation
fallback, etc).

I did a little test with 64 threads and a 100-200ms scan period, and in
that case affected VMAs take 16 to 23 seconds to come back in mode 3
against a couple of seconds without this (or in mode 1).

