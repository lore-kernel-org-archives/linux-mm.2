Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1CE4606A330
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejwfhOxd
Received: by kanga.kvack.org (Postfix)
	id D87246B05B2; Mon, 30 Nov 2026 05:39:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D37086B05B3; Mon, 30 Nov 2026 05:39:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C25906B05B4; Mon, 30 Nov 2026 05:39:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 566366B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:39:59 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 73909160967
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:39:58 +0000 (UTC)
X-FDA: 85491440076.29.EE594F5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id A6656180003
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:39:56 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ejwfhOxd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796035196;
	b=iGQuXeW4QSFHo2kKI9BrctuNC9ydMQj1T2fbcNfS6pzu0K/9BwNURvfABspQayhK1lwgor
	fwjxuMApeKvRxaARl5KwoPENHZskNbFhAeATpU5f+qkg/uMMX1oEw3ttJwni+egEprYwR7
	Btw+yEokyOOk0hX6kJ1dybU1rWU6TKA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796035196;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+vMrnjKfiDn6SlEgajKTXMFVekHEmGc1axDEo8Ewt/4=;
	b=Rps+QIDXl13y04RQVBNDTbP/SZLD2ueABhGKGE+4Ms3rfJBBle3TUrY/YIwOOKGV5/Mth5
	xIm6HH97qQmmsdXF5VhqEK9g/PeP9lL6UUvCkeGRC2k7TeryJ56TWtYZnncZahrhO7zFIc
	P4YMZ+wmqjO32Iad0LdUSJwsypKs39I=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ejwfhOxd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AD4A5443C6;
	Mon, 30 Nov 2026 10:39:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A792B1F00897;
	Mon, 30 Nov 2026 10:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035195;
	bh=+vMrnjKfiDn6SlEgajKTXMFVekHEmGc1axDEo8Ewt/4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ejwfhOxd7AXFOOLaAYS/VTLGvCId1rWx1rZKl7eRO+wbS2U9CUfQ+R5JG+TnZClo8
	 s1cZhwWqST5wXYjBAoYqRJ5zPTjWEtIsv1JonLZSX/8fZXDoU8k1svEQhv5x0b3smo
	 yI9GUsAEJecXQZR7YU6lbKUNL8PZQqlzK6eznwA1D6WjSBH+U/L2cOYO9UsWTwmtxi
	 +inZgAsRr461skY7ZQNEMs0rXI/XAUuWEYTrabO1EVf66ywZvlkhxxLW+BCFBRKlSf
	 8vqhj7d5oYm7IhjI9UFUcSRknLwf4UAmCfxa5b/1sb/oejzTNeWvTuaBmhb+HhlQUD
	 XACNrA4FsTs3Q==
Message-ID: <fe03a116-276d-4871-9a0e-fa4e47f4ff53@kernel.org>
Date: Mon, 30 Nov 2026 11:39:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v1 0/4] mm: port MADV_VOLATILE and MADV_NONVOLATILE to
 v7.3-rc1
To: Hirotaka Yamagata <hiro@pisnp.net>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-api@vger.kernel.org, "Liam R. Howlett" <liam@infradead.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Chris Li <chrisl@kernel.org>,
 Kairui Song <kasong@tencent.com>, Steven Rostedt <rostedt@goodmis.org>,
 Masami Hiramatsu <mhiramat@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
 cgroups@vger.kernel.org, John Stultz <jstultz@google.com>,
 Minchan Kim <minchan@kernel.org>,
 Alexandre Marciano Gimenez <raging@google.com>,
 Tatsuyuki Ishi <ishitatsuyuki@google.com>
References: <20261130083407.2669584-1-hiro@pisnp.net>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130083407.2669584-1-hiro@pisnp.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: hrt9naoe81yu1gxww7k3djtkktdpz65a
X-Rspamd-Queue-Id: A6656180003
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796035196-139296
X-HE-Meta: U2FsdGVkX1/iXMyUkYNT+ZsMVKEjpikLRVYVkKuM5YePdzVdIYwe40j1S6UAr2MTmMIf4Zy/UEX5tkv1eMNDeLYTuRE1tezfHgSmOFRXD3cKEtpdhMrIMd/RRn5vncmjbu8A+Ux9YU5rRUm7X6MFMUj37dR/W2UQzah/uEkqdRn1TJAvTPT00q5X49sD+W4dqmAOVUVR2kB1XaPInmmBRmAJpOrAQM5uSiC/cz+OxaFlRK6ryzgpcfNDIu/IGAjccprfd5fCBdLDVM+dnHDIR3iGuuZSm0CCL1/sw2tOgHbxmDPIupqw6UEOVqGPhPlabTov3dpocfVC+ILsG7zb9hZqa2mcb++t+cIUzyinzZlyHESe7IpCbvpNyxlmbtgjxLihguJA+A7Qmu0/q1SzBMHq6ipKOZleqpdSIa0xjBtCLWx9WoOFuNw/XEbxXkcyDwz2ddQzGGrpsMBr1Q+5WPzASPklc1Q+/fcN8bvzA3caxKLSLp6Sm0O6gulOWvI6Cdx2R/t9ou+yI6O3Q0SRzmQgOYdXLMsygGrSFP13Q3YLMnINw5EajJbeOY8Z3NSIjNl5fTmmYsv1piUfl6Xhut/uSVQFb7g7heENDk6+zr6VaMBzAIxd8IQGDmNOmhqPlt3L8rItO4R1rozVQOMFZh9g3BGkguASYHV17JXt2DQRggxufgiomKI2DE+g+bl3HNzdwEkMtIdWhGexY+/rMEVvYH1cDMPKc5p90t8uZz2CBZw/mK2iepyGWWConXP4eNwtti28S+SgkZAqAJ12bKQhRLa9JFzm4sfd1UDp5RSlpiSe98Ue25Hj4V+sT9xFnK6Hb+9h4qvM6ozivjApKbCP6pV8NPLRSsFZe+rntxWX7lcdWMigyaqJLN8A6SSDM6bGlsQoeDMJYMAiu3KXzLSa6h5YQXJaFJceQrfFOLPriUdlAMO1rdnkakuD5DeuQnH8qq1J8up69Bdtof8
 qLNxwDgr
 9S5DhPT+PW6uu7zieDwWMlMzX+4OiFm9uny11ucBmhSr3QNAuBuJi6GEXaJt4lUI2iI5Shn8EC1aBMKpfwZna75SXStzedJZ8HQOf9nq5/bVo3bNE+MnowGgOuRrf47Xk7ish7tXUacJip0Pp35kx9urg+aJdZgF8Mie0Rte+cXj2OuoV313wuNGOUgH8aDkNFlZ8VilS/RdqXLl+KHr2qLyMrri6gQtrZxLDRJoyM1skwDqr2aP6ikwQHBPCGlJWH2ZK+c67t+xBSKQx9azA8dmezrGIedSiOuVAC128CstTOp+dtBlxQdHMOY7SxuAJpQP0EFFrjG8cs2lF4FOcukc2J0v6kvHzmlgimUPCiGk8eea8zor3hWvJmvmOccwAbxujLbiDwgzyXspREe1doDKMfd+7Ulf9W7qHvU0MV+G9nQUrhIDuhVeo/Bx5GjQKaBgH42GTF41kUewsJOWXuLTYYgTA+vl4Oc5lpWwdfnX61ZnthjF0z07QhlbQqMwi5vjA3WMGl9wrA+OII+/v2wsFrP7MgdWP8YfS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 09:34, Hirotaka Yamagata wrote:

Hi,

> This RFC series revives and modernizes the volatile ranges patchset
> originally proposed by John Stultz and Minchan Kim [1].
> 
> Volatile ranges allow userspace caches holding regenerable data (such as
> decoded image bitmaps or other private caches) to mark private anonymous
> memory as safe for the kernel to discard under memory pressure,
> bypassing swap. Such ranges are marked via madvise(MADV_VOLATILE).
> Before reusing the buffer, userspace calls madvise(MADV_NONVOLATILE),
> which unmarks the range and returns 1 if any pages in the range were
> purged while volatile (or 0 if all pages remained intact).

We have MAP_DROPPABLE nowadays, I don't think we want more of that.

> 
> Unlike MADV_FREE, which silently zero-fills dropped pages on re-access,
> calling MADV_NONVOLATILE before reuse gives userspace deterministic
> notification of whether cached data was lost without having to touch
> every page.

We do have userfaultfd missing faults + rwp (read-write-protection). Can't we
build something based on that instead?

We currently disable uffd with MAP_DROPPABLE, but maybe there could be a use
case for it. Of course, you can also build it based on MADV_FREE instead.

-- 
Cheers,

David

