Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95CC1606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 02:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=i2i+m1cf
Received: by kanga.kvack.org (Postfix)
	id AB0CE6B05B7; Thu,  3 Dec 2026 21:28:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A88666B05B8; Thu,  3 Dec 2026 21:28:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C5D16B05B9; Thu,  3 Dec 2026 21:28:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7F1646B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 21:28:13 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B4B9240232
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:28:11 +0000 (UTC)
X-FDA: 85504715982.17.4C46AE1
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	by imf12.hostedemail.com (Postfix) with ESMTP id 2248D40009
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:28:08 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=i2i+m1cf;
	spf=pass (imf12.hostedemail.com: domain of albin_yang@163.com designates 117.135.210.2 as permitted sender) smtp.mailfrom=albin_yang@163.com;
	dmarc=pass (policy=none) header.from=163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796351289;
	b=CejcPSfqJ0roLwoXNaaBxuVLfNfBhc//e00EOtK40LxZCLAIa33wCzFT3cGJdh1vcm65t2
	d4Ob2zFYz8Jb7BctyrWJUCaFz+CPqxgZojvdUTHeIe69xTmu7EcNWRbGK8S9qrj1Jdcgi3
	oUt12sHr4Cg42asbvhZR0OPN9sQsGLw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796351289;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FgSYTzpCKUFLomztkxtKT9ShGtidM6g0NWf0qlFcmio=;
	b=nTp8kGQJGrOmRVeAYibQIFS811dWaYqvMExjiso4/66lOXvaYxVPdM3Fx5Gno+Ru7Hzlho
	tjlV888OVELW1Mm2ljrxUVjBNu0pKJ6IbVIJ3G5Q5CDliFg+Fp7WnmJnDoKaJWgdQVrZ3m
	38Iev0ZAWiRJKCV2mKwqLkI6FHYdiaU=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=i2i+m1cf;
	spf=pass (imf12.hostedemail.com: domain of albin_yang@163.com designates 117.135.210.2 as permitted sender) smtp.mailfrom=albin_yang@163.com;
	dmarc=pass (policy=none) header.from=163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Fg
	SYTzpCKUFLomztkxtKT9ShGtidM6g0NWf0qlFcmio=; b=i2i+m1cfmaOGBTrmzO
	ABFnTBy9/h+weqPjHdlEUl0Ynfg1pUmlPD/H6UncwbJOq8qq/XxRthUDrzGJ9TRz
	Nw10DqtuHAY+bgSnGgO0QhS6LeI8DLAycGNomxXyGZ5YrW8g7+NrRjepb1susLMJ
	CVITUKUHL2V/SsTWuBNje8hBI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDXd0UqJRJrnIG1NA--.16457S2;
	Fri, 04 Dec 2026 10:27:55 +0800 (CST)
From: albin_yang@163.com
To: ryncsn@gmail.com
Cc: akpm@linux-foundation.org,
	albin_yang@163.com,
	albinwyang@tencent.com,
	baohua@kernel.org,
	baoquan.he@linux.dev,
	chrisl@kernel.org,
	kasong@tencent.com,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	nphamcs@gmail.com,
	shikemeng@huaweicloud.com,
	youngjun.park@lge.com
Subject: Re: [PATCH] mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()
Date: Fri,  4 Dec 2026 10:27:54 +0800
Message-ID: <20261204022754.3602255-1-albin_yang@163.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <axGdI7_BgsQhC54b@KASONG-MC4>
References: <axGdI7_BgsQhC54b@KASONG-MC4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDXd0UqJRJrnIG1NA--.16457S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfU1R6zUUUUU
X-CM-SenderInfo: pdoex0xb1d0wi6rwjhhfrp/xtbCzguyVWsSJSsOkwAA3I
X-Stat-Signature: 6ypuk5rmybwc8c1qqn1ws8w9tyoirb1m
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 2248D40009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796351288-158643
X-HE-Meta: U2FsdGVkX19TCIRoRHj//YYtdkfmCURswrfRuaAByJfuGda4Yi1/Y8BIgR5uk2fifn53lRMHGn3aErSe7u1/tGJfwRJpUU41ZEt1omZuEXjKjI2jnm2DseYBPgwgCz+eTjPM+nmwqyu/uflu67g/Zfb87nwV3wxZHMcK+t01rJ4BGzQK0oqlCHD2J7MhRf2X4LqsBIjLceVJYW/P3Cty2fcQc0jAxXAdG8NjnLodfj3G2ZsJ3w1cnAiTj/CI4ygvDIEV8aFoq6L4u2cmUbGnr73PpePvq1VgUB4pcu52r/rPyFuMkGYMFJRw3Dgs3iUsNDw9mBUYVbxpuqVtIjug/tNT/2yoWxjSo71Wo9hBgfgVeqkcdB8UoxP0Zq3pBRXFNFPPD+zWmbUffrikk7v+IHQQ4YQ8QtZbR+AmgNtZ/yfKPeHAD1px6zXugHW6trV8j5KOu+d2yWeOgg9bnm65b/KyGtwgKplU/Lg+VDs/Yq7bTsJl0r8gfBBb07lOrNZIspkHeo/FszqSrlZQcEdasX9u8/LKo5zRRrUWBfJn0f/HXi+g3M7fZWionXzVK39BKez85g7/RKVZcZkltYMvcPgEK0bTzscDJxiB00O6dy+Wbw7vm8GYnRdKi1rrQTjfPJdKNGj8+W2xGvGJlTJCc6pxm1JR8xlv0pGZCWW5hy4PpH/DByjw48bRztarhCZh3otMDrS/gvJcAug2i5s1R0tzO7fMuto1+nbJU1pKtRwcOubgYokYJ/smbc2/JYpEkM8KL2gU5GuRdPW52azLVd+T+NQ1qpwDs+v/6rO/3WvueMtaxhVaXc6S3A1+OHcI0denbbtq8s6FEZ9v9nQHGm/bJePG7OVGvK2nCpmcuRFylFCcM1m5MtZl3yu1/I1PoGVwRm9S6M/raoOipjMZpMSlA9pPO+o3PLojqsGy3HvdeV8GDnn7AZS0pg/UmLareOMZpiM3/lOfSlimQsc
 77diSbBu
 DqEr/aZzgRHf78G8wtH3HQkjmuou5CaD/fhgtvi3J0vCo53N3FZ/Q0Zt0t3ai73Jc7Bxty3kygMNwEmqHqvZWagis/Qg/yFchuiIrQl7pe4dcvwhQHx/MHbHqjn+waveDH51Qmtvani/ZNKl9MiSspMElK4XkXn0vGRx6iCFfm39CL7KThA64UU3nVQZiNrLXwlNMOU2cS5ubbG3hF4tfFGA4rd+QPVBwtZAePlj9+cWKDJE/XOBEnJOChK3JXFmAoHFQf0S58FK9Zb//3BTbeknevZFem2/pOgl9HBeygp6EXTLUbeWmbX1BNkCvD3Iq2xpo1W57xnu/ro7xgQkdMyq8+aabmah2RTtUOa7D/u9ijJZfGHlufSaNmO+Rp2YTpRV7oZCr3MZpe9sjv1EThXcE+4r4uEpGHeDdTBoSE/tekIjuicQoscmdwVLHvqcROf8qBhRgFZ3eE0BnPySRDGR+2QdfNjBa5BAM4dobHNN2IQWyoBDJtue9NsohcJPPyV52
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kairui,

Thanks for the review.

On Fri, 4 Dec 2026 01:15:20 +0800, Kairui Song wrote:
> Maybe should be f9e82f99b377?  The per-device lock churn came from
> 9fb749cd1507, but that version walked swap_avail_head, and full devices
> are removed from it, so with swap 100% full it iterated zero times. The
> reported hang needs the start_over/plist_node_empty() restart that
> f9e82f99b377 added IIUC.
>
> And maybe need Cc stable?

Agreed on both.  I'll move Fixes to f9e82f99b377, add Cc: stable, and
send v2 as a new thread.

Thanks,
Wei Yang


