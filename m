Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D63C606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Drr9hsIH
Received: by kanga.kvack.org (Postfix)
	id A28A86B062A; Wed,  2 Dec 2026 12:22:05 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D98E6B0639; Wed,  2 Dec 2026 12:22:05 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EF2E6B063A; Wed,  2 Dec 2026 12:22:05 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 269616B062A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:22:05 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 216E2A0406
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:22:03 +0000 (UTC)
X-FDA: 85499710926.28.534F684
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	by imf10.hostedemail.com (Postfix) with ESMTP id 4E076C000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:22:01 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Drr9hsIH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.216.50 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796232121;
	b=fKxqITW2smCAOFFNSpJkBBI1VgzNO3zei4Tyqhdmvh8n08c96E+x+Fn9+8IoXaOgTffsrG
	w+PIV+R0Xn9F7aGtBg36r5DYF/EKFPR1AJiLzcH0ugpfZq+aO0G315/MHlvI63zG6aanCH
	zxgZmO7pE0UvO11G14s/v2lho+x8tus=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796232121;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YZ4YtQi8V47btXqjBULBOjXFbymvxDJSvtZyC0KX+pQ=;
	b=KcOlDS9LHY6PTA+8deU/RpR0JokU/LvJP4dWwo53q0CV80EGlxtfeUkXkmfunybZcoBTO5
	liTJzFDWXxdHs2rItQGzogzkW1wcPzwnMjGPkIFg22kumcCRqsVZC1AujfROAAXxSOZAyX
	m68R/3iN91hDDOgbMWlhXctRCiSDVMI=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=Drr9hsIH;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of ryncsn@gmail.com designates 209.85.216.50 as permitted sender) smtp.mailfrom=ryncsn@gmail.com
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b0ae87069dso5552660a91.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 09:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232120; x=1796836920; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YZ4YtQi8V47btXqjBULBOjXFbymvxDJSvtZyC0KX+pQ=;
        b=Drr9hsIHa77wqcfpbv+tIVxjhUY290poAoxLA2YA1QdWRAr/1vNVA8MnwIead609HV
         R5AfBUdD654DfrqZxpH+IqjJDcT9zKu2fFAfyisBZ6F2zcD6kVlNor7jyOtwtXShPH5T
         Vp5OlkLnPqucdWPIQWgCxb+Vbii0c89JL1ODygzFp7fPZlfk6SBSODoobT5K8Bqvnm0R
         cupIslg3kqJdxvhfclX8Jx+KXIAYYbTvTOVZepbUNAw3OsiIy8hj+Q/ScrALFieEJQ4E
         NSjJL6FVBD1WsGS7VtGFyKCiztq3Spn324UJyuKIE7e3KU0WI6Q/BndLuutjTwDnmMRg
         LwTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232120; x=1796836920;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZ4YtQi8V47btXqjBULBOjXFbymvxDJSvtZyC0KX+pQ=;
        b=A5qfk9bksEDbv26j9qfgFgjFubNSL/BXXRljLjhV+gS1hSJKBCXxjQWSqrS/y22x8Q
         C/l5B84W21u5Ovg/QhmeV3Uq7RSRD640mc+SQzeTk5/4SIvrlq4IJNVF0o2eMqXb/sFp
         llb8r7Y/HY0vch6AlbVPWOo89rksK/2GljaU+ayrS4uBRUlIBnV+icc7f6ckb97+5NR1
         xtYzACo0T1aCFrtuhPj9D4IR438Z7FClqoCNArErKDpZXPoUWi9KxrrQcFVvOvuclqI+
         idFtfHok5f9usnPq52AZ2A2189W1DaikxdT5eFH7zcNCw1YGtOG4js+/oIsIv3O5JSUi
         fW2Q==
X-Forwarded-Encrypted: i=1; AL+hErFcG6IKfL0VYoNihaCzaZNZmJI6VLd7CuYEzAHZ7+hJ9StlCl6nMwG7SFHU3ozzPXCG/HPvh4Y+9Q==@kvack.org
X-Gm-Message-State: APuU4Z+ROxjo8DEOhlIfdBhbN6ESPNgWFvM8ch0V4zNXc7QEcucAFKZ4
	E26Ia+Gnm/niW8FBNaf+fzlpIxFjoKd6sFzohdUsjl/bf/M7G2qcc+0F3MXk0t90Drc=
X-Gm-Gg: AZFdTZf3gxLcw7Zob29COyV7avPZoN8LqcLFCeztWZ+bRna9DSrTBZUHi+hquXM7Ize
	8Qua8EJuJdsBLAn4UVWf6E/zvBPDptJmqRGQ8l5eV3FgQVX88rL0AM3uZ5UhuCWQa3vQKHaou7n
	LF+aq85ZjyJ6hpZVIgfImfhCNp5V4JXPKIIimfDsfMXj08ytsqAhyaI2nnWD48Cp8unLaEO4b//
	T3desvv/ujVPt+VapIb7i5Gq5l3GlmV/pfXkCNMeni03y0pMWsi0xY/lxac2eFIkTj/L2GyHfa8
	1E4xNlPqq1PG1gn1Xj9/WYC3/pR8vaZFH825J2ACZUlsbHlRob+t85LTIp4qDVJfK7s0ydAB1Dl
	S39PeE89S1Y8uu14DBsgZcPOeYH3IASvW9cDnE6I6zWZFtkufMowNF6xXJ2IalgwPB8hfWI1aYS
	tqMwWkrehkmo7w00HI51tG28OLNP+tCBlphgeeH20LlykKq3IlE9Cbwe/YMNnXy10L5tZcBCfxb
	cew7IrKlK0D23/9mukPdbFsdPIaZTqwZYtGBQzHf6NAQFoAeDOI9wDhNt1OpULV2U26vzluo5YO
	nVfcSytR8qQKcKXk2MpC7CqAtsiH5EQi7+flrLfpNNmRpH0hJILEg22hKF2YFVZIPrWm
X-Received: by 2002:a17:90b:2407:b0:3b5:728d:2d30 with SMTP id 98e67ed59e1d1-3b5728d2f81mr9817114a91.40.1796232119987;
        Wed, 02 Dec 2026 09:21:59 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde797af60dsm20591580a12.29.2026.12.02.09.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:21:59 -0800 (PST)
Date: Thu, 3 Dec 2026 01:21:54 +0800
From: Kairui Song <ryncsn@gmail.com>
To: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>
Cc: Kairui Song <kasong@tencent.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Subject: Re: [PATCH v7 00/19] mm/mglru: frequency guided promotion (MGLRU-FG)
 and flag cleanup
Message-ID: <axBTd9rgK8XQ2GYv@KASONG-MC4>
References: <20261202-mglru-fg-v7-0-5965a96d86d0@tencent.com>
 <5A5BEF2ECBBDB02B+20261202030941.4140302-1-zhaozhengzhuo@uniontech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5A5BEF2ECBBDB02B+20261202030941.4140302-1-zhaozhengzhuo@uniontech.com>
X-Rspam-User:
X-Stat-Signature: sidwef1rzgtzemkoo68gwkgqkaiexe1h
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 4E076C000D
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796232121-380994
X-HE-Meta: U2FsdGVkX18kWXrjbi08g2zGLPc43Y5Mbf0jVvJL0qvVAczemf5wFtakHN47Gc0NRVzpPFm2e1xYl4d1w3D9smSM2MQLECSy6aXDLxOw/RSURqAqIVXgF5if4L51xwXha1azE8UKsYoTAWCBYEzCCEMKwVWxpwwp43nKlOrk/CYfodOMNjgCdGRBcFOB6yzAq9/aQg8+zczZtnigCQzbsCQxuY1JyniZZm16XvYk2dfaIwqNJezDnseiwvrPIsabYXzUBmXejnXOipVKbghAGorXHbuY51NUfPdLr4sEk+TEdeAfps0OqjUvVHEl8wubj4OFnj3tDtUnyYTGvm0bDcnMzScgp0pK36WZqP6390CGVsPy1+/ZTCL33ulO/594GZMkpootX8lnuedpfvLiXnN08CbMzBRseWWEaXEn/iYAUDULUNoP5zEbdV1y/88kGabzbmd0r1spSD7+GiSC9/7NNgWjlo8jrpUz/8Hx8A3FVkrxA85rGn1xoe4kj0WIw+XrO5QmgdzyAbotr1Pb9Ngp/TwKCGHxgQhciIZZzNGz+HeNdspCadwvDWR6nG9BtYI04jPZxwL1ecYO16eMyp/EG4Rm9chaj5UA3/e2PZ1mpsrQtdmo5uh90UmVYID9C2N8/PP/40VBJR9F2JMETK+BzIDJFSFhqLzmgbvkCqg3dX9GwHu/3WmppjSDn8Njy7eHV+5/SvlNXxInboX/vxRSJS50VizoDLuz+oXojTRwKlN5s6V8DflFGs9YfiNX4MOSGK1V9/Y5udif+TW5ERZCo0oC7Fl3ci8mVskNoiOxqplXKwQlYxmpeIlzOVPWjifG2VxfzGX9jZmrkW2G5hblX2DrPSwznSk8R5X9vdCj7ZNDJo5K5R6trEM48WSayhKQrA0qsay2c3xkC1GukSlgq9UVxChTB/rTLMaap7Ti6+WKushnnpwjNDJ+YcF+Hp5oKGKn0doVS/q7Rtt
 FIKjTJuh
 dd6v6a/WZ7aLtgwYc/O9UsNgWHSz1gjMcSavx0wJf0cRh3JQ0BMWE7u5MbDd21FljNvnDn4fsJFeovwpUAM8HGaZvf0MC7T3jWQ3QJLlOKrxEvOAsDSxolLcoTDX7a0UITn5rG8Pb10GdHk/TMVZ9iLHZpm+7grDkG7VnwfpcZBF46QM1JYl70HTesLTpVodGquWuLvsstf++9vJ6zLD/8KjPqH9sSN1zA6EWHRguB/ndGK8z7iJ2m/MD0UV7bup5m710Vm+aZ50oOPdtNXdmKe41U7mcHeNa1GoCOhgeGYSM0jFWDFgl9jERMvZmZ2T4HyVbrLmPzKkDonItaXI0XcOrHe0V4bJEjJWBCVYjua6etxtEUCoKbrIucZIvOPrKgunXPhT2BYYz614QaMBiMsy9NiNflpPHH10t+FS0d9xiBDZKg3QScvvlvnE3NLBFVLooSDJy9oBW2ChPIy4l3qdJ2ZkMnQZXoEyQksQzFhkFEMS5B8NYXNJoO2bdLm5HaIr1/IUC5GwlDF5tXnKRwEfLJ5wtA8La32VEpMa0a7fYg0WfEqgUtR4kYgngIf8/m6VDFZ64A4rLa0CDuY84iPKOSmDtwZjl1GI30a6z1gxX9sgXK37rwGks8RWnMelzlbrlWtN9pMwzkpHjDuf6gnuJPvoDQNp8rZeZXEni2LT5g+pl+6sN7nKBpzs62sxljpl5M2583WwjRVQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 11:09:38AM +0800, zhaozhengzhuo wrote:
> Hi Kairui,
> 
> Nit: the Tested-by name is missing a "g" -- it should be
> "Zhao Zhengzhuo", not "Zhao Zhenzhuo". The human-readable form is fine,
> and the email address is correct.
> 
> > Tested-by: Zhao Zhenzhuo <zhaozhengzhuo@uniontech.com>
> 
> The correct line is:
> 
> Tested-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
> 
> If this is already in your tree, please fix it up when applying.

Terribly sorry about this! It seems Andrew already help fixed that.

