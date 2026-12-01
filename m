Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2497606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 01:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SdsYiW0L
Received: by kanga.kvack.org (Postfix)
	id 9CD726B05B4; Mon, 30 Nov 2026 20:24:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 957E96B05B5; Mon, 30 Nov 2026 20:24:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 845946B05B6; Mon, 30 Nov 2026 20:24:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 5F5C16B05B4
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:24:07 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 566ECC0CA5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:24:05 +0000 (UTC)
X-FDA: 85493668050.30.2E44ECB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id B2774C0007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:24:03 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SdsYiW0L;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796088243;
	b=EhgsEIBaH85w+bnxsBvicDF+wZojrlja//iRKzsAFLnCTvCoRMsgHu5mBeaFL83+B5Hgfr
	4/LKRsu8qkQozNCUFSaVGtGkHdMay4VKYtaTvEFmD5Ebi9Kl8rBfc1rj8w/LtxdY322kv9
	1BpTRkKhndZcMk60vzTpZtBG421kuiM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796088243;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1KMhXL2/woYZ+712uXKqJwFvjJ8XEAnlvjWRoENbHAg=;
	b=xaE/TkRZtTtIJjZfKfbdxfFLi8NdHIYidELXayQm8gLwDA+bebq5XgPaX2TkfDY++XNGyc
	K4bfc60+Z5TnmPt7tvXdRV4jGJFThUY+3ypaUs9JRFUiGR70f4FDZbclMeNKiGB++eSBht
	0MNg2M1sYwZoXciWWKhzXjnMaJ4qYQ0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SdsYiW0L;
	spf=pass (imf22.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 836B443C20;
	Tue,  1 Dec 2026 01:24:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CE011F000C1;
	Tue,  1 Dec 2026 01:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796088242;
	bh=1KMhXL2/woYZ+712uXKqJwFvjJ8XEAnlvjWRoENbHAg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SdsYiW0LD6DWwWTKJByZSKaChTv6qNqEXmJUaYyxEGgh0t3hgEunj2gRBDiB4C82o
	 pf4h7ZGm8qbptJTKpV1vC6j+O90d9QUGplu8yO97VDf4aj05w/XlZejdaT+W9a9O6A
	 zr/9czc0sTdffWVIR7t5VbxC0MZk5xmPJD/5wDQIf623LhH5//jCPYzFN5L9PTmSoP
	 R3ARMs2hnJCRWZ2r+Wat9jzXQC7+526PygwPu2/7HgsJybBULwF8XSdQEJLObPyWjs
	 HQpFOB/n4jK60lTHnmMluwnskKkP1JRXH1aHF2cCcZOX+9IAGqufvUkFuYZl82NxAY
	 cHmNWi4nMtP3Q==
From: SJ Park <sj@kernel.org>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] mm/damon/core: preserve region age differences during merging
Date: Mon, 30 Nov 2026 17:23:44 -0800
Message-ID: <20261201012345.120305-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CANOyQmFV+1XDcQhkXuSynXbmqUcnrBNvtRxheVLA_g=nXwUU+g@mail.gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: B2774C0007
X-Stat-Signature: 8dcpdgyerjgxn4a96wpasj3zt7fdersf
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796088243-250678
X-HE-Meta: U2FsdGVkX18pDldzDwRDiTxNxOEP5O3BxYl9soO18+pqV1oU5F4gSpH0Rpu0+9/KxAEV4jbFWhE8pp3VLCa2tbPhi3TFl5bpsmMCV97bZqGD4vpGRqpxHRbTkfc8jKlaBT2/8Myv4sdV8+K8tLHzOrQISi6/N0YyNrP+L+q2En+KQxVO1/a4epflQlloZ1jyrwQHbgpQb7mu+Y1+uamZ5dOeYsYEJclEeBo1Idv79/ntnOgwLxBgaW5jUsfbyhbZ42XfYKUZHQMDpz4BHYL88iSuNKLOf3XwMwAIvJiTjv3l6hZuG+vbVkRA6tzlH+17klkvCUORXnGl2RQrbNmhWwmvWUiI7Jw4mEC5F/1hq03DgPKM6ahZEtNGTJXKXF/PKRA6js+XrlsbMmpFDJ2H/ESRM+aI+jf1Nfs+hcXC1QvJclJsJvIcoW/OUw71DQf+mLSXVk/NdZJjda7WVvHxl/lXxiT8aEnbLXhKcuYwT10mT0VAOb/iZD1/anfyGAdXKIveQIvv1PZhpqtmtdQrkCF2aFPZDuwCKKXbvfTCjARuy8+dXBeeqW8pjazrWbZqPHnoUWrFs8yN9XmymDEwV/Z09aRGNgXz32Z84LNt4yeGK0LzVIwmOvEuFTzCM0OERTDk+zmsSeZgcaLAGdtUI1zHsDX8B7H6OkTIBpeWyZTjM8NoiWBkQInGcyor44OdeuPtg3HaLb00zDB2VyxmBr5hGLrpCFeo5xsGJZ1JzZkM5fpvBoYaeQrMPt8HJSogUbW54vZ2c2Gsz6jF/Vu4DEh3mrbmBvC9ch704KJlpMnI5NYwqQqFuarNgo/7U03s87SJrbr0lhGoYSYHXX4UHU8LhRhN1ULOem+iSlPgpDTuJlTVDvKUtDMTQUhybVDJgcB6ZWpm28OcomxJZSoeT23O5l3ZLg0Y2bjL/Wo8ZYqqe4vgJiflccLv+Ea0HHOcfRXcncHTgVZuIL3G5Oo
 PknX/erI
 jZfGgwDpjGnJJ+WcSk4JFi+OOP0v5NfdkvWn4nxVj68z+RPk03KaM5qaVcG8z/LukfMZGsKhlu6YAKD+0sssxd37PCKF8o5ykdH3EBPsV9zN/H10Ey9VSTfQOTb/8VMa/kJqnj5vkcjz+of+XNc3Sn5cbzJdGVdn2YIBxaiWyD7spt1gaqtVNuLIj5cw+QacLUImcgHIVO6Y2Vw1dsRHTUaKP7PLnb1/gtYXnLwkpecSeBlkPjia+lnayJa0q3N9AlsnQOmtks9Q6ud5FXfUgMV3q3norXEP+Z2I8j7l1vitPOoTCQEgK38m6Rup2PLPwUJmfzWVVhxjVvFyKmCgWWTl41GYR8VSeBLyjwPV21JZdKrLDHYhYi3xSCxhMANoD1EKjxuLcxGZZ5Gma3jct2nvOP/RURv+E3rrNupgDoGE9mL0VX3ZxGwrFi0T28x9bUALCPbWEkwDrFakpbgdrewxPYUfhvekBCwuH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 1 Dec 2026 04:41:01 +1100 Aveline Noir <jm5905938@gmail.com> wrote:

> Hi SJ,
> Thanks for your reply
> 
> On Tue, Dec 1, 2026 at 2:53 AM SJ Park <sj@kernel.org> wrote:
> >
> > On Mon, 30 Nov 2026 23:25:42 +1100 Aveline Noir <jm5905938@gmail.com> wrote:
[...]
> > > So I then tried lower limits.
> >
> > What is the lower limits?  Lower minimum age?
> It's the maximum number of regions.  The minimum age stayed at 120 seconds.
> > I'm not sure from where "300" regions came out.
> 
> I tried a few limits in this particular setup, and 300 seemed to strike
> a good balance here.

Thank you for clarifying.

[...]
> > To me, unfortunately, this looks like adding too much complecity for unclear
> > benefit.
> 
> Thanks for your advice SJ :)
> Your opinions are helpful. Looks like blocking merges based on age isn't a
> good approach after all, and tuning doesn't seem to help much either...
> Maybe I'll try something else then.

Thank you for kindly accepting my concern, and keeping working on DAMON
improvements!


Thanks,
SJ

[...]

