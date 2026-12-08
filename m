Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 282B8606A339
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itHLOZf9
Received: by kanga.kvack.org (Postfix)
	id 466A66B05B3; Tue,  8 Dec 2026 08:09:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43DB26B05B7; Tue,  8 Dec 2026 08:09:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 354946B05B8; Tue,  8 Dec 2026 08:09:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AE9816B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:09:38 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 3F59580C1D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:09:38 +0000 (UTC)
X-FDA: 85520847636.03.432F254
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 677C118001B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:09:36 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=itHLOZf9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796735376;
	b=W185iq8JfqYTHVy86phRPFN/+sw4ALljQ+cd6yuUDCzmWcubHeShOAebAdlsqeXxEfUi+B
	IlxDwWyuvvZePjS5Jbv1fRN7256E82eYE/iV9lAORTWU/JzvoS5umihnEPuaTrZMyG9JyX
	1BWy2jmmGFqZAF/yIzijtkwS87awSzc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796735376;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=p9TTmvJuKvWrQH6pnV1JRdO7guMltmkGwwF5lGbV+f8=;
	b=pyqXeocKIra8leSN1mXBciqetQHImXRbRkvlRCi+Tbpph6ET6QmTV7TN4H4F7VgvbOAjp4
	y7TH2YLRoubrGbqnMD2KHR9n700o5tBaByT2C5IhFNhSN7Y31gcFq+MBOrHSzkHaRK1xg9
	0A4xh5yCT+rJFerYs8DHLvbqyw2fEOE=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=itHLOZf9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DA55F61891;
	Tue,  8 Dec 2026 13:09:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB531F00936;
	Tue,  8 Dec 2026 13:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735375;
	bh=p9TTmvJuKvWrQH6pnV1JRdO7guMltmkGwwF5lGbV+f8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=itHLOZf9+64wxinwBmFlgWTyP91OOlqXbWul4H/KaMvRk4ZIH7z9oskc7kbOPZUUz
	 cchZZSQxLeHe7HgYYsZFSww4NNJlGFBn8f0XQu36EVgZ4jphC5pUgPGG0dUjBWhhUi
	 SNDM2ZOzccY1IUPiS8yUVStiGtGsix3RNjVthw6BORcVKsnRnGtapZE/j9rdtXO45B
	 yf9fwFlqX6IFKrlgujuSRoSYs/q7C3y88vWtFVlRYKe0xp9LtLYqOkfXGdCsQvCPjm
	 ES1/lU0dzgUeJ/0v0k/mDkmYjYOR+M+F5I6eCCFcBHuVVv4i91Kj4R0zaxbn2MJFiu
	 Lp7Whf8SEOAMQ==
Message-ID: <cb58bcad-ba56-443a-8f1c-1c7542230661@kernel.org>
Date: Tue, 8 Dec 2026 14:09:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] mm: page_alloc: compaction_capture() fixes
Content-Language: en-US
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
 Dev Jain <dev.jain@arm.com>, Rik van Riel <riel@surriel.com>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261207182441.2810512-1-kas@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 xsFNBFZdmxYBEADsw/SiUSjB0dM+vSh95UkgcHjzEVBlby/Fg+g42O7LAEkCYXi/vvq31JTB
 KxRWDHX0R2tgpFDXHnzZcQywawu8eSq0LxzxFNYMvtB7sV1pxYwej2qx9B75qW2plBs+7+YB
 87tMFA+u+L4Z5xAzIimfLD5EKC56kJ1CsXlM8S/LHcmdD9Ctkn3trYDNnat0eoAcfPIP2OZ+
 9oe9IF/R28zmh0ifLXyJQQz5ofdj4bPf8ecEW0rhcqHfTD8k4yK0xxt3xW+6Exqp9n9bydiy
 tcSAw/TahjW6yrA+6JhSBv1v2tIm+itQc073zjSX8OFL51qQVzRFr7H2UQG33lw2QrvHRXqD
 Ot7ViKam7v0Ho9wEWiQOOZlHItOOXFphWb2yq3nzrKe45oWoSgkxKb97MVsQ+q2SYjJRBBH4
 8qKhphADYxkIP6yut/eaj9ImvRUZZRi0DTc8xfnvHGTjKbJzC2xpFcY0DQbZzuwsIZ8OPJCc
 LM4S7mT25NE5kUTG/TKQCk922vRdGVMoLA7dIQrgXnRXtyT61sg8PG4wcfOnuWf8577aXP1x
 6mzw3/jh3F+oSBHb/GcLC7mvWreJifUL2gEdssGfXhGWBo6zLS3qhgtwjay0Jl+kza1lo+Cv
 BB2T79D4WGdDuVa4eOrQ02TxqGN7G0Biz5ZLRSFzQSQwLn8fbwARAQABzSNWbGFzdGltaWwg
 QmFia2EgPHZiYWJrYUBrZXJuZWwub3JnPsLBsAQTAQoAWhYhBKlA1DSZLC6OmRA9UCJPp+fM
 gqZkBQJqFFy6GxSAAAAAAAQADm1hbnUyLDIuNSsxLjEyLDIsMgIbAwUJGtCBUAULCQgHAwUV
 CgkICwUWAgMBAAIeBQIXgAAKCRAiT6fnzIKmZJIUEADFx/tREzUImHrEwVHeSvDFmA7tJysI
 UVrlvrM09E7GIuzphzv7jYmo8n3ANpCczLEVr4G0syYQdTigaZgv3+FQDIIzhKih1IHhu1Ei
 XHlywNWKnQxxQEUNi5Mwx43wQz5XVw9F1A7gtKBKNtfogO511hAbrzagrYajyQacEJ/+sfhZ
 9Da8ltHIXD8pcYaHUfQgEusCgmEd9+KrUwrTbckFKmYq5chuE6yJ4J0EmWknL096jIE6CnzF
 FRslQ3B1UKDjxVsm1ZHfir5NeWszLkTvGFsddFaWTgh8UycESG6VQzKXjjewXu2pG7YQYRpj
 QKm1W5X2TkwWkXRBZTmfmbhxIUMh3+zf5wQ463rSmDN/8v81tdqBtAW6rH/kzg1GvkaTHXn0
 507yEHFzBksk2viAuIxxr7km8+/KARYLIdGtx30EG8cKzAUZOK6WqxtNCsXUJNrVE8CWrCaD
 icoNu7Fs1c5hmPHdSTnU48ce67449DdnO4neLSNhRiGlMHJgfJUmgrxu/hcYeOZ3haWmEQ2w
 uW1Mh01OHi8QZHCEyAbABrPs9GUgccc/4eYXX9hIgxfSkYzn8f+8NuIFPWl/0uTvjgqU29FQ
 SbzOLxHq9439Ox40G5mS5eZXRGxITYR+6TXvRGI6P/264jvflnr/pDGUttaikU+0W+1uxgKH
 cmYbEc7ATQRbGTU1AQgAn0H6UrFiWcovkh6EXVcl+SeqyO6JHOPm+e9Wu0Vw+VIUvXZVUVVQ
 La1PQDUi6j00ChlcR66g9/V0sPIcSutacPKfdKYOBvzd4rlhL8rfrdEsQw5ApZxrA8kYZVMh
 FmBRKAa6wos25moTlMKpCWzTH84+WO5+ziCTsTUZASAToz3RdunTD+vQcHj0GqNTPAHK63sf
 bAB2I0BslZkXkY1RLb/YhuA6E7JyEd2pilZOrIuBGl/5q2qSakgnAVFWFBR/DO27JuAksYnq
 +aH8vI0xGvwn75KqSk4UzAkDzWSmO4ZHuahKtQgZNsMYV+PGayRBX9b9zbldzopoLBdqHc4n
 jQARAQABwsF8BBgBCgAmAhsMFiEEqUDUNJksLo6ZED1QIk+n58yCpmQFAmfIHFQFCRYU6J8A
 CgkQIk+n58yCpmS2PA//bqN1LfcotmArgElsa+0EGZSQlYgK48pm8WAeTXTngudP9IJ4SuKY
 HR5RNjHcBeqN+Me0zxRqYzRb8nGanHEkDyf4Im8DQM8d6vbyU+FcPmG4skud4kgS1zMHnlVd
 SXfSIwKC/hKgdHG8aBV7545Lz9X6Iohea+94wneD0aw/hqF+QWewGZhWJriWAZtvEkzNjQOi
 4U9F/trLten/x7bpphDSnDMKJtITbtzATT1Dq7o7VpIUK1nCTQALMuMjKCdi8OdU/+V+R3O4
 0PXWvX8qrvqYapVbZ+9KqT74FsuB0Ya9uXwgBF2Q6cRuETZk5vqaqKxzqoQZCO8AOz/58j6O
 2RHNy/mZEN+7tJ5Tsq42zVJ4jxsT8b9YplavCMsnBgDeRWhcbYhCyttoL7nYISyWg4kQYZ/P
 wIV3OuNv2f8iKYsxNsRuClOAF82+gvqOy1/1pprFjy8uo2pkoOrb63aOP3vO5VHnRKgra6dq
 NcaZ+c6J4H+nEJGi2SkHAUJz5oBzuThvPudLvPA/SK8sKoM01IRxSihev/S/5WLazXB1PGem
 OCbvzC1IjWJJraxiDJ5IygokapUa2RP7+WBR22skQ3SSl6G107QgWKSyTOGWEaRmV53vxQLV
 jXuCmzSSasTL60zq5yGrT4/DYQVSNEUiUbG4pYekxJujNeEDkUlky0Y=
In-Reply-To: <20261207182441.2810512-1-kas@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: xk76wiz1prq1gbkozt9k7ihkxytg5p8e
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 677C118001B
X-HE-Tag: 1796735376-121762
X-HE-Meta: U2FsdGVkX18iiwqtLMUh9DQjP8+vsy4YDGnTb/yypykY8ON9KePsa0i6HqMtnBsbGlqf2EL6Fl/IJKGchjGkbPLzHb5vo7h6qQRwhuxvSDf0IK7CjSlZBSe2iJxDFiXhJ0doMfGoy0nyJaape3ysr3fYmfYBHzZ1aEjse7BZn5ZGn5lfZ9mlgqHAVm+aW2MJBIK0+k4HEq2vTGz+5M1vwvRmxJaMAK7dc5iXh0ANUvrm5uMOERAW+14NaWx0xQ4Fl6eK1zyj7ql4N8HieWwL2uk26lg9tXtvBcq4b5mL+qsZcBOO2ojKOC1tMHP0VJ/cgDRc0H75Yux1o+iLQ8v54msAB25Gy0uIM7Gcb/L3ZBHtbbAkdBqEut7TJrYHnYrsxQ5CjjdStkP1XmdohV3fi6RtcspBiO3iQCDCqR4MXZLLhNU5Vsct13hRaT3swMoxGdLJp4cknA/0b46ZvrKV8jvnX7kG4f5jmNhyLCa9LmspW7AMF+ACazDFwRyo5E/CX7cfKCRpX9tE0biAZPXOkuLdtjDDvD0tDqv5aJkmDfMIhtiNpkvDqA2Y1Vb+AVdCezAFW2euSyMEtQJKbKInhYAKI9o+RaiIRwAbgpZjvQruan+8DweW93bm0AHVaxiJrYUEPcdNenT3OOF+SHJtjVWQ9aIu6Rcgm2wxd3GkySHUnEkj3sd5jiFlencg9zPvDMaQbRBOhiqLPX1UeiPYDzrHmfvftd6sD4KCbfEr/OhS6fEs6KN6+9B11oY3GP1o1dT3z9bUHOqn6LNlKEoNVW8UCG+kB/FfatZb9vySo+6fuwB7GhQ0IM6kycqhltWELKzsmRFUpk/exHpFRkaofsK3+yzKrb0Kwc/NkbI5z30wiTd7PJO7PqTdT4v8PiVwxJMPUzQLDnB/r6Re1nBEvJkRcQfvGtaZ7T8sCDLLNiEZrzhrge183Vx9R4F9fmGYvi8VRW9VLhO96OD9D/0
 WzAhHe6P
 icFDKIOyen/tFG2p9b+VEpqQfH0H3wkEl1JxzKVm1UzNHgQ79TqbB8IYmqw5x4BXPTTFiEQC+3NM+tcsLViPcSwAyGrHEl8wWsZouR9ynhnyPOqidCrNvdpy9JFWnJ1j8jQUVZgWQ0G6oapBqyQX5JBYHIDwwpmQ4RGDsFIUO2JhijZYfBGAiRyNLuhYeJLlSV5liWddb47LBOQx9NZBws4IExlnRMAk5MgGRPB2iutTX+lCbe9ruZHFgnRdiooBKjqKvD8xGAuHEZRp9vKZ5VOD1a3xoyFAsDELBTwGe/Jsop21PPwsaju7LQEuYK5FEW0Kl3JG+QgWdzUDgEwtgAtJnOIlzSfxQbiAme3RmgaJQPTp8Z4QvFNlP02bAmAA5KHSUTkQy75IYhOf5J6+tKtIhMjAb50wAUVx0ZtM0t5s4NQENlfeB9ggK5MJo8jq7QTj83dsOzJO03NyAo9TuUof+wZC1Lhfwf8evcGqIkcr2B43PRX/1mVeXcjnu2htzrZAdzs+OK8/VLKM39zUPL7j169PhSgkQ7daC3H8CT+z41NT74hWuJt6dBUNFpS/3aLzD7rY7pCCCf5NouRpckHfMm3xwfaQnjAtO8hHyp0ZxMn9ZsZ3DfC/n+pvEtzh/ywpY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 19:24, Kiryl Shutsemau (Meta) wrote:
> compaction_capture() gives a page that compaction frees straight to the
> compacting task.  It skips some of the rules the freelists apply to the
> same request:
> 
>   1. It hands out HIGHATOMIC pages.  This is Qi Wu's patch as posted [1],
>      with Dev's Reviewed-by and Qi's reproduction in the changelog.
>   2. Under defrag_mode it ignores ALLOC_NOFRAGMENT, and gives an unmovable
>      request a page from a reclaimable block and the other way around.
>   3. Move change_pageblock_range() up, no functional change.
>   4. It does not convert a whole block it gives to another migratetype,
>      as try_to_claim_block() does.
> 
> Patch 1 stands on its own and carries Cc: stable.  Patch 4 depends on it:
> without it, a HIGHATOMIC block would be converted.
> 
> Rik, patch 4 also covers what your RFC 5/5 [2] does: a non-movable
> request taking a whole movable block.
> 
> Based on page_alloc/for-next (3a3f1990c9a4).
> 
> [1] https://lore.kernel.org/all/20261129142350.123923-1-shijing.wuqi@linux.alibaba.com/
> [2] https://lore.kernel.org/all/20261007021250.1665929-6-riel@surriel.com/
> 
> Kiryl Shutsemau (Meta) (3):
>   mm: page_alloc: make compaction_capture() honour ALLOC_NOFRAGMENT
>   mm: page_alloc: move change_pageblock_range() up
>   mm: page_alloc: convert a whole block taken by compaction_capture()
> 
> Qi Wu (1):
>   mm: page_alloc: do not capture HIGHATOMIC pages
> 
>  mm/internal.h   |  1 +
>  mm/page_alloc.c | 44 +++++++++++++++++++++++++++++++++-----------
>  2 files changed, 34 insertions(+), 11 deletions(-)
> 
> 
> base-commit: 3a3f1990c9a48692390417564353039996709381

Merged to page_alloc/for-7.5/defrag_mode, thanks!

The cleanup suggested for 2/4 can be separate.

