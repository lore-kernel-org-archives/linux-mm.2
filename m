Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 710A7606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=CTwAyMyx
Received: by kanga.kvack.org (Postfix)
	id 10C266B00EF; Sun,  6 Dec 2026 22:53:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E46C6B05B0; Sun,  6 Dec 2026 22:53:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3C6A6B05B1; Sun,  6 Dec 2026 22:53:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CA4186B00EF
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:53:02 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 52AE61C4316
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:53:02 +0000 (UTC)
X-FDA: 85515816204.01.1F50A6C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 86E8020005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:53:00 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=CTwAyMyx;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796615580;
	b=VqzhsWhsIDIOEdBI6bhOHoi7GHrlgeTEfRExQVZrONXYLj41gbwlQCl9cM5rVTsXRxjnIS
	IGKxkJ6N32/UpWuF9LEdhn5VFcJfabbUjoHX1wqY8h9hfRcydjEsYhqk8STiHN9IwCY9+N
	g7lEuvoDretGd8u+l/rT4ayKMrcs5L0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796615580;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JdzM433z0QsYXMPqUqf2eqWrn610RM9AUx8ixM6Z29I=;
	b=gXsYPhsRlFtHRZaRvOO+1my3D6KCnC3OdAORsXNXWiwoLK8DLQTwau97U34EzycEWji2LE
	9KPhQKWxJfbVU/hUqTWD7XK6x2LHZrUh0XXQN/Zkq5Ca0///tj0umDD42iQIyUnkeWHHdw
	E5QNVQvW+yo7rx7H03Pi2wNzTQ6Lt9U=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=CTwAyMyx;
	dmarc=none;
	spf=pass (imf03.hostedemail.com: domain of akpm@linux-foundation.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F1D196110C;
	Mon,  7 Dec 2026 03:52:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB5D1F00936;
	Mon,  7 Dec 2026 03:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796615579;
	bh=JdzM433z0QsYXMPqUqf2eqWrn610RM9AUx8ixM6Z29I=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CTwAyMyxwMlD4tVDfLbRW4Ylu01Hty9VbAFewgaWKLVrONguP1TcgeRJMS3x34im/
	 Us4LKMWbgKJGeaOY+nXA2pjv4BGdLJDOGs/0aVi5Zgr+ptnWcziPe8kZtVw+yB4v3O
	 WqBC2GuLBTHEzkl/iatEwc2/0/vlTHfu5eGkKogw=
Date: Sun, 6 Dec 2026 19:52:58 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Qinyun Tan <qinyuntan@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, mhocko@kernel.org,
 roman.gushchin@linux.dev, shakeel.butt@linux.dev, muchun.song@linux.dev,
 mkoutny@suse.com, david@kernel.org, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, usama.arif@linux.dev, david@fromorbit.com,
 qi.zheng@linux.dev, yosry@kernel.org, nphamcs@gmail.com,
 chengming.zhou@linux.dev, xlpang@linux.alibaba.com, ryncsn@gmail.com,
 gourry@gourry.net, cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 4/4] mm: zswap: mark the zswap shrinker
 SHRINKER_NONSLAB
Message-Id: <20261206195258.8b0146fd005ea26ab7dc52d7@linux-foundation.org>
In-Reply-To: <4125a439-a89d-422d-8579-be33333bfa42@linux.alibaba.com>
References: <20261123105334.2524066-1-qinyuntan@linux.alibaba.com>
	<20261123105334.2524066-5-qinyuntan@linux.alibaba.com>
	<axLPxM7DUjURvh1T@cmpxchg.org>
	<4125a439-a89d-422d-8579-be33333bfa42@linux.alibaba.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: gyoc5zszn4bptctm4bmpyacj1aw1h9yy
X-Rspamd-Queue-Id: 86E8020005
X-HE-Tag: 1796615580-80456
X-HE-Meta: U2FsdGVkX1++C/Z6AZFA42XQcYkuLa6A0josRw2U4jj0UAx7CiHjSt6jDwCq8d6aMdpK/+ny417M8LJUKH8mMJKMitZdnVSX+IW+udJ+H3a8bXppjbMlWusKrDbfqXiOeF4Oh7SSTuyieVFRPx/ScuFF+v3P8WlNzNTY3JxOG74hcT9cYWhaXT16uYzSr4qDDMr/K4scRHhfpcms5o9+LVFlSxmso1oVOyudYUPBr+dFFt8EAGWq5RxcWeWsoImnfrYp75j2NRZqK6zjJXTDQjp5F1tpl7vZeiTBOaCfohbHiwiUbWYkYY7hytT54n1lSR4ZOsxeYesn5FqkRcbwNGJmenrMetMzBM8ztLLO/tzp1U2oBjYn7vTQT8uQMmO/R9MInQdDostnl8k2jUcO21k7LP46F/aQabvUj6RkhW61Y3kVzAtXnAhi961q+fwNAU9vAwenqpdTiz9wB3NO6zSa2W4FPD12BOrv9GZ/7WxRWkCAXWTuPi9/XfTF9P04b4OUWBMFaiXDfGgjM/Ppujb3Y4JFOWS47z8nBxFYg5WMzTFn+K6v0PLf6ljvg7Ffnbm0p8oHwwKBtOUNN4XXhtxWyKGEx9bppcDH/arZm39op9lw85eu+ZYjH3urjAL4TgCviKHju8HucgFLU4xMklLycgw5FJ29fMpey7XNZvqXaOg9QcB9HzUlnOUtAKNOx+INiIprMBuD+BAXkPwWyVTlmTlqudB7lk2IV8Yeler8V+xEZJO+J06g31W/xi1fNn9TjZmIWNBaqIM7B69EdA5hvGJbX0b5uVvrwCEVsffFbC5m0T9QGtpn/nXogItwC1grGrFRufwaamgkrcR4MxCnyPcBaDDbtpMw7+XuBk8lVdQI8pmj38rpYEvBEf+JAz3yXq1cdXJuVfCgpsqD2NkkGaZI4vPOO5E34g4mPM89FaKIx2e3E/aunOTZukDVtTOPset9k6QxfSPg0E8
 F7gnFnik
 uH27cPqbISZ9/p86YTV/S90CwCjFL8tskJ3vVVzJrZJGhe7yuaETbQIQlyZrPYtoohuojavqxUl9nXCucSgBhpM6BZa955DLzCIm0f1pL9K5i+ZzIWr0qIDXvTxzNwdd/7Lrbx5LQbXSEc2+tUfj5ynibuHTclH4/i7TdfJ5WKtkfoZIE2BPhTDtBCW3aEaTCtoW3cahs84NNNx5yr0s7b4knMut8iqt4McVok0PEaouIYRvzN8hsQ+2lMAcX1zVThjUGL22u73YOv7PRFsl/iU8SqISAHQLXHL479FI0LzDPLMNICw5+QBYgsP2ghJ4b75cYSFXGoRalcIFC2ht+9ZR1m//mEctMYyC/NxwzafXatn/zXlXdLVm8G3zKeo1OvHEDjQ5t3r9EdD5nTCt+kRPL4idFk8dDnoUhqxxBdUxoIve8HSqbsYXXgXnt8bwZ66++lta2mvA1gRUd7nNBqPTQ0nG9K6cZGWTn7S0fSk8bz8lf4w3MYsAPdgvalmoJRHvMdx350XzwvAWaFCHIAR6xFjGgRird7C+md2SigFnR144t/iJg+7qaSA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 11:39:20 +0800 Qinyun Tan <qinyuntan@linux.alibaba.com> wrote:

> > This also fixes
> > 
> > https://sashiko.dev/#/bug/linux-9e938a12-299b-45b6-bc3f-dfab34a0132a
> > 
> > Would you mind adding this to the changelog as well as
> > 
> > Fixes: 03375203e1da ("mm: do not allocate shrinker info with cgroup.memory=nokmem")
> > 
> > please?
> 
> Thanks for pointing out the debugfs issue, Johannes. Happy to add that.
> 
> Andrew, since this patch is already in mm-new, could you please add the
> following to its changelog?
> 
> This also fixes a NULL pointer dereference in zswap_shrinker_count()
> when the mm-zswap debugfs count file is read with cgroup.memory=nokmem.
> 
> Closes: https://sashiko.dev/#/bug/linux-9e938a12-299b-45b6-bc3f-dfab34a0132a
> Fixes: 03375203e1da ("mm: do not allocate shrinker info with cgroup.memory=nokmem")

No probs.

