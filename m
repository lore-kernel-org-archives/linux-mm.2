Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00804606A32D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=XV2YNuRz
Received: by kanga.kvack.org (Postfix)
	id BC2926B05C6; Fri, 18 Dec 2026 13:01:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B72CD6B05C7; Fri, 18 Dec 2026 13:01:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A3A9B6B05C9; Fri, 18 Dec 2026 13:01:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 769E96B05C6
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:01:32 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E0A73A8638
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:01:31 +0000 (UTC)
X-FDA: 85557871182.03.F071379
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	by imf20.hostedemail.com (Postfix) with ESMTP id D5DC31C001D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:01:29 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=XV2YNuRz;
	dmarc=none;
	spf=pass (imf20.hostedemail.com: domain of gourry@gourry.net designates 209.85.221.177 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797616890;
	b=VZeeN363NLdOJ0JsTsn37uYNGbnVG3Q5BzF7xZ33nhxNVhmK0gwqgCfsBvREMowRtmQvF/
	C1eRg6ZoARzPLeV7u/aAjr4/dDyRBbUOdSxB3sy5GSMQSI1srsgIJ7RFq83O6sY3oH+EHk
	Abklk/uU2PxVegy6aq4PB8kcfRxys6E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797616890;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xBpEiYBFuqw7Vt8WUlklQKMw8tobzHGpjDI5Vhh+qhM=;
	b=1LNDPVaCiOt5fyREViAym8T4/eOrl1iKmg9f48uHQsnKNEo7L/otjnXy97TLR06kF4GeMi
	6TypU3ic1b9wwdW/0ePp6BWsLQdWNDraeWVZ+JYK6nuXvGGIb4e6JPRUiU0xnXz5nHdH2q
	ygU/l0xLShsw0PI9LD9t+p9bvp+d6Bs=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=XV2YNuRz;
	dmarc=none;
	spf=pass (imf20.hostedemail.com: domain of gourry@gourry.net designates 209.85.221.177 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f0389a4086so1346764e0c.1
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797616889; x=1798221689; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xBpEiYBFuqw7Vt8WUlklQKMw8tobzHGpjDI5Vhh+qhM=;
        b=XV2YNuRzEq4kjfpOeS7clmHGb6BZdciMfi8EPG0DH1cPPXo42TFZHnjd6Ww3kr1zLK
         JcHbwAXtBnFwTSd17ufN3TicWz9PW8ZGI7mmr6CcBZEdxhPraRQatSB3CNVDe3uRaU83
         JXPOTnWntkCX0meVoDJKaKxYURUBjfK134x9D06SP8VKpDLmZMY+F+kZBdEHx15YNwOE
         WGFcwIUrNrldM1AgA+gDXvFmQCf9uPdf5lhzOEFXX8WMJElmPzRGZQH5Ncs3SDC46oXK
         2m8+jZrS+jDo4CEL4pNxG63GLsu2H8ivco2Ky9Jr7TMDtPG5uZAmht4CP+r6X//zBE8d
         mqZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616889; x=1798221689;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xBpEiYBFuqw7Vt8WUlklQKMw8tobzHGpjDI5Vhh+qhM=;
        b=TZJP3eProAwVvuEyo08QAtyDVRqb7O/AdJ3MLahRPOReKw/QSYdXoTiOfML8eS1S0A
         ZqmG9re/C8gajpnMIsIGBvlDnyleu6SfFyRZZFmGX4bdffe8y0Vz2eJ90wgWdLbulDTm
         1AZfrE2wBbBWvCjvsi2de9EXOg7PzHprZ06xvtewbvUG/qaU2E94LMcTvTFma+Y4ms0g
         0gP8Lj5gdp/4Wij/DbRVX6LcWnLhTchDId7C93hyEyR6yOO0fjupf6ZDZkRTtizPrRLy
         pDQFLOgrZ4bJbJjFd8ZXYkQXjIifwbnyEF/YBQ9+KMGz2kCeXCJzTijqCHoYV2hObOu2
         3efQ==
X-Forwarded-Encrypted: i=1; AL+hErHJA2xF55H+hD2kYOGyoR77B38RoHuKa18WpCjkVVqht0V4SFtx9VqrMsGNjPjcIPlYh0BgiyrrAQ==@kvack.org
X-Gm-Message-State: AB4q+uFkS6nOK4Z06MzTcOnsyoSnYHsfFckzpaIwOW4TQY+5kHMff/T6
	WOVYKgqTcdZe02F8lZDcabPK4jdx6/JRA3zVPYOkNPZRgM+hdMZq/o7D5srS1+9LaBY=
X-Gm-Gg: AZFdTZfDXY41N4tl2T1QcoCSuNF96YF6DKnL7QVst+RjQclGJLi8HKrWUzwI0PJIGrw
	v/H98o18wSxI5hXpAxXBkgjCP5gLu7plxlJj+ZL2MUmebnyz5uuI+c08kzOgvQpgb1meyC+d1Om
	Fa2uZKVPXDuEyhvWiL7Eik76zq4Rtye47rCwe+Da31LPhrm4FFZKZTvpJGI4ykBII//kMO6kexi
	hssG0KjlEoeoV3Mn4wdR0p337hgbQO1twW5oKydXL420lqWoRr0ZFCCAcJ6mml0rp5IeoylwahF
	+oZbQZvdbRj85BpvoybdWBwqcZ1b12bWIwEzTA2GxRcDMZg5ng/CXILpJzwD9kGRHHUQHRDmZvz
	8JbyhUMHnPBvTOGKkpRvb2IfKVSULdzead9HAesOfBLY1zlHn1qykzdWUUGDE4bEdmVnj9lsRjx
	4gZ0yqyNm5WpFEASGJPYJyH1XsadGtGzVj3OP8MHgE8/9dLpERUDm5m/Pp66xjdjU4g9bBQufVq
	7SXI6LE3bljsorHFHedOcXFxChAZN0Av/h9h1Ekct1t8qvTuShhWeA7REeASCvJz6Y43QWcm0td
	qKFtlZlqHfuQqI/DiUhJkg3BIS8v0zNbbbnKpITQm8mV8eVFLBNV7F3V/y7HzpLOm0AYBuXGlpM
	M7ehXWu24Nk5JE7BU0u1vkXepTNI=
X-Received: by 2002:a05:6122:181b:b0:5ef:ce10:db6d with SMTP id 71dfb90a1353d-5f1bfb40dd6mr3115372e0c.6.1797616888800;
        Fri, 18 Dec 2026 10:01:28 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435824798sm74819696d6.32.2026.12.18.10.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:01:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH 06/14] cxl/cram: trim freed pages through page
 reporting
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Arun George <arun.george@samsung.com>
Cc: linux-cxl@vger.kernel.org, linux-mm@kvack.org, gourry@gourry.net, 
 jic23@kernel.org, dave@stgolabs.net, david@kernel.org, ljs@kernel.org, 
 arungeorge05@gmail.com, vickey.nitt@gmail.com, gost.dev@samsung.com, 
 Vikash Kumar <vikash.k5@samsung.com>
In-Reply-To: <20261217175353.3734845-7-arun.george@samsung.com>
References: <20261217175353.3734845-1-arun.george@samsung.com>
 <CGME20261217100658epcas5p4f578c84b1f8bd82edd0f3135dad0551e@epcas5p4.samsung.com>
 <20261217175353.3734845-7-arun.george@samsung.com>
Date: Fri, 18 Dec 2026 13:01:27 -0500
Message-Id: <179761688786.3888756.12155604319022545614.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Stat-Signature: 94fummhrhsq41it3158i71e6kuqbxyrm
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D5DC31C001D
X-HE-Tag: 1797616889-580499
X-HE-Meta: U2FsdGVkX18AtcEhV6zP9ftEUTX2iXa3X5KTW8DQ1KNPHtWwzTImqxZSZI13qG7ZTgfGe2mcgSeiyeRpsJWa20atw7nvm0kcKeaDZEgHILL/n+L0YWFwQNhu7cI2Tji91ho+rXBoQhFFUCE/iNXBAQwSflJmEjHyCNZEyNXriJTDyuLU1xKa3xjMw0k+FgvHAKkSifXfmnsMuOHDtJhFxQkwIr+nbNSroXuWrEQNbWI9edEUB3Mc5uk7bl3kHLKs6t9AF8OdAju2XUXabXuUO3ro5+Gt0s5YOFIqe1qF7eeP3JWYaUlHjMDZsMDx/AsgbhlZH5R9rtvdJHpisFowXR+KcGnRajhCtYPuAbWJafVLcb0liqT05Vpg4dcFW4mVlrmXR2qPB5/9pLYC8xumMJgwZ/O+8Fl0LyFyuYma9NysH+KzZnLfOlBBvXrkinDr4NF6C9i/6o+Pqc4Cgqi7lDIgOQPWN/6JWaQobqTfY2tgZ+DRfxCw65wl1Esl4G59NibCSFAfk7+5zIw8LpO08yq5eJYqrVaiCedShEmcwTMMvlMkkZwUHH71fCVZPDJONiPdyP69yajvpprd45hILX5IdtQ4J7MP/RSf9UuHNGWnh3m8uq1yTZNu5SdoTxx7FiXpLo2YpXBl/JBK5gmQNoegnMIrP2YaNDje/FKJDuXT0NkXFyrLjOBjM5uKBx0NF9vyhdH1KJGMD2HBYftQYAaRpNZ5JEyUyaCi3Q6eL4fDOMNhw+9Xbp9CN2eKYNDyUBmO6z4cJv/jWxQAh+kip3M5/TRUS93ehSTJIRQh7Rpl+yyYuSJMjZBNlMGvnIMDYvVtvHXWlwC/5eK2+LxlDK9mjxKD7Jp58F/xbcfiVKxryTs+YyMdygX/lHDwID1cOUsvv68WpATa2YFUZPtHJQZWLf6rXU0QgK2FT+nk6KZO6kxKUGOahLOJ+HAhpwdmVb+i9ntoiZbrnMAGana
 158sLOnS
 ubAQv5lK0i3KNPFPX6BPO+qThkb3psril8TBcT0JrR1TCSuYLU4QQbNV5jhiQ8tkqz/Tt6BsYWP4BYv7NmlWD35/HepDMfNR/CjsAKGcPBisxQyWMHhUhJRQiycV9cCL1T7jUcNfgfyg5vxoYhdCpd6G2c9KVct5CGkwUmIoIDt2ojOEFZitrgkD3actt63pfscEEL73HEa3hVx1XDw1T+vBD14K8zS3WT3ywWluhY751EG7RBZMx7cd8wlBl44qg2arLIlrJr5kqKf5ZeruA2NiN+iWuJv9vMsVrl1g/8O1B3IWT5ITmaq4s3VgxCOfzUGWafm3kJuB3aXZOXVL6H3swNQ5Z9jO5uyx6qUkqtfwCnZG6o9TkJqH5a+XnZi92BuXu6YqqSS7SJm0wIqcZoa9SvcmiOyyBJpn8YMBkbgZqfsRefkckZdgNzkasQamBx1yw1soistrs6VdLBewz7hGISJ/GnMFpVoZHjEANstqkoOcw94WK2uQk/4sqshGuCp4sSEUHDnRtQAJUYK/uDXaMNYhqJL/0+pRcpLmm4hcw3N8AU1emVmcw2OpdS4XcQivs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +
> +/**
> + * collect_node_free_blocks() - hold free blocks out of a node
> + * @nid: node to draw from
> + * @blocks: output array
> + * @max_blocks: capacity of @blocks
> + * @nr_pages: out, total pages held
> + *
> + * Return: number of blocks held, 0 if none.
> + */
> +int collect_node_free_blocks(int nid, struct node_free_block *blocks,
> +			     unsigned int max_blocks,
> +			     unsigned long *nr_pages)
> +{
> +	struct zone *zone;
> +	unsigned long pages = 0;
> +	unsigned int n = 0;
> +
> +	*nr_pages = 0;
> +	if (!max_blocks)
> +		return 0;
> +
> +	for_each_populated_zone(zone) {
> +		unsigned long flags;
> +		unsigned int order, mt;
> +
> +		if (zone_to_nid(zone) != nid)
> +			continue;
> +
> +		spin_lock_irqsave(&zone->lock, flags);
> +		/* High orders first: one order-10 block covers 1024 pages. */
> +		for (order = NR_PAGE_ORDERS; order-- > 0; ) {
> +			struct free_area *area = &zone->free_area[order];
> +
> +			/* pcp migratypes only: skip HIGHATOMIC and ISOLATE. */
> +			for (mt = 0; mt < MIGRATE_PCPTYPES; mt++) {
> +				struct page *page;
> +
> +				page = get_page_from_free_area(area, mt);
> +				while (page && n < max_blocks) {
> +					del_page_from_free_list(page, zone,
> +								order, mt);
> +					blocks[n].page = page;
> +					blocks[n].order = order;
> +					n++;
> +					pages += 1UL << order;
> +					page = get_page_from_free_area(area,
> +								       mt);
> +				}
> +				if (n >= max_blocks)
> +					break;
> +			}
> +			if (n >= max_blocks)
> +				break;
> +		}
> +		spin_unlock_irqrestore(&zone->lock, flags);
> +
> +		if (n >= max_blocks)
> +			break;
> +	}
> +
> +	*nr_pages = pages;
> +	return n;
> +}
> +EXPORT_SYMBOL_GPL(collect_node_free_blocks);

I think my preference would be to re-use Free Page Reporting and
mm/balloon.c rather than implement something like this.  Similarly
i think it would be better for a core service to implement this
so it's interface is general rather than driven by one particular
driver design.

Much to talk about here.

-- 
Gregory Price (Meta) <gourry@gourry.net>

