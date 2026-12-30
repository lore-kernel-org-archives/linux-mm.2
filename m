Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D68E0606A335
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 07:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=kXHNb2Da
Received: by kanga.kvack.org (Postfix)
	id D5AE86B05B0; Wed, 30 Dec 2026 02:47:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCD0D6B05B3; Wed, 30 Dec 2026 02:47:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B95216B05B4; Wed, 30 Dec 2026 02:47:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 94E846B05B0
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 02:47:29 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 021C9120B49
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:47:28 +0000 (UTC)
X-FDA: 85599869418.18.8D4C214
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 26680A0003
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 07:47:27 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=kXHNb2Da;
	dmarc=none;
	spf=pass (imf15.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798616847;
	b=W/z+icWkoaclX9YPGi/qriqkBMGwvhGB0W7J4knHCk+nVMXYaoATpxM3Ivza/RbsAEwleF
	1l43Kyc+fuPU51i2mmRAebDEXrPMV/3UHRlATMO3LzYusKvXZTimE7GbCUhjdKOC4h+ECR
	463aZ3XHXPsx/2i1ttxpPHM5PGPaEXc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798616847;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=D6a8n29MIH55z1+N/vXuFVY81Nu7nDFcVIKX54IbBUo=;
	b=ugpT5yFHlYqR5BcNbx5zhOwRTauC3DO/NBB4SEay0KC5s3AOojccOXGpnZwsP7Cb4P368O
	Y5RHLc//Z4dS7knmIvqfUxZ7XeaE3JODMBaPsqa7m8yDD33iQKrRRZJKkEEmh5dzrhfwPH
	hjqyLbMXQkZZv8MkUEmttP33XqMpBHw=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=kXHNb2Da;
	dmarc=none;
	spf=pass (imf15.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4392261145;
	Wed, 30 Dec 2026 07:47:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B76C1F000DE;
	Wed, 30 Dec 2026 07:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798616845;
	bh=D6a8n29MIH55z1+N/vXuFVY81Nu7nDFcVIKX54IbBUo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kXHNb2DaMOvBLVRPUDTHQLUj13S7b740ffPqUBVBzXv5rVFFfCN6DlfQLiu9l0lzp
	 AC7bUHYsFo8Cy9QuIKPc4cirzSlimtHi9XiutTxjL7JsWkBSyvghQaYzxrOi8bRGZa
	 TcWuGfCGI2f3eDwZEKyvD/D5LrGqXDlUXdezfjiM=
Date: Tue, 29 Dec 2026 23:47:23 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Xiang Liu" <liuxiang.277@bytedance.com>
Cc: "Matthias Goergens" <matthias.goergens@gmail.com>, "Ridong Chen"
 <ridong.chen@linux.dev>, "Johannes Weiner" <hannes@cmpxchg.org>,
 "Michal Hocko" <mhocko@kernel.org>, "Barry Song" <baohua@kernel.org>,
 "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Qi Zheng"
 <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>,
 "David Hildenbrand" <david@kernel.org>, "Lorenzo Stoakes" <ljs@kernel.org>,
 "Kairui Song" <kasong@tencent.com>, "Axel Rasmussen"
 <axelrasmussen@google.com>, "Yuanchu Xie" <yuanchu@google.com>, "Wei Xu"
 <weixugc@google.com>, "Baoquan He" <baoquan.he@linux.dev>, "Lian Wang"
 <lianux.mm@gmail.com>, <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Message-Id: <20261229234723.39064743b9881aa292e14176@linux-foundation.org>
In-Reply-To: <20261230072251.1797227-1-liuxiang.277@bytedance.com>
References: <20261227101357.990838-1-liuxiang.277@bytedance.com>
	<20261227192558.949354bdecb16afe88423eed@linux-foundation.org>
	<20261229070153.2580621-1-liuxiang.277@bytedance.com>
	<20261229131615.559130-1-matthias.goergens@gmail.com>
	<20261230031607.3230862-1-matthias.goergens@gmail.com>
	<20261230072251.1797227-1-liuxiang.277@bytedance.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 5nq43km8arhfxf4pdtqmye8fdeharftx
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 26680A0003
X-HE-Tag: 1798616847-808812
X-HE-Meta: U2FsdGVkX1/YrYQ2GMxiDjNFacsLgHzW01u5uL01NSFQ2nYyiLJBthwpq12EYy56rXbLrmBi53ykSMBUG0XfhJ7qcKfZW5z6ny53heS7mKIeKT4pImrSy7NW3AacTCgwVHNEkT2FKS5rZxcvFrCyeO9xherTCs/gyv1QHd0fGLuNtNpLftFQ2m2bzE7oPagYLSXtr2C6uYsVysJnCpSM/IGMJ0bfro/5egL8KY9sE/kaAZq9PM+Tlo4PAHXanCigAxyO/UXGN8iDkaEs4ME7/HeAtaCTwvuHcpFEJ+lHO/6fLSV/jUJ/H14su3zEWYqpVAHIT+REdAhb9qHLcRIolia2rzaaoZI/vpTRdcZI3akr9G4Jb3ZGfbDPNcCYRqUq+x017Mct8G//8kySLAw2q4zjnbtumdCrw/Xv1emeWI8lT72YRFKSyEa7s8nUbk1bdsa/Shj/IQOgXa0W38LTKl63uwNpnYbdA/JwnAnP5Ny3hhBXaWVTNlZS/ncXAtKJXpbkW77PZgvxT3Lav2O6Mcib2wIXBoWFS8NGUB9dmkvY109kEBJgpmpzG/UFuwSXlLkz1INNeQg5+HbXGUuJ71C5arJUkGoryAGrXHNre6CT+MIBIbCeu790PwWK8pBCaPfRYBpoB4jgaNL7XXmdIsqpWm35PH0W4kgJrMDteHOiEoNRFkiv/6TsJbDrRGIIquhJauKlmI6+zNjswPX6lfEM2ewug9BXaMUEyh9x3f13fjmy43lBpuwdmM0Eb7alKXT1NPQCHLDSk9s3oLGcQlOnDcuCSp3LUdSVpVSf7mNRdoX07/I1Wg8jTn0cm0YsNXe3smGIezfXl+WN+x31NF+SBTtDDnW4ddLC2mNB5ZVNfCAUi0ofggBniPJj6E/Dmlw+bUsh5IgrCQFvm0CtbuN6s+OC9CioeBdOdD1p8+/XHVqHrKXKUGTHKJ3v2/LFDK0TysAUGl78RQUOkxc
 7oq+bWJf
 MjPpTEAg5pj6HnKggcMUXreD6CPNzr8XbgHwjrSg2Amx8yFsK82F4fnE5WkexkozGTuua3/WSsrfDjOlvsILeP6otyLtkuyfXOJx51XNXSl5G47CRjmej6NoIoNO8m1dNKnQ8T5zDc1Vr5NT5B2n6h68nVdqdZNDWMIbdTji+Ji9MHOi5hyBLz2R6r6yt3886Bmmg/q1V0YkZJ35YFOZT/w9lmhlXh08GxbLzUeYRU+oeuU4hozf6kt/Jx/qit2Y5nPHwXnIrQBwZN9y0peTcww+0749HHj6sluZ7cD/BOzRRYVk9ObXSwlXuqjMyFrk/Uw8YUQssTNw5ASy9d1tjWxPszavNBZ2aj/poqeY/KF/Wugu5+jH+JmKA2LOZyAqR7Wljxu057SpV0ojuSEmBcSBECoYjVFD7nSwY9Jv/YNeOu4hep4BMRKfbA7V41loJjIxGh+jwO1TcAKP/3AB5yHPrXRk3CHsfJ085w8AnL/Ngi87p314qPDV9rptRZtyKN5DRYX9arQU7iFe4t4b4BIfa11VMrE4C7H5v2cylkzF2hGOfQ/5F4MQI4wrDJIuN07Q6cWc7pbLQOFE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 15:22:51 +0800 "Xiang Liu" <liuxiang.277@bytedance.com> wrote:

> > Tested-by: Matthias Goergens <matthias.goergens@gmail.com>
> > Reviewed-by: Matthias Goergens <matthias.goergens@gmail.com>
> 
> Sure, I will add Cc: stable@vger.kernel.org # 7.4, fold a brief summary
> of your OOM and khugepaged results into the changelog, and include your
> Reviewed-by and Tested-by tags in v2 once Andrew is happy with the
> direction.

Yes, please proceed that way.

Funny, I wrote this stuff back in, umm, 2002.  Since then a few people
made a few alterations, not all of them beneficial, but really nothing
much has changed.  And I could swear on a stack of bibles that at one
point I had fresh readahead pages starting at the tail of the inactive
list.  Rationale:

- if the speculation was wrong, the page gets reclaimed promptly

- if the speculation was right, a read's mark_page_accessed moves the
  page to the head.

But it seems I never upstreamed this.  I forget why, Perhaps I had a
local version and tossed it due to the reasons which people have
described in this thread (thanks).


It's ambitious but I'm thinking that what we could do here is to not
put readahead pages onto the LRU at all - don't add them until the
read-IO completion interrupt.  In there, prior to unlocking and after
inspecting the page state (is someone sitting in lock_page?) place the
page onto the appropriate end of the appropriate LRU.

Unfortunately reads don't really have an analog of
folio_end_writeback() (and some reads complete synchronously!) and
doing this would involve poking around in the internals of many
filesystems.


