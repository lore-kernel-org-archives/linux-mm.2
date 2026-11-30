Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D35D7606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHfWCWb6
Received: by kanga.kvack.org (Postfix)
	id B62676B05B4; Mon, 30 Nov 2026 11:46:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B132D6B05B5; Mon, 30 Nov 2026 11:46:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A4FD06B05B6; Mon, 30 Nov 2026 11:46:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 74D8F6B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:46:17 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id E157040AE9
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:46:16 +0000 (UTC)
X-FDA: 85492363152.22.8C94EC6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 36E151C0013
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:46:15 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VHfWCWb6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796057175;
	b=JPazMmH6kcazvm35do2q96fqDRiylTPV1t2dmA5lnQxxYL0Zcwl8y30b6Ti4hQZJSVGZSr
	Qv42r5pk4D3qTGypufc8CkhSMcX3YuJTA2UIJrY3KLJBTffavh5lX/z1Wb8LE+aKTEfygv
	3ecQTIwMRtUV5SnD6sT16xsvHws5ipQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796057175;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x9HHBAKNQXlKEvg8pz04qpXdFXsHwpW5M7yvur6g8zc=;
	b=gnVEN/D9zhAwjFqFRAIz5BdjcjuM1YfuqHD4bwyPz57BCQ7FaB0wFEFOKL3L8AFbj2/M2a
	1PxZDznHXePTQJDLhzwFrkl5dR/+yp1MTs65K1wspIaTBcxYvSd7IvWQKkGW2UctvIldxv
	VHmAbkKDEDgFAbtjtNPVr+J1vWa7L+8=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VHfWCWb6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B94F861351;
	Mon, 30 Nov 2026 16:46:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 943E81F00897;
	Mon, 30 Nov 2026 16:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057174;
	bh=x9HHBAKNQXlKEvg8pz04qpXdFXsHwpW5M7yvur6g8zc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VHfWCWb6LxRP2oa1EWY9EIbjIo+rRlarrTeFVq3PEnIDA+AaZt5DJblemg9+2wa+y
	 8zY5YD0cFuS98W8pj+gZdfXWRP1V2oy8HWOYqwmJo+YZiLQ8LcX0LPd01zXHoY2FNc
	 cWrPVWt5XWaRzEaV8L3AfYqkSGIwGggbgj5UsKJRRXqgN2Eug8aEXXwCANnKqJxlK4
	 Xgv81yBJ9CziutjtDxk1m++FaxLMb2FxUFRKPeWxQ8Iix2Cn+WOijT1uVZqbZLHd2U
	 CLSRIAN1yTYX7zUvhjIrDnNpIZirMwd3QhM8OVJdims8rTUi8ZBzTilYpxT0o2LaDZ
	 aX4JtFDS1fDFw==
Date: Mon, 30 Nov 2026 16:46:06 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Zi Yan <ziy@nvidia.com>
Cc: Zhenwen Liang <zhenwenliang@google.com>, 
	David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, linux-mm@kvack.org, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>
Subject: Re: [PATCH v3] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
Message-ID: <aw2oDwsfM-WL4nPz@gremlin>
References: <20261130125301.211855-1-zhenwenliang@google.com>
 <aw2eTbXIkgot0Q14@gremlin>
 <2C5ADC6A-7530-4A27-BFB4-F1F10C30707B@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2C5ADC6A-7530-4A27-BFB4-F1F10C30707B@nvidia.com>
X-Stat-Signature: j71p4jmakw8rott17yjmcamjzczfkfd5
X-Rspamd-Queue-Id: 36E151C0013
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796057175-797546
X-HE-Meta: U2FsdGVkX1+dXU2vSDY0UXiulXVIhjbMjtKq6KowI8UdBy/l2pZKLNc2vW6pUlj8pvUMiSnmtT8nUEt3L7ux3o0IzRjDc2BsJH7tW3P+KWGEI901Omt8nR2ChmLNF8ZUT3LoErK+R19cOcBpxmgElA1gMZNazIRvwc4nI4UQqspik1yQWpswxQtLE0GDcsVCUJKnaq+Gs9kYJnbDDyxzkgwxMaL+xamDtv78XrqErkZGJh2mkNIfVePij1tNONNRUPmyz077T82ngBrJLaZtv+f+et7I3Vt1U6NyuOCTtK1F6eMQWEH1U/YrHuDAGXQ7ri67BfEesWXxIPe1gir4WCTcy5EPULQkCRhd2LiAYJcTNr4hTEjbs3uRy6YJ/Iu3Oqr2VyjPg+USidfgKaBTJD2DeWePiefwryoQW27TEHhJcpTmhHbvdzj11kpdnk2xdXYaX7mUON3X/WEW82MkJxFsMuL2xmfnqDXV8/oHpc5Rg7525ksZq975FVYMpAIJ9pCbeZ9Ch+VlQO2U/3vgojP1+mevU5/6jgs6L7TZ2rz//3VcYa1jc/wip2IJth9QeBvzPDr4XBmtcZA823Jp1K0NJKeEG4QHAYhugninbYGk6LFQCmlRTIFxWUH60DqMMMvGUFaIrrSep8afjYR3xaLEcLBX6ULSrA4nbhIFYwyKCXx2UrNcaMd0WQyPdfWTBwU4arr6iDTWsBUNOFzatcsOCOA67iXnOvAGipHXotW6z6duhQ3h/1+Tr9oeeFLxX2hhFMOCZUfOQoEYoc1Rg6q5NpimEsRYyM2N+llHJKobPk2KejNFcWsmC4GpxiuetKKIjcf4j+evJniTuYKvsCAkEla4nSRPcHzIwxAFD+VtqmsVzAd+6NQuYWOTh4Bz+kC7ZBcmc/Bo6p31ZcsPwtPkDYbdEwVk157QZ/jgAO10SpvqfySLCvLOEvsor9bsrUcx3omkcCHlqhw2Wpy
 pUEqUoG6
 Hesn5seOWpiTaML8cSaBk8Kq3nVgG6+OkpQhV0cF3P0dBVz20/uaPcYrxInHf9gxR7Uc0ouLm0C8H2LiQiFAdBRmGclnWrwmyScYoWVS+iKfwiLsOhqSXadAII0YU9NE+c3rD2bjflFLCe5o9z1JVPCHzKCioEfwOxfMmPq4lNc+qqXxhpEfGWjUtbmT8bFZDTIE71pbTCyV6giWB3EGaSo7LBFbaqzCl4faJnqnBuybHhpP5cfF3Tm9g/ilr36rH66xbqhvI0HeHrNCnHQL+slD/27JHnz0QMNSMnTxROJ4reeaXWOv02IJrrSVCMwFgDP3xbvFuT1OsgZQqV3P1NKM9qo+wGb9W9zhqf0w0Gd9eZpxvHJEdqfL8Br3mrn5QxWbUL5uB20UDP/gdBxDcq1zzVaqcGF+iosUfgyfDMsS8vW8bvM32dfTZv6inxOWghID/1lpX7X4OgIdxSAKX/aOQbsim6ZuYDUqwX6dHzWXIK6QxyHSLfnAirITdBnJSGfmoRKUXZn83HFyQzjZIzjkA0g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:22:14AM -0500, Zi Yan wrote:
> >>  static inline bool mm_flags_test_and_set(int flag, struct mm_struct *mm)
> >>  {
> >>  	return test_and_set_bit(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
> >> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> >> index d065b26a94df..139471a861ed 100644
> >> --- a/mm/huge_memory.c
> >> +++ b/mm/huge_memory.c
> >> @@ -395,7 +395,11 @@ static void __init huge_zero_shrinker_exit(void)
> >>
> >>  struct folio *mm_get_huge_zero_folio(struct mm_struct *mm)
> >>  {
> >> -	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm))
> >> +	/*
> >> +	 * Paired with the full barrier of mm_flags_test_and_set().
> >> +	 * The flag implies huge_zero_folio is visible.
> >
> > This line seems redundant. But not the end of the world given it's taken
> > already...
>
> I suggested it because when I looked at v2, it is not straightforward
> to me why pairing smp_rmb() with mm_flags_test_and_set() would work
> until I read get_huge_zero_folio(). Then I wonder why not atomically
> read huge_zero_refcount to achieve the same effect, but that is
> a costly global read. I just want to save another round of reasoning
> when I see the code next time. :)

Ack, yeah. I did wonder about saying something in general about _why_, maybe I
stared at this long enough to get the context and felt it was 'obvious'.

But what you just describe is literally why real life experience trumps
assumptions like that :)

So fair enough as-is!

--
Cheers, Lorenzo

