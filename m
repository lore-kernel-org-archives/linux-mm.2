Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A660606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 21:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=VzH/5I85
Received: by kanga.kvack.org (Postfix)
	id 0B46C6B064C; Thu, 17 Dec 2026 16:01:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 064026B064D; Thu, 17 Dec 2026 16:01:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E94A16B064E; Thu, 17 Dec 2026 16:01:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BA6406B064C
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:01:27 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 2872312045D
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:01:27 +0000 (UTC)
X-FDA: 85554695814.11.49217A7
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	by imf12.hostedemail.com (Postfix) with ESMTP id 0E94E40019
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:01:24 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="VzH/5I85";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797541285;
	b=pZIjEWr0aR7Z4EHKVcRFHLVy86SnaAao6QJgJ+2kBwABVS9rYTMzNH3Wo06hfBD539+nsH
	Cy1FbVUbKja4mjnkQskjPN2SfrAl4qy+xldoodkwroRtpN9GIPRRocoIFuNazaarIVPMiH
	DCL9u71Z3XWiUC1ANUQ4baGiVU6criA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797541285;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=ixas0nflYbzQjGuBNJQyXUfk/yp5t8w4rlM/XtgZeS4=;
	b=CT1aIA9Fyb8l+tkmnmR7P27pwqZSKlzinVKSlDEkNelswgIuaqY1z1s5ZajCy+C6qII3gg
	7dimX/Z1agRd3cEEJ7z/vMUctDbGpiBfQAW2ajST76h365UiV06w/QNPCfB5QeO+dKuGBs
	+bhlPYLlNzOJZUuHPySwVPv7/CODQOo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="VzH/5I85";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.49 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso862723f8f.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797541283; x=1798146083; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ixas0nflYbzQjGuBNJQyXUfk/yp5t8w4rlM/XtgZeS4=;
        b=VzH/5I85IFTXRs/RxZQrYg94VpK7WwFGrvmRitFceqaFuZ0ZwkFcOOWiQNReJRo4yY
         GlEPAcXaBBz4G2ck6YQb9Cu8yg1wNFHfX+XlF1P2ShVWYYl3DnZ5HhHSppIY0IZ1RDa8
         LgJzpfEYaLFyLV6G6h3IynJzSUC22qAn51xz0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541283; x=1798146083;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ixas0nflYbzQjGuBNJQyXUfk/yp5t8w4rlM/XtgZeS4=;
        b=RVMOLzhwyAhFPn2arAwPan0683U+K03dV5Agl8k+W4lsqatfjmrfVtpY45d+5eywsX
         +lhK5JLs6P2tnWcZ6C/0GKUaN5qGv7nSRNXftNu37bar6oV9So87+nkbskNErDyONd+l
         w0X7xOMCI49tzNsST3ODgVNi1Brjt7Ta2zRYVHyJ21cm/ZGPkhsBzaLyjJ3X91tLPijF
         tZsLVsyahUDtnoE+TnFs/wpysZE5PkQzZ1vZV9p3qS69VQcnGw8OourwEzooLQVAEHVT
         on3HGij1cUYKA7CSorykMSN8qlb9NyQXqZAqeD2yD66tD0zYZ0FGDBxhbczr2bu4dfyp
         bVaA==
X-Forwarded-Encrypted: i=1; AL+hErHrkm1BnsjPoRMZpJVnXgx+T3U+6uv1HrKX7x5yxHl5iT1tmEQ9buyvJYiIf7RJbggdkTpMBIoXug==@kvack.org
X-Gm-Message-State: AB4q+uGpj1GSAoW6ZY+YDqDF2V85XaNQLvaX74NoqSk+0UMfjUFoYbjF
	zQsx74FUZyg5CRoSQm1z5NFZVsyvjeVGQMjxHFOj9QtpvjrhcRCJDgkHiL4vvjWn02w=
X-Gm-Gg: AZFdTZe6lZNZxT52zmV1eS798sF8WHxJt0U+FT+2hcp7Niv4nCsDc7BE5Ha6WFO+ITa
	BMn3NwFosqnYs0yf3zEasLr5eifDN2AhAyjdjsSBiGelg8lXglmwehwug9NNHWvt2+wJPYQnvJt
	04x44Jmvp9kSF8wKRPjFIEsfSN0MPHXXs8jAjSwTexxtBx218VroIENnNBMBSGYSDYSXdFgDAh9
	yuFX0T7VTkyWC9LrT6eS02YhKW2Xsoo4QNdPvH5YjEGOM+3Rl6UF2oibz2wZG2RqDQDQACKpJfG
	IcVzFJXa2e5P9SyjIk6aUk/lmqaJIrnW7z+6oD3m4Up1KcLAJwfui+eKqAJuhbgP0zOcsDodpPE
	U7mBSGAOpLoG1HGfAE+P7hs9emkGcIpP3LmtymC+sYwmIhBBYZ5nWGcqELSLZTHWAK70EYS06rI
	vTowbKTk95yGX0NM8KycvKazEoZbul796Jqeq6mfk+W0uWfTPJbnfnx0izZyiR56RGjz7MVJg9u
	WvMBggycGvCRiOZ3RiFvE75dYKst1qB8a/gVSG/rBYuKMFAiKr4Fo9yc2Y1Fjxzi2fqC38nejth
	F04DO0zgyeUeuSdraOSbNOHXPdEROEevIsfhICMPMgGlslYv2We4DfasA38YoBzJ8DjsMCFPsKJ
	zFALJVPftGE4ZhY7OhzYwOS6xo749Y8OtRnDeM539VX5N9ZkryrCDay90n6xwRrx9Puh3aYHP3X
	Zq6Rjkjz3JqwDfN3kC67m7igOD8PI5uqXnGvHdE+KwN8PIkWNmJR291xrwGmQW5Akj6GqW4YQkg
	qjPwmbwgJf3POjDPPt5gaxdOinwMn1ArNvRy2Y+R9zVffD9Og==
X-Received: by 2002:a05:6000:2503:b0:4ec:5a17:5ea8 with SMTP id ffacd0b85a97d-4ec5a1764c3mr4671036f8f.57.1797541283470;
        Thu, 17 Dec 2026 13:01:23 -0800 (PST)
Received: from localhost (host-79-32-238-46.retail.telecomitalia.it. [79.32.238.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm15069063f8f.24.2026.12.17.13.01.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:01:22 -0800 (PST)
Date: Thu, 17 Dec 2026 21:01:20 +0000
Message-ID: <cover.1797540904.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] mm/mglru: fix memory.low under MGLRU
To: Andrew Morton <akpm@linux-foundation.org>,
    "David Hildenbrand (Arm)" <david@kernel.org>,
    Kairui Song <kasong@tencent.com>,
    Johannes Weiner <hannes@cmpxchg.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
    "Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    Barry Song <baohua@kernel.org>,
    Qi Zheng <qi.zheng@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Axel Rasmussen <axelrasmussen@google.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Baolin Wang <baolin.wang@linux.alibaba.com>,
    Michal Hocko <mhocko@kernel.org>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Stevens <stevensd@google.com>,
    Ridong Chen <ridong.chen@linux.dev>,
    Thomas Andersson <thomas.andersson@gmail.com>,
    Yuanchu Xie <yuanchu@google.com>,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0E94E40019
X-Stat-Signature: rdfsdzjodck8unhgbmywj7exd9ryhg67
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797541284-797702
X-HE-Meta: U2FsdGVkX1+UHLiafCxxTuYahKmr4IMcaCtdpob8LsFUlzO+lCE9okr8xH8xzfR63CTsLlXOd/fhTCktrJKNM1XI7k3HBFwreAWI78iVT7u0JbCk3IIZqezXw2x7yoPojHk2xF2bUTg7jxA5+FJRAIL/YNWbxpSMf24j+8m2Q5tkZiKbM6H9zY+6k58T0IuuiYVdNvw0V0iRKnfTXZH4QRJy9o8KbqVwp27yZEl0bERCK7nKBsXYf/ssaq4oZBbtE68HbwaA9SZ2ABp1JHZtprLKhFq97yLWR3vl7MMZyIX8TmcBlmTDbRE2S4uOt2CZy4kfCYxbzWfmvhfQvmHWoGkoOz/8UiDBJiTIiy4URVZpefbRlVTtEX10ughRiIlaGB3aOYT2TnW9W52LUrpwjszXrJSzv2QzmKTYjnUhYI3KTD9tCahSrUIJpeF0bIDHY+Fh2OHqw0s5DZk6zRhbV5w6qI/pLkRvHzDbMQvNvv1t3e6qaiTz9Lgai3d5Zv/9FMD1NXDDeRzy4SMo5EIbUFFttwkxR7HRjG4idq5zeAl+42rKRV0ZHtqvOkDtEowaBN7mY8KLJ4Yp4oTRd8p/BBJSQQu9bLH3B6daPNkAtedHN0bQRcfFMLSp/xWwsLaaJuM1ORj0z+5gKeE8Yv6UpVXefmnLWXFCtfx2AwBVoqIRzaIuekgXa/Aw14Dv8wcwU7zTmFLcsQ8QAnCU8ngX4ltUCOHaNCFgjMyfQ3/yQMqVIn2cZ7pjBh8cltrWP9J2ey1jY3PhaO/mQCk1McYksXJzhAxMVA0FbBUUuA1lGqOhDQFY1wAvACe86Lc3j8CYkoLrWWyVO4uJlnprqCJIe/f3Qodi5wUFWOAS9IfKRijeMqctuAOIAuUcf1jNcvd2/aSY0qIIwImsCsdRs0tgEP2AVjE9XsqzNxTwLp0oubDpjkiYLQpDvSpQO6CqJEJb9N1uBHt7dEWk5iyGMz2
 AhQ7qR8w
 QyIHQD1r5OBgijSXao5qOVzrduKAz5HMsG1aXAD87ZAsSUve9HDxAYWYfbgrRGBAv0dmqtCOL35poKHRBzkubmSjzcZ2o1j6xAJ/06kEW+R0jcqRNtFDLKq1MFvnPDpyKeHe31ZrziuHdgbRK4bj0PpEBEV4Ad6Nk4CsyQ0yO5aoKW41WLfaawtWPXkuqmF5h8Ew4bozxaU3/4t0JyPKcs9GULzZKbwXwuU+RogZZ4jeYxy/SJJCPYVw9G8of1h0R67sr/mkYX/QCxU8oFBHM5ERcl3Oryr1mbYJMSH826mwK+96BWtQDkwk75osDTgi0ge0VgZEKDHJw0jWY7toK+tSRXzwzD+DE3J3ymkCXhzG6bJhJzQLIH9gB9/TM6zx/BSxpqxukw8F1RyJ1oqIwFyfxv/iEBQzFRzTY7M7KD9CZabq9HzyRhJvLeEtDLHffxvrM95WHxafBVcZO3ofD5L7/bgNsv6JzeIzKLlH3yydEGnUlqBfqeJVyQjww/nlwVbaKvnCI9k07uy49+pvUvlAQAY/eUnTWp0qOWoz4wfMgwHTo5B1WNikui1eJFn1VoQHGJiAhKqePbwACZfLM9ce5DWk2dXW0TAfGus64gbbD0RKR7x+UFqogrfyeDFV9m3vq2f+d48CzebiWbIihjVO27EHW8ipb5nju/NH/iXPRAd4XSSnt65+exSE87iyfNTFEUgn3SHs7nnSoIGRt+anFpZChqyMsMCeH6mwzqViV/xpcTfELYhjpc90rItuAync9L0KEsDGMIRc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memory.low is supposed to be respected unless reclaim has failed without
breaching it. But that's not what happens in MGLRU today -- memory.low is
basically not functional there right now and we are misleading users into
believing it works.

For example, in my tests with a cgroup with memory.low set to 300M and
holding 200M of page cache while a task in an unprotected cgroup reads a 6G
file twice, this is what ends up happening:

                                    THP              no THP
                              left  low events  left  low events
    classic LRU               200M           0  200M           0
    MGLRU                     0.6M         508   17M       10919
    MGLRU with this series    200M           0  200M           0

Patch 1 makes root reclaim visit every memcg with mem_cgroup_iter() once
do_try_to_free_pages() has set memcg_full_walk, as shrink_node_memcgs()
does. Under MGLRU that flag seems to have been missed.

Patch 2 makes shrink_one() skip memcgs below low and set memcg_low_skipped
unless memcg_low_reclaim is set, as shrink_node_memcgs() does.

Chris Down (2):
  mm/mglru: actually full walk on memcg_full_walk
  mm/mglru: fix memory.low under MGLRU

 include/linux/mmzone.h |  4 ++--
 mm/vmscan.c            | 20 ++++++++++++++++++--
 2 files changed, 20 insertions(+), 4 deletions(-)


base-commit: 14b95caa99603d7d1c5554485075c7363a5d50f8
-- 
2.56.1


