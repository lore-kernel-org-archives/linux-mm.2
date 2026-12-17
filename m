Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B074606A323
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMYmauPg
Received: by kanga.kvack.org (Postfix)
	id 350B86B05C0; Thu, 17 Dec 2026 07:21:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 308A46B05C1; Thu, 17 Dec 2026 07:21:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1F1F96B05C2; Thu, 17 Dec 2026 07:21:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EEFF46B05C0
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:21:46 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D44981C30DD
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:21:45 +0000 (UTC)
X-FDA: 85553386170.05.90C7F1C
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	by imf20.hostedemail.com (Postfix) with ESMTP id 07BAC1C0016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:21:43 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rMYmauPg;
	spf=pass (imf20.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.222.174 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797510104;
	b=aBGTt7l2m9Wet2lyaihXC4AsMbBsTsyWl21REy6gsm0o5aLwsxEnim7J7zAGPTJoAtb8Hs
	dzeH/X8fcuDJZuy+m20+s4SMvuEFCbDzSoOVoKoPaDwQN2iPs9ktz4R95Hag5NAFl8Uu00
	+pl72OMzLk3opSsTO0R4W1nPdBq354s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797510104;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xKs/q5tLySHQtoysTKcV8fAZUSzahiAJYh/zmkPavcw=;
	b=fDLM8dsBS858oeN8G102zM4KRMP5xnypFiaAYe/DUmD0Z+E1Jf0SYYPE+13cvmZdkS/z/k
	J0Sn644katyLOgndRDaPu6dFqrlqzUBk4Cz1TZQ88s38azSYffZudIsA0PQ7M7BIJhobhk
	tz/w9XGcUb6VndFKt5Vc5qq2xZLOZ7M=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rMYmauPg;
	spf=pass (imf20.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.222.174 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93f3c616c84so62055785a.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797510103; x=1798114903; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xKs/q5tLySHQtoysTKcV8fAZUSzahiAJYh/zmkPavcw=;
        b=rMYmauPgkIAowOHtaEIBbJBuq37stitRw9ZUPpg54sY2dIsuKOIK/wGtRmwxfBScqu
         ICc2tx4o5FfELJyTKsXovZVXXC6cWjqhbSdwa11iHWN62+aknRUBc+9pATtTe6PXpDGv
         02xMWdnp8hTZuPiSdSX8fJR5j4mP/GgzeA9VnBtVG0FDEF0iW4nYGCoyhPgwe+IGo9J3
         snoDYxTkFCv+hPOYR9uQ5vRZWo6PfqPefjYeCQQiArcLPkVGk1oEjZ2Aeiqmrmhg5DCq
         Aof+gwG9VEDGqeMZahcMOv+nDyODAOBXVx+3uiUT9DSfGAtJhQgk6RmyiZvRil9ElHhj
         ShWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510103; x=1798114903;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xKs/q5tLySHQtoysTKcV8fAZUSzahiAJYh/zmkPavcw=;
        b=QPSMz/rqZE8wolSLh40qGKmgt9ZTUCjIoYj08bENI53hMi1i3/mF+OmLusaiJEVzgp
         zejPkfV0DV4WfsHSZtnIFe9Tz2SARhi4XWdl5QQoJtbLqsqgQHPG2JWEhTRUeUDgbCcR
         HXDkVkGqX95f72Ig9A8ulyrogQ8t6Jrn0sqn7WSAfvHDHmHGqxbFoElVAn4okxlytSjI
         gQzJLBIMJ+mV2VNxKrX9rO7qpIzmKc3ceWhb1pgLQfJ7X8HL/DxK9+xwKJplW1RVGyB1
         hZJzLgovqjdcOGren0G3zCRL9Qk7EtOqQYgf/v80Y0S2VJ8bYc+Sm9qx4MUAeGk+YwtE
         whew==
X-Forwarded-Encrypted: i=1; AL+hErF6Ezqt6+meeVn3Me5LSfYbMic3Sof6UezcoH6X4YqAyZoplAF0xzrZueSKaJBJMBRPmU43cWdq5A==@kvack.org
X-Gm-Message-State: AB4q+uEnJE6qBjRxOmImhreL2hdr0w9mxE02knJBqz/qelPCOqngaug9
	4UUkyqg+1XNvQcOkpcEayAA/fh4zyHeFo5eVTY0Lg/Z8deYgSCr7iqVc
X-Gm-Gg: AZFdTZeFyryboltBm8sDbFS8Q/8aQ2D0iYSllpuJMN0QeJtyFeD/hTLLicAnvux/hzb
	NYkUSJ1lKVDLs3Xe/g4FxL5DfdHFYySobexN0AJliMQRK6DSfrNaH6UIpPMhXx4msyhiARtSr9l
	0uuV4j49oANmw08nXsT7nGl9vSKFlLSyGToUX6roX3Zlgb+Gegb+qR8WnlitaH7I9K2fs6wXYOW
	TpJdxHux2MI65ryZhw2cLp6BIuKrtb/TmlXkUy17WMFU/fPCPG756pHHGQK9LLmSO9j8WHNS9dR
	UHRlGsQ75rKkDu0zv4TyskUhTX2q7I5cVzli1EKAuZXYNlySOu66bK6xWotoyg/nG6OpMFrLQei
	cmGWixln4MtuHmRxhB6o5f2Ki86o4ceRUFzMIuGNq2CLVPuAfujgUE0yjasTElfm7sCOrM2hH7q
	W2XZZP7I/aSXeV2UGOERJEm6KOF7jIPKVkDLkm4lh1qzEj/VeMVVdGmv9znoHGbcuO5ENI8+gxf
	ByXupXXsAfM2SWn3761eDv7KBgI3iOo/nKM6Ouh3Kjpi0y++dm/ocOECqdl4e6RD4d6Tp/v026N
	IpdgiAmPfoW1kUOcnzQu6uoCnMp4pw7x6ZfHQ7XskwzAebwBgUogcjLk3wUOZnKvTL7QQ/NTw9M
	vZzHoqw==
X-Received: by 2002:a05:620a:a881:20b0:949:75de:b222 with SMTP id af79cd13be357-94f1161e0d0mr190006485a.26.1797510103119;
        Thu, 17 Dec 2026 04:21:43 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:15::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d1b4bsm42790356d6.14.2026.12.17.04.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:21:42 -0800 (PST)
Date: Thu, 17 Dec 2026 04:21:42 -0800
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
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/6] mm/mempolicy: respect the size of the last input
 bitmap word
Message-ID: <20261217121958.500509-10-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>
 <20261214113136.500509-2-joshua.hahnjy@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214113136.500509-2-joshua.hahnjy@gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 07BAC1C0016
X-Stat-Signature: dh5niukoswu677djfb3mq6tr6c78rfp3
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797510103-99303
X-HE-Meta: U2FsdGVkX1+vOo9OgdGdRR/w6Ls+mZbTcUlmTPs8Qvr0bA1wOb679d/zik913g7f63+mFqxAzsoMqX/Us1K7DKn3vFOIJ4smuNR0wv4mNKYizvYXTDMYBWrl2hX4iv0IyjJrblv9YUnKQuqt+5m3/r76O1iUO6fA0z+/fabmbZrCJd+x4m11aL6T3ZOCuoKR0nB0H7tJraLdZGwAe0euZA3lYWAAeTPwKJ+8+RM8StJd1yiRSSswd3NRZXQSRDqDdtU7/M/n+QbTUNrktDuWyr0QKzUuthAJuAMSSqc9Irn+DTBJwVPlTQE9K6Iu/6xzQwPld7kDZQL4DSpxWpcYwQ2yZNuvU/KErOd2BG4yMtXUEa/2B12iyfcy3LuN9NDqsjd2cBTGM0hheeSbleLUxA6I15Kt5p4PLdvnTMf/6Bu8ZfOoNRHepRzn4m9U0vKOU8DPVKDgLkIofuCVx6XEX/IesZhn83MV2+WB4KDznWMTRozcazNbKMzTsy5hvnTqGntg57M8ppH5kyOxBCK2Ms7HG6+4q+SlzB1SG8nITZ3sm2eX5P9vuJkKFkbMD130Iojm7mCJweUCXZZg6iSK+ppGyBAVHHaMhgf4tMRxC9PfE8soBzNYDjie2GtwBx+IKYjVZQGJ+nkMSioaGOSV1CySIXw73vRiJDfZ3qebMXRioHyxs5blwyGE1RLTITXEGlyYwfqtRcKObezgalPg+ezXLwhsmB6IsYmdmxtEySeOUbYOQwZfUImIedRcSbREQCGBgsSBSJ3hwq6Wc+BIVAWpeQ6kgvhbmyo/BKMptkl81kgW0NRUCOY2+eg4YlaOa/Jx45vB84SN+Cam12MJ4wHrLXDVyL5zbrNZZUCSKfoP/9zA8TE1+rrjNvbkLkDoXjWgcsEJ7R5UhmCw62IlDiFoWzf0K/RZ/T15MuRX+FxeK7COKqkcC/5/lfN7uZNMgXx7zHV4KN488LrVju9
 2JFUnBYI
 VnZOXF7RRj1qD2oxlH26RcUtg4tRZXLS2nLeINno/9CygqnLEKWbbLIkVFbee7+MsdT917mRWLp0gzJQGAq0X762DCGGbB0Z+WlTfGap4f04ZSZF+9LfzqEwAMHjp+H7G17WLilbem5e18yANPmV1nJV7iQjH1vn8Zr68cDHAIZsRnNhBYbcEj0qiD4w6HmaiAWNB0CJmS8gn1dLyBmHdh7or4U+lx/sEtAUw+dJ0xsQ1Ygi5UbUxS/pXAqc1b0pr32S1q1DRCmBtTtXB+JUlkXBw4uF/ong4r07ko/4VxPwDPxj+1rYibZS2YD5oBQMiHwbXbPA1j8Gn5eZLOL8gkG75xJ2txOVSngTeflVJTZbnvj2EjynMLsp///oL28hE0ZiQRgaUs7bZnPspmBN6/LNipSi+3OrK5xQWiloiKX+TLti7WXYnq0zY8Fih21MF2y4IAQFfygQ5dCQU7bq/ZunLNfvjL0JF/FquZwIJEGKGEa7FJP/jj7KHN8kSJrvuxy095juJdl/CmHIxxLFBRQ630hEYCvmbW4ev6FGTSofISpVEASasS2gBtLwsXSIatPjfC6dgwbPg+HV3tUN24BkSDdXuKbk2dOvkulrgKKFLPmXTLDfrxIHYbpiVhMU9ul7pQNFkHAfrTFwyd5t4Mocep1KBJZLi+VLZvOOA+lSLyypOb5O5pNgtDwHYOE8jcTpbXViJe9RLX6OYzCrPY6Bc36L4K8ozSMuJXciX862bm17tmOc8+hk9xnOyEGfef1gyOyH+U5tO3mimQCSVSfuT2+MR9qsHqRxJf5wvRkDmZ2S828bFRkuSKl9VX1FZtBieyZqzIKynWsP9A8LfHa1bzZSLValjZHfqInm8yLWAH5gGjtb8Bcd1Ty5ZkOk2YpVYSQB4V/y3ilyKf5CoYIUgflgrndeEJ96E5Qrmxo5NiOroepyihfqZ4BMmJparRIhz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 03:35:52AM -0800, Joshua Hahn wrote:
> On Fri, Dec 11, 2026 at 11:38:37AM -0500, Gregory Price (Meta) wrote:
> > set_mempolicy() and mbind() can return EINVAL for nodemasks with nonzero
> > padding beyond the requested size. On a 64-bit kernel, a compat call
> > with a 1056-bit zero mask ending at a guard page returns EFAULT because
> > it reads four bytes past the mask.
> 
> I the issue is actually even bigger than is presented, since the window
> is not aligned properly I think this also means some nodes aren't
> checked.
> 
> > Validate only the significant bits in the last word. Keep the backwards
> > walk word-aligned so it also checks unsupported bits on small-node-limit
> > configurations.
> > 
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/bug/linux-63f6e8fb-3a25-4aa5-94b3-1e1eaacf85f1
> > Fixes: e130242dc351 ("mm: simplify compat numa syscalls")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
> 
> Looks good to me, have a great day Gregory!
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

I also tested this and reproduced the bug / fix in a VM.
- set_mempolicy() with a 1056-bit mask ending at a guard page returned
  EFAULT, and
- set_mempolicy()/mbind() with a stray bit past maxnode in the last word
  returned EINVAL.
With this patch both succeeded:
Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> Orthogonally get_nodes() was pretty dense to understand, a bunch of
> bitwise operations that I didn't really understand :p (but maybe that's
> just all bitwise operations)

