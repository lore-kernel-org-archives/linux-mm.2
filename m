Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A9FD606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 03:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FZ8FgDST
Received: by kanga.kvack.org (Postfix)
	id DAE0E6B00EF; Thu,  3 Dec 2026 22:49:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D85E06B05B3; Thu,  3 Dec 2026 22:49:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CC86B6B05B4; Thu,  3 Dec 2026 22:49:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 95F4A6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:49:16 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B577C40254
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:49:15 +0000 (UTC)
X-FDA: 85504920270.18.314B160
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	by imf25.hostedemail.com (Postfix) with ESMTP id D8DF5A000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:49:13 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=FZ8FgDST;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf25.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.180 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796356154;
	b=BHwbzhhUYfZpCcK/mgq6YkGJJkD7+EY6xk9SjJ+i4ABg1d7gXBEnG6txHAAPixfDh1suQn
	g/cE/Sui4bC2I4LGb/ulYyBUROwIU3m33AtO8+eDkzh5YKohZ7hgDMa7NcORSEguMg5GE7
	ilAHNMgJ4DYPIsDXzCBB7xxQ27S1FsY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796356154;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=K62Whgpi51LYmf5zKD/VcS1swZB/JClrE1WqLYM63h4=;
	b=UwBYQXMoJ9vYrD3OgQq9Lb+sgz7YAy/6xa+F/iqPh38xGgaHBR5Wcf1KtWqLP3kkqmPI6Z
	mcaagYjzuzsUypj6UN/5TCTBK2I+tXhSibP3d9IWfrZ60Yghe1dZURGvyktWIQs493dGgc
	IKED02xXSGj7LbLZhLXJTTrTOGuoppY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=FZ8FgDST;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf25.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.180 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so825988eec.0
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 19:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796356152; x=1796960952; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K62Whgpi51LYmf5zKD/VcS1swZB/JClrE1WqLYM63h4=;
        b=FZ8FgDSTV9hEg731CbARYplAALIQQ4cn2e2Ta9T2GlR07Q6lkE9Sup2yGJ2gn6yhv2
         Xc21J8wcTQR4MSCKM6cd08gXH5FdzyI/8RS7y0Hnd07eBXHA0W+2RbWg6zwLj1IIllyW
         xbf5g5HoOh/jz3k/fDdSpNZOXEFZJLLZswvmo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356152; x=1796960952;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K62Whgpi51LYmf5zKD/VcS1swZB/JClrE1WqLYM63h4=;
        b=Zl7fzJZ6T3UVqoMmdthk/0TWM+GaNW80pH3jtTqgX5dpOBTtIGEAfeN1QyrmKZ9ao2
         Bj+fDkk6GUVlwjHWYffSVx5JO5bK7ZmjAB7yDe6crD/U0T0DyPJWX4AJFdh1CSvEA6u2
         ezfS8MZ5aEqJA8Y+7ZGxOPJ6othgLrfNSEUhBUjUlq90DhczClibfnXC2Lvn6AeV+K6d
         BzrRuGCFOOvqOeMibhQY3FN0XfHxpc5Cq/Vhlv0/Qr8TSePmg+zYVDDT7oRcDAbQmflk
         3i9T4o82TfRnRf9mxNSxZRysUjlFlJBdIhOiiv+NowTdjonm2ni513OAVV7vliPB7BSp
         HszQ==
X-Forwarded-Encrypted: i=1; AL+hErGtq0YqW5e1LTsrfEXhzib7FklIPbepQZuyN8ALvpNxTIS1QwvFvGvP1wDzMLkBEUkL/0ltYauCbA==@kvack.org
X-Gm-Message-State: APuU4Z/8+gN6q4qD/kBFsCXOgYJ2fxxKMN8hHrZhhRIwboFGMIADKO+v
	sh4vP1AtE2rsMcxifJlSxpmIHMb1Q7zxKOrtfrtQQdrhVs42XauueRbqbh72Yp/ZwQ==
X-Gm-Gg: AZFdTZfRLvjbwOjlI+MjrimUOyicJmLA56WOEYFK6WzvI5vg8ByFd/D5Lf5GTN0/0yk
	1ZRnZl3pdGcZmYt1tXoXX48B50IMrW06K6bA5QkmJMb2+bL7QQxbvARMeVXuZ1VWSWSkrHUcajc
	u0AI396h0LInumlQ4tZYdprUy4NTPsr8xDBcyL+umA0rQBuQeWPy6n6eaFTBRjxpCEu+nmv7+1S
	MyFIeYstxzFBiTp8xlb+d9n1vPqVn3xUwwsHVTjTCZGRJB/w9UcRwXYJ0KTkBnPC/hE2CPCeCJa
	Srq2HzUfKE7YiGquaB36d+LIUzcsyv8Ryyn9U4550nTdpI5+Gqz191xOGzqbieuqyGX4hD4Rh7r
	D2A5CxBaIC0hCpfTAGB1ZH/BwjO2XJZ8R1ro2VtIi6NQVKb0xI0JdO4wljYmyZzV0PR5rU2997V
	Ks4Ow3zxICBbfTpeFqzHqbLnFdvj8KTl1XJGMXrL0bQLoru7VbuN8xQlHLyAjP0o2J0gdQHU+y/
	fOT2asrlmHbo96Gxps2VDfFhnnNqB/uRMhtUbP3TWOEB4NwnvOOvJO43GS0uHbTHlX8fVF5PfQv
	4r4A6N4xo5HLyEXkNFjvr14T1kE2tw8Mg5zQM+c/PTz5p7QravU5I9w0ojdX3FX8H5kM
X-Received: by 2002:a05:693c:69d8:b0:376:6aea:ab with SMTP id 5a478bee46e88-38751fca9b8mr878650eec.3.1796356152417;
        Thu, 03 Dec 2026 19:49:12 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b1d8:8dc2:95bf:66b9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm2487221eec.27.2026.12.03.19.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:49:11 -0800 (PST)
Date: Fri, 4 Dec 2026 12:49:07 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Xueyuan Chen <xueyuan.chen21@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH 0/4] zsmalloc: replace shrinker with deferred
 compaction
Message-ID: <axI3n-HQ6vKxRmII@google.com>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
 <179635291992.1911544.5833379956441668587.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179635291992.1911544.5833379956441668587.b4-reply@b4>
X-Stat-Signature: nu5wxwdgnsrksx44go7z8m55godk15i6
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D8DF5A000E
X-HE-Tag: 1796356153-53156
X-HE-Meta: U2FsdGVkX18QbA2ST4g3+z+34D6ejL3BsP6+gO6o2R81iqk4PsDCIgphKTeuRLfqTAyTmSY5Bef6TsQUQs3AMqZv2ZtPs2ltOeinoB+01KmXenDUGQGXl9j7gZUCwWnAb+DSvm4fkK1AFnlMDzaTolZbbJXepGfPnxKE4f8I9dDUKN9MfvlU7q1YSHpUHbkITdGTWekVfcy2cXOtYHTkQTt0wuEG6Y3x/rOpXFCqY8APhx2ggcvEUqhBHhBAyI76uE63cGDH0dSXqa+tg/qnKbuFnpf/w0MFvqPWaoG4zaeAHzs4EvRCxVttIG2T2zI74Gr/BHjE+eHEUgAClE1H/1yRN8efEXdBKO4bX0vRnzoMKJXDpdPnY4axA77mm/6fNVL8sqwU6amWvrOtC1s5CU0GfcyJgq/9Cdog+EtCmLRfsdZlZYMxWsnTwfrSrg11uaMMsDENMk4MtBKE0J/FYWNlVW4BtWcGJ2/tOgOayBs/WZt7/KBASqrX+jXoNxY6WwUp5C7o2d/y4FyJKKxkbU21yJQRtCoySKqdxziYGy5exboM8VwQfj8ay8DOKDo0PLI85v1FfczqIup/WQSZAqqgsuOTFyESkw4j8oAyJS4ghY4x2ok15MeIt0SaAEKTaZcMJRhgAqFsWOMhJ1PyDVv8p/zQvR8yRmx85phI56G0O5VLA3/IMW8uHJyeT/DHYTc4kBi/Re9Khe/0aCZMvsKbtfCspHYqJJczwzF4rThNrDoRRcDSS6I2v5LO1fzJYETHAualxg4T1vPPt7AOu5EGA/UDHbcDjrNes53aRaIueD8KbrLprkhmBWMhHz/OtTeg8ZaTRaYxbBkdrKfpI2HSQ93Uwz5kplry+wryw71XPM6PGNzn1uca2Aq7wGSAe/wnktoOv7wewVn/egCU7gyCKCxvupaeWe67NOVtGZRMfJ998yCnwczon9obvF/UPZPZpNQFhjg9NCk+7CU
 XlbwCzHO
 Phyl6iNy6LdztGA1U3wTDHlntoopf6A5Za8avyD/mKCxt8BOXcUu1yzPW1U0mPJSE1SzQv2rkmj6jB/G6QOuL+Axx4/FAG40d0PTBOsYZM44qBAJFsiuIj663PHlg90CzL315B46g6H8v+RaR2m91qlbu0c7ozkKwA+jlYpFYMPD4UbMvigkZOw6VWVN7jlJH+M2AAiKMXRz/C6FoFN2DzVzmfU7vkp88GU94sylRslIhILZW7JloZU4WC7y9QuaYcjvww/P6Qmb9WjT4yVX7wtok9hEk5gQbdD+d8GPJC/CIzhXxnwwj2lKkg5ijq9PIhIRtJWHET5i0eqN9cPgwgDQ9sRTqbIUSY6JUtFcte0et1fFlaFKHb5JHCoLbNKpkEDmCYKa7Ga6FgkJ91O4xBkU42U3RjtS452zL2xZLGXygjrdt2QnWQZY2y0N/1cjn8P81wlj3V5X/39HSWcS81jmv17cxwss9iudCgrFcMWFwww4unl4e50YVfUvf4z62E96zoN8Oyd0OpJ00ELvvkrLFzwpk2RMe5tNwfOGxVs5zJTBQJXwS8RT5GqD9B5SAWgqFEDpmSaxwRFdx3zgAhyRLyBgSKCJfy2H7fnmn3ITyy7Thu3z3h3vyH/oscsMPItVnAEsjREnXV9n7isOukEyCqQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/04 10:55), Xueyuan Chen wrote:
> On 2026-12-03 19:13 +0900, Sergey Senozhatsky wrote:
> > This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> > Pixel 6 fragmentation numbers [2].
> > 
> > Removing the shrinker avoids mid-swap compaction stalls, but without
> > any automatic compaction we risk regressing memory footprint on systems
> > that do not run a userspace compaction daemon, and on systems that do
> > proactive swap-out without hitting memory pressure (no shrinker
> > triggers).
> > 
> > Replace shrinker callbacks (now removed) with deferred threshold-based
> > compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> > configure or disable it).
> 
> Hi Sergey,
> 
> I wonder if we could also consider cross-class reuse to reduce the
> need for compaction.
> 
> In my Pixel 6 Pro workload, I observed that the 2048-byte class
> grew by 3.5 MiB within a 2-second window while other size classes
> had about 125 MiB of compactable memory.
> 
> When a class runs out of free objects, could we try allocating from
> an existing zspage in a slightly larger class before allocating
> a new zspage?
> 
> This would introduce some internal fragmentation, but might reduce
> physical page allocations and object migration during compaction,
> without changing the existing zspage layout or the allocation fast
> path.
> 
> What do you think about this trade-off?

That idea did pop-up sometime in 2015-2017, but we were never sure
about it.  Borrowing free space from a higher size class comes with
higher object padding overhead, potentially, so we never explored
it in depth.  This kind of changes zsmalloc design, from being slab-like
to managing free spaces.

