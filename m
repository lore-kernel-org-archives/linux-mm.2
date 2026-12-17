Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02DD1606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 13:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NItKrwQh
Received: by kanga.kvack.org (Postfix)
	id 018F56B05B8; Thu, 17 Dec 2026 08:25:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F04576B05B9; Thu, 17 Dec 2026 08:25:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC9AA6B05BA; Thu, 17 Dec 2026 08:25:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AC4B36B05B8
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:25:08 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E87F516027B
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:25:06 +0000 (UTC)
X-FDA: 85553545812.02.ABD7451
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	by imf30.hostedemail.com (Postfix) with ESMTP id 1CD8E80010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 13:25:04 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NItKrwQh;
	spf=pass (imf30.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.222.178 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797513905;
	b=eWGTcHuDKYG83E6gj+nmtMyRAYJxWVIPlxF2nrIBGEdcQKtMCaRwFHe9nu9wULiDsho/3n
	81vW5+cDALMgpUe5mJweXXORGd0RkXk+iBQgDaV2mvfxWkVl5tuE4pU2u5ouu8EOu8cP/e
	XCDofFmSzvawar4ucvdYg2MYKUT8Om8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797513905;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vC+ds6zmEF+htweMHlLTMM6DEB5ACNHjwU4xbM8uobg=;
	b=0KqCAdh8Ns4DXW9hQCYLM5DwQCHkwFuE8MC4PHiEan9Q5vL+R5rEBJeXjrQ0f9j6rPwZUd
	k6k88QLC5NldoH4ZkJYzWaC01YeysI2lqklFepNa/TcXL2JWwLNZqpTxpAbFe9b85mWLoH
	ievrJ87p7fxnqqwg9hJOLbjsg5C/hng=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NItKrwQh;
	spf=pass (imf30.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.222.178 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94960131b30so76038985a.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513904; x=1798118704; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vC+ds6zmEF+htweMHlLTMM6DEB5ACNHjwU4xbM8uobg=;
        b=NItKrwQh4zzmEWnc6Ac3bJt3hw3fb3Dvuj5XEAswetYIPzvlca73Xqgiy/c2qyX3qy
         Sd60wqGcx+7GQe91+U/e1ReSi2mpHaDHlXVy94oIlUTPNKsQRjltmqm08pqcC5ULGS2m
         cmgEH1fzT/TUARqzSbHalzIwGdHnfbyYzQaxqsY38x3IttdSg95LtYEeIjkk0B27lLPC
         jiFF/yjY6ypUid9rE7gp9Fq/fNbWIGuf1wxeVFBXr/xBSkP12XYYvFW3X8VS5znYpmfI
         ASZGv/gu1G4e6xCEjBkz1YepUhzeRJm9PGByB0km/VIPQLqKgNkHecrPcByMs1dCu0XQ
         Dz5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513904; x=1798118704;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vC+ds6zmEF+htweMHlLTMM6DEB5ACNHjwU4xbM8uobg=;
        b=G4eJ7xISwqF4JYm1ieMf++tRoh1/lFKssJ2UjXNhYefUpwEKVQXCfNiD+HyIY4Qeab
         vnXw5anTIWZRIwrFAFNq99EhRDk/OSgDWrP4uf/zzm4YsO9gxdCxjKgTXI132IotdCjk
         elFWyVgHs2myQmIIRiVwxw7uKt0+1GhXmipvfvHlT4OjPracWw64PyPHwblH7XLCEaCf
         U11Fz/ut6Ic6qjqEQjvIY4XAR3YYgD7cBUnCdFupYen9/oevkEFPXPfW2C5+vlt8/Zlm
         K0DLZ2ARi6Q5qDZPfg9E8UKi1hYWL80tF+52FD2kddaybEojasXt0oB5X0ThDKAYaN0w
         Qflg==
X-Forwarded-Encrypted: i=1; AL+hErEgCdv2Yd3n4nlCPg/VT3nEQOxcJJt++TTyN+h1zlhfli+zMhziiHWCXXxl92llce0gH2vZUrOzAQ==@kvack.org
X-Gm-Message-State: AB4q+uGCh+ZocJfNp6gawL5dib6J1nCHi+K7RNI9WkpNWkSxHce0nkaK
	eQ9zDgn2wB0rN/f2NAjGJhExlYT7hRGVoZxAOeZ1XSBMC2VWMz/sCVug
X-Gm-Gg: AZFdTZfA70VDnnR0ol6KVOqu384QTdJzibrH8inCgMHiPaZjJJhmqPXBOsk36f4HNVz
	a3+eXt51g8LkuASF93nhH6KkJV/aih735RQRJefaNql8Rusm7EaE70pLAjJfr6IIILUffst9WVP
	945c5DpbCx2r4xM+8iuo6BWXZ23GWgUk54oQdzPGCqlZtXwMJGBq0zmXn9znLe5AdBB+EsK42Bb
	i6Oy80RZU9oki5C7XSi/E0IntKYlMTw/6JHT+eetY9I3GvvSrQjGm2Rs1Cb7PNO710wNIrqi8HB
	bsCVsJhVYi9vH8SKnkQd9Gqxa6gqHoo9IB/i380n0ulu/9Qo5ezDDrAwPNMsRxMZef9M+bOEmMJ
	QjQq3vWkSrZJVgV+QWhCbtpXD/Xq24gxpCBTwScJWsbACrw4c7DNy9xJHZ6V5I0+G694FZCIvii
	E/LQQYBJ4bjfWcD98+Sa4EyMH19qdb+yi1E+m3WjfQbhYp/cfhmK3syniV/3C+EAoG1dT4HSXJL
	K41M5DAKLZ8OabX+03Rg9VhVmGUUZYApyk8G8QNcI66yIa4S45mlBZ6Szt8osEh5Nt9svORNHWt
	yvbi0ff3knWgx7qMkqJLLebHzs+QBY1GtsI7vgQ0D7rpD7dlbOeIjib5+NWwdKXNGfY5eiFzroq
	DkQz5YXA=
X-Received: by 2002:a05:620a:1b9b:b0:93f:735:6c83 with SMTP id af79cd13be357-94f120f3f50mr271913685a.56.1797513902582;
        Thu, 17 Dec 2026 05:25:02 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:70::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f7a35b1sm410190585a.43.2026.12.17.05.25.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:25:02 -0800 (PST)
Date: Thu, 17 Dec 2026 05:25:01 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, Wei Xu <weixugc@google.com>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 5/6] mm/memory-tiers: mark the access-time mode read
Message-ID: <20261217124932.500509-14-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-5-25d5529aa0d6@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211-mempolicy-fixes-v1-5-25d5529aa0d6@gourry.net>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 1CD8E80010
X-Stat-Signature: 3zn6b4achh8bo7oucqbcbrpachgb6zoo
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797513904-998608
X-HE-Meta: U2FsdGVkX19iMlKzeJiYA6RNl0aHEbK87zIM2lnJew4wxupGVFcEs4JJC8Zh4U2DigEnudHZ249rvtDECYFdfPUfOvbDFIFNShJw3TnzTVajgwo4q8dOlNap1QHC7i9IZ6SyUKNOeCjUz2yLYplKo+s6rVG4GDVMNCUvpO32ecsfgkTTxkbEaR9eJtrUdh38yPcR66irhBQSTT3GVSdBQSECUMX3qgE3zM6Tw6QO2BgwwrkuqftBxUAk6U3jgYIS1C608W4YC/Tpcsjrv5pht6IHJO7JdGIjhjtWujSv4KOmfL5LS3Qh6xIswKPlJP47I8KEC+gtrjMOxgstbvUaQgxCbhIQH1I86tC8inkZmfe00ecNp8wca+cJIX/9luc39Ft4FJ8X790hEUWEXVkev1RbtQgiuZ1Eni5dweGXDfJlnhqOjBpW+vdGjbLTkfiJJ8FjQg/szrQz/rhNu0++EAdmVm4AbxOopSidq+b1FyyRk8aioC8WCWz0DHbg0urvXorXpakbFB9ilqTy0pA32rDA1F+lZLzaeZfTVXTckbyijF15+CcEsbHiP9kQ6ovp6ma1/ggfaUH+WiQ/lzwQ+wYjBLRDZFHUuO0yWSFXHz8m6DpD7JZK9ouVhSFQqy0pbbCxVbcQGTbjwcZhdrx4858npN+C4x+16u8xNOm2eOvtugqDbGyOKsgRkc46NX8iz0TT59L9H9xSOtZFjC5DeBQWMQlyUGIZFIkwEPQf9f+Ei9sfoL1u9Bf1s6a+vCLFCpY2Hs/h0U+nqqcyvzWbRegllmR1t0ezOeCllyOAsy/EnToBf3pJ7CeCpHlRPIfh1GyzApETX8Mp6LTGKOkxx/G+bHlm9VX/v2JP06HKqWmt7Be0IY8Yr8hnrYk/92sZ4vaCXPHOz+Rxj+Z4Gp9r4QhciDnMVWGhCcr2SGhSAALhLJSgt57TM1jZlpzFwxAkwTfkTqb6mdIqZQ45VQ6
 AaKxO8Wh
 MJVpmXYVwaB0y5U40OOpf+aJQ4It/D5ZjydukKa0DdlfvpByjb6I5VvgR7+zGlexLobfdUEhqZYlUSYtk38pc4tThun04BENycqUDNHDPIuyMz2f5iZL8SZsZ/5zuYz4mZsvwp0QGMrpdjETU+G3pBIdztWsIv0z5UXNMZAkzXMGUK4SKcK/atptD9J8ZDLx+Aj/AsHe+K3s17dtcHnTdkLOo62BMKEFJIXnrfl8iP/YxHWBA88wZkU6nDdg9CwdYU2f5TILRVlHKMbNP3oJx8Zh22WLmufQC3B/CF17oWaXK9hcuiZ+RD+cn+CRYZD88bDTNSWjMOAIOC6hL/5F+dhOkxfDPvQ7KMIKxZLUMXEXl2mLZDfCK83yvFyojWVwVPK4IMPmS/uWOfXHncKxhf4AXXX78MjP7zfzd6H2H715pgbv9FX0/x0VL22QKH3F/blrnK6hqV8bwcaYJHFgflfVDZd3DGMoHlRv+O9Iw5OtVQG/9xi8+FqkG6sR0Bekunk6I2fTVMuWEiw4cFt37Vug0fk+AJif4aAcloJUM+8ojuFlgrxRoYZxp3mpd2UhDMEsNTdcAVei2KdC/f3lPITGEgcjUEd8K7g4BrORoIcRYhu4Iiur5ov03aDRBfqWZ0wk+FynUPmQYGf7XxxK2Mkx0Uh4Qm7/8igMXG/n63qOsAgp8uwENeSFKczvfvpDZa80eArt2yj8CGQa2qLcrSRGqrW3H9px3M+wrcuuot6crOHxb8fm/6bFHePgi+WJTgacI9TUbVRJWf5bUXU+8cQ3bcEwEsHA/2WUFe85HQP7Z/U6+2Uu6Z5N/3sHqAr9rMUNp6Kje24CWxEcbS9BzNt540mjnu6e2ESjE5ldcpmnDhKkBY4xLOzE3yxtT8Gx7xyD6gFFSEJtcVJgDo/ngVmXUmblQKFlZCa9h5iL5nADWo8hj9s8iFb2+ce0T/fdAg1AN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:38:41AM -0500, Gregory Price (Meta) wrote:
> Toggling kernel.numa_balancing while a task takes NUMA hint faults lets
> folio_use_access_time() race with the sysctl update:
> 
>     CPU 1                           CPU 2
>     numa_migrate_check()            sysctl_numa_balancing()
>       folio_use_access_time()         write mode
>         read mode
> 
> KCSAN reports:
> 
>     BUG: KCSAN: data-race in folio_use_access_time+0x28/0x110
> 
>      folio_use_access_time+0x28/0x110
>      numa_migrate_check+0x1a0/0x300
>      __handle_mm_fault+0x958/0x1ec0
>      handle_mm_fault+0x178/0x3f0
>      do_user_addr_fault+0x216/0x680
>      exc_page_fault+0x6c/0x150
>      asm_exc_page_fault+0x26/0x30
> 
>     value changed: 0x00000003 -> 0x00000001

I was able to reproduce this in a VM by flipping kernel.numa_balancing
between 1 and 3 in a tight loop while another process took NUMA hint
faults with fast scanning, which gave 10 reports in folio_use_acces_time
in a 60-second window. With this patch the reports disappeared.

> Use READ_ONCE() for the mode test and WRITE_ONCE() for the sysctl store.
> The test needs a single mode value, not ordering against another field.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-1857714f-15f3-4df1-94d1-d4bc147052ca
> Fixes: 33024536bafd ("memory tiering: hot page selection with hint page fault latency")
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Not to be all "this isn't caused by your patch but I found
another bug"... but  I did run into the same data race in
folio_can_map_prot_numa() with the same value changed: 0x3 -> 0x1
warning as well. Maybe we can fold that into here as well?

Thanks!

> ---
>  kernel/sched/core.c | 2 +-
>  mm/memory-tiers.c   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 514c4b529024..d263c35bac59 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -4762,7 +4762,7 @@ static int sysctl_numa_balancing(const struct ctl_table *table, int write,
>  		if (!(sysctl_numa_balancing_mode & NUMA_BALANCING_MEMORY_TIERING) &&
>  		    (state & NUMA_BALANCING_MEMORY_TIERING))
>  			reset_memory_tiering();
> -		sysctl_numa_balancing_mode = state;
> +		WRITE_ONCE(sysctl_numa_balancing_mode, state);
>  		__set_numabalancing_state(state);
>  	}
>  	return err;
> diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
> index 72a2e6841ff1..227c5053e515 100644
> --- a/mm/memory-tiers.c
> +++ b/mm/memory-tiers.c
> @@ -64,7 +64,7 @@ static const struct bus_type memory_tier_subsys = {
>   */
>  bool folio_use_access_time(struct folio *folio)
>  {
> -	return (sysctl_numa_balancing_mode & NUMA_BALANCING_MEMORY_TIERING) &&
> +	return (READ_ONCE(sysctl_numa_balancing_mode) & NUMA_BALANCING_MEMORY_TIERING) &&
>  	       !node_is_toptier(folio_nid(folio));
>  }
>  #endif
> 
> -- 
> 2.56.1
> 

