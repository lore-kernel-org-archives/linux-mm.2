Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08162606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 09:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRGmXCMZ
Received: by kanga.kvack.org (Postfix)
	id 271016B05BC; Thu, 17 Dec 2026 04:48:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1F99D6B05BD; Thu, 17 Dec 2026 04:48:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09B956B05BE; Thu, 17 Dec 2026 04:48:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D1FC06B05BC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:48:51 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D531BA7ABC
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:48:50 +0000 (UTC)
X-FDA: 85553000820.22.4414F53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf12.hostedemail.com (Postfix) with ESMTP id DB7C14000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:48:48 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PRGmXCMZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797500929;
	b=Ka5EWKdFRsHhVkM/AsdLD/C7iTckyvClebuGrD4N5XOc4evs/BQSQoRWo8UZilSaWFpyN/
	PUtp4jqAqlRx+7lV01PDXnyEZ55gjeUFQrzJkI6cGxTMf8itFCXfKZM9v4DpBXrehnF3bu
	o8svdSkS8Jnh1c3C0kWanX9rUg9ecy0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797500929;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
	b=mRBB3vN8p3e/z1sAZGXnTirh3U1qlA0OQI0B6bRdQniTcDfi5Ar9+UaHMg9TSIrtE0MqZ9
	ITRmVZ84gnApz04RNX9us42+EprCPI7aL0YW4FcXrw/sk7DIMR1ukontcQGC6fBaouJ+y4
	KKhYCCfivzZ4VKN49de5HESCpNChQ5c=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=PRGmXCMZ;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.53 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a32576da88so290559f8f.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:48:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500927; x=1798105727; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
        b=PRGmXCMZokzbuGcv2jLHls52/4Sxq0kmFbvFyv5mCzxgmbOpRGwfy34f9yENM1ZaOO
         noOtGDvqcpHi3L4KVkmTTLDrz+ZFAtbQA7D2BbdunB+slPfXJtvzSab/cwDs3VHIeyil
         VZZxyhguCMBO1YcV5A/LLgqw/QTuDsqnUjBmE/1JxpGTFyz8mLs0gUIOTZGRiQW2WVzL
         GvrLuj0paOqZtr92FU8Y1nu8JiuzpeuVirE+5CAgQT8Vef4juPP4fuWqsuHvcnyObh0e
         acqwfyBgxCGfNzHX33U2JYxhuvVx8HBlwPXPBQmgv5RT/Gjd/1FBDU86oC6uFMHFOXZD
         GrcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500927; x=1798105727;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RZJc7epQMEbJys6pV9s/77Uq6So5WU4nTpZ9Y48aCkI=;
        b=kFf2VKxbYHxC0e7ZmUxR109nkRQUWTcEgOnLV3hcr1u6fevpI7hw0/Vw4ZxwiOgNP8
         3w6xpWlpES+eA1ld6N0FkW7cLqnqJ4As5fzABmC9GiNRtG7xIx36ErP9BUuDDfp51ji1
         f97/O13blA+o1GqIadpmAPLCNlrVJZmxo3CnaI8nbFVfB4UvMrIfMSFlPEbxmR3PhxWw
         3G5d501eYlMbSjtp/Eo79GaY5pHHKOejROh274bOmkCaLjrcW0KuhbS8z+oUp7lVlIpB
         x8KaSr9ijmHuaXygxyR44BTchf9NYeSlRnLJANZuv7CqVDghsbKvFMmNO5Z9opo/7i01
         OFgA==
X-Gm-Message-State: AB4q+uF9Ua9mQJ/tpfhkdJqjopmcnbpEVOKUXHFFgGlrtZyNbkeeIG8j
	VgLp/Ks2MeW9Kz/4Bf54+f5GMm6guVfdM2s1JD0tyiF20jlvAyBsYasj
X-Gm-Gg: AZFdTZdtYjdLvnK0aE1S8GDsrGfOex7k6CUou8AoXc4wJxkexxa7Ex86uoC6eupVmZd
	34mrZcw+USy7kuesIz0BDOyOzp/H2+bTXkizOZcd5fx6neXDorzSPq74MxedegQpTrcSuzh1WRq
	CJ6rCxsN7jhBVyszfnOQdocZgUK2q9BW+y6vN2guHGnpYRAI7TMfon1Lr5UQY5jrCotSAopuOst
	Xg0H/C+xIyAJkz09xABzFKUp9lZ5KGFIqog1q1CR7qwOV1jX1cYA7jveUTQU82Zu9+2e1QijGKV
	LYvWdVL7sr+Imwh9ISCVQnGjD8St/pAD9TdjsP+KIKZVtguVodSC2AOEBdtdEtBIJBuya9Sa4BW
	sC4smXYMlHlNEEznox9ot+Gg/mx8hljqOJ4n/T9P/dwzxrv0JS47U9/AYj2+6NtJirIV+S6gEPv
	647rUcZWs+lhkhzmdc0+q78crWzxfIO8fq+oraTKBp3/yNRupW8TB5cXNnkFqa8Cxdx+iEmd+fO
	Z6SznqkSH/OEEPhYc67JjmuSYci1Eh4E7uW/B6KjcupOyURN40suCysHsH5+4TLIs22aWF8cj0P
	CtTn/wbSawbkh5kEkKT9IbdRVfY0YeqzysSUkA8U8igxv/7x8wSVsG0eskz2yecId7oDls/a8Vb
	6YQ==
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr39715f8f.23.1797500927451;
        Thu, 17 Dec 2026 01:48:47 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm12067465f8f.51.2026.12.17.01.48.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:47 -0800 (PST)
Message-ID: <e1bcb601-112e-4fe1-aaab-1bf6dc346035@gmail.com>
Date: Thu, 17 Dec 2026 10:48:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 24/28] mm/memory: compute vmf.pmd after checking the PUD
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-24-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: hh4mmjarh7w5ox14h7gqg5pgcibm5bc7
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: DB7C14000E
X-HE-Tag: 1797500928-663592
X-HE-Meta: U2FsdGVkX1+kOocF4t6X91T7mh9gXKHAZedKCcS+dTdJRdGtXy0etyapzUDUSxv24KHRDXCtCTLsiJ26nZxrN7jNNq0HT43GlajyKwFdBLZSjB3jZr8/5xJjni5ZW4OkUpCXnV6LGi0pGxU3GIuyE8YCRraEwnWtS9RC8ThCI21mnfEAZrTpk1SwYuz3CQ2U+EGzxGmX9ifVsMBwLls1L7DzTQTCVr2fUYr03ne1H/oYVVSJkQq0MX5kFAOu7h/ZjxfjBoOjJGdOXcLg2llEQhHwot+DiTRteGvHAIJFQNYPi52Yx2DO4QIlLeV4omRJNajwZlhXTVG9ftNkQh9ED7nvfZts6phGVBM5l8OROSVhwDl94CEXhJxHrKMm2QK7zQwsUGgAgGGm9h5zvGzmUeAB7GeaJFhctjNWIKhx9I8YqxftXqnLKUkYSlzu2HOjZzB0bt3WuTritsMP0VhI6HJf2FchV1942LQa9SBXLmXL5VidSb5W7f9FeNZbgcdmNRFXdEGYrnf3YajMn7XYLHXNjuaxseYkivK8T/26tJxG0IyXDsD0HgiqsrtcXVmY5zGXdnVsDSnjY26/vSAIpA4frXYXToA4FvtSxgnhaloDP6JLX/AQam86FVglf+LIJz0YdEH46q0DWSWDrC/r/c6wJS/OXyE2e9Q/b77Ionr45bVsvwpcuerGWPpqU0ZGsAbWc4wcJQByTtFtYl4GA5uEJcmZJME/B7KB2fCSikrCle4EuxuYeO9xUJicEvQP6MvkSAEc8+DCDSb3VeE/pC4uAQkm1M3dIZ333oZ0SSRBgS5bdYOQs8PIIiXIISxSy//sYUSa4gZH2s7N7vpQnVRNveAKTIBMuIP95f8a8biwHa5Q8kdpWFCUh9z8G2gemPHb14AOSAlLBcOU0Tkhu80PWAJTBf3B04a3CpV/y7jGQ2hEPqW5z5CXn+z6jSlprJAWW8zn4hbiSK0LXB1
 oPNBh5hp
 3bg89B0ir828MUo0/OVPVZceAjDIa+UqhqR7W57jVqAtVc/IGBaDQzBduy//4BMLBBJp7/8SdGy48itrwm3JBwvrpFYvnzsXtdPJskWvfKHrzKkJbmvMfeK5mP6xj4N+9Z/TewmQRlw78DPaLwi/VrmcSwu9o3WTqSbQt0utOSHWrnNbUbma9WhNnlNa4CVJ7EpakOjD1/edK9mgpAccXhPyB2jqIR+Vv4AWp7Gzj70+DsNJTblDb5fCS7mCe7S0KpD4yDWENcT8xqvhVBmO8+yPYJmYWKEi5e2QgX+2BcJP2l3atfez15eh8vWRGw96se3LFyLPvEW1iUdAIsBDUKR2ekkhNGtQVvr6jow/og5dfWqYPV0IcEG0PI+8oZSxMiZ8ByQlToJvs3Q/GEcNUnNGggCh6q/ENeHBp6THToCuTuBzoogQ8hFJwNtIZUkuZBL4rZBrqbx6ahf+WEApmi3xTBh+454Ry4C6DlRlWI/jiuUDqEWSzupa8LzxFsQWYKkdJhadLkNplvAx2JkF8nHo1/rEO7lbsWi7RHtXruC0vascj4Saj+esJMPR6YzRfNotg4wRZ4r+olUhGpEJJXCp5ekPJJ1qoHuCC8LYU1bb8H6+HPCDsIwiaomRBiwlM3c95pjZ1E3wcPaPXrTWk6jeDHymFjuCKCYEJsa8EZY+2oh2mOeTEvodrsFgCpBUH3J1ICBcQb1pu5Gu+fW3bC5T+7if0uF2x7krXjg2fU1rFIrwvq/TlXSkgv33RsM6jVXXIyjf+6erWByuqpQmwd9KRYA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> In __handle_mm_fault(), pmd_alloc() computes vmf.pmd from the PUD entry,
> and we only afterwards check through pud_trans_unstable() whether the PUD
> entry actually points to a PMD table. Commit 625110b5e9da ("mm/memory.c:
> fix a huge pud insertion race during faulting") added the check, but only
> after computing vmf.pmd.
> 
> However, as page faults and some other operations (e.g., MADV_DONTNEED)
> only hold the VMA or mmap lock in read mode, a PUD leaf (e.g.,
> device-dax) observed by pmd_alloc() can get zapped and replaced by a PMD
> table, for example, through a racing page fault, before we call
> pud_trans_unstable(). Consequently, we would treat memory mapped by the
> PUD leaf as a PMD table.
> 
> Let's fix it by computing vmf.pmd only after pud_trans_unstable()
> observed a PMD table, which cannot go away while we hold the VMA or mmap
> lock.
> 
> This has low urgency, as it is very hard to trigger and requires PUD
> leaves. Still CC stable, as the fix is simple.
> 
> Fixes: a00cc7d9dd93 ("mm, x86: add support for PUD-sized transparent hugepages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: simplify code and description ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

