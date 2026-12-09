Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96A0D606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfwOIkaO
Received: by kanga.kvack.org (Postfix)
	id 66E366B05BF; Wed,  9 Dec 2026 11:27:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 61E136B05C0; Wed,  9 Dec 2026 11:27:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 533746B05C1; Wed,  9 Dec 2026 11:27:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 240956B05BF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:27:17 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A62891C2216
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:27:15 +0000 (UTC)
X-FDA: 85524974430.04.F5ADCEB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id 0D2118001C
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:27:13 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NfwOIkaO;
	spf=pass (imf02.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796833634;
	b=EKYsmVpnCghXqtpiSzsLJrUAFhqy7/ies9ZT1feBvnbvRSspzWNOJva+972Ga6nhyDmuhY
	KcVuzjw7Ez9F3OCmfKuf3hbHM9H/Hk1mSXrvksBqjPwivag3z8Bwh2e1tT9nZkgX1gM/O3
	mItnFm8J8gXEV6kx1Q7D2XS6ktMsqKA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796833634;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mzipuplrs38thMUwZjWAhItlyPRocIXx303+om78w+I=;
	b=KpqMOt6xZUw41c5WgDKKoB/XyZfKUriLl95IZSrvvjAGcDEXM1wUBwIzr/lXFozeaNrebM
	7EDv1rzHP3lgadM2wO060zwc1hWGc4+Touh9qJ8mqiQyTEVTEXQYh+Dx2A+98wsNnt4A8l
	KlZwZlmi6n/WcbHMlC53L1Ff71o3jfg=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NfwOIkaO;
	spf=pass (imf02.hostedemail.com: domain of harry@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=harry@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45ECE403FF;
	Wed,  9 Dec 2026 16:27:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3CE01F00936;
	Wed,  9 Dec 2026 16:27:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833633;
	bh=mzipuplrs38thMUwZjWAhItlyPRocIXx303+om78w+I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NfwOIkaO1La1zY320qHuCZto0hM7265N6ZfqnTfVzHdJoZp8J4GgzkMDWqlwaZOj/
	 fBddRKvSseXA+kp4vWtGM4NEDDepAfWBzpoTPxFdVNHYdGXqRqtogFZlgxrnO7HHS3
	 TaTlbmKoc5r8fhMkoAAfr229mqBj27fhGSxoEAjPCLY2B2PoZY7L1ZgKhZQBlay0mh
	 gvKg//Uyc/afkJI0jBOWsGdFD08ObEk3sSFNnzpWgMQYBqofexIRWfmdEHhmsBs9pZ
	 37DbRw5x2m1UQbqtsAfvTwGhF5ni+OFM0pARIAnLvDfUEkqP41uwFV/XxSxnYHV+ZC
	 YTmmggTFfXRSQ==
Date: Wed, 9 Dec 2026 16:27:11 +0000
From: Harry Yoo <harry@kernel.org>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, Dev Jain <dev.jain@arm.com>, 
	Rik van Riel <riel@surriel.com>, Qi Wu <shijing.wuqi@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Mel Gorman <mgorman@techsingularity.net>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Subject: Re: [PATCH 3/4] mm: page_alloc: move change_pageblock_range() up
Message-ID: <axmBUrT2oLW20n3v@thinkstation>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-4-kas@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207182441.2810512-4-kas@kernel.org>
X-Stat-Signature: zx6jcpiymnqhfnig7wsah67djz484k65
X-Rspam-User:
X-Rspamd-Queue-Id: 0D2118001C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796833633-829194
X-HE-Meta: U2FsdGVkX19xCT/gmE9XnPOk+xGeub1BlB4HHirN0HDbI/ELbz2rj5A4Z+/ohk35Ugjjn0k4JMF9iN+0GlpXZmeoBHRxm8gRrYK6wT3Ld4n6IbZncL4PZdejvBF39Y9rCR+C70qNKR8pVszuqEK99Dp3OHAVK+hXOC+POAdPwLbn4fnTuRCezHUmfGvGIJSxVBC9Lim9jTBMB1trYlDPGvR3FcK9mv9Gs7zKIRHis7wpFWhqlEwCdTwiRuai9FXvS/rjkOtOKJjlFpIYyOlqezX9vtOXqAVdKJ4hP6jEI/WWx1jiaf2S93K0eRa6uFYbNeXI+0VRxub+VDOlXy86KjAx4mqPj7ixiM5yTYmmRPYaFrpC9eRSrGQXvHVFmEPmjXL1y2HePvY8uW/+7VmhISJIfy1kSUCDPbDq8XpvyOOlxBB8srzLkwIBM9hN1hnRkMEubyYZ/adJS85dKash1Hl744qRfUmg3OwRreOi9ufhKzXjY9kurAFP1eg80ANkP+g8bhU1MmUT45eLkRMcqXUPBaeZerZ7brGgaPxPUqkzrpJtI8iUfks7nsQf7LofAOehWrz8H9JYXtyy21yORt8+Ny1YkUDoYe5vXd8gRFsukLsjQHKg9ggnRagUUvP7aVSR5EOkQydpmP73Ve/1NudQQChRGQIAGUlalLydvsU6yxRp/2M6f2zAsG/NufVqadzXK+XpvfG97cNGo3XLnz8LGlAKmc+TwW6yw4K4Xl1c8BvbJIqhQKmDZpJUUTXEjFO/kQa30aRHigXoz0qRRx3E2oF8SRjeuA9sonF0gdJkqHOeuG9V7XT0joCG308PRQMz68a2YrUN0da/wUflJo4rbGB9jfNwnsTCRnvv1y96HAZyNVmqPYvlj0pTRGkIcE4PT1rtS+5CU3PRWT6eTHu1C25qIcelbru+RwzHMhO0SxVy79MEyFTC2XYJl61p1HbNWBd6m+UsewX1g43
 8f8T36gc
 7JVIHXuHDKaBQJe5O1lYEabIhRQE5r5VRp+02fT1oe6M9uGBH/tgWCRAA7eBPHJvSfzq64DZhWSK1kWy5XvwNh6Wvzu95Sq/PnAy7P8vlmLgFde3FvXAjGNmsg2gnKbuVFyqWGwJECJ7yyOnLvYK4otSCJmf0a0FnqO6aIMJd6VD8t9KwwYsvpmrCz6ZpPohiWk8ZRMGgkssVurjd1hnFPK5toXNJhdG7TkUPZu23WDYL8r8wgOhhDEw3rygTBWAT78jLev5SkKakriHNErl2EDoWX3ZLdqUztge9LHwrVdUXnArPcckCdWeoXLll9EreReHGaYPOGGVftNVIQjleNyPmt57DOZpzuhSWBEkR3XsKSzKFu4nq8BciW8XdnvolVsGUpCoR7tJUC9xNQ2d7Cksm+2xgWE5qKTRkjDm4wL9HT1Q1QSSXUhnmRMj+ddo3XhIK9ih/uGRgnel0p7TMnE73mEbpURI1ZZoCih1GpQUp6lKKDjfiZKSS1AtZ5Y0IhHxSvEBWjsqp/Ej0aVUwViGVPynbHoMsV2L0MXU5tJxaMyY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 10:24:38AM -0800, Kiryl Shutsemau (Meta) wrote:
> Move change_pageblock_range() next to set_pageblock_migratetype(), above
> compaction_capture().  No functional change.
> 
> Preparation for converting a whole block taken by compaction_capture().
> 
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

