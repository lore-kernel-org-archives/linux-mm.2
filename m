Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3419B606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 01:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNaWjEHQ
Received: by kanga.kvack.org (Postfix)
	id 575036B05FF; Tue,  1 Dec 2026 20:46:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5253C6B0607; Tue,  1 Dec 2026 20:46:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 414036B0609; Tue,  1 Dec 2026 20:46:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1CD486B05FF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 20:46:42 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 004E180175
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:46:40 +0000 (UTC)
X-FDA: 85497353760.03.0DC8C9F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 59FFE1C0004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 01:46:39 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eNaWjEHQ;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796175999;
	b=jTRLHUAsisPAGlLfQZ0HIhZmXOGir1csHm96a7lhH774a/X6cGG4iLhoM9c9qJeoMEhYmJ
	ng1GyLAT8aZk6TOCZsz86jTZOhi3ExTEKe3lbkJ+5RS2O95BBEteyVGNtmAAUrWDH5usTh
	Tu7+Zq2uExde49PEoEk3el1+adrPwvM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796175999;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CsyIXl7H1tb9yu5RKDkPi7em4gqMdhqv/xNtKa8jNoc=;
	b=66unnRXDQo9Y8agToE2s5TeSIDhQcArQs6gGbfpByEKh9RIT2p+METBSW5Q+oD9lwWavFg
	0jYdFGFyfTrEy5rB/6lqDNwidWSgsfBBmpluAgzTanhhU+9O/k4l65y9c2xxL9WCQcTknx
	lzGSMmFI7kOU0Wt2D+EQIxGxiREgdog=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eNaWjEHQ;
	spf=pass (imf21.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8824760DE8;
	Wed,  2 Dec 2026 01:46:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B244F1F00893;
	Wed,  2 Dec 2026 01:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796175998;
	bh=CsyIXl7H1tb9yu5RKDkPi7em4gqMdhqv/xNtKa8jNoc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eNaWjEHQT8lB7vTslOTLR6QL5F+tYHJY2RreeufGQqyx0BSqOvK2b8N7ahT4ivkDf
	 ZiJ9ssdewEQ1u9G/ZWGF5DKe9S67VmebWzsyUKxKqTnKxB6lMBTAeqvhBZqtNcLisg
	 bFXWLcq3dZAz/nFIDwPkBxACpHCWdBUfguDS93xt8usJFKW25HGo0mhmDAxrxM7arl
	 br5T6gu+Q8b/btN9YWWFaspZ9h72ysecFQOrVORCeqELEez5VkhIFyDpPiPNxZT/HA
	 jsYn+KQo3S+10dnMbVqd/P3cxPUR264SDt4xfQZSVIS280Gw9F2LKbfDx2+PJQIaWk
	 qqV6y2Gx3Kn8Q==
From: SJ Park <sj@kernel.org>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Muchun Song <muchun.song@linux.dev>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH 0/2] page_alloc,memcg: add myself as reviewer
Date: Tue,  1 Dec 2026 17:46:29 -0800
Message-ID: <20261202014630.91831-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 59FFE1C0004
X-Rspam-User:
X-Stat-Signature: 13bip3tc7mkjykxpqto9nqzhithcspwb
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796175999-130943
X-HE-Meta: U2FsdGVkX1/0+BXhskAPUjtDTYvd3Fl7+zsd1Z4SJD0MEkJa6vTvyyZSSNFcGRe/u2Fj6BPx1UIOA3kgJZbnQLgxmtO01XTQ0j3USu+6TIrpWBcfNzznvDzate+HhifjRVX7XnxK95FUlR/PrEOF109bscZfkAfTRdYTXrvLXlKuEJpDaDcLS5MlbCuyDEwDhf14ROKvjPO8GnFyup7zlHMIaQ6zLXNwiN48mZCD8iMxhWU8v3YVnyp515J4f6TwUV/bmSklxGUH+aU5jjbUv5c1BZaMtdBlVnggBCf7RcCOE6///mFkjh5vR9r9wm/Q9mQzURHs7V0BURrhuWHsplulNTEiN78ZgVHbP/HYw3oDbk04AzWKdpdufLH+sDg7Zapxu5RYOuQNc8l5kb5bBVAcfkJ0rA5TsmP6fX54yHWbq7sZI7hkf7xqljcG4x4flkZAFsQoxUs+TlwYnQncpc9FqRrh7uJZBQWgD76S3cbtTuwcvG+qyC1Pr0LDY9GPT8Z5yq4bwrBkiNjLuGvC15F/Noh6J+VbFEZXytQmxhY4313i2rOSp4JRIhM9Kmf54BinI87RUo/ZZM9gw4SW18b+A+9ORSAN+1ITKFK8JnBKrIjY3URlcTsN9JLPp/jrHWpyBHvsTC1Amks5iFhbfIKeSGHNxgy4jq+OwwTIqmb1DludILnxnAnxaYAXmIMiykemd+jfQfu3b4/aTmBwH7YgTLZt1ZHsQ04jPlcZM7Mdb2iaJm2MI7I/LPuVnsIC9kvtgGbs7WjPUQCjC/LV0Qg1ttTYBCH4ZhP1rDdd0byS25wzLw0OOks6kPjxt7qdNgCdzHcTMTi4Zti+uPqWl+yT8DKhutEJTPnQwX9US6zzn69zFTovkMoFqLludoA5Yz1tZT0EIpcAzNDPx6zoBU/KGEPAXTs3XS9gFeyVHtTZOF4z3n7dAcxHOsInM2VsEzq+OI3K9dA2c0pDXGJ
 VXsgZ3oL
 2QzMQOg3aa1O/05mszgaxvRCw5sq8FXfjyAiFLBEXJJzgP6gWJffmsGRRazwl8p9z5QTczIZWSbVLf4smyXSmL1Vgd1XIn95jm4PKpqXBlQgP7Nw0JPPuDjvFdVMuEh6FgtO4k9YtTkxnPuLJl/vEBRAy3XHTJmIkobFZQCa/0iFYVKpom/zau/lud/7UPLLMySHDMzXEiW/71GjNSlXKwnQElRtvc4TE8ha2uuySR/cY2RdVBgwfpOitYefzvoULSSmnuDsFlpLJv/8M1tFemqiiDzzFFFfHRXkN6SEVDjckUrIzfD4W7ntYl/cftdGHosjyHbVX5clZwzb52J5ghjCqhiJ8IwoHbfLdN74soON4XhAYGF9OP800i388f1YlhVG3t/ftXC1K63kEkHEB6hbV3gVdftB/J5gNUHvlGpEGCRCsLY1eqs8sLHCODq0hL8+YXPxUAng9H3ys27GAiKCD7F34yq7uKqcoajLSYg1Hx6B4PWjFpjJTxHwm50qWSp1I
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 16:04:17 +0000 "Harry Yoo (Meta)" <harry@kernel.org> wrote:

> Looks like I have decent amount of interest (both personally, and at
> work) and some grasp of the page allocator and the cgroup memory
> controller.
> 
> Let me add myself as a reviewer to help reduce the burden of reviewing
> them. I'm pretty sure I can't review everything as my capacity could
> easily be saturated but guess I should to keep trying ;-)

Thank you for volunteering, Harry.

For the series,

Acked-by: SJ Park <sj@kernel.org>


Thanks,
SJ

[...]

