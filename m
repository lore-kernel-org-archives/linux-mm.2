Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A00C1606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 16:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=dYHqSSwv;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=EEwhdJr8
Received: by kanga.kvack.org (Postfix)
	id B6FFD6B05B6; Fri,  4 Dec 2026 11:20:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B47D16B05B8; Fri,  4 Dec 2026 11:20:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5D696B05B9; Fri,  4 Dec 2026 11:20:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 85D986B05B6
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 11:20:43 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 0E2B3C047B
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:20:43 +0000 (UTC)
X-FDA: 85506813966.09.99B7850
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	by imf01.hostedemail.com (Postfix) with ESMTP id BB58D40008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 16:20:39 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=dYHqSSwv;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=EEwhdJr8;
	spf=pass (imf01.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.51 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796401241;
	b=w9VM4HGeIQxm1aVsEvfcqlOnrQMeqA4NMi2pJQaJWli6qxOJJgHxq662bJx7pLi2V0bQ30
	2DI7vGU3JHCU81XBv9AjckONQb6iKzpGJk1FGkGGKRae9PPE5QzP/ThZ2fTW/RwGFK83TG
	2GDLVazQw2rAWDwGDSRDNhSSeOoKAjg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796401241;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MHltp9qeAKbKYGBGJt5L9LgMZbiVX4ahKPjwFsT8Agk=;
	b=SkaRVWuLlbK0K2fGZiPgTV2zSlHG2XlDbNmkFPbjTjh2WpVuXZeSTclt6+DiMV8ixX7F8m
	8dCmZt0ZPkrPPqvsGnkjGO6pChD07t4I1YjV0/jItTsQmW9ZWX5CMLsPJK8iFouTQmRreh
	95fUx/+EW7mNLxNdYBnjlqCEM+UgpJA=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=dYHqSSwv;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=EEwhdJr8;
	spf=pass (imf01.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.51 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu;
	dmarc=pass (policy=none) header.from=skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796401235;
	bh=ZDt5w3wovnXYroxERdxRJaxuklngCXDN9JSat4S67gU=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=dYHqSSwv8ssSFAmdeF35tcd/cBpWw8sJSgTX0HOBsqU88GqSXlcd7pWCh4xlJZ3ue
	 8Y7AwWrEMfM5+l+jYuItgfA+EMK02hGVMb9QPxuFBQF1cjJUGp6tYlirK1LRjDphdf
	 7s3+PiWrnmZIxbD74i0/SDc1N50BRNYB96ue9218kxUiaCenz1fgy5LjPMl4gOGsW5
	 5NZhuHz6efCOCiB3PSLUMuIFX29kKkXUeG2mIk9swwKZUxHL+ewTyQhqjixYDSsg2r
	 5EgaVa+vYnyu1tVYu1tbcUHPBKOrXqxHip5GP/nnPI5xbcuPd5JYSS8J9NlXo0BSW5
	 K15tRQ/KG3j1g==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id FDVvnuXHRDqyC2i4xSsOPw
  for <linux-mm@kvack.org>;
  Fri, 04 Dec 2026 16:20:35 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796401235; bh=ZDt5w3wovnXYroxERdxRJaxuklngCXDN9JSat4S67gU=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=EEwhdJr8pNxT8mmmzVmlW5L6OT9GTAkbYFot4yTwLHR24Zs0lX3rWi8KsoGzNwj3e
	 tWwua3U9DFuH13Y0S2f611Nf2tRqBbKKH8vyuupUZWNOOYsKefVQW7xPB3D4kQLdZ7
	 u/Z2MEgGq5fPJs1Ol28RH4KAodivCmfpK/e1H3aNeE0kXupmtCFcslvAVhw7rXg68R
	 7HrQy2/Z58dqcjHur6nJ65Osjjx5JSuztuFw0lxZt37f+76yT/IxTPdoqRS4PM+yYg
	 k2Da/u6VZYorX7OEYb3EZ2lcT8LA+xpLXSKMTidecKwkfcBmT1TuRWaaS2E4yEDS32
	 UpNktjvRqv+mA==
X-Session-ID: wIqUhKx7TH24-HkbZPma1A
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 01:20:35 +0900
X-Works-Smtp-Source: g9KrKqMlFqJZ+Hm9Kq2/+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id wIqUhKx7TH24-HkbZPma1A
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 16:20:35 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Aveline Noir <jm5905938@gmail.com>
Cc: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 damon@lists.linux.dev, linux-mm@kvack.org, sashiko-bot@kernel.org,
 sashiko-reviews@lists.linux.dev, Quanmin Yan <yanquanmin1@huawei.com>
Subject:
 Re: [PATCH v2 1/4] mm/damon/paddr: prevent address wrap in pageout walks
In-Reply-To: <179639861328.2.7469336170758098705.b4-reply@b4>
References: <179639861328.2.7469336170758098705.b4-reply@b4>
Message-ID: <179640027316.1616251.1957224361713597076@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: i6xrpa984quazdwoconrimu3ioy3qjcf
X-Rspam-User:
X-Rspamd-Queue-Id: BB58D40008
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796401239-938160
X-HE-Meta: U2FsdGVkX19FpKQlrvPYdNCAlRHENrQ3C6+mvQ65a1SJKerkUDgD4woefePhGz6dVBUWxZrVe+bJVbcLPYTqrWm6dOMoDPdDPFKJ+ZdYx2HUq+F4MfzCMscARazuEVaoks/gfP0uod+xPYmaG+VBhnteOpmiMoVUB8DVxx1XqjJjnPiiPpXXLZrLbV/623Op9SfpePahucDEhXvykNC3o5CmZ/U3/HHWLuV+dGKV/E9R4xaAwcJavRHs02VQYqLQzLv8UU6aseg9w6AIyxQD/6pyJ2pUvjMCLQbkKOehCrLhScvE/oTDnTcn8JrtztdEqjdnYftFccFRVsKozeAsIqIkTcvOGsGx69Zy0Y6k8DkLHdn+G/w/1hafiyUU50reHS/BSUnlq97PzpSLoXn+zWED8+s1GXFqzdr/zyucPowrOZDM4sRMHJS1oVx3S6VajI+JY/PwGHHVbRUx3S4/CNEZIgI2TZwWTtLwF/gCJFuIKGUJPfwSgENqlsbzGh8wmrLtNGb4Q7PTFb7tq50G85HLDBNytgLKASspKtfEXEoagQA/lgkWLxYpGdzUQh8etZ1+dt5Dztp3dZUE0tftdV3MGmLT/Gp/DsGo9jOETOROlI3BOl5e5LeRglW1iefWJkiyh7MGpP8zAhnI+sHpzQuT1IP68Z64FeVtIlylIckGeoDwgkhPHTjfrBxPRBM4BieZHxQNOMq/13wm+Btu9jVAZKDDQ8Dxh28Qw5T/XIjt1KlZ3ErDrfwoyo0RO/UX+zJp9PyyJZ5o9GV+XgJ9tJKYfx4R7LUbfedBXx7v0+QWMSiKgJyUKymK0zgQEfNtr5hyJksjgEdwGHakXNBF8pipCFp1rJttVDUTSue/Lv2mdtKkW/z1LumzL3lfPKQfnPNeJl35pChraqVwiw/Y3hdfTtvkDkic0B2ZeRSbyzxxXR+6IS5R8E4p8b4hxum1nJNsQiu6vB853jFrvu5
 VXllzdUJ
 2f8za8rwFyLKDwwCFv+H6IZvUxSLpUG/Y8N83U993SAzJ2rM1tr/vfVpn/8ubWThFs1LU1YFS1iGZ9Em3oPY6wUydmTFwbyTUG9HyxLniImI9NZ9/lDtVrwkpOlnZUozpAjUb97bGzF/AnULnwcvvpa/UgyF/n8g3HrH8CGfBhKQUVs/phut43TlsTkSfn85EKUNVucdiilLlQx2Nr+8bntEHt61CSb65awh3K413yWbJbJmR4LPJBqtUjAAHHdy6p3M+08hK7MtKgjhIvxfEAIBm03x+BaUqYTnBfi31oaDx4e4RkRwEGUTmoDC3Lai+LVYffhf+lLuctPfgWvZH1tlqgUb/Npkv4OdySuFlqzzkkpJpsQM0tRuQuMzNdsTHqcOXQjLgCSHkpnXE/0hUUksuzQWH22xkAzFYjY0jzykTx0OUpUH9vVKzGiVz8GyV2TquWX57J4NFlD/lHBcdG9WZ2BvkiD5j5AWj52jsMoANhUnB/d6txppmZfwwDvxCnriK4BIo0rUolwwhI7M4cTcCa1GRXxjtkOzczHi2ktBl5S9ool67ObKyIOSA2FjdPrXsveeS6f1CQVfCHK2kY1ojJtO8uc4iYa80mDab23IZJMkNtqXHeVPVMwToFGo4poUbkvIqHLEDCfl96IYLM8gxiA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aveline,

> Fixes: 57223ac29584 ("mm/damon/paddr: support the pageout scheme")
>
> The original pageout loop already advanced an unsigned long cursor by
> PAGE_SIZE. v5.16's debugfs init_regions kept the supplied end address
> as is, so the cursor could wrap even before addr_unit support.

Agreed.  Thank you for checking this.  SJ is right that the previous tag
was too new, and 57223ac29584 matches what we found for patch 1/4.

For the other patches, the origins are:

- 8cdcc532268d ("mm/damon/schemes: add 'LRU_PRIO' DAMOS action")
  introduced the earliest affected LRU loop in the shared walk's
  lineage.
- b51820ebea65 ("mm/damon/paddr: introduce DAMOS_MIGRATE_COLD action for
  demotion") introduced the migration loop with a PAGE_SIZE advance.
- c0cb9d91bf29 ("mm/damon/paddr: report filter-passed bytes back for
  DAMOS_STAT action") introduced the stat loop with a PAGE_SIZE advance.

I will use those four origins in v3.

Thanks,
Kyuwon

