Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7A13606A33E
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RmIpVF+y
Received: by kanga.kvack.org (Postfix)
	id ABB3F6B05B2; Thu, 10 Dec 2026 20:49:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A92A66B05B4; Thu, 10 Dec 2026 20:49:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9A9CC6B05B6; Thu, 10 Dec 2026 20:49:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6AF406B05B2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:49:29 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CFB311C42E1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:49:28 +0000 (UTC)
X-FDA: 85530020016.12.9B8B0B0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 362F6180006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:49:27 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RmIpVF+y;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796953767;
	b=U0yYA1ZGFyCg9SzTF8r13g1BTcQ5XSPupJgW45tTOpxun/fxg/m1GB9AUZK2J9q+SEhcpa
	b/57gxfzPRr/9XiEZkoJJvzxYJQUDNGW9AUoNfxG1q7+3KJli2XyDETzcEKIKAJIrAWkZ0
	cYlPIghZ2wFyEO5mgFone6hfbVKcgBI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796953767;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rgbau/grmiksLU0e3UAYD0/ecOEL/cHHjWUpUz0otRk=;
	b=WmiVI4HPgQlq23TD87ssBtAn4A7QS1c1anBVKTFTN5TeNLfCEAJ8cVEFzACYtIt5WwpQeY
	ltTa6fDruzY+D3s78QdZo3SiTv3qSIW0Lu+1ce56R3lI2wWyji+o0bKVX7SKqw527Kdi6I
	59iSDA0dDL2WidfUjMBo0Epe7SE0uLc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=RmIpVF+y;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A23D40565;
	Fri, 11 Dec 2026 01:49:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 044C11F0092B;
	Fri, 11 Dec 2026 01:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953766;
	bh=rgbau/grmiksLU0e3UAYD0/ecOEL/cHHjWUpUz0otRk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RmIpVF+y0pQv4BGuKX9FzofKcBEN3TfZdAhW0r9cTSze/wBggRcab9RTM0ogkQOK1
	 459WORMjarf57VlYOo4Q5CmBbVadjJ58WJnV7pElEqg8n6bP/bux7j0P7ChM9MCKd/
	 uZ/i90Q1vzTQ9cANX9T2iIohwbvSitdxXE1+TkagAz0RZyW91AR7Sh86P8Rp9dPCN6
	 r84fZQz2A6qpQaUYd8rmth1rBdaWMe9xes/X9z5ipwSmvlCcU+UjLeFVEFk/COgodD
	 zbYLjcuLSj0tPluH4W6fU860f3T9GuYL7wnVhBMRCdamsQ/0NDlFXchf2Zl725TknP
	 1GT8q512FSSvQ==
From: SJ Park <sj@kernel.org>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Thu, 10 Dec 2026 17:49:18 -0800
Message-ID: <20261211014919.93383-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210161528.13158-1-bxrrosbusiness@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: j643m4oztgyjckbrkn7d3ouogrewuq96
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 362F6180006
X-Rspamd-Server: rspam07
X-HE-Tag: 1796953767-808115
X-HE-Meta: U2FsdGVkX18VVBSusnoe7/TIr6w3fm/649N+MSqGpcFpx55qsEbQFFKeu9gbd+5dFrU9qmfeZ/juBq1FpqnsOGQ8+4b7s9U/NXWrT+YJNbrqU2rz8BDFAeMRkXnPzVcrq2AOKlCsaN9YeKcXMxvw4A/Xc3WCkgBU/TqA3xoJt4PmmhDS4GM1GjOWFYFrcNOO4/Wi97KwXnKlc3jahy8pI5vnKh0A2kGteiC1JjRTwf6Ovdww0oTLZk3XJ3HA+YdTniFta8ljCENCpBC7lBbCLxZMjUIDrxfOV+/lhNaT3lK+ypMXkKBXkYW+RB/J3m3NSiIbDacPba2NjZzdGN/cCM4Y0i7aomOBCuopjHCJMYeSy3iTbnkoFto8wx9p/sEdu6z0cR9ZsQGe1gV4tvcqdbvL1W9ec69WVsG5/YllYj+TiHiAol4wTQu/QNu0nSNh6LcCSqO8Q2n5LM6bn9IkAXgj5R6bpM4h9WQiMqDdQY8XAFc/kxvbfI1PB2pY/2F+/ybH7pFvVnMrhE6NImgGdSJGkqQAonPYscqVXhPTdG0VYLKOKh3LR6mnWY8YhMlCW5ET8tkoFyS+0J+75l9qV21hNUMntt46LMf/XcTn2glpjogVulcs01zpliC6m83r1dCCgjZhoQTn2gTaubvo35x+EHu9vZjhB8tqy3truhXwnWFghyAk5t3PmBTmvXqDbjDgDCDFKpnx8WY5DgfPkAtzn/rp6k7xKZnu+joqA7egN6+HVlMZCgDTmm6u1u32fAcP02G1tpIvx8EXh0tYQ7pOkPC0fjG4kpo9rm0SwYWEdBUpLiGlw35o276SoYIPq6Cvi0gQiZ7NQa+2JSWZ2vmPJtJRwMQYUnlFwiRnCVemneQoW9AwvlGyiubOa2K5g6vmSCOdREHicGPoqP12Eb9dSLRsoLd0nQCWFIB2EyXnJVubmNB1BbHFHTd0LLS3CBoLm21jB53gcXVy4A8
 50yOoTfm
 ogommeximYB2WsGOXluq4OwLfqlB43blcrDN/6BJ2fRH2kz0kkUdiUCxeMTua8feMGGgXYFn0GCjXuZP+pzAF8X28UP0n3XL/iNKKtX2THaKsLCe5E4QhGELMz2bzJwr+atLHsBSubK7xWCifatfs6++S3xdhd6LKN2y+dmzEjWlTJqslhARSRPTPVBwd1pKNaMeA9omN8SFGWxhc4knk1cgKsszCu1zS2g355wjjFUNTnIVMT6xKVYzSny/R63ml2oPAS2yAJx7e2IupTrz0sjGcU+5ISj71JW21xHpnvHFT6zeAwa2XZtf1iL2rFTCiM20Z/BiKKGj2gewDatW7mmmyX8yXo6mz6kZpzvRfCehoST5eUjDwCGi6ZlVR8NUfVu7Ql8bdJsZWpI2uJmfl4DgZhNO7NwsMI9fF4/UKO6wLv4ZJtFfSRHB/AU0eTXZ0jBStOG6H87L/vb8Ugdy9jJPERVRQAoLocaz5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 16:15:27 +0000 Guilherme Pinto Barros <bxrrosbusiness@gmail.com> wrote:

> Hi SJ,
> 
> On Wed,  9 Dec 2026 18:13:40 -0800 SJ Park <sj@kernel.org> wrote:
> 
> [...]
> > But DAMON show some access after the program access >=2GiB memory?
> 
> Yes.  With THP, 2, 4 and 8 GiB of hot memory give 18, 17 and 18 out
> of 20, while 1 GiB gives 0/20.  The cut matches the STLB reach of
> this CPU (1024 x 2 MiB = 2 GiB), and masim stairs keeps only ~10 MB
> hot at a time.

So increasing masim's working set size in proportion to the system memory or
STLB could be one of options to make the tes more reliable.  I didn't have a
time to dig deeper and prove the approach, though.

> 
> [...]
> > I'm planning to try both when I get some time later.
> 
> I saw DAMON_PREP_SET_FLUSH_PGIDLE in your damon/next tree, still
> without an implementation.  Could I work on it, starting with vaddr?

I have no reason or right to block anyone from doing something.

Nonetheless, I'm curious.  Could you elaborate what exactly you are trying to
do about it, and why?


Thanks,
SJ

[...]

