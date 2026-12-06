Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95B09606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 03:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=oBXLgmm9
Received: by kanga.kvack.org (Postfix)
	id 4DC686B05B2; Sat,  5 Dec 2026 22:20:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4B4A06B05B3; Sat,  5 Dec 2026 22:20:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 37BFB6B05B4; Sat,  5 Dec 2026 22:20:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id F057F6B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 22:20:13 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6D9CD14035A
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:20:13 +0000 (UTC)
X-FDA: 85512104706.08.D5F3A2A
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	by imf22.hostedemail.com (Postfix) with ESMTP id 80FC3C0002
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:20:11 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=oBXLgmm9;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796527211;
	b=M4LIT4jWxHQWOB29ypzlut024zDv7fLhP70aidB4CjcKTEEXCL6t4wgTgUW4ZCi2hytaUu
	jpJ1j4aL+holwbxiWIKr8i0Yor/lDOWHPbxhNluguj0hcnt3OZd+uA6U5TEj503ocyspam
	OzjUfCnKR8Iknjw5mPMD/5WnsQnzOzI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796527211;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NVSZlZ8gidL6PLiJa/Ku9Yby+gp5B0RkIl+tXohyPzs=;
	b=YesNQaRmkHRM3omMEi9dCZoWzz4wa+jWkoukaJHXZlZjDwLrYUIy0vjj62qv6R7q8XTgtC
	N/kT/VcGykrIurL/Mn00jCDKQKRNz/4TxYp+hyVezkCav1s8l4dPI8ghFacRRnCkwvykrB
	aWbNL5Ejo14yKfam4IgQ/dRvPsPJlTw=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=oBXLgmm9;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.171 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b30cbfa628so12905297b3.0
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 19:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796527210; x=1797132010; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NVSZlZ8gidL6PLiJa/Ku9Yby+gp5B0RkIl+tXohyPzs=;
        b=oBXLgmm9gtCxP+jF47xzfGgc1o7QnKr5C+fbjaFCgzTOMwitQp108hcij0Tdu+xirj
         3X2b9zKozIJYEri0OygUdIkXwLtQu7oevT4bWLmZ3gWKBTYMhx8NVFHfQRskrX8h5+a/
         mZxPq9lLkpeU/5xfhKK1GhUWaDeYHveZYTOcU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796527210; x=1797132010;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NVSZlZ8gidL6PLiJa/Ku9Yby+gp5B0RkIl+tXohyPzs=;
        b=MUMjCkufl7Fr1ebG7rtSLrNuaS12xzKrdeEhRpB2dFNZ3psIF0IvuH/oaQL5JpckVJ
         II7de7K+wUNkYh3ZvJ6ecAV5vt0JMaHFQ05ttjAZ15K5HwTVbxDf1QDfzgvN3feGTWWH
         fb8V7kfJcXtXhLzLfnnM7blQe+XkrTnssHCeWMVozVXWNh30vzDcMMI3xt4UqMiG7tTf
         q+CIXjrr1u3eJD/OjGy4wz3Dc53ehn9GEsmdMsyWK5lv0G7F3UIc2Fhb0PNuow+ZBPWw
         FmcJd52Dabs9rkiGJZ/g6TTa6MgoO0CnebyRNsF6tZHOegv5eB8W09M1dO/i4kvVr0Xm
         woGg==
X-Forwarded-Encrypted: i=1; AL+hErFOp5AHxZkASWM1N4alebzvdQvsfIt8NrbBE3EssuyU4CYMuGkofj+enW0uvE8uTv17V4PhTtOFNA==@kvack.org
X-Gm-Message-State: AB4q+uHYfcw4KXtEOvJbGtGZ8BNgE249qFFZvzx6jQcdpxezURxIc2TC
	2/A/WDp7MI/2HCRci4bk5YdHLCNcflpil3MEaJho+PqsEhQUHOaroseKuIVjaaHP9glFbGF0wbc
	gM7wpB5+NUmaDpLbkNg==
X-Gm-Gg: AZFdTZc1no0FIqIOTPlMKW1nVoiOOnk2vOSDtnYJgXFj4FHveDBPWrF9+xE+7PA6Ii8
	xshQAIEh7oLvJM990urs0ZuLa3hC/ZFHSnRnPZHumYE2XHYGbV1ED7cZaTi0pVXa8f6lSfFTXWp
	CFOnPxc/LlOT5Zhi9FMKEs/Dx01mLQmI/Ybw1IuXRHgt9mmFqk15aDHUvHWXVJIoAJa2dMu1BAf
	bO0iibTH+ibitgWOOZJ0wkagE/KGlOqGwzFQha52PtyeVizgKw0T0oawqu9hGvZBxKTN2LNeSIn
	8rxC+4i8p9JJTBSHNzhoaWi6sWEdAElmapJR798d05sOQOf0oLsdcHRifTAd1G7VyHfvHvz6G3z
	wqo3OpoDISQ47MGgEBcwJgrZqptMv9zuikkpvbzy8xigu5duRDtQizc3EqDntmDqZyeLeE4pqgE
	iTr/KQbordK7GWz5/6j3iJCw95jWYjo/gDqGegYSzYvAgETCaNc6EuwxWsF2DBlOUPVtiKkLITq
	JKLhPIRmystLPilQdAZLV+wT3cX4g3ohzYz4AJq32+5Wyvh/xMW0yBmJGsBeckMFcQKEOeJEN62
	hgK/VpvsytO5XONjA1So71atrvVZwi1WfMGQX2UteYhzDcvAM81oz4bKxdv33jGRTlaQYY0Q9Iu
	hpxXdKdi2Ad706n8JJnUDmqF7bqHVbGcA2017clEBKt8YRa2XHP8E6Y9a0dOzToqN53d5kcn+aR
	RupTHOmLgR3MulAFCXjZ2afhIJHDXC8uNAgm+jnKQf3MrOmOoBJRKsh9C3NIKOuOgMzvT6nIPPG
	UT9ZXt3lSdGbEQKU6pWSc0=
X-Received: by 2002:a05:690c:2612:b0:8b5:6e9:217a with SMTP id 00721157ae682-8b660d4fb59mr34435887b3.31.1796527210575;
        Sat, 05 Dec 2026 19:20:10 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6f9873297sm10395807b3.41.2026.12.05.19.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:20:09 -0800 (PST)
Date: Sat, 05 Dec 2026 19:20:06 -0800
From: Chris Down <chris@chrisdown.name>
To: Joanne Koong <joannelkoong@gmail.com>
Cc: akpm@linux-foundation.org, david@kernel.org, yosry@kernel.org,
	mkoutny@suse.com, shakeel.butt@linux.dev, hannes@cmpxchg.org,
	mhocko@kernel.org, roman.gushchin@linux.dev, muchun.song@linux.dev,
	nphamcs@gmail.com, chengming.zhou@linux.dev, sj@kernel.org, ljs@kernel.org,
	linux-mm@kvack.org, cgroups@vger.kernel.org, damon@lists.linux.dev
Subject: Re: [PATCH v3 3/4] mm: workingset: skip the root memcg flush in
	workingset_test_recent()
In-Reply-To: <CAJnrk1Y+QpbFhA7NZQYu_enEa9d_dp5ySL=oegeEn4SkkGE_HQ@mail.gmail.com>
References: <20261114002822.1043378-1-joannelkoong@gmail.com>
	<20261114002822.1043378-4-joannelkoong@gmail.com>
	<avvhF41RlOQSYFq6@chrisdown.name>
	<CAJnrk1Y+QpbFhA7NZQYu_enEa9d_dp5ySL=oegeEn4SkkGE_HQ@mail.gmail.com>
Message-ID: <axTUZhf4OQp9Q5uY@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 80FC3C0002
X-Stat-Signature: pohc8fzimgserm3nx8ajjux5u96p3o4d
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796527211-904933
X-HE-Meta: U2FsdGVkX18vtmrY9ubuGC26Ofne1H9YwpzlLfedG0xagbREEswnAswF7pPDlVBONQPk6onDseLpsJKOtS+soAqYdzYow4V5P6WGlqRnU6LJYb8feQfHUzQDOfvXmfVmoCkAZUfUzShBIU3Xz06oTL7K6FGXjqLaSVwn8do7hH7TZ7TolVTCYtmm5WfpvCWHmvZpw3j2dt1viFlIRPFSk1rwH1QVnhMDpVcwf26wPY7m62simL4cBfqdhp991oyfmyU3uqS7EaK70OZk+rWiel2qO+LAvCginNqF+ZHrnplWQaLzqU//m30dnmAT1PBTujRjaK5RIJO3Lm3iCPbV4lz1WRaIj59+AgGRLd+9PxSrzpenQWQ3sNRYY9fGos59u8x7urPPzhH/s7sKAykUJ/omx3x+7cEpPxZeOgp6iaZFyo4zH4ne3MEbY4hQP3MqDnGM2JYk1L2TVT+JAY+KB55wrVnybH4yvtY/Z8MD9MqYGYAEimRnqpxXIiXa6cWTImHAGSYCYrCMbNJiHPQkJszA1sdo9TxDVhE7U86DjBVK8ulAzHJ03U+X7AP7Ho+av6+d5iRDUNSTXnaf5tph11fdI4z4Rjcy4eEtwPksKlEZNDnbOELtV9ZARy5YrROsRXt5pAn+uWlqhB8iUtN2RZoMwRGg6oMSJ53WeJnhOOcMgEqiuGqZa6hj+cdLZu75NylB1hjJ6nZoQf0Hkc5Fyomu86HkMg/kpMsIH0HDTsU8g3hQgJly1vZ82p1RUzXL/QS3pmEIQCKHLPaDD6IutPaz7xbN4qVbAjtZnjMcBVAHq2cBssDpCjvv2b0CzO1pfV3Q0i1V5/ATnYhhqhMYEWtiLDkTgRcyY5EheU+0O/DB2QI0pNrVXqW3MVA71zbJSwkYKAmzwU/yF4qYYr8cCY3AfMNnKZJCOndRXTC4dwjnE1Yq+8rCyCW/alItmIXJAMCt3L7o/1KaBu/3b3f
 z9NUukEB
 OLuiNkJM80F208qasFiwtrn86dXjAGi4CoqDRP3xMAiUjAl4LSipUhvOVN7Ki8dAPmt9OXFVhg9Mu53yNrBeAi005lhxTdjJUBI6lfBlHmtRJMFUV1QXAmFko5Rc8fBBXjKYeDjvXKsnNkERaSZMK2uDtsJeaBz8tQX+gyBy4RemEDM2MeXE/xm3MTqqY91JMfBimnVewm+7cHUg+2QfJgtIkhIm6TrIM+z+CVmwkXvYhhnfNBrqgJW0SWUVMAMBNKxpSj9Q9OYOXREjodddCw+M42TRwoARLLaDOAjk0dCNp0TTXc03FjvSY1n2ydzqBacrpbTl9RVwzyRGkADE9mZ6l2s4QovaHG4pQzjXBuGFrmhuIDKjs7qvqRk4UYXhVKHpeeI7VtP9W6pgpeHnK9flYVa790B92GAsSZEbRMfJvsxIod+57jm01kYvDLMiYLffDOKDoisMViyv+/Tvnu94/7V4Oj3TzLdcXooFAcczGipaBfeAb2+Cmlz5xoOSZsy6LfxnOJw6DaglexprklFy79REfQHXesIcOfn3W2F4UM7vxS2epnt6QH9UEIBy14G4KNkYSYUfht4rFHjp5jx+CD9hXri1Kx47+q+LTqIrlwzqTl4KEkDvNP4MvA9XzRJBngnxP+qWbvIXMXpQRpGF4UwgiV3cPAmuhKlUsRnXuY2sjLg1Ze8STaRdtTWJW1ypH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joanne,

Joanne Koong writes:
>Thanks for reviewing and testing this series. When I was updating v2
>-> v3, I tested out what adding the helper looks like, but found it a
>bit overkill. It adds two new api wrappers (one for ratelimited
>flushes for workingset, and one for non-ratelimited flushes for
>damon), each of which has only one callsite.
>
>Maybe it would be clearest to add a comment directly at the callsites
>and above lruvec_use_node_stat() to document the dependency? I'm happy
>to add this in, or if you and Michal prefer the helper still, I'm
>happy to add the helper APIs.

Fair enough, two wrappers with one caller each is more than this needs,
so comments are fine with me.

The comment above lruvec_use_node_stat() is the one that matters most,
since that's where someone removing a stat from the list will be
looking. If it names workingset_test_recent() and
damos_get_node_memcg_used_bp() as callers that skip the root flush
because of the list, that should be enough. At the call sites, it would
help to point at lruvec_use_node_stat() rather than lruvec_page_state(),
and to say that anything read after the skip has to be on that list.

My Reviewed-by and Tested-by still apply with the comments added. Enjoy
your time off!

Chris

