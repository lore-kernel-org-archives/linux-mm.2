Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A407C606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 00:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTQNL9j7
Received: by kanga.kvack.org (Postfix)
	id 8D0326B00EF; Fri,  4 Dec 2026 19:23:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8821A6B05B1; Fri,  4 Dec 2026 19:23:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 76ED36B05B2; Fri,  4 Dec 2026 19:23:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 56CE86B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 19:23:51 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 5561E8067A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:23:49 +0000 (UTC)
X-FDA: 85508031378.25.F677A66
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id B7B9840004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 00:23:47 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BTQNL9j7;
	spf=pass (imf01.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796430227;
	b=eOhtpLun5tQOh9tfSNq2qd1ckQIVpIJuHoYgmvTVclz8jkFE0rok1Y8FySG/6KGvdU04RR
	LqESU2beoDhlzA9Z83vYtsD4axukcn4KdCyEe2BfEP8Opz19DrdrKQsgepLGha6dCeYws5
	FtznT5vbzxlZzecdQ7eqXOa5EF28Z5Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796430227;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ioVxTcWbhFk7jlgi/j8GWk8Oc19MPPdWinRIS6UTLqQ=;
	b=fyYvLKeRnA4+K2B3ML9Vqh/Ghti9apB0UeNgcFpQs8R1F+fkV9AWzTriNdKTxvojcCcv6Y
	xui0zWTMBSV4WVMeUJQWQqLU567GZ8wSQsC/BFjKBHtxZe1wdcqpmgdkQwRNAgFLNBvLOa
	346FBKCtEIhX/34TH/1qRooWcfYM0AU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BTQNL9j7;
	spf=pass (imf01.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C33AC45AE4;
	Sat,  5 Dec 2026 00:23:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 240B91F0092B;
	Sat,  5 Dec 2026 00:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796430226;
	bh=ioVxTcWbhFk7jlgi/j8GWk8Oc19MPPdWinRIS6UTLqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BTQNL9j7ZIqhm0+DCGtWJj4DHz0rYUK1He6Wr/2DxXPRlRyN6unD0NYDIW8hScOJ0
	 tGXDbD4aIbqLWivC7qHDMsYt+JCrLqxEqEo2FWbydFfUeLfgnSYHmNdE3RUSdEWPiM
	 CwistNE6Nqi3oSxI/8E9LgTFM0zRJhQvlVnz011cEmPKx5fG837LETRBd2gH05iRbl
	 mICI4lob0bxiLY2ajbsuJ0j9v0fB2aWvUEq2D1mc8U4bZrdKTgXT1lKQvShlNIBOwR
	 QFSIH0sVyQVhvhH03HmaORdqdzcEnt+5Ic/MwAdpQPi2T3tTDk1b1oKFjLi/upr0tz
	 qjdd5jC/LqvTg==
From: SJ Park <sj@kernel.org>
To: David Rientjes <rientjes@google.com>
Cc: SJ Park <sj@kernel.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Fan Ni <nifan.cxl@gmail.com>,
	Frank van der Linden <fvdl@google.com>,
	Gregory Price <gourry@gourry.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Raghavendra K T <rkodsara@amd.com>,
	"Rao, Bharata Bhasker" <bharata@amd.com>,
	Wei Xu <weixugc@google.com>,
	Xuezheng Chu <xuezhengchu@huawei.com>,
	Yiannis Nikolakopoulos <yiannis@zptcorp.com>,
	Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org
Subject: Re: [Linux Memory Hotness and Promotion] Notes from December 3, 2026
Date: Fri,  4 Dec 2026 16:23:33 -0800
Message-ID: <20261205002333.94779-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <d229982e-2d9e-6a05-daea-935c39ecb350@google.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: xuzskgdcgediwgxfcm6wcskuiz6psyb5
X-Rspam-User:
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: B7B9840004
X-Rspamd-Server: rspam01
X-HE-Tag: 1796430227-950295
X-HE-Meta: U2FsdGVkX19I4QizcmMQSG+1cpvz39HjxZLhq5zYaX/5bTVtBDmjo/vD9xnN8srM3OeBKaHeay2qNq31IefP7rO0ofnzki0eAdH/eJp9sHzwpGB1h9nsI+aYgiDXJBANGjXBqrVq/JbOAAo1TJ/x7rKWx70RUpyMCQtNgVH41BczGXRDqEC3xjqbnH9joL6eV6QnKAwbgWGVAoQ98lfHckSX36lUQ4hhJkXrvmyKdfE6EBvgdCdTkAK4la/TzAJJbzoatRL1oA80iQVYje9aqDqBhyr35XIpGd90okzJNV6MkGAYESCyIrd0eEgzsUH+ps18X84DikQquVBRhCExF/vogqV1GSaipiwUeOpVO75DxtbN3RfpfIIEDjk6haH9yyihyIgGgmRbG0tgBZOp46fI6MKTouUBFGTeyn46VM4inalRsP1u6FH64dlSWZZF7iE907rPsjgfdzsZHXQboItBt1va9m3whNIOJDPJ64LseDGevf6kTUUbpcb0I8ygwuuMDEc2HpkieZIZxC+ElFYsjraw93KdS6JBldJt6QCPlPjINqjL9J+JCC+Oqjq8vrGyMGY3OfMFhkNTAYBDtRaQxyNlYMBmo5ARWa4vVcNAeZcT24xnyDR/DjTbVoMjs0y9eKCAfJbbi/Q1bNR3ub/fP0cc90/vqT7XBvgjCvcPfgGhp2BZ9DWjfUq3hxM+2LQZfijMLnC5AgRpduOiEJWWeU832p+WTrm8/Bg5su6UuC4ZEhIpFASSbcnfBUTltlVsnKqClYj7Snchpm4HGwFfHvcm+g77CiB0B0KazNvdO1QYep7OZLic/Jkq/g4/t7C6QwvNcnB/WJwEoKs4l37BnGRtdyopMkrcgqyJIAMMA7xu7631cht3uuX7OpT1U2Kqvq0LHGpxQVWuG4h6PskTodTrkOiMW/BGvotoSTsq7pHe4c/VqYh8bvWKu0VXy7yvJfg0KtmU5NwGEqk
 oVFtrgsS
 MGOM8oKQ0jwwHDJQiMUfetbAP0Bnc7+UC8hNahjZQAJF3+++dKWx0cD/UxGz0GBoCvB+0d7+GyR1bzlKaBQkOwafBH34yxTszMOOosatPhLzwRQhQtcRHT824GAXHqZsXwh4r3NKoYdM/OTVEJgLYwtzJG9E4MAOe1jxm2TBSg91MQQHdW59nXQZRqjP65rNgAaw9rZeGGpgjMip2lhej3jl5NCSZ59NX1pRpXXxXCkyF0EI6+psJZCnLmj2jwjLkcsoygNdiYo49i0Av8tdKP0BQOZpiW6KSgEhSjgRrPRNDyVgEh3slzKYisZ2zA3IwZrw9h3OYkxYwGexqjDkw+ZcsjYQ/TIGynxBXx3nWU+JCnaoxNj5YT+CW8zcYS0D7KUoQaLtIvmL75Fn2DYP9gvU+oNnGGOrYl+PWefX5evH/jTYCpzQew4lQQs47WdIcyU3KWjw9S4undsUtuEXoedwhdNohKaKFXIfJMoEoMKImy4zEDHSQyPJ+jNtomL7E49M/I/B0t9L2wr02rKhGfUxrmGwxaM67eyPZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 16:11:12 -0800 (PST) David Rientjes <rientjes@google.com> wrote:

> Hi everybody,
> 
> Here are the notes from the last Linux Memory Hotness and Promotion call
> that happened on Thursday, December 3.  Thanks to everybody who was 
> involved!

Thank you always for sharing these notes, David!  Since I cannot join the
meeting these days, this note is really helpful.

[...]
> Davidlohr provided an update on integrating the CHMU driver with DAMON, 
> noting that the CXL portion is complete.  A recent DAMON patch set from SJ 
> enables external information collection and saves approximately 1500 lines 
> of code, though it alters the request-response workflow from Davidlohr's 
> original approach.

Glad to hear it helped saving lines.  The extenral information collection
(a.k.a reporting) system is just started and willing to be optimized and
extended a lot.  Please feel free to request or propose changes if that helps
the workflow.

> Davidlohr plans to publish an RFC in the coming weeks 
> and hopes to present it for discussion at the next meeting in two weeks.

Looking forward to the RFC!


Thanks,
SJ

[...]

