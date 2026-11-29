Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 88FD6606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 19:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QkDMgb55
Received: by kanga.kvack.org (Postfix)
	id 934A06B05B0; Sun, 29 Nov 2026 14:47:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8E53B6B05B1; Sun, 29 Nov 2026 14:47:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7AD6C6B05B2; Sun, 29 Nov 2026 14:47:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 46E8D6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 14:47:10 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C0A121608E9
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:47:09 +0000 (UTC)
X-FDA: 85489190178.10.A2F9C4C
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	by imf01.hostedemail.com (Postfix) with ESMTP id D44A44000A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 19:47:07 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QkDMgb55;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795981628;
	b=CuZRHEvNvxnFrNgf6uWYJ1+O8jDZMMPJmwrmDgEX9B+lCpSDCzAg+T+dUday3JBq+QpQii
	Kzzf8Fyq82lRyJgIl+QdSbixKms/2B7PxL7YIBB1UXojPCay5ebytucgD38fG6ipmPFKBd
	DEfbw7q83vOoGTHgIN1sCjNj+eSEs9o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795981628;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
	b=enOEYAlhEHwO0kOfTuzzFJ2uGxx80VKOGAbeZHaoH/04nEchOV9OwlqQ+DU8B7vUWW9U8/
	eCrUVYk3w+yG0bsytTY+B/dB6Po7kYrPjxAgLVfL/YU60zqCf31tEPOHLlRieB2cMPiD1i
	/sDe9Db3fAdyaHBXwustOAeeG9BOuaE=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=QkDMgb55;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of azpijr@gmail.com designates 209.85.128.43 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so92084345e9.2
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981626; x=1796586426; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
        b=QkDMgb55Z5yTwV//6eRqhchRJhpMLKPhTQ6n5uitEni1jzmiBI/7nP/XL//nCiVL+l
         EGwbV3gEL7jHEYqxbyPXw4XhwlDVWDt2MMGXPcDu3VEqdlRuCzFzi69LsboPj6QdEHgM
         E14XVdzl11VFyCASPCKjpiEH+PVVtJOW4NjGbvkyy/k/MqVN5AW3D79RVpvmH4a2iVI9
         mV4Y7T9j2nWzzpKbl1tNHlejx/33qwVh2GgsaSQX4SH1fK5otcMvIvdmbYDLVOAkuA1C
         3KEVkUH6L/9RBMjlQ1MiQ/LhPsTlK/drkynI19Vjxxl1V5RRoHWnPlRbDgy2sxwjb/ZY
         8UPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981626; x=1796586426;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHsnc2BjhZGn+bM57eTJQD/5QDT5VlnlJgB6tACww90=;
        b=tZCpkU9zpdwcwT+cU/PFepibAkoFFne+sGrSmrSh4f+OzLapnsAMbiyyA5Uzsgn7L9
         PoyC/L+GRqqGbsYoQVX0wX3JRHTgl0yCnopujNiJ0L7hFGgSzR4qHouuSbmrL3+A4L4O
         az2KVH+VX7YfGm+hHrjjzWDlwfXbhs7lNPesLzfVyYSUezpF/XdPT6s2ZusBGFay1AFG
         8IV15SHZQ8zeK3O1gCgauHpUeCz6GwlDqWjK2R6lndpeTqO9xzttpSu17JVm0tCbI+U0
         J36hoGU2y07RI+PDT4BQKKljy7SBOL4JR/0JnSeyUwiMzspgXSDY8dhPGG9zRSQKex1h
         Xjqg==
X-Gm-Message-State: APuU4Z8pEDujp46aljDSjK57TZPU/qMLeO9uG58qKoWMYCPC51TjyIvt
	Sh9KgvhDYgZuy1UlZrMx9yvJ+WEuqAiCz2RsCHZkq452e+qbafjR6M3Q
X-Gm-Gg: AZFdTZc2yZ17A0Cbd83pB8ahYNfgumBB9+wsB6h83CqPXAX4kGRy8e9yHeNN6jmTQel
	iVCQKuGRpusLZpRgbdyRrfUz4EHxOicQYVpQZskP3i6mPFMopIrkevYZ2jnuyd//HVfiDq6BZmy
	ujU0NU3CWFdL/vn5j2jRIkCcmXtpkzWecdPI3MhFH4yUapgYGW5N5ezWeeoJQACeOZDhtHFG98j
	kpIO20XYajtfLd+w/Oqbd20+Op8lHzlh5kxrLyju57CFnMqJTge/5ivguhJ4kTETPXum6OTmpVW
	ux9MK/vwlSdCr1LzAfPSnjWUy9dCk41DAbyBWnX87d5jaiJEFy1YUwLNsDKwDBetmEWI2JlYHFT
	qjOYayGspr2cb5D+WuYw0NbEdlYrmzDSnZQaVAYMBtZ5GVsWyDczLLbAfAqqOJP65UNG8Jnsgcf
	t3rSo/2B6sp4u/Gnn/nZySJt5Z0DEycb9s26upqJXmHR9A7pezyXyfihWAlOKmD0zRUsOWlUKKa
	YP3G7dNoYvDVL5ufhZhvOxMG7PCkDLWfKNRobSrP5ERfY3uMf7nSg18aEi2ZE0m97Di+yU9OmUK
	Ak+SIg2XOTvREWXFt8xzrFxP
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr632363045e9.34.1795981626001;
        Sun, 29 Nov 2026 11:47:06 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm938688665e9.12.2026.11.29.11.47.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 11:47:05 -0800 (PST)
Message-ID: <5172b365-1e9f-45ee-a091-c5692c80b940@gmail.com>
Date: Sun, 29 Nov 2026 20:47:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/32] mm/shmem: reject userfaultfd fills during hole
 punch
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
 <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-3-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: D44A44000A
X-Stat-Signature: 14isshpbue4eg5f53i9aahetxho3bb5z
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795981627-399091
X-HE-Meta: U2FsdGVkX1853Oro4NFLkPauPyC51ZmGo9KwDY4wLKE6v3D32VHqWqfxSqQQNK8WibQGMB3FLvI1HpAwTakMbN/Dp0lKapmfP9NVC9RCt0JFUncqQ++rDWV39lx3A8GAVumQLs4jw2qVBjSOcPf9yJ1/QQGRyU4oHSQxD0XEZnfbwJ9eIFuUamgNxgxp5te9dP94BoITGiddZbVgcAnjT7JaXZ9P+zoYhH1Q8Lbbn1at8Wtq6RqbXZSkWSA3E+ZAthoDxEm9/WW1W7x13qDPl/7hsf2dP+DjqPk2zJe13T+VDcx6SyGcqr9nBenKXBOHa0bV3+E5jAPEGTHzuB7rgaNi21SPtmpSXkSqnBm6hycwsAzo2wVWStVf0m/bPxP2fTRi8UmFreiBe19qN5rZ1kW7d1tmWbaoS+Eh267ydAzZ9kyfaXGyW1vG1wvJOSkTkx/husbvelgsM5raZQM43e/n3ZO3yYEF41esi7eOUGfLEweD6uHe2zPCvbI6omkm39CzUNCgK8UclWxJF4tU8X0MKjJ8Zo8UtyuOXiWCoQwqNPsIv6g/UmsJpXC/NylwbKu63TUnA7JtqQw+bfGDwm0xAksvOm5TrjIys3Nv7k0lpnfKNwtVCG1rApFu7aDcSvSaF645KUzwD9Q7pFjWRwfnoAB8Nk3xZW553/IbzvA26WCn36YhfMU7LVHzDdzAy2OZiDe5HgMOjcTya4peVM4aEMX8FjddCKVSSUlYUzKLMojYfhhLOKqsqij3PMtL7C4ycp7fe7AKpapiEjo6Ss6OX5KY8wsFJj7wJYjeQ4+9yJ+pHU8P2BTCxYh4bB83ezEM6HiZ3skCaostDJqKlw48V4TU0EN50Bi0QM/J59DSMHdUvxjCrZLI0hri/dVfSc1xm3nkyGq4WZQQNJZpko5DK3B/zLnY7KayaO9OsEepdVftOUU+h3qdH/8tSzIaLGrJ59h+TbYkc7YP3UJ
 2UA3fK5L
 f0Qv1ZN3nvOb2Knn6zFjjdYUpypZADlyeN7bKtO9U9XzUOGy54mbBl0WMnvbCfetIgdgG+cuJsW6O3NDy2Ws2HdENn48ztmRQ8JRr+e4+DU63ifMiE1AtM50iZshDRoIunA9Qc3ACN9h6jim8a9RhnzwinK0EDKyqVreClOQvAsZRC5EoUVTJP9H+3NcXhqB8cm8e6EoVjEMcYnCiVF4xhVpLQLWsrvWwyY7ts8jM3xIMcsXg4M60TU8lId3N5T6aAhQVCuXurNUpj7q6JdWkhTkGotdWBjxzLPmzKyK2YbOOa625AXt6j5kv4vuCg3MJt9lbeW6nSRjFzLXCfVJ7Qcx7jmPwoUCwS+XdAiEUa6og44ukm1hkufQ83kKfR5PxRN41LjA0gf9lIsSum8QwqmfzzpIsLcLkFcCXUekpFAYnuMM61ps1BEzH4D6221S/6D1ZLwZ+kvnkblsSKhJlQ05ag1jm02fo+EpDEZ7Xvlryk0nRgowiL8nXyW/XGL8mumvPLdRQo95ExmzII1BxT6n4RYXD5lJgvWTt3P4iOXRM6crM6QtB6pV1MKrV949o1nxEuFO6lahqu1VEb6frUbVTiU8R9Jfy0uDlyn3SsfGzGaOQgDAdYkLABqjekNFne+GmJ2UIXUTWz3KgpGFONRh6gYfxQykpOp4J0OM7rVbOFnT1UUj/6B4K++yaOxRfpVN0v5gsecXMQOh/SjJbhn53idqRxlIzsIj76OMkqRv3N84hCrYVN1VCYwnw0Ql9YcbT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> While punching a shmem/tmpfs hole, regular page faults in the range wait
> for the hole punch to finish, but UFFDIO_COPY, UFFDIO_ZEROPAGE and
> UFFDIO_CONTINUE keep mapping pages into it. The hole punch must then
> repeatedly walk the file's VMAs to unmap these pages, while holding
> i_rwsem.
> 
> Consequently, punching a hole can become very slow if userfaultfd keeps
> filling the range, blocking other writers. Any user that can read the
> file can trigger that through a MAP_PRIVATE mapping and UFFDIO_CONTINUE.
> 
> Let's fix it by making UFFDIO_COPY, UFFDIO_ZEROPAGE and UFFDIO_CONTINUE
> return -EAGAIN when faults in the range are blocked, so user space can
> retry, instead of waiting in the uffd code.
> 

the -EAGAIN approach looks good to me.

[snip]

> +/* Disallow placing folios while hole-punch or a pin scan is in progress. */
> +static bool __shmem_faults_blocked(struct inode *inode, pgoff_t pgoff)

to me this reads weird. I would drop the pin scan part, since only the
hole punch sets ->waitq.

otherwise LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

