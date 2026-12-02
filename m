Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6523606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 23:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=brJx7riq
Received: by kanga.kvack.org (Postfix)
	id 6F06B6B05B3; Wed,  2 Dec 2026 18:07:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C7716B05B4; Wed,  2 Dec 2026 18:07:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5DDBD6B05B5; Wed,  2 Dec 2026 18:07:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 303A16B05B3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 18:07:34 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 26519140537
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 23:07:32 +0000 (UTC)
X-FDA: 85500581544.18.68F97A7
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	by imf03.hostedemail.com (Postfix) with ESMTP id 3EBED2000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 23:07:30 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=brJx7riq;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.181 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796252850;
	b=t3eeVlNqipcMMpK+i1XQ8/MyFLzy6sAHlUaa5gNa+SrOQrJJJ69ACW5QXeIu9xXja6pIkf
	AzRCtRhK0mkETdE9+7EOC7aINcU5dhCFLho0pkK+ppuvs3fDLgMFc6nQeqVr8xKa5velM6
	zxvLT5/idO+PZOKLcj5Rh2YieG79q9k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796252850;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UJI51nmFi8eZLJicZuJO+aaCMXYDMl80rgQPmHEat4M=;
	b=Z2W8JTXcJA89tClUgHGgNY/yYmM5Ye+S9Y/zqmjA53y7hsaR3BW3hGDGpysNQGvZrG0leb
	nGtuKGMc+rHzgODR+cPyoQHXpwfgSj5a8SRZUr17x8wG+eF1zGXGa+Kx4rkjIoIiWDzi6E
	8CNnROleN+cq5NL+OzifeJ1xfI089N0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=brJx7riq;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf03.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.181 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so102664867b3.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 15:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796252849; x=1796857649; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UJI51nmFi8eZLJicZuJO+aaCMXYDMl80rgQPmHEat4M=;
        b=brJx7riqUFlgP1QU7beu5m/NA5guOrQ+vph23GVloSH1BRAS22/TQevi2aQo567Jft
         P6qOk+uZLkBqcG/eXjMmsGs8LysNNh/0KJyZcey60IxPgYjKq2wVRP6wDDlCvoIcu7oO
         vMBnXy133Xr7V3a9H1LsGgqg48YH9+pgtNg4E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252849; x=1796857649;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJI51nmFi8eZLJicZuJO+aaCMXYDMl80rgQPmHEat4M=;
        b=vd+po0qPDyFa2FmaAmKL7lQpYPhyLLsM/DigDNNvX0TlI49Ext39PEEGNhvJDY/8sT
         +Cq+gPnH810FwIUnL7QzQU+WacS+hc9ZI+Hm1S8oZcBbHkSoFsXGgwZCnvu4wDMf+Av1
         lLVjoaLHVlvm9ut+pI43dQoC83QB0m4oKEBHLCw+UcfebkYZLs+qoVt7Z3t0z/vrl2QD
         tTCXwdEG/tUS6B9UdGRhcyTxj+hWONXhKq5MfJp9hSyIlsYlhef1/TEbaI6xx6z/l3Vv
         w8145AWKnTF7E/HsFZw1x1bFIMJAbd2YYR6DPejs6PkNGaGKFgk86MjcRoYEBW+lYLyR
         N0YA==
X-Forwarded-Encrypted: i=1; AL+hErG5XfQcjxm2Tp51EWTXivogMzCOg782/EvH11R0a5GFJq4MRX1Astyv+puUEmzuX0QPM7qC/5HaHg==@kvack.org
X-Gm-Message-State: APuU4Z/9nhbkuW2P4mh6v3J7NSP/sfRQSi0YJvCPuXogUEVg6P7HeiGE
	POy8k0amRoEIX0REKdOX3ehYI3GCe7Ly6kQc+NoWKK5W/gOzS9lK408TmVLXj9vwRv8=
X-Gm-Gg: AZFdTZf8yAPENgW+CwHMp8LwGvHqZDKqBu3zxpv9QGcJLQf4R5rTAZKDt7cvV32XBgu
	rxSWDV1HoMJfLNLAC7RycrBmU+1wii3dnzJdDSoAKzSCMescE0FfbF3xmgmciHVb6gbVnoYNXzM
	nWFzmoEYR2fCumgZssNQG9gartMzC71qLeMJnD9Ss/0gb8YHto5uJrmzMESPSFFGTf+LVYKQPI8
	q5rlnaFTIof298xlcK1vRBFDubh5WdmQ/E1gEpXsaUi5DCMEh2KNglq3N5XOswGTQwl2WxtdzXu
	Ub2b24iTFm+/t5Vc1K2O9uiO0fLPAxmq0EnYZTxPDixx0LTL6LlOzoRxqGHvR0TwGIzxDybnpHt
	8f/4/RZchW7TO2ZfmeMQEwCdVjmKdIFJBD2oqTpxTz8LD+bVx2yQ8KgK2B5sB3h9JsJU3JFep2X
	DRHdZCiywG/PE+wt3J1IQPsYwhQ645btqhERGRIc3U654HL7ZxS983Bf6HpOizCpOU9pBvlK56g
	tRjtxXwmZNdD6+bBwVLrHcBwQBwU/C9I/7JYSM+LNhzW3Aj9Qj/dOBtvIM/tsZXHh/HSDAeSjD7
	SV57Va1IxyVmP/Kq3YTs8vwHeRK3iKKwPdLm1s6HWaRphHzNL9SDbxHD5UzqHtIyd6hJtKOb2sq
	rYrIoc+J7kQfGoadBM9FpbdLN4L0LHv2UfL8QZI6t8bDMBlRKhvK8W73+CvcM1Bo2KDHPa/5MCc
	JzOpGi1U2GDM9g9MFK9KOEU6McV12yhA2eoethFnREbILegFQKmWQafBEbrfOOU4Goq8f8c46rl
	6LzCPIRk9NmT6gLJio3jy0=
X-Received: by 2002:a05:690c:3749:b0:8b4:d6de:975a with SMTP id 00721157ae682-8b520442f78mr211323777b3.17.1796252849170;
        Wed, 02 Dec 2026 15:07:29 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b59a06f3e9sm71675557b3.25.2026.12.02.15.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:07:28 -0800 (PST)
Date: Wed, 02 Dec 2026 15:07:25 -0800
From: Chris Down <chris@chrisdown.name>
To: Barry Song <baohua@kernel.org>
Cc: bingfangguo@tencent.com, Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>,
	Kairui Song <kasong@tencent.com>, Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
	Bingfang Guo <bfguo@icloud.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] mm/mglru: skip oom killing for order != 0 allocs in
	kswapd
In-Reply-To: <CAGsJ_4z-UdXQg0LYqymEZdoHALPmAZC7eGcXbGad6f0sdjmkcw@mail.gmail.com>
References: <20261125-fix-mglru-kswapd-age-v2-1-4cc37437af9b@tencent.com>
	<CAGsJ_4z-UdXQg0LYqymEZdoHALPmAZC7eGcXbGad6f0sdjmkcw@mail.gmail.com>
Message-ID: <axCkraL5KIE_1bl0@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 3EBED2000E
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 7dmky947c43ed5f4fct99pm4kkai7mzj
X-Rspam-User:
X-HE-Tag: 1796252850-254525
X-HE-Meta: U2FsdGVkX1/sjOl/429/f+dPHrzcKkqPoyjyMo48HflZAYlB00h/CofpusGUufNxYxUEOrmdozR/qrBU7e1TZSk8RdvLPWW4kVbSI62dkhZb6OUSWD3IGp4Hqwdu2ViV5pvC2vk5gzsDGp2OfV/2+ZABccCdfrSJ8HDOqvo+obazZ2gngD5b4dXi/r27lA4D8h/8f557v5R9pnD8FiNlk6KMJrnFeNPwmpVgdXgdEEwKJHnHFlYSy7MG1tl+o07Yt7tGHnwjkhcYwzH3lMWLOU2VoXIWDx/6CfGceVP8NH+A0NvXXxKnJ2fA9xrYwubUAtTM6r0BEjAReEGKH72Lyzue1B681LEXDUNlnFZjLst7EAPR/CZcX6VICIZsnqzBy3CKUJQ5ml089epqWkJm2xvZtH6Wd/hKSuvnazs5q7qC3JpT969szsAglCVJK8xSSF3rmFBThqnu5NwQMJjLvL8CxfqKYAnARswxwzTDUxajDZZoPoeo3JWCTiSGKVnZhKUKJgxGuKCizlupG5CSEQwDcP9M0rheqUuwL0ZOoX/0SaUTpYiDFiUeR+mJv5WEaodE/btynxBMsBNSpatuZ2Llv8zbRxZV9A2qFJrD9s+wMDdSm7kAU5bMh/vlJ5Jz9VRv5wJ60tfHPQWlbqBILkvrsrRQ1Jac0TGnBmI6aq/xf0cmBRhajQjHNpw1NvkM2W4MCzOAHd8gz/rChiH7INaaeTgE1my6dhRWbZsZqc8/TML31T4y3MpspkI6+c64E/aY/pn9rkn2C+uwAdyBBIhpHFetILEOeApAY1mZ6P51lDzy/w8uGvXYNZSdCjE2aLCmawcZ8kq/52vHKYhCvDDxE7vNIXorn1BSJCd4bPgf5imuy/bzwr48SwJf+Hbvnv0JCAPQ4m9SJ4MrkEwH3feyqYlDnHE98uz/AzB6jRIKlG/nsU9J976A0vZzFcTEOsxRAF0YMMpNQfmZGb8
 axes8q7U
 7/3RoB5PZzFljAJTzV1+/u+AzZDZddn1ubhcGZLpq2myhh5u+3fWHoZrirnwVtppzBxr5bvzI8iqwQJCTM/HkxJOIpOhJpwyMccHn2y+bEQkqNOSVU7yO8uOZelYRsw4Eehz9ISGnKyogHh8itk1Hm1qUZO4Augy+HZAoKSvPaDTuhy3dK8jJoT70L6zTgbrSgzKjjLPkuBQjuqhOLOc3Y0YnMD3Lo1aM8udGisuXszIzJT7hlRlcYzuKHDmqeawlE6tP62YxMyW0uTeFuTpPBi7DC2OdUOwEBpmSOaofX65CTpswpnTHGRY0fp62mBqDydr234/cI2oDT85NuVbvvgDcLWVzB4IsfvsfnSIdd8WNTPVqNEMH6BPRfc2RA3/ZotMvl9+BCqr5PYjBcqZeH/g556wRqkSBO4EER3IiWAn5bK1N663/3XF6yhS4yqY2gOkaSFTgUG4d2msAlchYQI9T0h64SEuQA9L6JhhpkWm41f53THvVb/O9oviFTu5ZkVbY+41Up618RbKkSaaa9mRQVhWvPLePBxsuSfUdZu8tWss0Z5grs4s2+6HWjN/g5leYbtZKAlh/YWjm16vRFg9YQw5/8x5fCAMKIClpJTzhWwHD0VVvmv9Fqu9Nx9zGIZHHvK5C+4smLE7W24Z8v2RdWLcA0UPxyg+h6XpdPqAeSZTgA6vQLoRgkw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Barry, Bingfang,

Barry Song writes:
>I'm not really convinced this is the correct fix. It seems to work
>around an issue with min_ttl for higher-order allocations, but it
>doesn't appear to address the root cause.

Hmm... the over-reclaim for high-order wakeups does need fixing, but I
think the OOM kills are a separate regression and should be fixed on their
own. Before 30d77b7eef01 ("mm/mglru: fix ineffective protection
calculation"), lru_gen_age_node() returned early for any non-zero
sc->order, with a comment saying that this was to exclude
compaction-induced reclaim.

That commit needed the memcg walk to always run for
mem_cgroup_calculate_protection(), so the early return was dropped and the
order check went with it. Its changelog only talks about the DEF_PRIORITY
part, so it looks like the order check was lost by accident.
should_abort_scan() still has the same check with the same comment.

Thanks!

Chris

