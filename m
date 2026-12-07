Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF640606A685
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=H3PPhy2T
Received: by kanga.kvack.org (Postfix)
	id D0A696B05B1; Mon,  7 Dec 2026 13:15:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE1F56B05B3; Mon,  7 Dec 2026 13:15:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD09F6B05BB; Mon,  7 Dec 2026 13:15:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9AAA46B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:15:20 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id E25B7160A61
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:15:19 +0000 (UTC)
X-FDA: 85517989158.02.CA6BA01
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	by imf27.hostedemail.com (Postfix) with ESMTP id E47224000F
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:15:17 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=H3PPhy2T;
	spf=pass (imf27.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796667318;
	b=gpGzvj8yGKjwII+jM2zfVXbjKUpqQkf3hYkki8pbOBZxRUlywQV+YVhxbUCb9JTmJDuAQB
	NOq+YpMQw5ly0svKnmBbE83scDy7NqYYB0EeQSCNmq2ow/8Rs9WWNB+eAaKLoB9JPY4EoW
	P1V8ayxqYeWUibkw5zZlKBv/nS6uJ+c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796667318;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
	b=rStJC0yLNEmmprShDZR1qo8vj1MuihPXzjN77ekvH3KaZ4oMOOXROZPDAs3XHFgwLiF4I6
	f/q3sBInt0S4D2WpK1rRMa3XamSk7uRuCd0epXirBQPBIS8yQsysnry2OorKDJz0+r9q+o
	sMV+sZBTQif4spOmlV+UClO2RRnQUdY=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=H3PPhy2T;
	spf=pass (imf27.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.180 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-949680e6d83so322535285a.3
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 10:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796667317; x=1797272117; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
        b=H3PPhy2T2Q4yzKtmLjDgAirGjhsV/GFGXFWVguIuHxDwMXqVtE8soFQX5ROY/G/zYo
         td/weC6EtO9OIQWXbNlASriW5PAr788A5/WlIPIT7WsmHR0trsdos/IlvXtcigAD1qds
         cliiBPHlrNuPyj0Dkhbffjj7CAgudtTXcPJeyyazuhlvjcwpKAyu5UjWpgWYVjz8cYub
         1sqF5t1zU8FEKjEvkfz/FVn70fLUH9JvJUUwaOA9DtvjqUQB0sCyZ0sTrdz+qLS76VsI
         b2AlvQM5U7eVg8M9DdFIrxSHz1ce9vEMZJQBAVoCnxbT6MUYt9RzmlpqGXxY0V2QqSRz
         Q9Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667317; x=1797272117;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWd/rCfyNO4BO+pKQlcHeCc5OH0RPaML28PeW4OTuUw=;
        b=H3jHfQ+mFokRODSgahDlHF+Nsci/EFsKMM6dewuoZavfW8oWTnz6E6lumj94a/asnr
         PK/O9YWTdXE1Pyy+Zu0CeMjhbn1lepWY/B0lb1/ND0vX+JlGk9rGkDM90V5NkFHydvoT
         kQkQDbCi1nCKa5jWIW/SSeijmzVEe+0YNy1Vwl85MgYLD4upiokePNYiUyOFIuooJPRc
         LX17nCeHRyiG7bvc6+vqxKgzfJLFOw8z3xhNUkV3xvlyAW05g6mgUGRni7l0oo2GizAy
         3BhV1vanxjBgOew+qzJ7RnWngP+VzRipc5ETlWIn+i91/y/u+mIDLqXZfG8j5IhgnKlz
         mDYA==
X-Forwarded-Encrypted: i=1; AL+hErHt7SfPB80yDihHuerhNxCajPSym9N2rFZWaUNAVIIYK5+lT5wkYHesqTwdrLZK9xLAhlyIf9V74A==@kvack.org
X-Gm-Message-State: APuU4Z+qNtXqix8ojOY/zmkSWmsnrHEaZ+WUn7pYPp1Z6jnBjuGFemvS
	slnHxREXncqZZFIN+IPgxKzDjhnDummN7LsXSy9PwReJ0fpPHozW+9gdCxpxvu1YdYY=
X-Gm-Gg: AZFdTZf7AvO3mPYFz3DVK4fN+M0tAstt5z8UzIFj8TCiM2cy0PFZhBIgW0Z95CV4gjO
	s1TPpTbrYNc8K0oSglchI4MAJix5qscjxyz3QZNM9NE19PmhpXIl+oJdnAWMA5+1lhY47b4Y/Et
	Nv0nb+mqv13sw/WDQi7hbsnYdstF7FOpTLD3uBMLYTiJzVktWlh07jAkK8cx35xjMjyxt2Dc1Ag
	7jJxKlT+gg6gh+xsVW5zK7Eez0qMgc4WsRWoj+ELixmdBd9FOhLcHm+D6+hclGkIwCwiuQPHk05
	quUsYD6m3RDF/vl4Zi3AByCCfXJhQGX5TdqXcbne5myM/N7KYQDna7qW24SYkrkvmyZLeXIkaRe
	rxcC5cz/SNf2NcOT9sQ9b5+NKxPJI0w06gXSVPY4K9wm/lmOcEcM/yM8WsNWTvi5C3amnbOu7Gr
	XhM0KtCfG/XYYpCHnvYVmLu0hS5h1zLjYiS7+XVYwPTmYxoSGA/LfvT2KMDAYEkj7xCFuJlavFX
	7OzcMBJxq6JBVbwB3lTUz15FFDJyevQifV2Xqqf8MWHb9hxWkho+7JQ0v5Y645jLdhkZ5wuDIx0
	Wy1toptqQJJ84O0vOSTQyj1xR3uUOc/h++4pvauulg1XuA4wHYpE+VvRX8CIFdDAhkacq4Ua5gX
	FHv9gXxA=
X-Received: by 2002:a05:620a:618b:b0:947:8354:c694 with SMTP id af79cd13be357-94a82df5783mr1643579585a.49.1796667316959;
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49f2c5sm977321185a.17.2026.12.07.10.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:15:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 07/11] ACPI: NUMA: switch acpi_map_pxm_to_node to
 runtime nodemask length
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
In-Reply-To: <20261127230128.111933-8-ynorov@nvidia.com>
References: <20261127230128.111933-1-ynorov@nvidia.com>
 <20261127230128.111933-8-ynorov@nvidia.com>
Date: Mon, 07 Dec 2026 13:15:10 -0500
Message-Id: <179666731037.2841792.15795392216532420375.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: dk473gc4ypshgtgx7p7ogn4hsdso99o4
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E47224000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1796667317-27997
X-HE-Meta: U2FsdGVkX19a38tjt0HD6QmC1vv0ft+en1oRkhR3tbzb7ha1gfkIBN5hpHt4rIKjoSaKV67Afs3dosLRgJ/RFkh8eBykU8l58yekGVEDwZxffzTPxkmV/GoK3ZFB2k867cYnkH6fPe0/7vsaIU4TlZo4MzyYBT/WVPxvYUhhR6YvpvJhYWV+sSuCKpHksTVgTN0ezdNlE3l0Mg3JvIZwvDF2HxMw+T5IM/xoeKBC4UAB8ih00jGlzzkkRKOluDK7Eywz+n2vVXeDYby4tNBC36T8iBoOr1kI0dABAP+3Wc3dYz2pXWNGWeX5aeKDD3YczaGfjb1QOfiuqGqRnBNotynzcPwq1n67ni300elh9sWA0fjC3z78HU3mrUMBphG+Ymd8Tc0B1u+6NuJ3Ba8nFINHvh2gRKxVuD86SlcnwPrgyxxQhcka30wVttCCbMFGaw4edkhts/LPXo7MT+MRDHAsCALACAv0WsCCcXDJgp2J78A4QdXmduE+fZ+UgDTna4oVSKnVkWmNy4ly6kwCPCHhcEZ++YD338zGgmvJRlPz40inEH+e8SPXBOXyZx0EL7Mkcr6pyugJidNo0Gt4UIedtu4+KtRjdQ6N1lvRemgdI9IlknmKqXqbjBHDM3Orms4CsvH8KJ7GOMvPdvJ5f4aLpi2TA+Ooice2go28giXn/4xkAe5CoPloZj2Y6ajmU9e5uyxyRCj3xrTrKDUtcq30uZlyhp7jteKOligI8qoap/SL0Pu+lit3RCY9lUS0jSfTLh1jwl0jkzsoTf5GPmqXLht9ZSmoyW5hAuyLVPe0Tr/632G4Pu7vEp2e0POmao1g+CEp64Ct+SPSiuXPfRlFz6RQ8GqAtSTPDOhUD2r6LHguPHWPmdNyznNkm7FykOCJZUhKopUMcnIk9XGIwoAC0+Zno7EN95/Vn619RTawU0jSEGdtFuSTLMveldheuk5AwRTyoWhd28cNRlj
 iuIz3H8c
 Es2Iu4W3JREFiUXoz57xjdt+QKjGKhny0fgJdbCbUvffXFONGOIqa4hCE+3IHsBFe48wbJmCry3tJCFeaHEgLZW1tAMRc2zObcmeMb30QBEv5M5VIevhB2g9DSdlWaMl9r59fnC9PcFATASmT57+O4eC1X+er2Fisg90tvSoEdoz5uqP5/iTlFted4GiOveq96thucDwbD8w2wl2MwZ6rtEuQ32tCGk+tKHHgsJ5RQH3j4q/zFV4KYXz6jAcSdjp20vumQ2j1qkH9tpDblTbPnKRxzjh0dH/Oh8KKsYufDZEZB1UOlH6s8XGDyz92z1kLzFLzLayhseDkKlJJ1w3+nMSAnFDpjdABqxFgWV2NxW+FiIT6TwzFRiPmankOX4dBh/FRMR4V1qQVrzmwAZG/i+FlcLxycjFG5Ru7vLY1hTV1ma5mF/CveQeKAKY1eiWRPc852ElTqoq4DR87JEz+mwbI5tXtMjmSoXKFB7AYI7+Ta6H8hp8iQO7tQzpJu3k0cgPio+35+MneTljEb6FgEs7I2L09LNYm4hHIYBLXqtHZ8Zh9jGuwqzOBzL2fJglDT2zb04tC6VhIdp0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-27 18:01 -0500, Yury Norov wrote:
> In preparation for switching nodemask API to runtime nr_node_ids,
> update the boundary checking condition.
> 
> Signed-off-by: Yury Norov <ynorov@nvidia.com>
> ---
>  drivers/acpi/numa/srat.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/acpi/numa/srat.c b/drivers/acpi/numa/srat.c
> index f5616830f5a9..d7acb2e973a3 100644
> --- a/drivers/acpi/numa/srat.c
> +++ b/drivers/acpi/numa/srat.c
> @@ -74,7 +74,7 @@ int acpi_map_pxm_to_node(int pxm)
>  
>  	if (node == NUMA_NO_NODE) {
>  		node = first_unset_node(nodes_found_map);
> -		if (node >= MAX_NUMNODES)
> +		if (node >= nr_node_ids)
>  			return NUMA_NO_NODE;
>  		__acpi_map_pxm_to_node(pxm, node);
>  		node_set(node, nodes_found_map);

This code is used during __init to actually fill the nr_node_ids map,
which makes this confusing if you don't know nr_node_ids=MAX_NUMNODES
during __init.

That would have been helpful in the changelog.

I doubt we'll ever allow adding a new PXM at runtime, so this is fine,
but please update the changelog to reflect this nuance.

This is another example of "subtle changes" that aren't laid out in the
changelogs. I agree with Lorenzo that these changelogs are incomplete.

-- 
~Gregory


