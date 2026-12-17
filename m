Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9014606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXJPI062
Received: by kanga.kvack.org (Postfix)
	id 9357F6B00EF; Thu, 17 Dec 2026 11:20:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 90D6A6B05B1; Thu, 17 Dec 2026 11:20:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 84B576B05BA; Thu, 17 Dec 2026 11:20:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6BE026B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:20:55 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id F1E1AC02A5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:20:54 +0000 (UTC)
X-FDA: 85553988828.16.6363531
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 55C10140015
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:20:53 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZXJPI062;
	spf=pass (imf23.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797524453;
	b=FcGiZjADck09EDeG1iuhfAEzwU8fzGpTDo54V7u90svccVH++/0mxlUptzOKRcdjEXFQGJ
	HJ83WUZcS4k7sC+U/fEpflyHT7Ga9hlv+M8lSOD6BDXfCnmIxOYQTzEa5Qsxm+//Uorgg5
	6O7jOU1xXHVsYI8wpb/DZduI/JKYVaQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797524453;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bUmsyDiOZDyz1Qi527c02Th6ueSHVsKTXML5RpRrEUY=;
	b=nGq+zy/E0XdAVPLNYE4GAI8h5K94qRoZ4vLhul4GmOC1ehAzeItJ68plcjxNeWySGI6mpH
	5DwMhTaWPVbRRy8WdxhYhcDyh9ysr5XK5cFLxMDwvjGMB+PTiHoG+GEhs4sdpoCfINScAT
	w5Bmr4x21q6qqPa2ZGwTTsgU8eYpN8M=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZXJPI062;
	spf=pass (imf23.hostedemail.com: domain of roman@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=roman@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 765D9403A9;
	Thu, 17 Dec 2026 16:20:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341CD1F000D9;
	Thu, 17 Dec 2026 16:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524452;
	bh=bUmsyDiOZDyz1Qi527c02Th6ueSHVsKTXML5RpRrEUY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ZXJPI062gBVMZS2DKMCYDB0gkOnMru1TeVVjzWupKVfpA+xid+odJB1krJTIg1GiR
	 qI4mtSQ3nb5t3BO2iIO1AO47EQw5M9B+aZA2kUNzjP+jZzwhpUopifCiz54JQuaglC
	 mJdnqTjBteiNijB02J5AePjdKg2tdYE8ZMSQsewAGPcETFbnffDqLjq36KTpN5wOQh
	 O/pWuodkMEco1s/Rf6AJL380Yvi0MQauZdxTovVx/E/Xld833VnNi19WSOs+4OWmYl
	 CRfceD1mGU9R9JFaUl3G+/td9PThzelzCNEC+osUfRvkm9J9fE7X9wBmCudJYBsXE8
	 RR5S6DPSOB+Jg==
From: Roman Gushchin <roman@kernel.org>
To: Hui Zhu <hui.zhu@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>,  Michal Hocko <mhocko@kernel.org>,
  Roman Gushchin <roman.gushchin@linux.dev>,  Shakeel Butt
 <shakeel.butt@linux.dev>,  Muchun Song <muchun.song@linux.dev>,  Andrew
 Morton <akpm@linux-foundation.org>,  cgroups@vger.kernel.org,
  linux-mm@kvack.org,  Hui Zhu <zhuhui@kylinos.cn>,  Yosry Ahmed
 <yosry@kernel.org>
Subject: Re: [PATCH] mm: memcg: remove the redundant rcu_locked flag
In-Reply-To: <20261217071515.382495-1-hui.zhu@linux.dev> (Hui Zhu's message of
	"Thu, 17 Dec 2026 15:15:15 +0800")
References: <20261217071515.382495-1-hui.zhu@linux.dev>
User-Agent: mu4e 1.14.2; emacs 30.2
Date: Thu, 17 Dec 2026 16:20:51 +0000
Message-ID: <7ia4wlp7vpy4.fsf@castle.c.googlers.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: bcmjfajtzj6sbxxtotogy5zb9rhuwipn
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 55C10140015
X-Rspamd-Server: rspam01
X-HE-Tag: 1797524453-237416
X-HE-Meta: U2FsdGVkX19JJH3V+t1UytqKYszYxQNuFxJARP4o6Fb8+Dn32BRQBiC/o1OCZ71pcgw2HPOCCm2FvWp77gvBJM1RTXUxsKy+HwkxZ+7p4EcScBQjMjDh9p9z+WUqhnzkPj5fiR1qIFiVeDQMJsi3FK7rcV4qhtjpugjunGF6Pkh3k5Q561eYkC2UTgS4fKjLtj39k48qMo4bwDoow52/yugbrzAAV76rW3c4mPUfbFcI7jqMyCCPIKJu6x++GtL5RpvXKC6mJFiJep3sUl39Z9cXzomp4y26UyAVgn6j/fjhRGgqgDzAVTRWZ2tEw+9uohuE/8jHxbm8ycw1ubawxQXG8i+7mcIL21nx7o58E5Qn+LVhTdP8gEBSaE7M9piwIjQD8vDRLVwPVWSvm/vEthzOT6QAjl23LNqGh0oiF37HjCAt+gVHsjsvdoqEj7OvIWDZxr+weC4+U9VlifBy3/PwsQM97r32Xn04R3YNqTw0NI8sfRI9sVR1ceSZwX8q07B/kQxs/+0Fp4bHuxRDKk5Az5UsKNuGp7SxfF45J1U97q/aWLZNgUT+Px0bTOgHnm6BHqZHmItjcla7ff9HhLWnUqWo0GqYtyynyafoQr2lEnUJqaUBMZ46AD8j9reuGwuBQTXwlfDKWVFW7hbqw+c37JpH+1ockj3YV/49Uri8P8UoUOmvg5tpawziK1rdjLT3skgcCli9XauA6kxvcEiVzaYjO33fvYWSYLOKZQ+F0Eitilxsz9nTKmAOhcGq2YB8S+TFD65EkGGC2HXd76CTxZ2cDMsdmTB6N5csIWvq8vUflDfOKoU64uh70jG6OewvtMXjXqupe4DJBsxBmI/9QU8sVbwWApWBGA/99sI0XpMUaTQDzCis7igBO1U76ZEdCCLVv9pWJP+7/OKw4jqFgDfVhp1YwI4zAPGVFTXcQYlnurrQCGfi/2RdBsEy+KvwbbEbsETl3jaj3P9
 0r+r/L0w
 SUqCJdaTxr6hRp5MOQTJ7eewsSHDJLFjd6U6wIEnIecf5w/i/4Xh9cSppqL4MAle7TfMCMUIsHBmKkUKGnQTTq2ACV21ZDsnFvnxiWvXJs1dktVTgXHkNiXFQx0MUR/dT6kX2Bs3mOo5JsgsTdf7RcXcMtSvzJSJO9scProc2AIMUtUfNmKh0FnXUdS5OgROR2MvHQl2JpmWDaNGYo5DmJe9/rQCak45r/FlhMiYDyQYypuCdEwv5kPxaeAwdOiBb0Dn80HbbagaS8mcJjczUZnjB6Cvz3GuiMw7Mqj4ULzKu9rPjYPIbeqqPw+OLIY8rY/kx8ac6Ibdbbd/pGBIpd33YkYUr3lhZALRQ9yfUDYfQx9wXMRhwJiCASXuiXxc3gM1gA79jv0AxV8igjoAJgGK694YMebOq8M6Kpjw1IXM4br5kD86XvtGipxjZ9/grSF3CEvS8Kp7Sjo673a1DKUzEQagk7vZmA+kEqiuzHZSyqSk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hui Zhu <hui.zhu@linux.dev> writes:

> From: Hui Zhu <zhuhui@kylinos.cn>
>
> get_non_dying_memcg_start() now takes rcu_read_lock() unconditionally, so
> rcu_locked is always true and get_non_dying_memcg_end() ignores it.  Drop
> the flag from both helpers and their callers.
>
> No functional change.
>
> Reported-by: Yosry Ahmed <yosry@kernel.org>
> Link: https://lore.kernel.org/all/CAO9r8zMkr5YFCXzJcK78uY+gakEsX4DSSOpaZOH=aefO9_sLqA@mail.gmail.com/
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>

Reviewed-by: Roman Gushchin <roman@kernel.org>

